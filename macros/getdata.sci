// Copyright (C) 2016 - Michael Baudin
// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function [x,txt]=getdata(varargin)
    // Returns a dataset.
    //
    // Calling Sequence
    //   x = getdata()
    //   [x,txt] = getdata()
    //   x = getdata(i)
    //   [x,txt] = getdata(i)
    //
    // Parameters
    //   i : a 1-by-1 matrix of floating point integer, the dataset index, in the range 1,2,...,imax, where imax is the number of available datasets
    //   x : a m-by-n matrix of doubles, the data
    //   txt : a m-by-1 matrix of strings, the header of the dataset.
    //
    // Description
    // Returns famous datasets.
    // Each dataset is made of a header presenting the content of the dataset 
    // (to be stored into txt) and the data (to be stored into x).
    //
    // Without input argument, opens an interactive dialog asking the user
    // to choose one dataset.
    // If the user cancels, returns the empty matrix into x and and empty string into txt.
    //
    // With one input argument i, returns the dataset #i.
    //
    // With one output argument x, returns the data into x and opens an interactive 
    // dialog displaying the header.
    //
    // With two output arguments x and txt, returns the data into x and the header into txt.
    //
    // The txt header is structured as follows:
    // <itemizedlist>
    //   <listitem>
    //     txt(1) is the title,
    //   </listitem>
    //   <listitem>
    //     txt(2) is a reference using the dataset (a paper, a book, a technical report, ...),
    //   </listitem>
    //   <listitem>
    //     txt(3) is the original source of the dataset,
    //   </listitem>
    //   <listitem>
    //     txt(4) is the dimension of the dataset (number of observations and variables in the dataset),
    //   </listitem>
    //   <listitem>
    //     txt(5:$) is the description of the dataset.
    //   </listitem>
    // </itemizedlist>
    //
    // The following is the list of datasets available:
    //
    //  <programlisting>
    //  1  Phosphorus 
    //  2  Scottish Hill Race 
    //  3  Salary Survey 
    //  4  Health Club 
    //  5  Brain and Body Weight 
    //  6  Cement 
    //  7  Colon Cancer 
    //  8  Growth 
    //  9  Consumption Function
    //  10 Cost-of-Living 
    //  11 Demographic 
    //  12 Cable 
    //  13 Service call
    //  14 Phone call
    //  15 Turnover 
    //  16 Unemployment 
    //  17 Quality Control
    //  18 Graphics cards 
    //  19 Data Processing System development
    //  20 Paper 
    //  21 Bulb 
    //  22 Memory Chip 
    //  23 French firm 
    //  24 Longley
    //  </programlisting>
    //
    // Examples
    // // A regular call
    // [x,txt] = getdata(10)
    // // Displays only the header
    // [x,txt] = getdata(10); txt
    // // Select the dataset interactively.
    // [x,txt] = getdata()
    // // Display the header interactively.
    // x = getdata(10)
    // // Select the dataset interactively and 
    // // display the header interactively.
    // x = getdata()
    //
    // // A short abstract of all datasets
    // imax=getdatanumber();
    // for i = 1 : imax
    //   [x,txt] = getdata(i);
    //   txt_title=txt(1);
    //   mprintf("Dataset #%3d: %-30s (%3d-by-%-3d)\n",..
    //      i,txt_title,size(x,"r"),size(x,"c"));
    // end
    //
    // // A longer abstract of all datasets
    // imax=getdatanumber();
    // for i = 1 : imax
    //   [x,txt] = getdata(i);
    //   txt_title=txt(1);
    //   txt_source=txt(2);
    //   txt_from=txt(3);
    //   txt_dims=txt(4);
    //   txt_descr=txt(5:$);
    //   abstract = strcat(txt_descr(:)," ");
    //   abstract = part(abstract,1:80)+"...";
    //   mprintf("\nDataset #%3d: %-30s (%3d-by-%-3d)\n",..
    //       i,txt_title,size(x,"r"),size(x,"c"));
    //   mprintf("\t%s\n",txt_source);
    //   mprintf("\t%s\n",txt_from);
    //   mprintf("\t%s\n",txt_dims);
    //   mprintf("\t%s\n",abstract);
    // end
    // 
    // Authors
    // Copyright (C) 2016 - Michael Baudin
    // Copyright (C) 2010 - DIGITEO - Michael Baudin
    // Copyright (C) 1993 - 1995 - Anders Holtsberg

    select nargin
    case 0
        imax = getdatanumber();
        dd = [];
        for i = 1 : imax
            [x, txt] = getdata(i);
            txt_title = txt(1);
            dd(i) = msprintf("%d %s\n", i, txt_title);
        end
        i = x_choose(dd, "DATASETS Famous datasets");
        if (i == 0) then
            x = []
            txt = ""
            return
        end
    else
        i = varargin(1)
        %getdata(i)
        execstr("[x,txt]=datas"+string(i)+"()")
        if ( nargout == 1 ) then 
            messagebox(txt)
        end
    end
endfunction

function %getdata(i)
    arguments
        i {mustBeA(i, "double"), mustBeScalar, mustBeInteger, mustBeGreaterThanOrEqual(i, 1)}
    end
    imax=getdatanumber();
    if i > imax then
        error(msprintf(_("%s: Wrong value for input argument #%d: Must be lower or equal to %d.\n"), "getdata", 1, imax))
    end
endfunction
