#include "../include/utils.h"

void list_files()
{
    DIR *dir;
    struct dirent *entry;

    dir = opendir(".");

    if(dir == NULL)
    {
        printf("Cannot open directory\n");
        return;
    }

    while((entry = readdir(dir)) != NULL)
    {
        printf("%s\n", entry->d_name);
    }

    closedir(dir);
}

void display_file(const char *filename)
{
    FILE *fp;
    char ch;

    fp = fopen(filename, "r");

    if(fp == NULL)
    {
        printf("Cannot open file\n");
        return;
    }

    while((ch = fgetc(fp)) != EOF)
    {
        putchar(ch);
    }

    fclose(fp);
}

void copy_file(const char *source, const char *destination)
{
    FILE *src;
    FILE *dest;
    char ch;

    src = fopen(source, "r");

    if(src == NULL)
    {
        printf("Source file error\n");
        return;
    }

    dest = fopen(destination, "w");

    if(dest == NULL)
    {
        printf("Destination file error\n");

        fclose(src);

        return;
    }

    while((ch = fgetc(src)) != EOF)
    {
        fputc(ch, dest);
    }

    fclose(src);
    fclose(dest);

    printf("File copied successfully\n");
}
