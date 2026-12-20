#ifndef CTXSW_H
#define CTXSW_H

#ifndef __NR_get_ctxsw
#define __NR_get_ctxsw 548     /* samakan dengan syscall_64.tbl pada patch O9 */
#endif

struct ctxsw_info {
	unsigned long voluntary;
	unsigned long involuntary;
	unsigned long total;
	char token[16];
};

#endif
