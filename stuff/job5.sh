#!/bin/bash

#SBATCH -N 2
#SBATCH --ntasks-per-node=8
#SBATCH --error=./logs/job.%J.err
#SBATCH --output=./logs/job.%J.out
#SBATCH --time=00:10:00		## wall-clock time limit	
#SBATCH --partition=standard 	## can be "standard" or "cpu"

echo `date`

mpirun -np 8 ./a kk.txt 2 2 2 256 256 200 20 output_256_256_200_20_8.txt

echo `date`
