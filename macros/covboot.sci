// Copyright (c) 2013 - Michael Baudin
// Copyright (c) 2010 - DIGITEO - Michael Baudin
// Copyright (c) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [c,y]=covboot(x,theta,b,p1,p2,p3,p4,p5,p6,p7,p8,p9)
    // Bootstrap estimate of the variance of a parameter estimate.
    //  
    // Calling Sequence
    // c=covboot(x,"T")
    // c=covboot(x,"T",b)
    // c=covboot(x,"T",b,arg1,....,argn)
    // [c,y]=covboot(...)
    //
    // Parameters
    // x : a matrix of doubles
    // T : a function which computes the empirical estimate from x. 
    // b : a 1-by-1 matrix of doubles, the number of resamples (default b=200)
    // arg1,...,argn : extra arguments of T
    // c : a matrix of doubles, the variance-covariance matrix
    // y : a m-by-b matrix of doubles, the parameter estimates of the resamples, where m is the size of the parameter estimate.
    //
    // Description
    // Computes the T(x) many times using resampled data and
    // uses the result to compute an estimate of the variance
    // of T(x) assuming that x is a representative sample from
    // the underlying distribution of x. 
    // 
    // The function "T" must have the following header:
    // <screen>
    // p=T(x)
    // </screen>
    // where <literal>x</literal> is the sample or the resample 
    // and <literal>p</literal> is a m-by-1 matrix of doubles. 
    // In the case where the parameter estimate has a more general 
    // shape (e.g. 2-by-2), the shape of <literal>p</literal> is reshaped 
    // into a column vector with <literal>m</literal> components. 
    //
    // It may happen that the function "T" require extra-arguments. 
    // In this case, the calling sequence may be
    // <screen>
    // p=T(x,arg1,arg2,...)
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
    // x=distfun_chi2rnd(3,n,1);
    // mean(x)
    // c=covboot(x,"mean")
    // c=covboot(x,"mean",50000)
    // [c,y]=covboot(x,"mean");
    // size(y)
    //
    // // Case where the parameter to estimate is multivariate:
    // // estimate a covariance
    // n = 20;
    // X1=distfun_chi2rnd(3,n,1);
    // X2=distfun_unifrnd(0,1,n,1);
    // X3=distfun_normrnd(0,1,n,1);
    // x = [X1,X2+X3];
    // cov(x)
    // c=covboot(x,"cov")
    // [c,y]=covboot(x,"cov");
    // size(y)
    //
    // // Test with a user-defined function.
    // function y=mymean(x)
    //     y=mean(x)
    // endfunction
    // n = 20;
    // x=distfun_chi2rnd(3,n,1);
    // c=covboot(x,"mymean")
    // 
    // // With extra-arguments for T.
    // x=distfun_chi2rnd(3,20,5);
    // mean(x,"r")
    // c=covboot(x,"mean",[],"r")
    //
    // // With extra-arguments for T, and 
    // // multivariante case
    // x=distfun_chi2rnd(3,20,5);
    // c=covboot(x,"mean",[],"r")
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin
    // Copyright (C) 2010 - DIGITEO - Michael Baudin
    // Copyright (C) 1993 - 1995 - Anders Holtsberg

    c=[];
    y=[];
    [nargout,nargin] = argn(0)

    arglist = [];
    for i = 4:nargin
        arglist = arglist+",p"+string(i-3);
    end
    if nargin<3 then 
        b=[]
    end
    if min(size(x))==1 then   
        x = x(:); 
    end
    if (b==[]) then
        b = 200; 
    end

    // Now, for functions that are known to produce columnwise
    // results it is faster to avoid the forloop! Note that
    // there are functions that cannot be included, i e "cov".

    colWiseFun = theta=="quantile";

    [n,nx] = size(x);
    evalstring = theta+"(xb"+arglist+")";
    xb = rboot(x);
    s = evstr(evalstring);
    y = [s(:),zeros(size(s,"*"),b-1)];
    // The number of blocks is a parameter which depends on 
    // Scilab's memory.
    // Larger is faster, but may require to increase the 
    // stacksize.
    nbblocks = 4000000
    if (nx==1)&colWiseFun then
        Bchunk = ceil(nbblocks/n);
        i = 1;
        while i<b then
            Bnext = min(b-i,Bchunk);
            xb = rboot(x,Bnext);
            y(:,i+(1:Bnext)) = evstr(evalstring);
            i = i+Bnext;
        end
    else
        xb_all = rboot(x,b-1);
        for i = 2:b
            xb = xb_all(:,(i-2)*nx+1:(i-1)*nx);
            yy = evstr(evalstring);
            y(:,i) = yy(:);
        end
    end
    c = cov(y')*b/(b-1);
endfunction
