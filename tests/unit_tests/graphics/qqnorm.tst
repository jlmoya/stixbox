// Copyright (C) 2016 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt


n=50;
x=distfun_normrnd(12,3,n,1);
scf();
qqnorm(x);
// Change the symbol
clf();
qqnorm(x,"b.");
