Stixbox

Purpose
-------

Stixbox is a statistics toolbox which provides distribution functions, datasets, 
statistical tests and plotting facilities. 

It is compatible with the french examination "agregation de mathematiques". 

Features
--------

 * Probability Distribution Functions
   * dbeta : The beta density function 
   * dbinom : The binomial probability function 
   * dchisq : The chisquare density function 
   * df : The F density function 
   * dgamma : The gamma density function 
   * dhypg : The hypergeometric probability function 
   * dnorm : The normal density function 
   * dt : The student t density function 
 * Cumulated Distribution Functions
   * pbeta : The beta cumulative distribution function 
   * pbinom : The binomial cumulative probability function 
   * pchisq : The chisquare distribution function 
   * pf : The F (or Fisher Snedecor) cumulative distribution function 
   * pgamma : The gamma cumulative distribution function 
   * phypg : The hypergeometric cumulative probability function 
   * pks : Kolmogorov Smirnov distribution function 
   * pnorm : The normal cumulative distribution function 
   * pt : The Student t cumulative distribution function 
 * Inverse Cumulated Distribution Functions
   * qbeta : The beta inverse distribution function 
   * qbinom : The binomial inverse cdf 
   * qchisq : The chisquare inverse distribution function 
   * qf : The F (or Fisher-Snedecor) inverse distribution function 
   * qgamma : The gamma inverse distribution function 
   * qhypg : The hypergeometric inverse cdf 
   * qnorm : The normal inverse distribution function 
   * qt : The student t inverse distribution function 
 * Random Numbers
   * rbeta : Random numbers from the beta distribution 
   * rbinom : Random numbers from the binomial distribution (inversion method) 
   * rchisq : Random numbers from the chisquare distribution 
   * rexpweib : Random numbers from the exponential or weibull distributions 
   * rf : Random numbers from the F distribution (inversion method) 
   * rgamma : Random numbers from the gamma distribution 
   * rgeom : Random numbers from the geometric distribution 
   * rhypg : Random numbers from the hypergeometric distribution 
   * rnorm : Normal random numbers 
   * rpoiss : Random numbers from the poisson distribution 
   * rt : Random numbers from the student t distribution 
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
   * bincoef : Binomial coefficients 
   * ciboot : Various bootstrap confidence intervals 
   * cov : Covariance matrix 
   * covboot : Bootstrap estimate of the variance of a parameter estimate 
   * covjack : Jackknife estimate of the variance of a parameter estimate 
   * gammainc : The incomplete gamma function 
   * polyfit : Polynomial curve fitting 
   * polyval : Polynomial evaluation 
   * quantile : Empirical quantile (percentile). 
   * rboot : Simulate a bootstrap resample from a sample 
   * std : Standard deviation 
   * stdboot : Bootstrap estimate of the parameter standard deviation 
   * stdjack : Jackknife estimate of the standard deviation of a parameter estimate 
 * Reject Methods
   * rjbinom : Random numbers from the binomial distribution (reject method) 
   * rjgamma : Generates gamma random deviates 
   * rjpoiss : Random numbers from the poisson distributio 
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

 * This module depends on the "apifun" module.
 * This module depends on the "assert" module.


TODO
-----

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

* Copyright (C) Michael Baudin - 2012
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






