function p = Function_Lagrance_Interpolation(X, Y)
    n = length(X);
    p = zeros(1, n); 
    
    for i = 1:n
        Li = 1; 
        denom = 1;
        is_duplicate = false;
        
        for j = 1:n
            if i ~= j
                % Check if points are identical
                % effectively skipping the division if x_i == x_j
                diff = X(i) - X(j);
                
                if diff == 0
                    % flag as duplicate
                    is_duplicate = true; 
                    break; % Exit inner loop: we can't use this point
                end
                %(x-xj)
                Li = conv(Li, [1, -X(j)]);
                %
                denom = denom * diff;
            end
        end
        
        % If not a duplicate, accumulate. If it was a duplicate, 
        % we skip adding it to 'p' (effectively setting its influence to 0)
        if ~is_duplicate
            p = p + (Y(i)/denom) * Li;
        end
    end 
end