//
// This help file was automatically generated from getdata.sci using help_from_sci().
// PLEASE DO NOT EDIT
//
mode(1)
//
// Demo of getdata.sci
//

// A regular call
[x,txt] = getdata(10)
// Select the dataset interactively.
[x,txt] = getdata()
// Display the header interactively.
x = getdata(10)
// Select the dataset interactively and
// display the header interactively.
x = getdata()
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "getdata.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
