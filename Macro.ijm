// Macro to Batch-Analyze Particle Size and Save Visual Results

// 1. CHOOSE FOLDERS
inputDir = getDirectory("Choose Input Folder (contains your .tiff images)");
outputDir = getDirectory("Choose Output Folder (to save the results)");

// 2. CONFIGURE ANALYSIS PARAMETERS
lowerThreshold = 125; // **EXAMPLE VALUE - REPLACE THIS**
upperThreshold = 255; // **EXAMPLE VALUE - REPLACE THIS**
minParticleSize = 10;      // in square pixels
minCircularity = 0.40;     // 0 = line, 1.0 = perfect circle

// 3. PROCESSING
list = getFileList(inputDir);
run("Set Measurements...", "area feret's redirect=None decimal=3");

for (i = 0; i < list.length; i++) {
    if (endsWith(list[i], ".tiff")) {
        open(inputDir + list[i]);
        
        // **NEW**: Get the base name of the file to create a unique save name.
        baseName = File.getNameWithoutExtension(list[i]);
        
        run("8-bit");
        setThreshold(lowerThreshold, upperThreshold);
        
        // **MODIFIED**: Changed 'show=Nothing' to 'show=Outlines'.
        // This will create a new image window with the particle outlines.
        run("Analyze Particles...", "size=" + minParticleSize + "-Infinity circularity=" + minCircularity + "-1.00 show=Outlines exclude display summarize");
        
        // **NEW**: Save the newly created "Outlines" image.
        // It saves to your output folder with "_Analyzed" added to the name.
        saveAs("Tiff", outputDir + baseName + "_Analyzed.tiff");
        
        // **NEW**: Close the "Outlines" image window.
        close(); 
        
        // Now, close the original image window.
        close(list[i]); 
    }
}

// 4. SAVE RESULTS
saveAs("Results", outputDir + "Analysis_Results.csv");
print("Automation Complete! Results and analyzed images saved in: " + outputDir);