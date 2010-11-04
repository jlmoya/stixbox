// This help file was automatically generated using helpupdate
// PLEASE DO NOT EDIT
demopath = get_absolute_file_path("scibench.dem.gateway.sce");
subdemolist = [
"stixtest.dem", "stixtest.dem.sce"; ..
"stixdemo.dem", "stixdemo.dem.sce"; ..
"gammainc", "gammainc.sce"; ..
];
subdemolist(:,2) = demopath + subdemolist(:,2)
