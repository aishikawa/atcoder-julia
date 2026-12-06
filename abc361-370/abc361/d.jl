function solve()
    N = parse(Int, readline())
    S = collect(readline())
    T = collect(readline())

    nodes = [(0, N+1, vcat(S, ['.', '.']))]
    searched = Set{Vector{Char}}()

    while !isempty(nodes)
        (d, k, v) = popfirst!(nodes)
        if v[1:N] == T
            return d
        end
        for i=1:N+1
            if i ∉ [k-1, k, k+1]
                w = copy(v)
                w[k] = v[i]
                w[k+1]  = v[i+1]
                w[i] = '.'
                w[i+1] = '.'
                if w ∉ searched
                    push!(nodes, (d+1, i, w))
                    push!(searched, w)
                end
            end
        end
    end
    -1
end

println(solve())
