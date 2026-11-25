#!/bin/bash

#SBATCH --job-name=tfold
#SBATCH --output=outs/%x_%j.out
#SBATCH --error=outs/%x_%j.err
#SBATCH --cpus-per-task=8
#SBATCH --mem=500G

# ------------------------------------------------------------------
# 1. Setup environment
# ------------------------------------------------------------------
source /shared/ifbstor1/software/miniconda/etc/profile.d/conda.sh
conda activate /shared/projects/fine_tuning_for_tcr_specificity_prediction/envs/tfold

python scripts/run_tfold.py -i outputs/tfold_preprocessed/t1d_2.json -o outputs/tfold/t1d_gppad