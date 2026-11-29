function is_intersect(a, b, c, d)
    if a < c
        b > c
    elseif a == c
        true
    else # c > a
        d > a
    end
end

function solve()
    a = parse.(Int, split(readline()))
    b = parse.(Int, split(readline()))

    t = is_intersect(a[1], a[4], b[1], b[4])
    t = t && is_intersect(a[2], a[5], b[2], b[5])
    t = t && is_intersect(a[3], a[6], b[3], b[6])
    
    t ? "Yes" : "No"
end

println(solve())
