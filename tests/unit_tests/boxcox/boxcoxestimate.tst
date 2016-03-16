// Copyright (C) 2016 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

data = [
0.15	0.09	0.18	0.10	0.05	0.12	0.08
0.05	0.08	0.10	0.07	0.02	0.01	0.10
0.10	0.10	0.02	0.10	0.01	0.40	0.10
0.05	0.03	0.05	0.15	0.10	0.15	0.09
0.08	0.18	0.10	0.20	0.11	0.30	0.02
0.20	0.20	0.30	0.30	0.40	0.30	0.05
];
data=data(:);

// Special case
[lambdaopt,loglikeopt] = boxcoxestimate(data);
lambdaexact=0.275937278987;
assert_checkalmostequal(lambdaopt,lambdaexact);
loglikeexact=106.5192314649;
assert_checkalmostequal(loglikeopt,loglikeexact);
