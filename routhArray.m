clc;
clear;
format rational










%DONT TOUCH ANYTHING BUT THIS ARRAY AND SYMS VARIABLES
%if there's any variables you'd like to use, add them here 
syms kp ki

%put the coefficients in the matrix like
%if H(s) = s^4 + 3*s^3 + (Ki+Kf)*s^2 1
%then [1 3 Ki+Kf 0 1]
    %the 0 is because the absent s in H(s) refers to 0*s
%there is no limit to how long the transfer function can be
    %just put everything in the right order
transfer = [1 7 10 kp ki];












RouthArray = allTogether(startRouth(transfer), transfer)

format short

function out = startRouth(A)
    syms s;
    %input a vector of the coefficients
        %put the first on top, second on bottom, third on top
            %for loop for each coeffient 
                %remainder count by 2 and for the odd-top, even-bottom
    %output the start of the routh matrix
    out = [s];
    
    for j = 1:round(length(A)/2)-1
        out = [out s];
    end
    out = [out;out];
     
    out(end,end) = 0;
    
    for i = 1:length(A)
        if rem(i,2)
            out(1,round(i/2)) = A(i);
        else 
            out(2,round(i/2)) = A(i);
        end
    end
end

function out = allTogether(routh, trans)
    syms s;
    
    equation = printTrans(trans)
    
    syms e;
    %add consecutive rows to the bottom
        %do the calculation from left to right
    widRouth = length(routh);
    heiRouth = length(trans);
    out = [routh; zeros(heiRouth-2,widRouth)];
    
    
    for i = 3:heiRouth
        zCount = 0;
        for j = 1:widRouth-1
            A = [out(i-2,1) out(i-2,j+1) out(i-1,1) out(i-1,j+1)];
            hold = eval(A(1),A(2),A(3),A(4));
            if hold==0
                zCount = zCount + 1;
                if j==1
                    out(i,j) = e;
                end
            else
                out(i,j) = simplify(hold);
            end
        end
        
        out = simplify(out);
        
        %if the entire row is zeros 
            %check for zeroes 
                %there's a count and if the count equals the columns 
            %when its triggered
                %it subtracts the height by the i to get n
                    %if i = 4 and n = 4 then deriv = 1
        if zCount == widRouth-1
            deriv = heiRouth-i+1;
            for j = 1:widRouth
                out(i,j) = deriv*out(i-1,j);
                deriv = posi(deriv-2);
            end
        end
    end
end

function out = eval(a,b,c,d)
     try
         out = simplify(-det([a b; c d])/c);
     catch
         out = -det([a b; c d])/c;
     end
end

function out = posi(in)
    if in>=0
        out = in;
    else
        out = 0;
    end
end

function out = printTrans(trans)
    syms s
    
     equation = 0*s;
    
    for i = 1:length(trans)
        equation = equation + trans(1,i)*s^(length(trans)-i);
    end
    
    out = equation;
    
end