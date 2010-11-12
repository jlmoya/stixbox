//
// This help file was automatically generated from histo.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of histo.sci
//

x = rchisq(1000,3);
scf();
[h,edge]=histo(x);
halt()   // Press return to continue
 
// Sets the approximate number of classes
clf();
histo(x,10);
halt()   // Press return to continue
 
// See how the edges moves when we configure the odd argument
clf(); histo(x,[],1);
clf(); histo(x,[],10);
clf(); histo(x,[],100);
halt()   // Press return to continue
 
// See without scaling
clf(); histo(x,[],[],0);
// See with scaling
clf(); histo(x,[],[],1);
halt()   // Press return to continue
 
// See various colors and styles
clf();histo(x,[],[],[],1);
clf();histo(x,[],[],[],2);
clf();histo(x,[],[],[],3);
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "histo.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
