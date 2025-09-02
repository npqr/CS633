#!/bin/bash

#SBATCH -N 1
#SBATCH --ntasks-per-node=8
#SBATCH --error=./logs/job.%J.err
#SBATCH --output=./logs/job.%J.out
#SBATCH --time=00:10:00		## wall-clock time limit	
#SBATCH --partition=standard 	## can be "standard" or "cpu"

echo `date`

mpirun -np 8 ./a data_64_64_64_3.bin 2 2 2 64 64 64 3 output_64_64_64_3_8_1.txt
mpirun -np 8 ./a data_64_64_64_3.bin 2 2 2 64 64 64 3 output_64_64_64_3_8_2.txt
mpirun -np 16 ./a data_64_64_64_3.bin 4 2 2 64 64 64 3 output_64_64_64_3_16_1.txt
mpirun -np 16 ./a data_64_64_64_3.bin 4 2 2 64 64 64 3 output_64_64_64_3_16_2.txt
mpirun -np 32 ./a data_64_64_64_3.bin 4 4 2 64 64 64 3 output_64_64_64_3_32_1.txt
mpirun -np 32 ./a data_64_64_64_3.bin 4 4 2 64 64 64 3 output_64_64_64_3_32_2.txt
mpirun -np 64 ./a data_64_64_64_3.bin 4 4 4 64 64 64 3 output_64_64_64_3_64_1.txt
mpirun -np 64 ./a data_64_64_64_3.bin 4 4 4 64 64 64 3 output_64_64_64_3_64_2.txt

mpirun -np 8 ./a data_64_64_96_7.bin 2 2 2 64 64 96 7 output_64_64_96_7_8_1.txt
mpirun -np 8 ./a data_64_64_96_7.bin 2 2 2 64 64 96 7 output_64_64_96_7_8_2.txt
mpirun -np 16 ./a data_64_64_96_7.bin 4 2 2 64 64 96 7 output_64_64_96_7_16_1.txt
mpirun -np 16 ./a data_64_64_96_7.bin 4 2 2 64 64 96 7 output_64_64_96_7_16_2.txt
mpirun -np 32 ./a data_64_64_96_7.bin 4 4 2 64 64 96 7 output_64_64_96_7_32_1.txt
mpirun -np 32 ./a data_64_64_96_7.bin 4 4 2 64 64 96 7 output_64_64_96_7_32_2.txt
mpirun -np 64 ./a data_64_64_96_7.bin 4 4 4 64 64 96 7 output_64_64_96_7_64_1.txt
mpirun -np 64 ./a data_64_64_96_7.bin 4 4 4 64 64 96 7 output_64_64_96_7_64_2.txt

echo `date`
