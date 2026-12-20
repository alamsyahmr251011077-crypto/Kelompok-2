#define _GNU_SOURCE
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/syscall.h>
#include <unistd.h>
#include "ctxsw.h"

int main(int argc, char **argv)
{
	pid_t pid = (argc > 1) ? (pid_t)atoi(argv[1]) : getpid();
	struct ctxsw_info info;

	memset(&info, 0, sizeof(info));
	if (syscall(__NR_get_ctxsw, pid, &info) < 0) {
		fprintf(stderr, "get_ctxsw(pid=%d) gagal: %s\n", pid, strerror(errno));
		return 1;
	}
	printf("[IOTGW token %s] pid=%d voluntary=%lu involuntary=%lu total=%lu\n",
	       info.token, pid, info.voluntary, info.involuntary, info.total);
	return 0;
}
