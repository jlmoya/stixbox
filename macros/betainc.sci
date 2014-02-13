//   Copyright (C) 2014 - Michael Baudin
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function y=betainc(varargin)
    // Incomplete Beta Function
    //
    // Calling Sequence
    //   I = betainc(x,z,w)
    //   I = betainc(x,z,w,lowertail)
    //
    // Parameters
    //   x : a matrix of doubles, the outcome. Should be in the [0,1] interval. If not, an error is generated.
    //   z : a matrix of doubles, the first shape parameter, z>)0.
    //   w : a matrix of doubles, the second shape parameter, w>=0.
    //   lowertail : a 1-by-1 matrix of booleans, the tail (default lowertail=%t). If lowertail is true (the default), then computes the integral from 0 to x otherwise from x to 1.
    //   p : a matrix of doubles, the probability.
    //
    // Description
    //   Computes the Incomplete Beta function.
    //
    // Let us denote by B the Beta function. 
    // The function definition is:
    //
    //<latex>
    //\begin{eqnarray}
    //I_x(z,w) = \frac{1}{B(z,w)} \int_0^x t^{z-1} (1-t)^{w-1} dt
    //\end{eqnarray}
    //</latex>
    //
    // if x is in [0,1] where the Beta function is defined by 
    //
    //<latex>
    //\begin{eqnarray}
    //B(z,w) = \int_0^1 t^{z-1} (1-t)^{w-1} dt = \frac{\Gamma(z)\Gamma(w)}{\Gamma(z+w)}
    //\end{eqnarray}
    //</latex>
    //
    // Examples
    // betainc(.5,(0:10)',3)
    //
    // // Plot the function
    // z = 1;
    // w = 2;
    // x=linspace(0,1,100);
    // y = betainc(x,z,w);
    // plot(x,y)
    // xtitle("Incomplete Beta Function, z=1, w=2","x","Ix(z,w)");
    //
    // Authors
    //   Copyright (C) 2014 - Michael Baudin
    [lhs,rhs]=argn()
    apifun_checkrhs ( "betainc" , rhs , 3:4 )
    apifun_checklhs ( "betainc" , lhs , 0:1 )
    //
    x = varargin(1)
    z = varargin(2)
    w = varargin(3)
    lowertail = apifun_argindefault ( varargin , 4 , %t )
    //
    y=distfun_betacdf(x,z,w,lowertail)
endfunction 
