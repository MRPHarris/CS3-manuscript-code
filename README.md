
# Code for CS3 manuscript

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.20725423.svg)](https://doi.org/10.5281/zenodo.20725423)

This repository contains all the required code and data to reproduce the
analysis & figures in the manuscript accepted for publication in IOP *Methods and
Applications in Fluorescence* titled *CS3: a tool for EEM-PARAFAC
component specification and superposition in environmental fluorescence
spectroscopy*.

<p align="center">

<img src="images/AA S4 CS3 Demonstration_v9.png" height="400px" />
</p>

If you use this code, please cite the above manuscript if and when
published.

The R package associated with the paper can be found at this link:
<https://github.com/MRPHarris/CS3>

### Using this repository

You will first need to install R (e.g., for windows:
<https://cran.r-project.org/bin/windows/base/>) and Rstudio
(<https://docs.posit.co/ide/user/#rstudio-ide-oss-downloads>).

To use the code in this repo, follow the steps below.

1.  Download this repository

2.  Unzip it somewhere

3.  Open the .Rproj file, which will open a blank project in Rstudio.

4.  Open the `CS3 paper figures_2026-06-10.Rmd` markdown document in the
    Rstudio IDE. This .Rmd file contains all code used to produce the
    figures and analysis in the paper.

5.  Work through the setup chunk, making sure all the packages install
    correctly.

6.  Optionally render the .Rmd file to word (shortcut `ctrl+shift+k`).

Any questions or issues, feel free to email Matt at
<matt.harris@earthsciences.nz>

### A note on code from Murphy (2011) for gradient peak detection

RamanIntegrationRange originally mentioned in this paper: Murphy, K. R.:
A Note on Determining the Extent of the Water Raman Peak in Fluorescence
Spectroscopy, Appl. Spectrosc., 65(2), 233-236, <doi:10.1366/10-06136>,
2011.

Subsequently, the function was integrated into the drEEM toolbox:
Murphy, K. R., Stedmon, C. A., Graeber, D. and Bro, R.: Fluorescence
spectroscopy and multi-way techniques. PARAFAC, Anal. Methods, 5,
6557-6566, 2013.

The function was then extracted from drEEM in MATLAB using \<open
RamanIntegrationRange.m\>. Code was then ported to R, using equivalent
commands. e.g. forecast::ma() instead of smooth(). Where it was
possible, functions that preserved the ‘style’ of the code were used.
E.g. discrete numerical gradient with `pracma::gradient()`. The internal
(non-exported) equivalent function built into the CS3 package,
`get_gradient_vals`, can be found at
`functions/CS3-package-functions/gradient_helper_functions.R`, and is
responsible for discrete gradient data generation.
