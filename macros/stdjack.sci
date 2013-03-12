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
    // s = stdjack(X,"T")
    // [s,y] = stdjack(...)
    //
    // Parameters
    // X : a matrix of doubles
    // T : a function which computes the empirical estimate from X
    // s : a 1-by-1 matrix of doubles, the estimate of the standard deviation
    // y : a 1-by-B matrix of doubles, the values of T of the resamples
    //
    // Description
    // Jackknife estimate of the standard deviation of a parameter estimate.
    //
    // The function is equal to 
    // <screen>
    // sqrt(diag(covjack(X,"T")))
    // </screen>
    //
    // Examples
    // n = 20;
    // Y=distfun_chi2rnd(3,n,1);
    // U=distfun_unifrnd(0,1,n,1);
    // X = Y+3*U;
    // s=stdjack(X,"mean")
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
