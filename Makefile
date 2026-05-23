MAKEFLAGS += --no-print-directory

CC     = cc
CFLAGS = -Wall -Wextra -Werror -MMD -MP
NAME   = minishell

BUILTINS_DIR  = ./builtins
GRAMMAR_DIR   = ./grammar
EXPANSION_DIR = ./expansion
EXECUTOR_DIR  = ./executor
STRVEC_DIR    = ./strvec

SRC = minishell.c                                \
		signals.c                                    \
		signals2.c                                   \
		shell.c                                      \
		safe_wrappers.c                              \
		safe_wrappers_2.c                            \
		cmd_resolve.c                                \
		cmd_resolve_utils.c                          \
		here.c                                       \
		fancy_prompt.c                               \
		shlvl.c                                      \
		free_ast.c                                   \
		$(STRVEC_DIR)/strvec.c                       \
		$(STRVEC_DIR)/strvec_op.c                    \
		$(BUILTINS_DIR)/env.c                        \
		$(BUILTINS_DIR)/echo.c                       \
		$(BUILTINS_DIR)/utils.c                      \
		$(BUILTINS_DIR)/pwd.c                        \
		$(BUILTINS_DIR)/cd.c                         \
		$(BUILTINS_DIR)/cd_error.c                   \
		$(BUILTINS_DIR)/canonical_path.c             \
		$(BUILTINS_DIR)/reconstruct_path.c           \
		$(BUILTINS_DIR)/unset.c                      \
		$(BUILTINS_DIR)/export.c                     \
		$(BUILTINS_DIR)/exit.c                       \
		$(BUILTINS_DIR)/default_path.c               \
		$(EXECUTOR_DIR)/exec.c                       \
		$(EXPANSION_DIR)/variable_expansion.c        \
		$(EXPANSION_DIR)/field_splitting.c           \
		$(EXPANSION_DIR)/filename_expansion.c        \
		$(EXPANSION_DIR)/quote_removal.c             \
		$(EXPANSION_DIR)/variable_expansion_append.c \
		$(EXPANSION_DIR)/pattern_match.c             \
		$(EXPANSION_DIR)/pattern_match_utils.c       \
		$(EXPANSION_DIR)/split_helpers.c             \
		$(GRAMMAR_DIR)/token.c                       \
		$(GRAMMAR_DIR)/lexer.c                       \
		$(GRAMMAR_DIR)/validator.c                   \
		$(GRAMMAR_DIR)/validator_utils.c             \
		$(GRAMMAR_DIR)/command_formatter.c           \
		$(GRAMMAR_DIR)/parser.c                      \
		$(GRAMMAR_DIR)/lexer_helpers.c               \
		$(GRAMMAR_DIR)/skip_empty_vars.c             \
		$(GRAMMAR_DIR)/cf_utils.c                    \
		$(EXECUTOR_DIR)/open_file.c                  \
		$(EXECUTOR_DIR)/handle_redir.c               \
		$(EXECUTOR_DIR)/check_access.c               \
		$(EXECUTOR_DIR)/apply_redir.c                \
		$(EXECUTOR_DIR)/exec_cmd_ex_helpers.c        \
		$(EXECUTOR_DIR)/exec_pipe_utils.c            \
		$(EXECUTOR_DIR)/exec_pipe_helpers.c          \
		$(EXECUTOR_DIR)/exec_cmd_bi_helpers.c        \
		$(EXECUTOR_DIR)/exec_entry.c                 \
		$(EXECUTOR_DIR)/heredoc_file.c               \
		$(EXECUTOR_DIR)/io_error.c                   \
		$(EXECUTOR_DIR)/exec_pipe_utils2.c           \
		$(EXECUTOR_DIR)/exec_utils.c

OBJDIR = obj
OBJ    = $(SRC:%.c=$(OBJDIR)/%.o)
DEP    = $(OBJ:.o=.d)

LIBFTDIR = ./libft
LIBFT = $(LIBFTDIR)/libft.a

READLINE_PREFIX = $(shell brew --prefix readline 2>/dev/null)
LDFLAGS  = -L$(LIBFTDIR) $(if $(READLINE_PREFIX),-L$(READLINE_PREFIX)/lib) -lft -lreadline
INCLUDES = -I$(LIBFTDIR) $(if $(READLINE_PREFIX),-I$(READLINE_PREFIX)/include)

all: $(NAME)

$(LIBFT):
	@$(MAKE) -s -C $(LIBFTDIR)

$(NAME): $(LIBFT) $(OBJ)
	@echo "Linking $@"
	@$(CC) $(OBJ) $(LDFLAGS) -o $@

$(OBJDIR)/%.o: %.c
	@mkdir -p $(dir $@)
	@$(CC) -c $(CFLAGS) $(INCLUDES) $< -o $@

clean:
	@echo "Removing objects"
	@rm -rf $(OBJDIR)

fclean: clean
	@echo "Removing binaries and libft"
	@rm -f $(NAME)
	@$(MAKE) fclean -s -C $(LIBFTDIR)

re: fclean all

.PHONY: all fclean re clean

-include $(DEP)
