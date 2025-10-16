filename=getTitle();
//run("Z Project...", "projection=[Sum Slices]");
run("Duplicate...", " ");
setThreshold(2, 1000000000000000000000000000000.0000);
run("Create Selection");
roiManager("Add");
//selectWindow("SUM_"+filename+"-1");
//selectWindow("SUM_"+filename);
selectWindow(filename+"-1");
roiManager("Select", 0);
run("Set Measurements...", "area mean integrated limit display redirect=None decimal=3");
run("Measure");
roiManager("Deselect");
roiManager("Delete");







