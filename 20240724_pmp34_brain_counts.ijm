filename=getTitle();
//setMinAndMax(0, 127);
//run("Apply LUT");
run("Convoluted Background Subtraction", "convolution=Mean radius=100");
run("Duplicate...", " ");
setAutoThreshold("MaxEntropy dark no-reset");
run("Convert to Mask");
run("Set Scale...", "distance=0 known=0 unit=pixel");
run("Analyze Particles...", "size=1-10 show=Overlay summarize");

//For brains, radius = 100
//size threshold 1-10

//for cells, radius = 9
//size threshold 2-100