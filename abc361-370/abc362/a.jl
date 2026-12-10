function solve()
    R, G, B = parse.(Int, split(readline()))
    C = readline()
    if C == "Red"
        min(G, B)
    elseif C == "Green"
        min(R, B)
    else
        min(R, G)
    end
end

println(solve())
