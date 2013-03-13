// Copyright (C) 2013 - Michael Baudin
// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [s,y]=stdboot(x,theta,p1,p2,p3,p4,p5,p6,p7,p8,p9,p10)
    // Bootstrap estimate of the parameter standard deviation.
    //  
    // Calling Sequence
    // s=stdboot(x,"T")
    // s=stdboot(x,"T",b)
    // s=stdboot(x,"T",b,arg1,....,argn)
    // [s,y]=stdboot(...)
    //
    // Parameters
    // x : a matrix of doubles
    // T : a function which computes the empirical estimate from x
    // b : a 1-by-1 matrix of doubles, the number of bootstrap resamples (default b=200)
    // arg1,...,argn : extra arguments of T
    // s : a 1-by-1 matrix of doubles, the estimate of the standard deviation
    // y : a 1-by-b matrix of doubles, the values of T of the resamples
    //
    // Description
    // Jackknife estimate of the standard deviation of the parameter 
    // estimate T(x).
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
    // The function is equal to 
    // <screen>
    // sqrt(diag(covboot(x,"T")))
    // </screen>
    //
    // Examples
    // // Estimate the standard deviation of the 
    // // empirical mean
    // n = 20;
    // x=distfun_chi2rnd(3,n,1);
    // s=stdboot(x,"mean")
    // // Get y
    // [s,y]=stdboot(x,"mean");
    // size(y)
    // // Set the number of resamples 
    // [s,y]=stdboot(x,"mean",1000);
    // size(y)
    //
    // // With extra-arguments for T.
    // x=distfun_chi2rnd(3,20,5);
    // mean(x,"r")
    // s=stdboot(x,"mean",[],"r")
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin
    // Copyright (C) 2010 - DIGITEO - Michael Baudin
    // Copyright (C) 1993 - 1995 - Anders Holtsberg

    s=[];
    [nargout,nargin] = argn(0)

    arglist = [];
    for i = 3:nargin
        arglist = arglist+",p"+string(i-2);
    end

    execstr("[c,y]=covboot(x,theta"+arglist+")")

    s = sqrt(diag(c));
endfunction
