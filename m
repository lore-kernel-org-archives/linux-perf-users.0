Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796703960;
	b=FybDOLLqcgpa6z8vLQiZ0iTISw/E4MJu7emGSlsT/we/frPCb28T9dzBHLmksUFhPDCd
	 gSpdUNUEfLwOfo0NExsM/+Q/yXeAiRXxEURMKBHedGqUchVjq1pM36qhAjqFZ1r3YGhsL
	 j+2vFZjODBSYjx/2X+txrIB/ceHHpcHVNc7d6luruKh5kg2YsvByFeYKKNGfJFLtLo06P
	 wVqX9XOTY0CBRKQ/ym36Y1SPov3DSSy4zNeO4QqCb014WipPR8dqwJ3Vft/61FOzUJQA4
	 LR4ZsSx2J7v2BKPVdttOKcj0BHO51TlsyBlohC4mP4ctpK5oiamME2k8+l3OTS896sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ucaWGjfB8aZpiHmVIRgYih5bjwxJO1O2fNxm98kYWr0=;
	b=4ib+djWVV3HRz6ylVadbSUkS3/l/nqKWf9srrJd8qw4n6wK+zlUovv4UDuwMcqbI94Wt
	 7x1QQm6Z1eJV1kqlQ9jLWzDFL+PANLGq4StwUjtT0Me8WP6Hx3utk6z7IBiIRPd9b5uJ5
	 /yK1R5VuFpW0i9YzqeweI8U1O4AtdI13L5K7xgnOWyskj0GmAVv+e0asGDIzrtByX4B1J
	 4zzjT3Be7C+Aeqhlc6kqFggIJHr26iRUQKVl5UKBxkuMrz03dgIU0d8Qk86afA3vx6GwJ
	 ezL8kRbVx8FLk51eDW2kc6Ty/UHalS9mIHHxUIOsos3dxB19ZXdERNKySubGZPB1SAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvhTL8AO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05EB4606A336
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 04:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05EB4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvhTL8AO
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4bd734cf350so2359700fac.1
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 20:25:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703959; cv=none;
        d=google.com; s=arc-20260327;
        b=NXZoxdssIxTwJeFQODVI5QRG1iOyxim4LnOqTNtR+GFZ0KheKbLNhGm+lfV/L1a1Zp
         7Scr2VwYqYuJfXxq0fQOxrx5OZrOV3J5CUZnY702Z4cgzXmmpWkh0knC/f1m7TdVp6kd
         Vo/eVjoA4UYQRgHYJSOCxihX7abSwMtT+U89ivjL28JNv/ALcopERj9VO+VeDCuQWp54
         ynYwgFCslKNEf06oMklharuq6Ci122grPVW7mi80ChXE+G8wAJcurUsR3ekrPnMZyYmf
         wf7WRUXfTeWD63mbThSxT+aSJJapQI3zIwVz/EZXGwuZhY/GDR5t3BzTgz+IT7mm5Dzi
         o4Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ucaWGjfB8aZpiHmVIRgYih5bjwxJO1O2fNxm98kYWr0=;
        fh=0VBimCyafDMzxLkvyGOw9VeJXHqYqpS3+Yq0y/cr4sg=;
        b=hWDqIitHjNNWvtpifwMjFXmZkZN8Gxl+jOm/xyteIIAr4IwAo2pkKqmFFDCCR6XjEZ
         WsdXPEfmdPRq/LfAytLg88vPdhVc0gDEvjIHgi5/+SQHh64Qc6V8lQuwp2lu4sxYlzV9
         khKTpInmuwYGlAYwTU/mTx7NL4Bx4y7oxiw2Tp7r7jynPPt1rOmF8kTCgOVErCrnTWe0
         uj2vHczmI/Ilh/v0rsl8qL/3JVy54jUf/j7RvNXheKJq9gTPyLexmFHoATp7p90GNcOI
         EZOJnB9tPT3G2hMLL+RBUGP0hIH0K6vOG5Usw03e9pmqGC5begrSha9798UVlBN9g2dn
         6izw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703959; x=1797308759; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ucaWGjfB8aZpiHmVIRgYih5bjwxJO1O2fNxm98kYWr0=;
        b=IvhTL8AO9QjGdkYp40P2a9u+Y9ewKQw/7gD9cm6qhe72TWDTuYKbbIhbTNlhG4e7Db
         GGkJihRNhQJnqJTeXALdL+CuXLMGqoGiNw4e9Czm5qeRGdZmF/9SRjd3SoFagfiZivPN
         FwgwR9Q0sIfH7tTIG7aQzxzkd/DP1OZ8F3zwGATCNi7DxIfhJlT2F530Gdk8YoB1bNMk
         ZwMcIFK8ijoFQge9HXGsAYY5F4/BWnkkaPo/4HcHST5Hk04PNllzWD/cVqF9mA4V9P4q
         uIektQOb1RbJKJkPQAUNOz30wGVqb55zquOsiTUeJ3igNeVAz6T+cixlmz9mGmV2Bs09
         SqMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703959; x=1797308759;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ucaWGjfB8aZpiHmVIRgYih5bjwxJO1O2fNxm98kYWr0=;
        b=i+CMqbfviNHlYVkPqivR5LUxEMgHck+RZ+2nECa50rkeSmiwyMh1Vqbf4LDrqQf795
         gOauejA5nc7ZRfRfDXtDzc8ShRN+A5MNQl9FRQ8PVly1SnLzcqoz7V4s8hLLZwiysHK3
         zxjIrK0FZi+fye9a4eaEmlJr57l/nwmxzjMmMAce49WzXXXDWicM5gb/VhZ332YyZ98m
         eRzn9R2kSdtFhvZZ5iNdHoiiwE6IGfHSdNO9X0fiX95xJ08J7bMcYxafP19S5prQrbhX
         oOBJlBT0W0R6kUwa9g95SxcqmQDeq1qnSROsrT+pcg3xlOr/5uXiNJ7WjC7pJRVklNBJ
         nDRg==
