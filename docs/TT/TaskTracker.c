#include <stdio.h>
#include <time.h>
#include <string.h>

FILE *fptr;

struct tm* ptr;

typedef struct {
	char name[50], description[1000];
} task;



int main(int argc, char *argv[]) {
	 for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "-l") == 0) 
		{	fptr = fopen("Task.txt", "r");
			char contents[3000];
			while(fgets(contents, 3000, fptr)) {printf("%s", contents);}
			fclose(fptr);
			return 0;
		}
		if (strcmp(argv[i], "-c") == 0) 
		{	fptr = fopen("Task.txt", "r");

			char stat_compl[30] = "Status: Completed\n";
			char task_name[50];
			int line_no, count;
			char line[4096];

			printf("Which task have you completed?\n");
		 	fgets(task_name, sizeof(task_name), stdin);

			while (fgets(line, sizeof(line), fptr)) {
				line_no++;
				if (strstr(line, task_name) != NULL) { break; } }			
			fclose(fptr);
			line_no += 6;
		
			FILE *ftmp;
			ftmp = fopen("Task.tmp", "w");
			fptr = fopen("Task.txt", "r");

			while ((fgets(line, sizeof(line), fptr)) != NULL) 
			{count++;

				if (count != line_no) {fputs (line, ftmp);}
				else {fputs (stat_compl, ftmp);}
			}
				fclose(ftmp);
				fclose(fptr); 
				remove("Task.txt");
				rename("Task.tmp", "Task.txt"); 
			return 0;
		}
	
	
	
		else if (strcmp(argv[i], "-n") == 0) 
		{	task new_task;
			fptr = fopen("Task.txt", "a");

			printf("Name of the task\n");
			fgets(new_task.name, sizeof(new_task.name), stdin);

			printf("Description:");
			fgets(new_task.description, sizeof(new_task.description), stdin);
			time_t date;
			ptr = localtime(&date);

			fprintf(fptr, "\nName: %s\n Created: %s\n Description: %s\n Status: Pending",  
			new_task.name, asctime(ptr), new_task.description);
			fclose(fptr);
		}	
		return 0;
	}
}

