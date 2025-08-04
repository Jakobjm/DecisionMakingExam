for i in $(seq 1 10)
do
  echo "Launching job $i..."
  tmux new-session -d -s run_$i "Rscript 'hier_ORL_recovery_no_theta.R' $i > run_${i}_log.txt 2>&1"
done