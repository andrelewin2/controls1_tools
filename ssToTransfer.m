A = [1 2; -4 3]
B = [1; 2]
C = [1 1]
D = [0 0]
ssToTransf(A, B, C, D)

function [transf, stransit] = ssToTransf(A, B, C, D)
    syms s;
    transf = (((C * inv(s*eye(size(A)) - A))) * B) + D
    stransit = inv(s*eye(size(A)) - A)
end


