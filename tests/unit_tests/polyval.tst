// Copyright (C) 2013 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

p=[
    2.111148559743582870D-17  
  - 4.038880514217270679D-01  
    1.268851735219194143D+00  
  - 2.342223135071501081D-02  
]';
x = linspace(0,%pi,10)';
yexact = sin(x);
y = polyval(p,x);
assert_checkalmostequal(y,yexact,[],1.e-1);

// Evaluate at x matrix
p=[
    2.111148559743582870D-17  
  - 4.038880514217270679D-01  
    1.268851735219194143D+00  
  - 2.342223135071501081D-02  
]';
x = linspace(0,%pi,12);
x=matrix(x,3,4);
f=polyval(p,x);
y=sin(x);
assert_checkalmostequal(y,f,[],1.e-1);
// Evaluate at given integers
p=[3 2 1];
x=[5 7 9]
y=polyval(p,x);
expected=[86   162   262]
assert_checkequal(y,expected);
