// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [X]=rhypg(num,n,K,N)
X=[];
//RHYPGEO  Random numbers from the hypergeometric distribution
// 
//        X = rhypg(num,n,K,N)
 
       

 
if mtlb_length(num)==1 then
  num = [num,1];
end
X = qhypg(grand(num(1),num(2),"def"),n,K,N);
 
 
endfunction
