filename = getTitle(); // original image
//run("Z Project...", "projection=[Sum Slices]");
run("Z Project...", "projection=[Max Intensity]");
makeRectangle(1, 5, 109, 92);

//selectImage("SUM_" + filename); // Select original
selectImage("MAX_" + filename); // Select original
roiManager("Add");
roiManager("Select", 0);
getStatistics(area, mean);

roiManager("Delete");

// Go back to projection
//selectImage("SUM_" + filename);
selectImage("MAX_" + filename);
run("Select None");
run("Subtract...", "value=" + mean);
run("Measure");