#include<stdio.h>

int main(int argc, char* argv[]) {
    // float nums[] = {1.0f, 2.5f, -3.75f};
    // int n = sizeof(nums) / sizeof(nums[0]);

    int n = atoi(argv[1]);
    int nc = atoi(argv[2]);
    FILE *fp = fopen("output.txt", "wb"); // "wb" = write binary
    // FILE *fp = fopen("output.txt", "rb"); // "wb" = write binary
    if (!fp) {
        perror("file open failed");
        return 1;
    }
    
    int x = 1;
    for(int i = 0; i < n; ++i) {
        float ff = (float)(i % 100);
        //fwrite(&ff, sizeof(float), 1, fp); // write all floats as raw bytes
        // fwrite(fd, i);
    	fprintf(fp, "%0.4lf ", ff);
	if(x % nc == 0) fprintf(fp, "\n", ff);
    	++x;
    }

    // float num;
    // while (fread(&num, sizeof(float), 1, fp) == 1) {
    //     printf("%f\n", num); // print each float
    // }
}
