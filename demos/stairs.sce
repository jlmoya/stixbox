//
// This help file was automatically generated from stairs.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of stairs.sci
//

n=10000;
y=1:10000;
y=y/10000;
lambda = 1;
x=-gsort(-rexpweib(n,lambda));
scf();
stairs(x,y);
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "stairs.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
