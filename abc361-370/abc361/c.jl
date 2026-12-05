function solve()
    N, K = parse.(Int, split(readline()))
    A = parse.(Int, split(readline()))
    sort!(A)
    ans = A[end] - A[1]
    for i=1:K+1
        ans = min(ans, A[end-K+i-1] - A[i])
    end
    ans
end

println(solve())