X-Forwarded-Encrypted: i=1; AL+hErHud8OGN786oe6i9xpnXizCNwIq0gb3ZTgYWvvsv3msar878wylDOVVHdPbW/iOwPexwdaRzrmvwkXHMURvbbHs@vger.kernel.org
X-Gm-Message-State: AB4q+uHdspcSGfs0MUfaMj9qpqlsmdCbHz7/N2ZpsJF34JZ65YM79e8n
	U1rRfbWP7n+GIub4s0xkozU4DGl61cZy1wQt9tIVwybOz1ft2DNYjOUOc23im8utIWBCfHZU/AF
	ksSoKYgHRclbcmKSkwBHfmzmaY2L6PQ==
X-Gm-Gg: AZFdTZd4KlAPmU/qJd1Y34tqNxEwr+YagkDzhGwl5ogUzAaoLeJFHk+/K/J/TVmw0IB
	bK65aqffRV6UhyaJniXoQMHZH2hkGY+IZmkHInEqYiwirOlNNqikb3xurS2USCyUXKnjA3eCHPc
	D1kzC8z+FoEpcQ6twBRc2HoogMeEbdqZPzFVASXiW2EfUdq+O19il5eYG66igHKewmtaFBFMmsF
	UbqlrfoNzLkLmMSfJaf5Vsj56xtOcqJ8FMB8Tz5HjTtADUtQUhWVzcjU2WQMt/gTbrseMgmfZHi
	3Xqpbo/QlZvl+4gvQHjCweVNqm1vT9Xh5ZXTbsOFdCj/73l2gH2lA41qyf+RSMPjhQluE8u5KRX
	MlEjoLkolHw+lAmSzzYUoeG1ZypCpUnc8Tg+u4aYa5A8rNw/iIlbJnPaU
X-Received: by 2002:a05:6808:f0b:b0:4cb:f21c:a794 with SMTP id
 5614622812f47-57f20609424mr12530461b6e.28.1796703958746; Mon, 07 Dec 2026
 20:25:58 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yy d <dangyuyan0427@gmail.com>
Date: Tue, 8 Dec 2026 12:25:43 +0800
X-Gm-Features: Aa3M54ol0Rm5cC8ypLHgEurxrbs0EeVWELkY85wS8_viR8fapOkjc_khnJezqEk
Message-ID: <CADCevRa+3A-b9_Ws1qzaXBpzpC5+o_ZbJ4MxUcK5GJ=3w8XYhg@mail.gmail.com>
Subject: [BUG] perf/core: refcount_t underflow / UAF in detach_task_ctx_data()
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, aisec@cuc.edu.cn
Content-Type: text/plain; charset="UTF-8"

