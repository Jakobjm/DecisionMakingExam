install.packages("pacman")
pacman::p_load(tidyverse, bayesplot, coda, ggmcmc, gtsummary,gt)


mcmc_lists <- list()
runs <- data.frame()

for (i in 1:10) {
  # Load the saved model output
  load(paste0("/work/ORL files/Parameter Recovery/JAGS_hier_ORL_recovery_no_theta_", i, ".RData"))
  
  # Store MCMC samples
  mcmc_list <- as.mcmc(samples)
  mcmc_lists[[paste0("run", i)]] <- mcmc_list
  
  # Store parameter values together with run number
  run_data <- cbind(
    infer_lambda_a_pun,
    true_lambda_a_pun,
    infer_lambda_a_rew,
    true_lambda_a_rew,
    infer_lambda_K,
    true_lambda_K,
    infer_lambda_omega_ev,
    true_lambda_omega_ev,
    infer_lambda_omega_f,
    true_lambda_omega_f,
    infer_lambda_omega_p,
    true_lambda_omega_p,
    infer_mu_a_pun,
    true_mu_a_pun,
    infer_mu_a_rew,
    true_mu_a_rew,
    infer_mu_K,
    true_mu_K,
    infer_mu_omega_ev,
    true_mu_omega_ev,
    infer_mu_omega_f,
    true_mu_omega_f,
    infer_mu_omega_p,
    true_mu_omega_p
  ) %>% 
    as.data.frame() %>% 
    mutate(run = i)
  
  runs <- rbind(runs, run_data)
}

# Flatten all mcmc chains into one list of mcmc objects
all_chains <- do.call(mcmc.list, unlist(mcmc_lists, recursive = FALSE))

# Compute Rhat and ESS
gelman_diag <- gelman.diag(all_chains, multivariate = FALSE)
ess <- effectiveSize(all_chains)

# Combine into a dataframe
diag_summary <- data.frame(
  Parameter = rownames(gelman_diag$psrf),
  Rhat = gelman_diag$psrf[, "Point est."],
  Rhat_upper_CI = gelman_diag$psrf[, "Upper C.I."],
  ESS = ess
)


diag_summary[2:13,] %>% gt()



source("recov_plot.R")


recov_plot(runs[,2], runs[,1], c("True Lambda_a_pun", "Inferred Lambda_a_pun"), "Smoothed Linear fit")
recov_plot(runs[,4], runs[,3], c("True Lambda_a_rew", "Inferred Lambda_a_rew"), "Smoothed Linear fit")
recov_plot(runs[,6], runs[,5], c("True Lambda_K", "Inferred Lambda_K"), "Smoothed Linear fit")
recov_plot(runs[,8], runs[,7], c("True Lambda_omega_ev", "Inferred Lambda_omega_ev"), "Smoothed Linear fit")
recov_plot(runs[,10], runs[,9], c("True Lambda_omega_f", "Inferred Lambda_omega_f"), "Smoothed Linear fit")
recov_plot(runs[,12], runs[,11], c("True Lambda_omega_p", "Inferred Lambda_omega_p"), "Smoothed Linear fit")
recov_plot(runs[,14], runs[,13], c("True mu_a_pun", "Inferred mu_a_pun"), "Smoothed Linear fit")
recov_plot(runs[,16], runs[,15], c("True mu_a_rew", "Inferred mu_a_rew"), "Smoothed Linear fit")
recov_plot(runs[,18], runs[,17], c("True mu_K", "Inferred mu_K"), "Smoothed Linear fit")
recov_plot(runs[,20], runs[,19], c("True mu_omega_ev", "Inferred mu_omega_ev"), "Smoothed Linear fit")
recov_plot(runs[,22], runs[,21], c("True mu_omega_f", "Inferred mu_omega_f"), "Smoothed Linear fit")
recov_plot(runs[,24], runs[,23], c("True mu_omega_p", "Inferred mu_omega_p"), "Smoothed Linear fit")

  
traceplot(all_chains)


