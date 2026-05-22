#ifndef UTILS_H
#define UTILS_H

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <dirent.h>

void list_files();
void display_file(const char *filename);
void copy_file(const char *source, const char *destination);

#endif