Hi perf/core maintainers,

While fuzzing upstream Linux v7.4-rc6 with Syzkaller, we hit a reliably
reproducible refcount_t underflow / use-after-free triggering a kernel BUG
in detach_task_ctx_data() (kernel/events/core.c:5590).

The issue reproduces within ~2 seconds on a clean v7.4-rc6 kernel
(292ac9b693fa "Linux 7.4-rc6"), and the affected code in
kernel/events/core.c is identical and still unfixed in linux-next
(next-20261204, 29beb21c21ad).

---
1. Crash report (Linux 7.4.0-rc6, commit 292ac9b693fa)
---

refcount_t: underflow; use-after-free.
------------[ cut here ]------------
kernel BUG at lib/refcount.c:37!
Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
CPU: 0 UID: 0 PID: 25207 Comm: syz.2.4259 Not tainted 7.4.0-rc6 #1 PREEMPT(full)
Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
RIP: 0010:refcount_warn_saturate+0xb6/0x110 lib/refcount.c:37
Call Trace:
 <TASK>
 __refcount_sub_and_test include/linux/refcount.h:400 [inline]
 __refcount_dec_and_test include/linux/refcount.h:432 [inline]
 refcount_dec_and_test include/linux/refcount.h:450 [inline]
 detach_task_ctx_data+0x3ee/0x490 kernel/events/core.c:5590
 __detach_global_ctx_data+0x272/0x470 kernel/events/core.c:5613
 detach_global_ctx_data kernel/events/core.c:5629 [inline]
 detach_perf_ctx_data kernel/events/core.c:5642 [inline]
 __free_event+0xa04/0xc20 kernel/events/core.c:5807
 __free___free_event kernel/events/core.c:5850 [inline]
 perf_event_alloc.part.0+0x1ce4/0x4c50 kernel/events/core.c:13554
 perf_event_alloc kernel/events/core.c:14101 [inline]
 __do_sys_perf_event_open+0x71d/0x2ce0 kernel/events/core.c:14212
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x128/0x790 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

---
2. Root cause analysis (kernel/events/core.c)
---

(a) Race between perf_event_exit_task() and __detach_global_ctx_data():

In perf_event_exit_task() (lines 14925-14932), an exiting task detaches its
global perf_ctx_data without holding global_ctx_data_rwsem and without
clearing cd->global:

    /*
     * Detach the perf_ctx_data for the system-wide event.
     *
     * Done without holding global_ctx_data_rwsem; typically
     * attach_global_ctx_data() will skip over this task, but otherwise
     * attach_task_ctx_data() will observe PF_EXITING.
     */
    detach_task_ctx_data(task);

Concurrently, when the last global event is torn down (e.g., via
perf_event_alloc() error unwind -> __free_event() -> detach_perf_ctx_data()
-> detach_global_ctx_data() -> __detach_global_ctx_data() at lines
5603-5616):

    for_each_process_thread(g, p) {
        cd = rcu_dereference(p->perf_ctx_data);
        if (cd && cd->global) {
            cd->global = 0;
            detach_task_ctx_data(p);
        }
    }

Because perf_event_exit_task() neither synchronizes with
__detach_global_ctx_data() nor atomically clears cd->global, both paths can
observe the same p->perf_ctx_data (with cd->global == 1) and both invoke
detach_task_ctx_data(p) for the single global reference, causing a
double-decrement of cd->refcount -> refcount_t underflow / UAF.

(b) Premature cd->global = 1 in attach_global_ctx_data() (lines 5528-5533):

    cd = rcu_dereference(p->perf_ctx_data);
    if (cd && !cd->global) {
        cd->global = 1;
        if (!refcount_inc_not_zero(&cd->refcount))
            cd = NULL;
    }

Here cd->global is set to 1 *before* refcount_inc_not_zero(&cd->refcount)
succeeds. If cd->refcount has already reached 0, cd->global remains 1 on
the dying object, allowing a subsequent __detach_global_ctx_data() pass to
decrement cd->refcount again.

---
3. Reproducer
---

The Syzkaller reproducer (repro.syz) runs 8 concurrent processes calling
perf_event_open() with fault injection (fail_nth: 30) while processes fork
and exit, rapidly exercising the race between perf_event_exit_task() and
perf_event_alloc() -> __free_event() -> __detach_global_ctx_data():

