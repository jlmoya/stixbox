Stixbox

Purpose
-------

Stixbox is a statistics toolbox which provides datasets, 
statistical tests and plotting facilities. 

It is compatible with the french examination "agregation de mathematiques". 

Features
--------

 * Cumulated Distribution Functions
   * pks : Kolmogorov Smirnov distribution function 
 * Random Numbers
   * rexpweib : Random numbers from the exponential or weibull distributions 
 * Datasets
   * getdata : Famous datasets 
 * Graphics
   * histo : plot a histogram 
   * identify : Identify points on a plot by clicking with the mouse 
   * linreg : Linear or polynomial regression 
   * pairs : Pairwise scatter plots 
   * plotdens : Draw a nonparametric density estimate 
   * plotsym : Plot with symbols 
   * qqnorm : Normal probability paper 
   * qqplot : Plot empirical quantile vs empirical quantile 
   * stairs : Plots the Empirical Cumulated Distribution.
 * Logistic Regression
   * lodds : Log odds function 
   * loddsinv : inverse of log odd 
   * logitfit : Fit a logistic regression model 
 * Miscellaneous
   * betainc : Incomplete beta function 
   * betaln : Logarithm of beta function 
   * ciboot : Various bootstrap confidence intervals 
   * cov : Covariance matrix 
   * covboot : Bootstrap estimate of the variance of a parameter estimate 
   * covjack : Jackknife estimate of the variance of a parameter estimate 
   * gammainc : The incomplete gamma function 
   * polyfit : Polynomial curve fitting 
   * polyval : Polynomial evaluation 
   * quantile : Empirical quantile (percentile). 
   * rboot : Simulate a bootstrap resample from a sample 
   * stdboot : Bootstrap estimate of the parameter standard deviation 
   * stdjack : Jackknife estimate of the standard deviation of a parameter estimate 
 * Tests, confidence intervals and model estimation
   * ciquant : Nonparametric confidence interval for quantile 
   * cmpmod : Compare linear submodel versus larger one 
   * kstwo : Kolmogorov-Smirnov statistic from two samples 
   * lsfit : Fit a multiple regression normal model 
   * lsselect : Select a predictor subset for regression 
   * test1b : Bootstrap t test and confidence interval for the mean 
   * test1n : Tests and confidence intervals based on a normal sample 
   * test1r : Test for median equals 0 using rank test 
   * test2n : Tests and confidence intervals based on two normal samples with common variance 

Dependencies 
------------

 * This module depends on Scilab (v>=5.4).
 * This module depends on the "apifun" module.
 * This module depends on the "assert" module.
 * This module depends on the "helptbx" module.
 * This module depends on the "distfun" module (v>=0.6).

TODO
-----

 * In Stixbox v1.7, remove std and bincoef functions.
 * Create unit tests for all functions.
 * Add examples where necessary.
 * Put the help content into the Scilab macros, and generate the help with help_from_sci.
 * Add a warnobsolete for the std functions.
 * Merge the stixbox/cov and Scilab/covar functions.
 * Remove the emulation functions mtlb_*.
 * Use apifun where appropriate.
 * Rename all functions into stixbox_*. The incredible function names "pt", "rf", etc... are not acceptable.
 * Update the stixtest.dem script. Display a listbox with all the available distribution functions instead of letting the user type "Enter" in the console.
 * What is the difference between Stixbox/histohisto and Scilab/histplot ? Stixbox/histo returns the number of items in each class, and not Scilab/histplot. In Scilab/histplot, the number of classes is mandatory, it is optional in Stixbox/histo.
 * What is the difference between std and st_deviation ?
 * Create the dexp function for the exponential PDF, pexp for the exponential CDF and qexp for the exponential iCDF.
 * Separate rexpweib into rexp and rweib
 * Create geopdf, geocdf and geoinv for Geometric distribution (only geornd exists)


Bibliography
------------

http://www.maths.lth.se/matstat/stixbox/

Authors
-------

The Scilab toolbox stixbox is derived from the matlab stixbox 1.1 version 

* Copyright (C) 2012-2013 - Michael Baudin
* Copyright (C) 2010-2011 - DIGITEO - Michael Baudin
* Copyright (C) 2008 - INRIA - Allan CORNET
* Copyright (C) 2006 - INRIA - Serge Steer
* Copyright (C) 2001 - ENPC - Jean-Philippe Chancelier
* Copyright (C) Paris Sud University.
* Copyright (C) INRIA - Maurice Goursat
* Copyright (C) 2000 - Anders Holtsberg

Licence
-------

This toolbox is released under the CeCILL_V2 licence :

http://www.cecill.info/licences/Licence_CeCILL_V2-en.txt






