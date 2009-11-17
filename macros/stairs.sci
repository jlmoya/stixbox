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
