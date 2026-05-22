#include "../include/utils.h"

int main(int argc, char *argv[])
{
    if(argc != 3)
    {
        printf("Usage: ./mycp source destination\n");
        return 1;
    }

    copy_file(argv[1], argv[2]);

    return 0;
}
