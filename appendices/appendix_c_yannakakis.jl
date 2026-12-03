using BenchmarkTools
using Random

const MAX_DOMAIN   = 1_500_000
const N_TUPLES     = 100_000
const WITNESS_POOL = 512
const N_WITNESS    = 1_024
const MAX_ANSWERS  = 13 * N_TUPLES

mutable struct CompactRelationTable
    locus::Vector{Int32}
    prop::Vector{Int32}
    locus_mask::BitVector
    prop_mask::BitVector
    dirty_locus::Vector{Int32}
    dirty_locus_len::Int
    dirty_prop::Vector{Int32}
    dirty_prop_len::Int
    active_len::Int
end

function make_table(n::Int, max_val::Int, rng::AbstractRNG)
    l = Vector{Int32}(undef, n)
    p = Vector{Int32}(undef, n)
    @inbounds for i in 1:min(N_WITNESS, n)
        l[i] = Int32(mod1(i, WITNESS_POOL))
        p[i] = Int32(mod1(i + 1, WITNESS_POOL))
    end
    @inbounds for i in (N_WITNESS + 1):n
        l[i] = rand(rng, Int32(1):Int32(max_val))
        p[i] = rand(rng, Int32(1):Int32(max_val))
    end
    l_mask = falses(max_val)
    p_mask = falses(max_val)
    dirty_l = Vector{Int32}(undef, n)
    dirty_p = Vector{Int32}(undef, n)
    @inbounds for i in 1:n
        l_mask[l[i]] = true
        p_mask[p[i]] = true
        dirty_l[i] = l[i]
        dirty_p[i] = p[i]
    end
    return CompactRelationTable(l, p, l_mask, p_mask, dirty_l, n, dirty_p, n, n)
end

function update_mask_sparse!(mask::BitVector, dirty_buf::Vector{Int32}, dirty_len::Int,
                             vals::Vector{Int32}, active_len::Int)
    mask_len = length(mask)
    @inbounds for i in 1:dirty_len
        idx = dirty_buf[i]
        if 1 <= idx <= mask_len
            mask[idx] = false
        end
    end
    @inbounds for i in 1:active_len
        v = vals[i]
        if 1 <= v <= mask_len
            mask[v] = true
            dirty_buf[i] = v
        end
    end
    return active_len
end

function semi_join_by_mask_inplace!(source::CompactRelationTable, key_vec::Vector{Int32}, target_mask::BitVector)
    write_idx = 1
    len = source.active_len
    mask_len = length(target_mask)
    @inbounds for read_idx in 1:len
        k = key_vec[read_idx]
        if 1 <= k <= mask_len && target_mask[k]
            source.locus[write_idx] = source.locus[read_idx]
            source.prop[write_idx]  = source.prop[read_idx]
            write_idx += 1
        end
    end
    source.active_len = write_idx - 1
    return source
end

mutable struct JoinTreeNode
    id::Int
    table::CompactRelationTable
    children::Vector{JoinTreeNode}
end

mutable struct AnswerWorkspace
    out_locus::Vector{Int32}
    out_prop::Vector{Int32}
    out_node_id::Vector{Int32}
    out_count::Int
end

AnswerWorkspace(cap::Int) = AnswerWorkspace(
    Vector{Int32}(undef, cap),
    Vector{Int32}(undef, cap),
    Vector{Int32}(undef, cap),
    0
)

function bottom_up_yannakakis_inplace!(node::JoinTreeNode)
    for child in node.children
        bottom_up_yannakakis_inplace!(child)
        semi_join_by_mask_inplace!(node.table, node.table.prop, child.table.locus_mask)
    end
    tbl = node.table
    tbl.dirty_locus_len = update_mask_sparse!(tbl.locus_mask, tbl.dirty_locus, tbl.dirty_locus_len,
                                              tbl.locus, tbl.active_len)
    return tbl
end

function top_down_yannakakis_inplace!(node::JoinTreeNode, ws::AnswerWorkspace)
    tbl = node.table
    cap = length(ws.out_locus)
    ws.out_count + tbl.active_len <= cap || throw(BoundsError(ws.out_locus, cap))
    @inbounds for i in 1:tbl.active_len
        ws.out_count += 1
        idx = ws.out_count
        ws.out_locus[idx]   = tbl.locus[i]
        ws.out_prop[idx]    = tbl.prop[i]
        ws.out_node_id[idx] = Int32(node.id)
    end
    if !isempty(node.children)
        tbl.dirty_prop_len = update_mask_sparse!(tbl.prop_mask, tbl.dirty_prop, tbl.dirty_prop_len,
                                                 tbl.prop, tbl.active_len)
        for child in node.children
            semi_join_by_mask_inplace!(child.table, child.table.locus, tbl.prop_mask)
            top_down_yannakakis_inplace!(child, ws)
        end
    end
    return ws.out_count
