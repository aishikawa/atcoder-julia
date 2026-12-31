using Combinatorics

function ispalindrome(s, l, r)
    while l < r
        if s[l] != s[r]
            return false
        end
        l += 1
        r -= 1
    end
    return true
end

function solve()
    N, K = parse.(Int, split(readline()))
    S = collect(readline())

    ans = 0
    for p in multiset_permutations(S, N)
        t = false
        for i in 1:N-K+1
            if ispalindrome(p, i, i + K - 1)
                t = true
                break
            end
        end
        if !t
            ans += 1
        end
    end
    ans
end

println(solve())
