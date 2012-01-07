// Copyright (C) 2012 - Michael Baudin
// Copyright (C) 2011 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
// Copyright (C) 2001-2002 - ENPC - Jean-Philippe Chancelier
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [k]=bincoef(n,N)
    k=[];
    //  Binomial coefficients
    //         k = bincoef(n,N)


    // 	Input	n,N 	scalar or matrix with common size, such that 0<=n<=N
    //
    //	Output	k	matrix of binomial coefficients
    //			Gamma(N+1)/(Gamma(n+1)Gamma(N-n+1))
	
  warnMessage = [
    msprintf(_("Feature %s is obsolete."),"bincoef")
    msprintf(_("Please use %s instead."),"specfun_nchoosek")
    msprintf(_("This feature will be permanently removed in Stixbox %s"),"1.7")
  ]
  warning(warnMessage)
	
    k = exp(gammaln(N+1)-gammaln(n+1)-gammaln(N-n+1));
    if and(round(n)==n) & and(round(N)==N) then
        k = round(k)
    end
endfunction
