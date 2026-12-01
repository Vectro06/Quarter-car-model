function uppgift_5b(starting_guesses, tol, max_iterations, tau_k, tau_s)
%Verkar konvergera mot andra värden, men ger negativt k2, vilket är
%orealistiskt
    for row_index = 1:size(starting_guesses, 1)
        starting_guess = starting_guesses(row_index, :);
        [k1_optimized, k2_optimized] = newton_func(starting_guess, tol, max_iterations, tau_k, tau_s);
        fprintf("För startgissningen %s blir de nya k-värdena k1 = %g och k2 = %g \n", sprintf("%g ", starting_guess), k1_optimized, k2_optimized)
    end
end