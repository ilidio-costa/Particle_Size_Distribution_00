# **Particle Size Distribution**
### **Fiji + Python**

The following is a method of obtaining the particle size distribution (PSD) of a relativaly high circularity powder from 2D scanning electron microscopy (SEM) in the backscattered electron (BSE) mode utilizing [Fiji](https://imagej.net/software/fiji/downloads) (Image J) and Python v 3.10.

<p align="center">
  <img src="images/Picture1.png" width="450"
</p>

___

### 1 - Setting Scale

The first step is openning a reference image with scale in Fiji and set the scale as seen in [online tutorials](https://youtu.be/8_yuEemH7Qs). Mind you, the images utilize must have the same scale as the reference and be in a grey scale.

> [!NOTE]
> Pay close attention to the unit you chose.

> [!CAUTION]
> Be careful to not disable goblal calibration when open the images.

____

### 2 - Setting up the Macro

In Fiji, a macro is a script that automates a series of commands, allowing repetitive image analysis tasks to be streamlined by recording a sequence of actions and applying it to multiple images. To analyse a big set of images you need to open the "Macro.ijm".

<p align="center">
  <img src="images/Picture2.png" width="350"
</p>

The first folder is where the image set (input) is located, and the second is the .csv file will be (ouput).

> [!NOTE]
> You may adjust the threshold value to better fit your image. In that case you must click in "Edit" instead of "Run" and make the necessary changes.
___

### 3 - Analysing the data

The macro outputs a "Analysis_Results.csv" which is utilized to plot in the PSD in the python jupiter file named "PSD.ipynb", obtaining a PSD plot.

<p align="center">
  <img src="images/Picture3.png" width="450"
</p>

> [!CAUTION]
> Pay close attention to the filepath.