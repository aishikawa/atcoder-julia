function solve()
    R = parse(Int, readline())
    if R < 100
        100 - R
    elseif R < 200
        200 - R
    elseif R < 300
        300 - R
    end
end

println(solve())
