#!/bin/bash

#SBATCH -N 2
#SBATCH --ntasks-per-node=2
#SBATCH --error=./logs/job.%J.err
#SBATCH --output=./logs/job.%J.out
#SBATCH --time=00:10:00		## wall-clock time limit	
#SBATCH --partition=standard 	## can be "standard" or "cpu"

echo `date`
mpirun -np 4 ./a.out 1024 
echo `date`
