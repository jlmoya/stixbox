// Copyright (C) 2016 - Michael Baudin
// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function qqnorm(varargin)
    // Normal probability plot
    //
    // Calling Sequence
    // qqnorm(x)
    // qqnorm(x, symbol)
    //
    // Parameters
    // x : a n-by-1 matrix of doubles, the data
    // symbol : a string, the symbol to plot (default="+")
    // 
    // Description
    // In this graphics, the data is plotted on x-axis and 
    // quantiles of the normal distribution are plotted on y-axis.
    // A straight red line is plotted based on the first and third 
    // quantiles of the data. 
    //
    // Interpretation
    // 
    // If the data is close to the normal distribution, 
    // then the points are close to a straight line. 
    // If the points are far away from the straight line, 
    // then the data is likely have a non-normal distribution. 
    //
    // Examples
    // n=50;
    // x=distfun_normrnd(0,1,n,1);
    // scf();
    // qqnorm(x)
    // // Change the symbol
    // clf();
    // qqnorm(x,"b.")
    //
    // See Also
    // qqplot
    //
    // Authors
    // Copyright (C) 2016 - Michael Baudin
    // Copyright (C) 2010 - DIGITEO - Michael Baudin
    // Copyright (C) 1993 - 1995 - Anders Holtsberg
    //
    // Bibliography
    // https://en.wikipedia.org/wiki/Normal_probability_plot

    // Check number of input arguments
    [lhs,rhs] = argn();
    apifun_checkrhs("qqnorm",rhs,1:2);
    apifun_checklhs("qqnorm",lhs,0:1);
    //
    x = varargin(1)
    symbol = apifun_argindefault ( varargin , 2 , "+" )
    //
    // Check type
    apifun_checktype("qqnorm",x,"x",1,"constant");
    apifun_checktype("qqnorm",symbol,"symbol",2,"string");
    //
    // Check size
    apifun_checkvector("qqnorm",x,"x",1);
    apifun_checkscalar("qqnorm",symbol,"symbol",2);
    //
    x=x(:)
    // Sort the data in increasing order
    x = gsort(x,"g","i")
    n = size(x,"r");
    p = ((1:n)-1/2)/n;
    y = distfun_norminv(p,0,1)
    //
    plot(x',y,symbol);
    //
    i1=ceil(0.25*n);
    i3=ceil(0.75*n);
    x1=x(i1)
    x3=x(i3)
    y1=y(i1)
    y3=y(i3)
    t=linspace(x(1),x($),100)
    straightline=(t-x1)*y3/(x3-x1) + (t-x3)*y1/(x1-x3)
    plot(t,straightline,"r-")
    //
    xlabel("Data");
    ylabel("Theorical Quantiles");
endfunction
