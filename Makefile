NAME	= pipex

SRC	= pipex.c \

OBJS	= ${SRC:.c=.o}

CC	= gcc
CFLAGS	= -Wall -Wextra -Werror -g -Iincludes

INC_DIR = ./includes

# =============================================

all: ${NAME}

${NAME}: ${OBJS}
	${CC} ${CFLAGS} ${OBJS} -o ${NAME}
	@echo "✅ Compil done"

%.o: %.c
	${CC} ${CFLAGS} -c $< -o $@

clean:
	rm -f ${OBJS}
	@echo "🧹 clean done"

fclean: clean
	rm -f ${NAME}
	@echo "full clean done"

re: fclean all

.PHONY: all clean fclean re

