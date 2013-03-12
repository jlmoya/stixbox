// Copyright (C) 2013 - Michael Baudin
// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [s,y]=stdjack(x,theta,p1,p2,p3,p4,p5,p6,p7,p8,p9)
    // Jackknife estimate of the standard deviation of a parameter estimate.
    //  
    // Calling Sequence
    // s=stdjack(X,"T")
    // s=stdjack(X,"T",arg1,....,argn)
    // [s,y]=stdjack(...)
    //
    // Parameters
    // X : a matrix of doubles
    // T : a function which computes the empirical estimate from X
    // arg1,...,argn : extra arguments of T
    // s : a 1-by-1 matrix of doubles, the estimate of the standard deviation
    // y : a 1-by-n matrix of doubles, the values of T of the resamples, where n is the size of the parameter estimate
    //
    // Description
    // Jackknife estimate of the standard deviation of the parameter 
    // estimate T(X).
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
    // The function is equal to 
    // <screen>
    // sqrt(diag(covjack(X,"T")))
    // </screen>
    //
    // Examples
    // n = 20;
    // X=distfun_chi2rnd(3,n,1);
    // s=stdjack(X,"mean")
    // // Get y
    // [s,y]=stdjack(X,"mean");
    // size(y)
    //
    // // With extra arguments
    // X=distfun_chi2rnd(3,50,5);
    // mean(X,"r")
    // [s,y]=stdjack(X,"mean","r");
    // size(y)
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin
    // Copyright (C) 2010 - DIGITEO - Michael Baudin
    // Copyright (C) 1993 - 1995 - Anders Holtsberg

    s=[];
    [nargout,nargin] = argn(0)
    //
    arglist = [];
    for i = 3:nargin
        arglist = arglist+",p"+string(i-2);
    end

    execstr("[C,y]=covjack(x,theta"+arglist+")")
    s = sqrt(diag(C));
endfunction
