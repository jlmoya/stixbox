// Copyright (C) 2010 - DIGITEO - Michael Baudin
// Copyright (C) 1993 - 1995 - Anders Holtsberg
// Copyright (C) 2006 - INRIA - Serge Steer
//
// This file must be used under the terms of the CeCILL.
// This source file is licensed as described in the file COPYING, which
// you should have received as part of this distribution.  The terms
// are also available at
// http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt

function stairs(x,y)
//STAIRS
//
//	Plot a stairs graph
//
//      Serge Steer 2006
  f=gcf();
  D=f.immediate_drawing;
  f.immediate_drawing='off';
  plot2d(x(:),y(:))
  e=gce();
  e.children.polyline_style=2;
  f.immediate_drawing=D;
endfunction