# {Threaded:true Repeat:true RepeatTimes:0 Procs:8 Slowdown:1 Sandbox:
SandboxArg:0}
perf_event_open(&(0x7f0000000000)={0x4, 0x80, 0x2, 0x2, 0x4, 0x9,
0x3f, 0x0, 0x8c3f, 0x0, 0x0, 0x1, 0x1, 0x1, 0x1, 0x0, 0x1, 0x1, 0x1,
0x0, 0x0, 0x0, 0x1, 0x0, 0x1, 0x0, 0x0, 0x1, 0x1, 0x0, 0x1, 0x0, 0x1,
0x1, 0x0, 0x0, 0x0, 0x1, 0x0, 0x1, 0x0, 0x1, 0x1, 0x0, 0x1, 0x0, 0x0,
0x0, 0x8, 0x0, @perf_config_ext={0x4}, 0x48c6, 0x6, 0x4, 0x4, 0x8,
0x8, 0xe26, 0x0, 0x10, 0x0, 0x1}, 0xffffffffffffffff, 0x2,
0xffffffffffffffff, 0x0) (fail_nth: 30)

The standalone C reproducer (repro.c) and kernel .config are attached.
Please let us know if you need any further logs or testing of a fix patch.


---
4. C  reproducer:
---

// autogenerated by syzkaller (https://github.com/google/syzkaller)

#define _GNU_SOURCE

#include <dirent.h>
#include <endian.h>
#include <errno.h>
#include <fcntl.h>
#include <pthread.h>
#include <signal.h>
#include <stdarg.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/prctl.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <time.h>
#include <unistd.h>

#include <linux/futex.h>

static unsigned long long procid;

static void sleep_ms(uint64_t ms)
{
usleep(ms * 1000);
}

static uint64_t current_time_ms(void)
{
struct timespec ts;
if (clock_gettime(CLOCK_MONOTONIC, &ts))
exit(1);
return (uint64_t)ts.tv_sec * 1000 + (uint64_t)ts.tv_nsec / 1000000;
}

static void thread_start(void* (*fn)(void*), void* arg)
{
pthread_t th;
pthread_attr_t attr;
pthread_attr_init(&attr);
pthread_attr_setstacksize(&attr, 128 << 10);
int i = 0;
for (; i < 100; i++) {
if (pthread_create(&th, &attr, fn, arg) == 0) {
pthread_attr_destroy(&attr);
return;
}
if (errno == EAGAIN) {
usleep(50);
continue;
}
break;
}
exit(1);
}

#define BITMASK(bf_off,bf_len) (((1ull << (bf_len)) - 1) << (bf_off))
#define STORE_BY_BITMASK(type,htobe,addr,val,bf_off,bf_len)
*(type*)(addr) = htobe((htobe(*(type*)(addr)) & ~BITMASK((bf_off),
(bf_len))) | (((type)(val) << (bf_off)) & BITMASK((bf_off),
(bf_len))))

typedef struct {
int state;
} event_t;

static void event_init(event_t* ev)
{
ev->state = 0;
}

static void event_reset(event_t* ev)
{
ev->state = 0;
}

static void event_set(event_t* ev)
{
if (ev->state)
exit(1);
__atomic_store_n(&ev->state, 1, __ATOMIC_RELEASE);
syscall(SYS_futex, &ev->state, FUTEX_WAKE | FUTEX_PRIVATE_FLAG, 1000000);
}

static void event_wait(event_t* ev)
{
while (!__atomic_load_n(&ev->state, __ATOMIC_ACQUIRE))
syscall(SYS_futex, &ev->state, FUTEX_WAIT | FUTEX_PRIVATE_FLAG, 0, 0);
}

static int event_isset(event_t* ev)
{
return __atomic_load_n(&ev->state, __ATOMIC_ACQUIRE);
}

static int event_timedwait(event_t* ev, uint64_t timeout)
{
uint64_t start = current_time_ms();
uint64_t now = start;
for (;;) {
uint64_t remain = timeout - (now - start);
struct timespec ts;
ts.tv_sec = remain / 1000;
ts.tv_nsec = (remain % 1000) * 1000 * 1000;
syscall(SYS_futex, &ev->state, FUTEX_WAIT | FUTEX_PRIVATE_FLAG, 0, &ts);
if (__atomic_load_n(&ev->state, __ATOMIC_ACQUIRE))
return 1;
now = current_time_ms();
if (now - start > timeout)
return 0;
}
}

