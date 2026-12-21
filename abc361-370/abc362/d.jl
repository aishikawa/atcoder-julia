using DataStructures

function solve()
    N, M = parse.(Int, split(readline()))
    A = parse.(Int, split(readline()))
    graph = [Vector{Tuple{Int, Int}}() for _=1:N]
    for i=1:M
        U, V, B = parse.(Int, split(readline()))
        push!(graph[U], (V, B))
        push!(graph[V], (U, B))
    end

    pq = PriorityQueue{Int, Int}()
    for i=1:N
        pq[i] = typemax(Int)
    end
    pq[1] = A[1]

    ans = fill(typemax(Int), N)

    while !isempty(pq)
        u, d = dequeue_pair!(pq)
        ans[u] = d
        for (v, b) in graph[u]
            if v ∈ keys(pq) && d+b+A[v] < pq[v]
                pq[v] = d+b+A[v]
            end
        end
    end

    println(join(ans[2:end], " "))
end

solve()
