// Copyright (c) 2013 - Michael Baudin
// Copyright (c) 2010 - DIGITEO - Michael Baudin
// Copyright (c) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [c,y]=covjack(x,theta,p1,p2,p3,p4,p5,p6,p7,p8,p9)
    // Jackknife estimate of the variance of a parameter estimate.
    //  
    // Calling Sequence
    // c=covjack(x,"T")
    // c=covjack(x,"T",arg1,....,argn)
    // [c,y]=covjack(...)
    //
    // Parameters
    // x : a matrix of doubles
    // T : a function which computes the empirical estimate from x
    // arg1,...,argn : extra arguments of T
    // c : a 1-by-1 matrix of doubles, the estimate of the covariance matrix
    // y : a m-by-n matrix of doubles, the parameter estimates of the resamples, where m is the size of the parameter estimate and n is the length of x.
    //
    // Description
    // The function computes T(x) with one observation removed at a
    // time and uses the result to compute an estimate of the variance 
    // of T(x) assuming that x is a representative sample from
    // the underlying distribution of x. 
    //
    // If T is multidimensional then the covariance matrix is estimated.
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
    // Note that the jackknife
    // method does not work for some functions T that are not smooth
    // enough, the median being one example.
    //
    // Examples
    // x=distfun_unifrnd(0,1,100,1);
    // c=covjack(x,"mean")
    // // Get y
    // [c,y]=covjack(x,"mean");
    // size(y)
    // 
    // // With extra-arguments for T.
    // x=distfun_chi2rnd(3,20,5);
    // mean(x,"r")
    // c=covjack(x,"mean","r")
    //
    // Authors
    // Copyright (c) 2013 - Michael Baudin
    // Copyright (c) 2010 - DIGITEO - Michael Baudin
    // Copyright (c) 1993 - 1995 - Anders Holtsberg

    c=[];
    y=[];
    [nargout,nargin] = argn(0)
    //
    arglist = [];
    for i = 3:nargin
        arglist = arglist+",p"+string(i-2);
    end

    if min(size(x))==1 then
        x = x(:);
    end

    n = size(x,1);

    evalstring = theta+"(xmi"+arglist+")";
    xmi = x(2:n,:);
    s = evstr(evalstring);
    y = [s(:),zeros(size(s,"*"),n-1)];
    for i = 2:n
        xmi = x([1:i-1,i+1:n],:);
        yy = evstr(evalstring);
        y(:,i) = yy(:);
    end

    c = cov(y')*((n-1)^2)/n;
endfunction
