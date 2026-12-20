function solve()
    N = parse(Int, readline())
    sumL = sumR = 0
    L = Vector{Int}(undef, N)
    R = Vector{Int}(undef, N)
    for i=1:N
        l, r = parse.(Int, split(readline()))
        L[i] = l
        sumL += l
        R[i] = r        
        sumR += r
    end

    if sumL > 0 || sumR < 0
        println("No")
    else
        println("Yes")
        ans = copy(L)
        rest = -sumL
        for i=1:N
            d = R[i] - L[i]
            x = min(rest, d)
            ans[i] += x
            rest -= x
        end
        println(join(ans, " "))
    end
end

solve()
