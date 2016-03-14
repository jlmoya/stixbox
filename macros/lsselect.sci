// Copyright (C) 2016 - Michael Baudin
// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [Q,I,B,BB,R2]=lsselect(y,x,crit,how,pmax,level)
    // Select a predictor subset for regression
    //
    // Calling Sequence
    // [Q, I, B, BB,R2] = lsselect(y,x,crit,how,pmax,level)
    //
    // Parameters
    // y : a m-by-1 matrix of doubles, dependent variate (column vector)
    // x : a m-by-n matrix of doubles, regressor variates
    // crit : selection criterion (string): 'HT' : Hypothesis Test (default level = 0.05), 'AIC' : Akaike's Information Criterion, 'BIC': Bayesian Information Criterion, 'CMV' : Cross Model Validation (inner criterion RSS) (default = 'CMV')
    // how : (string) choses between :'AS' : All Subsets, 'FI' : Forward Inclusion, 'BE' : Backward Elimination (default = 'FI')
    // pmax : (scalar) limits the number of included parameters (default pmax=n).
    // level : optional input argument, p-value reference used for inclusion or deletion.
    // Q : criterion as a function of the number of parameters; might be interpreted as an estimate of the prediction standard deviation. For the method 'HT', Q is instead the successive p-values for inclusion or elimination.
    // I : a 1-by-n matrix of doubles, index numbers of the included columns, i.e. the selected variables.
    // B : a n-by-1 matrix of doubles, vector of coefficients, ie the suggested model is Y = X*B.
    // BB : a n-by-pmax matrix of doubles, Column p of BB is the best B of parameter size p.
    // R2 : a double, the R-squared statistics
    //
    // Description
    //   Selects a good subset of regressors in a multiple linear
    //   regression model. 
    //   The criterion is one of the following
    //   ones, determined by the third argument, crit.
    // 
    //   The fifth argument, pmax, limits the number of included
    //   parameters. The returned Q is the criterion as a function of
    //   the number of parameters; it might be interpreted as an
    //   estimate of the prediction standard deviation. For the method
    //   'HT' the reported Q is instead the successive p-values for
    //   inclusion or elimination.
    // 
    //   The last column of the prediction matrix x must be an intercept
    //   column, ie all elements are ones. This column is never excluded
    //   in the search for a good model. If it is not present it is added.
    //   The output I contains the index numbers of the included columns.
    //   For the method 'HT' the optional input argument level is the
    //   p-value reference used for inclusion or deletion. Output B is
    //   the vector of coefficients, ie the suggested model is
    //   Y = X*B. Column p of BB is the best B of parameter size p.
    // 
    //   This function is not highly optimized for speed but rather for
    //   flexibility. It would be faster if 'all subsets' were in a
    //   separate routine and 'forward' and 'backward' were in another
    //   routine, especially for CMV.
    //
    // Examples
    // // Longley.dat contains 1 Response Variable y, 
    // // 6 Predictor Variables x and 16 Observations.
    // // Source : [4]
    // X = [
    // 83.0 234289 2356 1590 107608 1947
    // 88.5 259426 2325 1456 108632 1948
    // 88.2 258054 3682 1616 109773 1949
    // 89.5 284599 3351 1650 110929 1950
    // 96.2 328975 2099 3099 112075 1951
    // 98.1 346999 1932 3594 113270 1952
    // 99.0 365385 1870 3547 115094 1953
    // 100.0 363112 3578 3350 116219 1954
    // 101.2 397469 2904 3048 117388 1955
    // 104.6 419180 2822 2857 118734 1956
    // 108.4 442769 2936 2798 120445 1957
    // 110.8 444546 4681 2637 121950 1958
    // 112.6 482704 3813 2552 123366 1959
    // 114.2 502601 3931 2514 125368 1960
    // 115.7 518173 4806 2572 127852 1961
    // 116.9 554894 4007 2827 130081 1962
    // ];
    // Y = [
    // 60323
    // 61122
    // 60171
    // 61187
    // 63221
    // 63639
    // 64989
    // 63761
    // 66019
    // 67857
    // 68169
    // 66513
    // 68655
    // 69564
    // 69331
    // 70551
    // ];
    // // Add a column of 1s at then end
    // nobs=size(X,"r");
    // X = [X,ones(nobs,1)];
    // [Q,I,B,BB,R2]=lsselect(Y,X);
    // // Draw parity plot
    // scf();
    // title(msprintf("Regression with selection - R2=%.2f%%",R2*100))
    // plot(Y,X*B,"bo")
    // plot(Y,Y,"r-")
    // xlabel("Observations")
    // ylabel("Predictions")
    //
    // See also 
    // lsfit
    // linreg
    //
    // Authors
    // Copyright (C) 2016 - Michael Baudin
    // Copyright (C) 2010 - DIGITEO - Michael Baudin
    // Copyright (C) 1993 - 1995 - Anders Holtsberg

    Q=[];I=[];B=[];BB=[];
    [nargout,nargin] = argn(0)

    n = length(y);
    nc = size(x,2);

    if nargin<5 then
        pmax = nc;
    elseif pmax==[] then
        pmax = nc;
    end
    if nargin<4 then
        how = 'FI';
    end
    if nargin<3 then
        crit = 'CMV';
    end
    if how=='BE' then
        pmax = nc;
    end
    if (nargin<6)&(crit=='HT') then
        level = 0.05;
    end

    if or(x(:,nc)~=1) then
        x = [x,ones(n,1)];
        nc = nc+1;
        pmax = pmax+1;
    end
    if nc<2 then
        disp('only one model');
        return
    end

    if ~(crit=='HT'|crit=='AIC'|crit=='BIC'|crit=='CMV') then
        error('Third argument error');
    end
    if ~(how=='BE'|how=='FI'|how=='AS') then
        error('Forth argument error');
    end

    Qsml = %nan*ones(pmax,1);

    XX = x'*x;
    XY = x'*y;
    YY = y'*y;

    // === If all subsets then set up an all-subsets-indicator-matrix ====

    if how=='AS' then
        C = [];
        for i = 1:nc-1
            d = max(1,size(C,1));
            C = [zeros(d,1),C;ones(d,1),C];
            H = C*ones(size(C,2),1);
            J = find(H<pmax)';
            C = C(J,:);
        end
        H = H(J);
        [S,I] = gsort(H)
        S = S($:-1:1)
        I = I($:-1:1)
        C = C(I,:);
        C = [C,ones(size(C,1),1)];
        AllSubsets = C;
        AllSubsetsH = sum(C',"r")';
    end
    // === This is for CMV 

    if crit=='CMV' then
        dataloopend = n+1;
        Qcmv = zeros(pmax,1);
        XXs = XX;
        XYs = XY;
        YYs = YY;
    else
        dataloopend = 1;
    end

    // Otherwise, Warning : matrix is close to singular
    // This is because "backslash" should not be used in the 
    // algorithm below.
    modewarning = warning("query")
    //warning("off")

    for idata = 1:dataloopend

        if crit=='CMV' then
            if idata==dataloopend then
                XX = XXs;
                XY = XYs;
                YY = YYs;
            else
                xi = x(idata,:);
                yi = y(idata);
                XX = XXs-xi'*xi;
                XY = XYs-xi'*yi;
                YY = YYs-(yi^2);
            end
        end

        // === Now we begin to loop over model sizes 
        if how=='BE' then
            p = nc;
            loopto = 1;
            C = ones(1,nc);
        else
            p = 1;
            loopto = pmax;
            C = [zeros(1,nc-1),1];
        end
        BB = zeros(nc,pmax);
        while 1 then
            // === The whole loop over the models of size p 
            qmin = 1.000000000000E+99;
            for k = 1:size(C,1)
                Jk = find(C(k,:));
                q = YY - XY(Jk)'*(XX(Jk,Jk)\XY(Jk));
                if q<qmin then
                    qmin = q;
                    Cbest = C(k,:);
                end
            end
            Qsml(p) = qmin;
            I = find(Cbest);
            BB(I,p) = XX(I,I)\XY(I);
            // === And a piece for CMV only 

            if (crit=='CMV')&(idata<(n+1)) then
                Jk = find(Cbest);
                q = yi-xi(Jk)*(XX(Jk,Jk)\XY(Jk));
                Qcmv(p) = Qcmv(p)+q^2;
            end
            // === Next parameter size 
            if p==loopto then
                break
            end
            if how=='FI' then
                p = p+1;
                C = [];
                for i = 1:nc-1
                    if Cbest(i)==0 then
                        Cnew = Cbest;
                        Cnew(i) = 1;
                        C = [C;Cnew];
                    end
                end
            elseif how=='BE' then
                p = p-1;
                C = [];
                for i = 1:nc-1
                    if Cbest(i)==1 then
                        Cnew = Cbest;
                        Cnew(i) = 0;
                        C = [C;Cnew];
                    end
                end
            elseif how=='AS' then
                p = p+1;
                C = AllSubsets(find(AllSubsetsH==p)',:);
            end
        end
    end
    // Restore previous warning mode
    warning(modewarning)

    // === Finished at last 

    if crit=='CMV' then
        Q = sqrt(Qcmv/n);
    end
    if crit=='AIC' then
        Q = sqrt(Qsml/n) .* exp(((1:pmax)')/n);
    end
    if crit=='BIC' then
        Q = sqrt(Qsml/n) .* exp(((1:pmax)')/n*log(n)/2);
    end

    if crit=='HT' then
        Qsml = sqrt(Qsml/n);
        Fvals = (Qsml(1:pmax-1).^2-Qsml(2:pmax).^2) ./ (Qsml(2:pmax).^2 ./ ((n-(2:pmax))'));
        Fvals=max(Fvals,0)
        Q = 1-distfun_fcdf(Fvals,1,(n-(2:pmax))');
        i = find(Q>level)';
        if how=='BE' then
            i = [1;Q<level];
            i = find(i)';
            i = i(max(size(i)));
        else
            i = [Q>level;1];
            i = find(i)';
            i = i(1);
        end
    else
        [S,i] = gsort(Q)
        S = S($:-1:1)
        i = i($:-1:1)
        i = i(1);
    end

    B = BB(:,i);
    I = find(B);
    // Compute R2
    r = y-X*B
    ResidualSS = sum(r.^2)
    Ymean = mean(y)
    SYY = sum((y-Ymean).^2)
    if (SYY==0.) then
        R2 = 0.
    else
        R2 = 1-ResidualSS/SYY
    end
endfunction