end

function yannakakis_two_pass_inplace!(root::JoinTreeNode, ws::AnswerWorkspace)
    ws.out_count = 0
    bottom_up_yannakakis_inplace!(root)
    return top_down_yannakakis_inplace!(root, ws)
end

function build_tree(depth::Int, branching::Int, rng::AbstractRNG, next_id::Ref{Int})
    my_id = next_id[]
    next_id[] += 1
    node = JoinTreeNode(my_id, make_table(N_TUPLES, MAX_DOMAIN, rng), JoinTreeNode[])
    if depth > 1
        for _ in 1:branching
            push!(node.children, build_tree(depth - 1, branching, rng, next_id))
        end
    end
    return node
end

function allocating_bu_pass(node::JoinTreeNode, reduced::Dict{Int, Vector{Tuple{Int32, Int32}}})
    tbl = node.table
    if isempty(node.children)
        rows = [(tbl.locus[i], tbl.prop[i]) for i in 1:tbl.active_len]
        reduced[node.id] = rows
        return Set{Int32}(first(r) for r in rows)
    end
    child_sets = [allocating_bu_pass(c, reduced) for c in node.children]
    rows = Vector{Tuple{Int32, Int32}}()
    loci = Set{Int32}()
    @inbounds for i in 1:tbl.active_len
        p = tbl.prop[i]
        ok = true
        for s in child_sets
            if !(p in s)
                ok = false
                break
            end
        end
        if ok
            l = tbl.locus[i]
            push!(rows, (l, p))
            push!(loci, l)
        end
    end
    reduced[node.id] = rows
    return loci
end

function allocating_td_pass!(node::JoinTreeNode, parent_props::Union{Nothing, Set{Int32}},
                             reduced::Dict{Int, Vector{Tuple{Int32, Int32}}},
                             out::Vector{Tuple{Int32, Int32, Int32}})
    rows = reduced[node.id]
    filtered = parent_props === nothing ? rows : [r for r in rows if r[1] in parent_props]
    for r in filtered
        push!(out, (r[1], r[2], Int32(node.id)))
    end
    if !isempty(node.children)
        p_set = Set{Int32}(r[2] for r in filtered)
        for c in node.children
            allocating_td_pass!(c, p_set, reduced, out)
        end
    end
end

function allocating_hash_join_baseline(root::JoinTreeNode)
    reduced = Dict{Int, Vector{Tuple{Int32, Int32}}}()
    allocating_bu_pass(root, reduced)
    out = Vector{Tuple{Int32, Int32, Int32}}()
    allocating_td_pass!(root, nothing, reduced, out)
    return out
end

rng = MersenneTwister(42)
tree_root = build_tree(3, 3, rng, Ref(1))
ws = AnswerWorkspace(MAX_ANSWERS)

test_tree = deepcopy(tree_root)
n_answers = yannakakis_two_pass_inplace!(test_tree, ws)
baseline_out = allocating_hash_join_baseline(tree_root)
selectivity_pct = 100.0 * count(tree_root.table.locus_mask) / MAX_DOMAIN
@assert n_answers > 0 "Expected non-empty witness materialization"
@assert n_answers == length(baseline_out) "Two-pass Yannakakis and baseline outputs must match"
@assert selectivity_pct <= 7.0 "Selectivity must be <= 7%"

b_yannakakis = @benchmark yannakakis_two_pass_inplace!(t, $ws) setup=(t = deepcopy($tree_root)) evals=1 samples=100 seconds=20
b_baseline   = @benchmark allocating_hash_join_baseline($tree_root) evals=1 samples=15 seconds=30

@assert b_yannakakis.allocs == 0 "Expected 0 heap allocations"
@assert b_yannakakis.memory == 0 "Expected 0 bytes allocated"

t_yk_us   = median(b_yannakakis).time / 1_000.0
t_base_us = median(b_baseline).time / 1_000.0

println("[+] Julia version / CPU:                   $(VERSION) / $(Sys.cpu_info()[1].model)")
println("[+] Domain selectivity (per table):        $(round(selectivity_pct, digits=2))% (<= 7%)")
println("[+] Two-pass Yannakakis runtime (CPU):     $(round(t_yk_us, digits=2)) us")
println("[+] Materialized witness records (root+ch): $n_answers")
println("[+] Hot-loop memory usage:                 $(b_yannakakis.memory) bytes ($(b_yannakakis.allocs) allocations)")
println("[+] Allocating Set-Join baseline (CPU):    $(round(t_base_us / 1_000.0, digits=2)) ms ($(b_baseline.memory) bytes)")
println("[+] Same-hardware CPU speedup:             x$(round(t_base_us / t_yk_us, digits=2))")
