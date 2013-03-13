// Copyright (C) 2013 - Michael Baudin
// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [pval,r]=test2r(x,y)
    //Test for equal location of two samples using rank test
    // 
    // [pval, ranksum] = test1r(x,y)
    //
    // This is the Wilcoxon-Mann-Whitney test. It is two sided.
    // If you want a one sided alternative then divide pval by 2.
    //
    // Authors
// Copyright (C) 2013 - Michael Baudin
// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg

    pval=[];
    r=[];


    x = x(:);
    x = x(find(x~=0)');
    y = y(:);
    y = y(find(y~=0)');
    n = mtlb_length(x);
    m = mtlb_length(y);
    mP = ceil((m*n+1)/2);
    P = zeros(mP,n+1);
    P(1,:) = P(1,:)+1;
    for i = 1:m
        for j = 1:n
            P(:,j+1) = (P(:,j+1)*i+[zeros(min(i,mP),1);P(1:mP-i,j)]*j)/(i+j);
        end
    end

    P = P(:,n+1);

    // --- count number of y's less than x's ---

    [z,I] = gsort([x;y])
    z = z($:-1:1)
    I = I($:-1:1)
    R = 1:m+n;
    r = sum(R(find(I<=n)'));
    ranksum = r;

    // --- and the propability under the null hypothesis of that
    //     outome or worse is ...

    r = r-n*(n+1)/2;
    r = min(r,m*n-r);
    pval = min(2*sum(P(1:r+1)),1);
endfunction
