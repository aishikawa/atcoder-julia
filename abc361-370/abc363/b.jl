function solve()
    N, T, P = parse.(Int, split(readline()))
    L = parse.(Int, split(readline()))

    sort!(L, rev=true)

    max(T - L[P], 0)
end

println(solve())
