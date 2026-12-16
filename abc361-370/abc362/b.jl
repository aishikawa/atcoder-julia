using LinearAlgebra

function solve()
    A = parse.(Int, split(readline()))
    B = parse.(Int, split(readline()))
    C = parse.(Int, split(readline()))

    if dot(A-C, B-C) == 0 || dot(B-A, C-A) == 0 || dot(C-B, A-B) == 0
        "Yes"
    else
        "No"
    end
end

println(solve())
