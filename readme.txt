Stixbox

Purpose
-------

Stixbox is a statistics toolbox which provides datasets, 
statistical tests and plotting facilities. 

Features
--------

 * Datasets
   * getdata : Famous datasets 
 * Graphics
   * Tutorial : Demos of the graphics.
   * boxplot : Draw a box plot
   * bubblechart : Plot a bubble chart
   * bubblematrix : Plot a bubble chart
   * filledbounds : Fill the area between two curves
   * histo : Plot a histogram
   * identify : Identify points on a plot with mouse clicks
   * plotmatrix : Plot an X vx Y scatter plot matrix
   * plotsym : Plot with symbols
   * qqnorm : Normal probability paper
   * qqplot : Create a QQ-plot
   * stairs : Stairstep graph
 * Logistic Regression
   * lodds : Log odds function 
   * loddsinv : inverse of log odd 
   * logitfit : Fit a logistic regression model 
 * Miscellaneous
   * betaln : Logarithm of beta function 
   * cov : Covariance matrix 
   * histocvimse : Cross-validation IMSE of an histogram.
   * histocvsearch : Search optimal CV number of bins in a histogram.
   * ksdensity : Kernel smoothing density estimate
   * ksdensity_kernelcdf : Evaluate kernel for CDF
   * ksdensity_kernelpdf : Evaluate kernel for PDF
   * quantile : Empirical quantile (percentile). 
   * regres : Multiple linear regression
   * regresprint : Print linear regression
   * stixbox_getpath : Returns the path to the current module.
 * Polynomials
   * polyfit : Polynomial curve fitting 
   * polyval : Polynomial evaluation 
 * Random Numbers
   * rexpweib : Random numbers from the exponential or weibull distributions 
 * Regression
   * cmpmod : Compare linear submodel versus larger one
   * lsfit : Fit a multiple regression normal model
   * lsselect : Select a predictor subset for regression
   * regres : Multiple linear regression
   * regresprint : Print linear regression
 * Resampling
   * T and extra arguments : How to use extra-arguments in T.
   * ciboot : Bootstrap confidence intervals
   * covboot : Bootstrap estimate of the variance of a parameter estimate.
   * covjack : Jackknife estimate of the variance of a parameter estimate.
   * rboot : Simulate a bootstrap resample
   * stdboot : Bootstrap estimate of the parameter standard deviation.
   * stdjack : Jackknife estimate of the standard deviation of a parameter estimate.
 * Tests, confidence intervals and model estimation
   * ciquant : Nonparametric confidence interval for quantile
   * kstwo : Kolmogorov-Smirnov statistic from two samples
   * test1b : Bootstrap test that mean equals zero
   * test1n : Test that mean equals zero (Normal)
   * test1r : Test for median equals 0 using rank test
   * test2n : Tests two normal samples with equal variance
   * test2r : Test location equality of two samples using rank test

Dependencies 
------------

 * This module depends on Scilab (v>=5.4).
 * This module depends on the "apifun" module.
 * This module depends on the "helptbx" module.
 * This module depends on the "distfun" module (v>=0.8).
 * This module depends on the "makematrix" module (v>=0.4)

Note
----

Because of a bug in Scilab's backslash :

http://bugzilla.scilab.org/show_bug.cgi?id=9196

this module depended on the "linalg" module (v>=0.3.1) 
for Stixbox version in the range 2.2, 2.3. 
This fixed the bug :

http://forge.scilab.org/index.php/p/stixbox/source/commit/703a003f4fa1b679bb517f72cad9e00966556d0d/

But the bug in Scilab is now fixed, and the workaround 
is not necessary anymore. 
 
TODO
-----

 * Remove rexpweib : now available in distfun.
 * Remove pks : now available in distfun.
 * Create unit tests for all functions.
 * Add examples where necessary.
 * Put the help content into the Scilab macros, and 
   generate the help with help_from_sci.
 * Add a warnobsolete for the std functions.
 * Merge the stixbox/cov and Scilab/covar functions.
 * Remove the emulation functions mtlb_*.
 * Use apifun where appropriate.
 * Update the stixtest.dem script. 
   Display a listbox with all the available distribution 
   functions instead of letting the user type "Enter" in the console.
 * What is the difference between Stixbox/histo and Scilab/histplot ? 
   Stixbox/histo returns the number of items in each class, and not Scilab/histplot. 
   In Scilab/histplot, the number of classes is mandatory, it is optional in Stixbox/histo.

Bibliography
------------

http://www.maths.lth.se/matstat/stixbox/

Authors
-------

* Copyright (C) 2012-2014 - Michael Baudin
* Copyright (C) 2010-2011 - DIGITEO - Michael Baudin
* Copyright (C) 2008 - INRIA - Allan CORNET
* Copyright (C) 2006 - INRIA - Serge Steer
* Copyright (C) 2001 - ENPC - Jean-Philippe Chancelier
* Copyright (C) Paris Sud University.
* Copyright (C) INRIA - Maurice Goursat
* Copyright (C) 2000 - Anders Holtsberg

The Scilab toolbox stixbox is derived from the matlab 
stixbox version 1.1.

Licence
-------

This toolbox is released under the CeCILL_V2 licence :

http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt
