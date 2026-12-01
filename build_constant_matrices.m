function [output_constants] = build_constant_matrices(constants)
%BUILD_CONSTANT_MATRICES Summary of this function goes here
%   Detailed explanation goes here
    output_constants = constants;
    output_constants.M = [constants.m_1 0;
        0  constants.m_2];
    output_constants.C = [constants.c_1 -constants.c_1;
        -constants.c_1 (constants.c_1 + constants.c_2)];
    output_constants.K = [constants.k_1 -constants.k_1;
        -constants.k_1 (constants.k_1 + constants.k_2)];
    output_constants.A = [zeros(2), eye(2);
        -output_constants.M\output_constants.K, -output_constants.M\output_constants.C];
end