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
// Displays only the header
[x,txt] = getdata(10); txt
// Select the dataset interactively.
[x,txt] = getdata()
// Display the header interactively.
x = getdata(10)
// Select the dataset interactively and
// display the header interactively.
x = getdata()
halt()   // Press return to continue
 
// A short abstract of all datasets
for i = 1 : 23
[x,txt] = getdata(i);
txt_title=txt(1);
mprintf("Dataset #%3d: %-30s (%3d-by-%-3d)\n",i,txt_title,size(x,"r"),size(x,"c"));
end
halt()   // Press return to continue
 
// A longer abstract of all datasets
for i = 1 : 23
[x,txt] = getdata(i);
txt_title=txt(1);
txt_source=txt(2);
txt_from=txt(3);
txt_dims=txt(4);
txt_descr=txt(5:$);
abstract = strcat(txt_descr(:)," ");
abstract = part(abstract,1:80)+"...";
mprintf("\nDataset #%3d: %-30s (%3d-by-%-3d)\n",i,txt_title,size(x,"r"),size(x,"c"));
mprintf("\t%s\n",txt_source);
mprintf("\t%s\n",txt_from);
mprintf("\t%s\n",txt_dims);
mprintf("\t%s\n",abstract);
end
halt()   // Press return to continue
 
//========= E N D === O F === D E M O =========//
//
// Load this script into the editor
//
filename = "getdata.sce";
dname = get_absolute_file_path(filename);
editor ( fullfile(dname,filename) );
