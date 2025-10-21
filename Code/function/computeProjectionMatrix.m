function P = computeProjectionMatrix(A)
    [~, ~, V] = my_svd(A);
    P = reshape(V(:,12), 4, 3)';
    P = P / P(3,4);
end
