classdef State
    enumeration
        Setup,
        NoState,
        End,
        Problem2a, Problem2b, Problem2c,
        Problem3a, Problem3b, Problem3c, Problem3d,
        Problem4a, Problem4b, Problem4c,
        Problem5a, Problem5b, Problem5c
    end

    methods(Static)
        function askToClearFigures
            answer = input("\n\n\nDo you wish to clear any existing figures? (y/n) ", "s");
            if answer == "y"
                close all
            end
        end

        function new_state = askForNewState
            fprintf("\nWhat program do you wish to run?\n")
            fprintf("The following options exists:\n" + ...
                "1: Problem 2a\n" + ...
                "2: Problem 2b\n" + ...
                "3: Problem 2c\n" + ...
                "4: Problem 3a\n" + ...
                "5: Problem 3b\n" + ...
                "6: Problem 3c\n" + ...
                "7: Problem 3d\n" + ...
                "8: Problem 4a\n" + ...
                "9: Problem 4b\n" + ...
                "10: Problem 4c\n" + ...
                "11: Problem 5a\n" + ...
                "12: Problem 5b\n" + ...
                "13: Problem 5c\n" + ...
                "q: Quit the program\n")
            user_input = input("Please enter the number of the corresponding problem: ", "s");
            fprintf("\n\n")
            if user_input == "1"
                new_state = State.Problem2a;
            elseif user_input == "2"
                new_state = State.Problem2b;
            elseif user_input == "3"
                new_state = State.Problem2c;
            elseif user_input == "4"
                new_state = State.Problem3a;
            elseif user_input == "5"
                new_state = State.Problem3b;
            elseif user_input == "6"
                new_state = State.Problem3c;
            elseif user_input == "7"
                new_state = State.Problem3d;
            elseif user_input == "8"
                new_state = State.Problem4a;
            elseif user_input == "9"
                new_state = State.Problem4b;
            elseif user_input == "10"
                new_state = State.Problem4c;
            elseif user_input == "11"
                new_state = State.Problem5a;
            elseif user_input == "12"
                new_state = State.Problem5b;
            elseif user_input == "13"
                new_state = State.Problem5c;
            elseif user_input == "q"
                new_state = State.End;
            else
                new_state = State.NoState;
            end

        end
    end
end