static bool write_file(const char* file, const char* what, ...)
{
char buf[1024];
va_list args;
va_start(args, what);
vsnprintf(buf, sizeof(buf), what, args);
va_end(args);
buf[sizeof(buf) - 1] = 0;
int len = strlen(buf);
int fd = open(file, O_WRONLY | O_CLOEXEC);
if (fd == -1)
return false;
if (write(fd, buf, len) != len) {
int err = errno;
close(fd);
errno = err;
return false;
}
close(fd);
return true;
}

static int inject_fault(int nth)
{
int fd;
fd = open("/proc/thread-self/fail-nth", O_RDWR);
if (fd == -1)
exit(1);
char buf[16];
sprintf(buf, "%d", nth);
if (write(fd, buf, strlen(buf)) != (ssize_t)strlen(buf))
exit(1);
return fd;
}

static void kill_and_wait(int pid, int* status)
{
kill(-pid, SIGKILL);
kill(pid, SIGKILL);
for (int i = 0; i < 100; i++) {
if (waitpid(-1, status, WNOHANG | __WALL) == pid)
return;
usleep(1000);
}
DIR* dir = opendir("/sys/fs/fuse/connections");
if (dir) {
for (;;) {
struct dirent* ent = readdir(dir);
if (!ent)
break;
if (strcmp(ent->d_name, ".") == 0 || strcmp(ent->d_name, "..") == 0)
continue;
char abort[300];
snprintf(abort, sizeof(abort), "/sys/fs/fuse/connections/%s/abort",
ent->d_name);
int fd = open(abort, O_WRONLY);
if (fd == -1) {
continue;
}
if (write(fd, abort, 1) < 0) {
}
close(fd);
}
closedir(dir);
} else {
}
while (waitpid(-1, status, __WALL) != pid) {
}
}

static void setup_test()
{
prctl(PR_SET_PDEATHSIG, SIGKILL, 0, 0, 0);
setpgrp();
write_file("/proc/self/oom_score_adj", "1000");
}

static const char* setup_fault()
{
int fd = open("/proc/self/make-it-fail", O_WRONLY);
if (fd == -1)
return "CONFIG_FAULT_INJECTION is not enabled";
close(fd);
fd = open("/proc/thread-self/fail-nth", O_WRONLY);
if (fd == -1)
return "kernel does not have systematic fault injection support";
close(fd);
static struct {
const char* file;
const char* val;
bool fatal;
} files[] = {
   {"/sys/kernel/debug/failslab/ignore-gfp-wait", "N", true},
   {"/sys/kernel/debug/fail_futex/ignore-private", "N", false},
   {"/sys/kernel/debug/fail_page_alloc/ignore-gfp-highmem", "N", false},
   {"/sys/kernel/debug/fail_page_alloc/ignore-gfp-wait", "N", false},
   {"/sys/kernel/debug/fail_page_alloc/min-order", "0", false},
};
unsigned i;
for (i = 0; i < sizeof(files) / sizeof(files[0]); i++) {
if (!write_file(files[i].file, files[i].val)) {
if (files[i].fatal)
return "failed to write fault injection file";
}
}
return NULL;
}

struct thread_t {
int created, call;
event_t ready, done;
};

static struct thread_t threads[16];
static void execute_call(int call);
static int running;

static void* thr(void* arg)
{
struct thread_t* th = (struct thread_t*)arg;
for (;;) {
event_wait(&th->ready);
event_reset(&th->ready);
execute_call(th->call);
__atomic_fetch_sub(&running, 1, __ATOMIC_RELAXED);
event_set(&th->done);
}
return 0;
}

static void execute_one(void)
{
if (write(1, "executing program\n", sizeof("executing program\n") - 1)) {
}
int i, call, thread;
for (call = 0; call < 1; call++) {
for (thread = 0; thread < (int)(sizeof(threads) / sizeof(threads[0]));
thread++) {
struct thread_t* th = &threads[thread];
if (!th->created) {
th->created = 1;
event_init(&th->ready);
event_init(&th->done);
event_set(&th->done);
thread_start(thr, th);
}
if (!event_isset(&th->done))
continue;
event_reset(&th->done);
th->call = call;
__atomic_fetch_add(&running, 1, __ATOMIC_RELAXED);
event_set(&th->ready);
event_timedwait(&th->done, 50);
break;
}
}
for (i = 0; i < 100 && __atomic_load_n(&running, __ATOMIC_RELAXED); i++)
sleep_ms(1);
}

