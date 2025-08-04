The main parts of the functional code is in the three scripts hier_ORL_no_theta.txt, for the JAGS model, 
hier_ORL_sim_no_theta.R for the code to simulate data. 
hier_ORL_recovery_no_theta.R for the main script that runs the simulation, the JAGS model, and saves data. 
This is setup to run in multiple tmux sessions, and is launched with the Launcher.R script

The Plots.R code reads the saved data from multiple runs of the main script, and combines the output to generate plots and tables. 

Most of the code is modified code from the teaching at AU, and is as such not written directly by me. 
