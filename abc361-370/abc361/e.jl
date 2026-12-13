function farthest(s::Int, graph::Vector{Vector{Tuple{Int, Int}}})::Tuple{Int, Int}
    maxdistance = 0
    maxpoint = s
    searched = Set{Int}()
    f = [(s, 0)]
    while !isempty(f)
        u, d = pop!(f)
        push!(searched, u)
        if d > maxdistance
            maxdistance = d
            maxpoint = u
        end
        for (w, c) in graph[u]
            if w ∉ searched
                push!(f, (w, d+c))
            end
        end
    end
    maxpoint, maxdistance
end

function solve()
    N = parse(Int, readline())
    graph = [Vector{Tuple{Int, Int}}() for _=1:N]
    sumC = 0
    for _=1:N-1
        A, B, C = parse.(Int, split(readline()))
        push!(graph[A], (B, C))
        push!(graph[B], (A, C))
        sumC += C
    end

    x, _ = farthest(1, graph)
    _, d = farthest(x, graph)

    2sumC - d
end

println(solve())
