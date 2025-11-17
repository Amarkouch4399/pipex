#include "includes/pipex.h"

int	main()
{
	int	pipefd[2];
	char	buffer[100];

	if (pipe(pipefd) == -1)
	{
		perror("pipe error");
		exit(EXIT_FAILURE);
	}
	write(pipefd[1], "Hello", 6);
	close(pipefd[1]);
	read(pipefd[0], buffer, 6);
	close(pipefd[0]);
	printf("Message : %s\n", buffer);
	/*if (argc != 5)
	{
		perror("Type arguments : ./pipex file1 cmd1 cmd2 file2");
		exit(1);
	}*/

}
