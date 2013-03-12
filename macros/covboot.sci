// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [C,y]=covboot(x,theta,B,p1,p2,p3,p4,p5,p6,p7,p8,p9)
    // Bootstrap estimate of the variance of a parameter estimate.
    //  
    // Calling Sequence
    // C=covboot(X,"T")
    // C=covboot(X,"T",B)
    // C=covboot(X,"T",B,arg1,....,argn)
    // [C,y]=covboot(...)
    //
    // Parameters
    // X : a matrix of doubles
    // T : a function which computes the empirical estimate from X. 
    // B : a 1-by-1 matrix of doubles, the number of resamples (default B=200)
    // arg1,...,argn : extra arguments of T
    // C : a matrix of doubles, the variance-covariance matrix
    // y : a m-by-B matrix of doubles, the parameter estimates of the resamples, where m is the size of the parameter estimate.
    //
    // Description
    // Computes the T(X) many times using resampled data and
    // uses the result to compute an estimate of the variance
    // of T(X) assuming that X is a representative sample from
    // the underlying distribution of X. 
    // 
    // The function "T" must have the following header:
    // <screen>
    // p=T(X)
    // </screen>
    // where <literal>X</literal> is the sample or the resample 
    // and <literal>p</literal> is a m-by-1 matrix of doubles. 
    // In the case where the parameter estimate has a more general 
    // shape (e.g. 2-by-2), the shape of <literal>p</literal> is reshaped 
    // into a column vector with <literal>m</literal> components. 
    //
    // It may happen that the function "T" require extra-arguments. 
    // In this case, the calling sequence may be
    // <screen>
    // p=T(X,arg1,arg2,...)
    // </screen>
    // where arg1, arg2, etc... are automatically added at the end 
    // of the calling sequence of T.
    //
    // If T is multidimensional
    // then the covariance matrix is estimated. 
    // 
    // For some parameter estimate functions T, the 
    // <literal>covboot</literal> function performs the computations 
    // block-by-block, in order to improve the performance. 
    // The known functions are :
    // <itemizedlist>
    //   <listitem><para>
    //     "mean"
    //   </para></listitem>
    //   <listitem><para>
    //     "stdev"
    //   </para></listitem>
    //   <listitem><para>
    //     "median"
    //   </para></listitem>
    //   <listitem><para>
    //     "quantile"
    //   </para></listitem>
    // </itemizedlist>
    //
    // Examples
    // // Case where the parameter to estimate is univariate:
    // // estimate a mean
    // n = 20;
    // X=distfun_chi2rnd(3,n,1);
    // mean(X)
    // C=covboot(X,"mean")
    // C=covboot(X,"mean",50000)
    // [C,y]=covboot(X,"mean");
    // size(y)
    //
    // // Case where the parameter to estimate is multivariate:
    // // estimate a covariance
    // n = 20;
    // X1=distfun_chi2rnd(3,n,1);
    // X2=distfun_unifrnd(0,1,n,1);
    // X3=distfun_normrnd(0,1,n,1);
    // X = [X1,X2+X3];
    // cov(X)
    // C=covboot(X,"cov")
    // [C,y]=covboot(X,"cov");
    // size(y)
    //
    // // Test with a user-defined function.
    // function y=mymean(X)
    //     y=mean(X)
    // endfunction
    // n = 20;
    // X=distfun_chi2rnd(3,n,1);
    // C=covboot(X,"mymean")
    // 
    // // With extra-arguments for T.
    // X=distfun_chi2rnd(3,20,5);
    // mean(X,"r")
    // C=covboot(X,"mean",[],"r")
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin
    // Copyright (C) 2010 - DIGITEO - Michael Baudin
    // Copyright (C) 1993 - 1995 - Anders Holtsberg

    C=[];
    y=[];
    [nargout,nargin] = argn(0)

    arglist = [];
    for i = 4:nargin
        arglist = arglist+",p"+string(i-3);
    end
    if nargin<3 then 
        B=[]
    end
    if min(size(x))==1 then   
        x = x(:); 
    end
    if (B==[]) then
        B = 200; 
    end

    // Now, for functions that are known to produce columnwise
    // results it is faster to avoid the forloop! Note that
    // there are functions that cannot be included, i e "cov".

    colWiseFun = theta=="mean"|theta=="stdev"|theta=="median"|theta=="quantile";

    [n,nx] = size(x);
    evalstring = theta+"(xb"+arglist+")";
    xb = rboot(x);
    s = evstr(evalstring);
    y = [s(:),zeros(size(s,"*"),B-1)];
    if (nx==1)&colWiseFun then
        Bchunk = ceil(40000/n);
        i = 1;
        while i<B then
            Bnext = min(B-i,Bchunk);
            xb = rboot(x,Bnext);
            y(:,i+(1:Bnext)) = evstr(evalstring);
            i = i+Bnext;
        end
    else
        for i = 2:B
            xb = rboot(x);
            yy = evstr(evalstring);
            y(:,i) = yy(:);
        end
    end
    C = cov(y')*B/(B-1);
endfunction
