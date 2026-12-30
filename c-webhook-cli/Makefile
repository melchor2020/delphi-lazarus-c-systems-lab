CC=gcc
CFLAGS=-Wall -Wextra -O2
LDFLAGS=-lcurl

all: n8n_chat_cli

n8n_chat_cli: n8n_chat_cli.c
	$(CC) $(CFLAGS) -o n8n_chat_cli n8n_chat_cli.c $(LDFLAGS)

clean:
	rm -f n8n_chat_cli
