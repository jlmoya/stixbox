// Copyright (C) 2013 - Michael Baudin
// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function pairs(X,plotsymbol,diagonal)
    // Pairwise scatter plot matrix.
    //  
    // Calling Sequence
    //   pairs(X)
    //   pairs(X,plotsymbol)
    //   pairs(X,plotsymbol,diagonal)
    //             
    // Parameters
    // X : a n-by-p matrix of doubles, the data
    // plotsymbol : a 1-by-1 matrix of strings, the plot symbol (default is "o" if n*p<100 and "." otherwise)
    // diagonal : a 1-by-1 matrix of doubles, integer value, available values are diagonal =0, 1, 2 (default=0)
    //
    // Description
    // The columns of X are plotted versus each other. An optional
    // second argument is plotting symbol and a third argument is
    // 1 (2) if only upper (lower) triangle should be plotted.
    //
    // Examples
    // 
    //
    // Authors
    // Copyright (C) 2013 - Michael Baudin
    // Copyright (C) 2010 - DIGITEO - Michael Baudin
    // Copyright (C) 1993 - 1995 - Anders Holtsberg
    //

    [nargout,nargin] = argn(0)

    [n,p] = size(X);
    X = X-ones(n,1)*min(X,"r");
    X = X ./ (ones(n,1)*max(X,"r"));
    if nargin<3 then
        diagonal = 0;
    end
    if nargin<2 then
        if n*p<100 then
            plotsymbol = 'o';
        else
            plotsymbol = '.';
        end
    end
    bf = 0.1
    ffs = 0.05/(p-1)
    ffl = (1-2*bf-0.05)/p
    fL = linspace(bf,1-bf+ffs,p+1)
    oneP=1.1000000000000001
    drawlater()
    for i = 1:p
        for j = 1:p
            k=(j-1)*p + i;
            subplot(p,p,k);
            if diagonal==0|(diagonal==1)&(j<=i)|(diagonal==2)&(j>=i) then
                //a=newaxes()
                //a.axes_bounds=[fL(i),1-fL(p+1-j),ffl,1-ffl]
                if i==j then
                    histo(X(:,i));
                    //a.data_bounds(:,1)=[-0.1;oneP];
                else
                    plot(X(:,i),X(:,j),plotsymbol);
                    //a.data_bounds=[-0.1,-0.1;oneP,oneP];
                end
                //T=a.x_ticks;
                //T.locations=0;
                //T.labels='';
                //a.x_ticks=T;
                //a.y_ticks=T;
                if i==1 then
                    xtitle(' ',' ',"");
                end
                if j==1 then
                    xtitle(string(i),' ',' ');
                end
                drawnow()
            end
        end
    end
endfunction
