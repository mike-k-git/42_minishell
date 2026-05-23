MAKEFLAGS += --no-print-directory

CC     = cc
CFLAGS = -Wall -Wextra -Werror -MMD -MP
NAME   = libft.a

SRC = ft_isquote.c       \
			ft_isspace.c       \
			ft_strndup.c       \
			ft_strdup.c        \
			ft_strlen.c        \
			ft_memcpy.c        \
			ft_strjoin.c       \
			ft_strncmp.c       \
			ft_isdigit.c       \
			ft_itoa.c          \
			ft_strjoin_free.c  \
			ft_strcmp.c        \
			ft_strchr.c        \
			ft_split.c         \
			ft_strlcpy.c       \
			ft_free_arr.c      \
			ft_memmove.c       \
			ft_get_next_line.c \
			ft_strtoll.c       \
			ft_tolower.c       \
			ft_isupper.c       \
			ft_stack.c         \
			ft_strlcat.c       \
			ft_realloc_arr.c   \
			ft_remove_at.c     \
			ft_calloc.c        \
			ft_memset.c

OBJDIR = obj
OBJ    = $(SRC:%.c=$(OBJDIR)/%.o)
DEP    = $(OBJ:.o=.d)

all: $(NAME)

$(NAME): $(OBJ)
	@echo "Creating library $@."
	@ar rcs $@ $^

$(OBJDIR)/%.o: %.c
	@mkdir -p $(dir $@)
	@$(CC) -c $(CFLAGS) $< -o $@

clean:
	@echo "Removing object files."
	@rm -rf $(OBJDIR)

fclean: clean
	@echo "Removing libft library."
	@rm -f $(NAME)

re: fclean all

.PHONY: all clean fclean re

-include $(DEP)
