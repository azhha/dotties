#include <stdio.h>
#include <string.h>
#include "heads/raylib.h"
#define RAYGUI_IMPLEMENTATION
#include "heads/raygui.h"

int winHeight = 960;
int winWidth = 1440;

FILE *fptr;

int main() 
{	
	int entryHeight = winHeight / 10;
	int entryWidth = winWidth - 100;
	int height = 50;
	int heightDiff = height + 50;
	int i = 0;
	char name[10] = "Name:";

	char line[1000];
	// while (fgets(line, sizeof(line), fptr) != NULL)
	// {
	// 	if (strstr(line, name) != NULL) { ++i; }
	// }
	// fclose(fptr);

	char *entry_name[10];

	fptr = fopen("Task.txt", "r");
	while(fgets(line, sizeof(line), fptr))
	{
		if (strstr(line, name) != NULL)
		{
			i++;
			printf("%d\n", i);
		}
	}


	InitWindow(winWidth, winHeight, "TT GUI");
	SetTargetFPS(144);
	while (!WindowShouldClose())
	{
		BeginDrawing();
		ClearBackground(GetColor(GuiGetStyle(DEFAULT, BACKGROUND_COLOR)));

		for (int j; j < i; j++)
		{
	 	entry_name[i] = line;
		printf("%s\n", entry_name[i]);
		GuiButton((Rectangle){50, height, entryWidth, entryHeight}, entry_name[i]);
		height += heightDiff;						
		}

	// TODO
	// implement while loop inside this for
	// which will read until the name, save it, end
	// and store in a variable
	// then run while loop again from the same point
	// to the next name

		EndDrawing();
	}
	fclose(fptr);
	CloseWindow();
	return 0;
}
 