static void execute_one(void);

#define WAIT_FLAGS __WALL

static void loop(void)
{
int iter = 0;
for (;; iter++) {
int pid = fork();
if (pid < 0)
exit(1);
if (pid == 0) {
setup_test();
execute_one();
exit(0);
}
int status = 0;
uint64_t start = current_time_ms();
for (;;) {
sleep_ms(10);
if (waitpid(-1, &status, WNOHANG | WAIT_FLAGS) == pid)
break;
if (current_time_ms() - start < 5000)
continue;
kill_and_wait(pid, &status);
break;
}
}
}

void execute_call(int call)
{
switch (call) {
case 0:
*(uint32_t*)0x200000000000 = 4;
*(uint32_t*)0x200000000004 = 0x80;
*(uint8_t*)0x200000000008 = 2;
*(uint8_t*)0x200000000009 = 2;
*(uint8_t*)0x20000000000a = 4;
*(uint8_t*)0x20000000000b = 9;
*(uint32_t*)0x20000000000c = 0x3f;
*(uint64_t*)0x200000000010 = 0;
*(uint64_t*)0x200000000018 = 0x8c3f;
*(uint64_t*)0x200000000020 = 0;
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 0, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 1, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 2, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 3, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 4, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 5, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 6, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 7, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 8, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 9, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 10, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 11, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 12, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 13, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 14, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 15, 2);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 17, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 18, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 19, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 20, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 21, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 22, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 23, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 24, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 25, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 26, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 27, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 28, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 29, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 30, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 31, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 32, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 33, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 34, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 1, 35, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 36, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 37, 1);
STORE_BY_BITMASK(uint64_t, , 0x200000000028, 0, 38, 26);
*(uint32_t*)0x200000000030 = 8;
*(uint32_t*)0x200000000034 = 0;
*(uint64_t*)0x200000000038 = 4;
*(uint64_t*)0x200000000040 = 0;
*(uint64_t*)0x200000000048 = 0x48c6;
*(uint64_t*)0x200000000050 = 6;
*(uint32_t*)0x200000000058 = 4;
*(uint32_t*)0x20000000005c = 4;
*(uint64_t*)0x200000000060 = 8;
*(uint32_t*)0x200000000068 = 8;
*(uint16_t*)0x20000000006c = 0xe26;
*(uint16_t*)0x20000000006e = 0;
*(uint32_t*)0x200000000070 = 0x10;
*(uint32_t*)0x200000000074 = 0;
*(uint64_t*)0x200000000078 = 1;
inject_fault(30);
syscall(__NR_perf_event_open, /*attr=*/0x200000000000ul,
/*pid=*/(intptr_t)-1, /*cpu=*/2ul, /*group=*/(intptr_t)-1,
/*flags=*/0ul);
break;
}

}
int main(void)
{
syscall(__NR_mmap, /*addr=*/0x1ffffffff000ul, /*len=*/0x1000ul,
/*prot=*/0ul, /*flags=MAP_FIXED|MAP_ANONYMOUS|MAP_PRIVATE*/0x32ul,
/*fd=*/(intptr_t)-1, /*offset=*/0ul);
syscall(__NR_mmap, /*addr=*/0x200000000000ul, /*len=*/0x1000000ul,
/*prot=PROT_WRITE|PROT_READ|PROT_EXEC*/7ul,
/*flags=MAP_FIXED|MAP_ANONYMOUS|MAP_PRIVATE*/0x32ul,
/*fd=*/(intptr_t)-1, /*offset=*/0ul);
syscall(__NR_mmap, /*addr=*/0x200001000000ul, /*len=*/0x1000ul,
/*prot=*/0ul, /*flags=MAP_FIXED|MAP_ANONYMOUS|MAP_PRIVATE*/0x32ul,
/*fd=*/(intptr_t)-1, /*offset=*/0ul);
const char* reason;
(void)reason;
if ((reason = setup_fault()))
printf("the reproducer may not work as expected: fault injection setup
failed: %s\n", reason);
for (procid = 0; procid < 8; procid++) {
if (fork() == 0) {
loop();
}
}
sleep(1000000);
return 0;
}



Best regards,
Yuyan Dang
