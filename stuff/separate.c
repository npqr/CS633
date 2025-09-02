#include "mpi.h"
#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>
#define BUFSIZE 1000000000

int main(int argc, char *argv[]) {

        int i, myrank;
	//int* buf = (int*)malloc(BUFSIZE * sizeof(int));
        char filename[128];
        FILE *myfile;

        MPI_Init(&argc, &argv);
        MPI_Comm_rank(MPI_COMM_WORLD, &myrank);

        sprintf(filename, "testfile.%d", myrank);
        myfile = fopen(filename, "w");
	
	printf("testfile.%d\n", myrank);
        for (i=0; i<BUFSIZE; i++) {
           //buf[i] = myrank + i;
           fprintf(myfile, "%d\n", i);
        }

        fclose(myfile);

        MPI_Finalize();
        return 0;

}

