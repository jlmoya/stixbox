// Copyright (C) 2013 - Michael Baudin
// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [ci,y]=ciboot(x,theta,method,C,b,p1,p2,p3,p4,p5,p6,p7,p8,p9)
    // Bootstrap confidence intervals
    //  
    // Calling Sequence
    // ci=ciboot(x,"T")
    // ci=ciboot(x,"T",method)
    // ci=ciboot(x,"T",method,c)
    // ci=ciboot(x,"T",method,c,b)
    // ci=ciboot(x,"T",method,c,b,arg1,....,argn)
    // [ci,y]=ciboot(...)
    //
    // Parameters
    // x : a matrix of doubles
    // "T" : a function
    // method : a 1-by-1 matrix of doubles, integer, the method to use. Available methods are 1,2,3,4,5,6 (default method=5). See below for details.
    // c : a 1-by-1 matrix of doubles, the confidence level (default c=0.9, which corresponds to a 90% confidence interval)
    // b : a 1-by-1 matrix of doubles, the number of bootstrap resamples (default b depends on the method)
    // arg1,...,argn : extra arguments of T
    // ci : a m-by-3 matrix of doubles, the confidence interval for the parameter estimate. ci(:,1) is the lower bound, ci(:,2) is the estimate, ci(:,3) is the upper bound. Each row in ci represents a component of the parameter estimate.
    // y : a m-by-b matrix of doubles, the parameter estimates of the resamples
    //
    // Description
    //  Compute a bootstrap confidence interval for T(x) with level
    //  c. 
    //
    // The function "T" must have the following header:
    // <screen>
    // p=T(x)
    // </screen>
    // where <literal>x</literal> is the sample or the resample 
    // and <literal>p</literal> is a m-by-1 matrix of doubles. 
    // In the case where the parameter estimate has a more general 
    // shape (e.g. 2-by-2), the shape of <literal>p</literal> is reshaped 
    // into a column vector with <literal>m</literal> components. 
    //
    // It may happen that the function "T" require extra-arguments. 
    // In this case, the calling sequence may be
    // <screen>
    // p=T(x,arg1,arg2,...)
    // </screen>
    // where arg1, arg2, etc... are automatically added at the end 
    // of the calling sequence of T.
    // 
    // The available values of <literal>method</literal> are the following. 
    // For each method, we indicate the default value of b.
    //
    // <itemizedlist>
    //   <listitem><para>
    //     method=1.  Normal approximation (std is bootstrap).
    //     Default b=500.
    //   </para></listitem>
    //   <listitem><para>
    //     method=2.  Simple bootstrap principle (bad, don't use). 
    //     Default b=500.
    //   </para></listitem>
    //   <listitem><para>
    //     method=3.  Studentized, std is computed via jackknife (If T is
    //      "mean" this done the fast way via the <literal>test1b</literal>).
    //     Default b=200.
    //   </para></listitem>
    //   <listitem><para>
    //     method=4.  Studentized, std is 30 samples' bootstrap.
    //     Default b=200.
    //   </para></listitem>
    //   <listitem><para>
    //     method=5.  Efron's percentile method (default).
    //     Default b=500.
    //   </para></listitem>
    //   <listitem><para>
    //     method=6.  Efron's percentile method with bias correction (BC).
    //     Default b=500.
    //   </para></listitem>
    // </itemizedlist>
    //
    //  Often T(x) is a single number (e.g. the mean) but it may also
    //  be a vector or a even a matrix (e.g. the covariance matrix). 
    //  Every row of the result ci is of the form
    //  <screen>
    //      [LeftLimit, PointEstimate, RightLimit]
    //  </screen>
    //  and the corresponding element of T(x) is found by noting
    //  that 
    //  <screen>
    //  t = T(x); 
    //  t = t(:); 
    //  </screen>
    //  is used in the routine. 
    //
    // Examples
    // // Estimate a 90% confidence interval for 
    // // the empirical standard deviation
    // n = 20;
    // x=distfun_chi2rnd(3,n,1);
    // s=stdev(x)
    // ci=ciboot(x,"stdev")
    // [ci,y] = ciboot(x,"stdev",[],0.9,1000);
    // size(y)
    //
    //  x = distfun_unifrnd(0,1,13,2)
    // // Estimate the covariance
    //  C = cov(x)
    // // Estimate a 90% confidence interval
    //  ci = ciboot(x,"cov")
    //
    // // Test all methods
    // n = 20;
    // x=distfun_chi2rnd(3,n,1);
    // ci=ciboot(x,"mean",1)
    // ci=ciboot(x,"mean",2)
    // ci=ciboot(x,"mean",3)
    // ci=ciboot(x,"mean",4)
    // ci=ciboot(x,"mean",5)
    // ci=ciboot(x,"mean",6)
    //
    // // With extra-arguments for T.
    // x=distfun_chi2rnd(3,20,5);
    // s=stdev(x,"r")
    // ci=ciboot(x,"stdev",[],[],[],"r")
    //
    // See also
    // stdboot
    // stdjack
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin
    // Copyright (C) 2010 - DIGITEO - Michael Baudin
    // Copyright (C) 1993 - 1995 - Anders Holtsberg

    ci=[];
    y=[];
    [nargout,nargin] = argn(0)
    //
    if nargin<5 then
        b = [];
    end
    if nargin<4 then
        C = [];
    end
    if nargin<3 then
        method = [];
    end
    arglist = [];
    for i = 6:nargin
        arglist = arglist+",p"+string(i-5);
    end
    if min(size(x))==1 then
        x = x(:);
    end
    if method==[] then
        method = 5;
    end
    if C==[] then
        C = 0.9;
    end
    alpha = (1-C)/2;
    [n,nx] = size(x);

    // === 1 ================================================

    if method==1 then
        if b==[] then
            b = 500;
        end
        s = evstr("stdboot(x,theta,b"+arglist+")");
        s = s(:);
        t0 = evstr(theta+"(x"+arglist+")");
        t0 = t0(:);
        z = distfun_norminv(1-(1-C)/2,0,1);
        ci = [t0-z*s,t0,t0+z*s];
        return

    end

    // === 2 5 6 ==============================================

    if method==2|method==5|method==6 then
        if b==[] then
            b = 500;
        end
        execstr("[s,y] = stdboot(x,theta,b"+arglist+")")
        t0 = evstr(theta+"(x"+arglist+")");
        t0 = t0(:);
        if method==2|method==5 then
            q = quantile(y',[alpha,1-alpha]',1);
            if method==2 then
                ci = [2*t0-q(2,:)',t0,2*t0-q(1,:)'];
            else
                ci = [q(1,:)',t0,q(2,:)'];
            end
        else
            J = (bool2s(y<t0)+bool2s(y<=t0))/2;
            z0 = distfun_norminv(mtlb_sum(J)/max(size(J)),0,1);
            z=distfun_norminv([alpha,1-alpha]',0,1)
            bet = distfun_normcdf(z+2*z0,0,1);
            q = quantile(y',bet,1);
            ci = [q(1,:)',t0,q(2,:)'];
        end
        return

    end

    // === 3 'mean' ===========================================

    if (method==3)&(theta=="mean") then
        if b==[] then
            b = 1000;
        end
        [dummy1,ci,dummy2,y] = test1b(x,C,b);
        return

    end

    // === 3 4 ================================================

    if method==3|method==4 then
        if b==[] then
            b = 200;
        end
        evalstring1 = theta+"(xb"+arglist+")";
        if method==3 then
            evalstring2 = "stdjack(xb,theta"+arglist+")";
        else
            evalstring2 = "stdboot(xb,theta,30"+arglist+")";
        end
        xb = x;
        t0 = evstr(evalstring1);
        s0 = evstr("stdboot(xb,theta,b"+arglist+")");
        t0 = t0(:);
        s0 = s0(:);
        y = zeros(mtlb_length(t0(:)),b);
        xb_all=rboot(x,b)
        ncols=size(x,"c")
        for i = 1:b
            xb = xb_all(:,(i-1)*ncols+1:i*ncols);
            tb = evstr(evalstring1);
            sb = evstr(evalstring2);
            tb = tb(:);
            sb = sb(:);
            y(:,i) = (tb-t0) ./ sb;
        end
        q = quantile(y',[alpha,1-alpha]',1);
        ci = [t0-s0 .* q(2,:)',t0,t0-s0 .* q(1,:)'];
        return

    end
endfunction
