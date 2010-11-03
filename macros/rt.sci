// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [x]=rt(n,df)
x=[];
//RT       Random numbers from the student t distribution (inversion method)
//
//         X = rt(n,d)
//	Input	n	positive integer or a 2-vector [lig, col] of 
//			positive integers
//		d	positive integer (degree of freedom)
//		X	n-vector or a n-matrix of random numbers 
//			chosen from the student distribution with d 
//			degrees of freedom

//       Anders Holtsberg, 18-11-93
//       Copyright (c) Anders Holtsberg

//	Revision 01-10-98 Mathematique Universite de Paris-Sud

 
if or(mtlb_any(df<=0)) then
  error('Degrees Of Freedom is wrong');
end
 
if size(n)==1 then
  n = [n,1];
end
 
x = qt(mtlb_rand(n),df);
endfunction
