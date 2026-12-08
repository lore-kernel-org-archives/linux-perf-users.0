Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771842;
	b=mZCfIrKtXndrlsyJWa76H8h5svsVkRhYVsTpqMXHJGIjOZQtkn7ZTiBirtEbtGpjTaHd
	 MVynHTgTbrfqXVCVpTqTuTXanluT6ijUHG1y8qYIa2VUGQzrKgwb8IO8tmyCZskAHBCGF
	 76C3HLAJx34ARJ6nNLRxRbaqcL8qe/0DbCQuha5ozO+qorZAzzZzUI3qqabUnXu80uufJ
	 gtkG0rwRJRNPTU3Fy8yWi1QQXrTCoCzOCIlD+p+5N+aULfgDlWntR9o5xtlg8o8o2VOUP
	 kssHuCsOchYfGc9lJI4DTE/WVt3v1boBTu+LD+9qqPBhvvou7PGZ6DLBxb3+dfq8OpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771842;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=LNTtw5rG2jdONMy/mKO2xgUyWR66BFNQZf+KaIcGBlQ=;
	b=TaFKMYCmcYjBEbC/Tdf18Scct5s6Ze3sbyc98+ZYemv464L5bHzO0cmUjlYcLOvXa/+y
	 QQeVoHCQwaYPULVPL9jnn7BCvNI8hl3+TbdlRPw9/glP0SWi5InIqqmi7ZkLbcCpBCo5e
	 0f9XyLNIZGaYzuR2nLf0Kxz5ooJJmwbbKXrjTPxqJY4PirSt60s3uDa2g+u/fo9vhRFnx
	 dK91OT8vFyho1jTZjb6XKWGRik7WJZKuez5mFExH05wsQi35tVrMPaCNAAbZo6sXiQnFh
	 /YdwSBVcpDpJBqrA2LjXJ+B9JPcg0wPr7/7mNmTJqCSGbPTFazY952z7ePqM/TfKhWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=v0CjO4Vt;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E88606A684;
	Tue,  8 Dec 2026 23:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E88606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=v0CjO4Vt
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jkZcZ3Yc3zKm63;
	Wed, 09 Dec 2026 00:17:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796771838;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LNTtw5rG2jdONMy/mKO2xgUyWR66BFNQZf+KaIcGBlQ=;
	b=v0CjO4VtZtTBaYXDpuZYH3j6li1tnvDzzKadIex+lciCm6luMByGuoQAAoyVpp48PBWzQf
	DDbUZWer1emEMpdxPIpfPWNBnFfbP+FsnO+DdaCjbHlbvfWHjmbgYBtj+w3z6Ti39AJScz
	Wi27H8jXc9L/s+0Tf9qbQaeHliQ6lmGZ5iN4Z/8Xtmm6Mk1O2M4UxWhBIKoOSw3MEOQuTq
	jQXVRxXGla96fyYHuu0Mq8pCcAiLBTBsZVozFWgRYU/2YBAb14tmxm+4So3lA1YPSLPqi+
	PkXhutIgzQTe1+S0bbcreMkavJ/ztT36g6r7ZiQFUGBSGIO3mc3sdSg1gHn/sw==
From: Oancea Catalin <john3@mailbox.org>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [PATCH v6 4/5] perf/core: Do not start a throttled event from __perf_event_stop()
Date: Wed,  9 Dec 2026 01:17:06 +0200
Message-ID: <20261208231707.58243-5-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208231707.58243-1-john3@mailbox.org>
References: <20261208231707.58243-1-john3@mailbox.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: km7w3q4u7hzn6fa11siibwdj5km36c1h
X-MBO-RS-ID: bf53f36304083a75016

When the address filters of an event change, __perf_event_stop() stops
the event and starts it again, so that the PMU takes the new filters.
Since commit 9734e25fbf5a ("perf: Fix the throttle logic for a group")
such an event can be throttled as a member of a group, and
__perf_event_stop() starts it all the same. The event then runs while
its group is throttled, and the unthrottle starts it a second time.

Intel PT only enables tracing again in the second start, since commit
2e17bf3a469a ("perf/x86/intel/pt: Fix stop/start with no update").
CoreSight is the other PMU with address filters. Judging by the code,
etm_event_start() warns when it is called for an event which runs.
That was not tested.

Leave a throttled event stopped. The unthrottle starts it, and both
PMUs read the filters when they start an event.

Tested with Intel PT on a Core i7-14700T: a PT leader with an address
filter and a cycles sibling which is throttled at every tick, for 10
seconds. With PERF_EVENT_IOC_SET_FILTER called on the leader in a loop
it wrote 15.5 GB of trace without the fix and 1.3 MB with it. Without
the loop it writes 2.2 MB.

An AI coding assistant (Claude Code) was used in the analysis and in
writing the patch.

Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Signed-off-by: Oancea Catalin <john3@mailbox.org>
Cc: stable@vger.kernel.org
---
New in v6.

The numbers of the changelog are from ptflt.c below, on 292ac9b693fa,
bare metal, with perf_event_max_sample_rate at 100 and a cycles period
of 2000 ("ptflt 4 10 2000 0 0 4" and "ptflt 4 10 2000 1 0 4", as
root). "Without the fix" is mainline; patches 1 to 3 give the same
(15.4 GB). There was no kernel warning in any run, also with the AUX
area in snapshot mode. Without a throttle (period 20000000, default
limit) the loop gives 15.4 GB with the fix and 15.6 GB without: an
event which is not throttled is restarted as before. As uid 65534
with perf_event_paranoid at 2 the throttled runs give the same:
15.2 GB without the fix, 1.1 MB with it.

A filter which is set while the group is throttled still takes
effect. With the fix and a cycles period of 200000, a filter over the
code of the traced task and one over a page which is never executed
were set in turn every 500 ms ("ptflt 4 10 200000 2 0 4"): 179.0 MB
of trace in the phases of the first, 26 KB in those of the second.

CoreSight: the AUX output of a throttled event is closed by a fix
which is in the coresight tree,
https://lore.kernel.org/all/20261124-arm_cs_fix_throttling_oops-v1-1-3ad1dfad0159@arm.com/
With it, by the code, a start from __perf_event_stop() and then one
from the unthrottle end in WARN_ON(ctxt->event_data) in
etm_event_start(), which marks the event stopped while its source is
enabled. I have no machine with CoreSight and did not test it.

---- ptflt.c ----
// SPDX-License-Identifier: GPL-2.0
/*
 * ptflt: is an Intel PT event started while its group is throttled, when its
 * address filter is set again (PERF_EVENT_IOC_SET_FILTER ->
 * perf_event_addr_filters_apply() -> perf_event_stop(event, 1) ->
 * __perf_event_stop(), which stops the event and starts it again)?
 *
 * A child task, pinned to <cpu>, calls a small function in a loop.  On it:
 *   L  leader: intel_pt, user space only, with an address filter which covers
 *      this binary; AUX area mapped read-write (0) or read-only = snapshot
 *      mode (1)
 *   S  sibling: cycles, sample_period <period>, no ring buffer
 * Run with one sample per tick (kernel.perf_event_max_sample_rate=100): S
 * reaches the limit at its first overflow after every tick, so the group is
 * throttled nearly all the time, and L with it.
 *
 * mode 0: the parent only drains the AUX area.
 * mode 1: the parent also sets the filter of L again in a loop.  A PT event
 *         which is stopped and started writes an AUX record, so the number
 *         of AUX records says how many of the calls started the event.
 * mode 2: every 500 ms the parent sets another filter, in turn one over the
 *         text of this binary (A) and one over its first page, which is
 *         never executed (B).  The trace data of the A and the B phases are
 *         counted apart: does a filter which is set while the group is
 *         throttled take effect?
 *
 * Traces user space of an own child only.
 *
 * usage: ptflt <cpu> <seconds> <period> <mode> <snapshot> [cycles pmu type]
 */
#define _GNU_SOURCE
#include <linux/perf_event.h>
#include <sys/syscall.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <limits.h>
#include <sched.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>

#define PAGES 64
#define AUX_PAGES 1024

static size_t psz;
static uint64_t rec_aux, rec_itrace, throttle, unthrottle, lost, truncated;

static uint64_t now_ns(void)
{
	struct timespec ts;

	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec * 1000000000ull + ts.tv_nsec;
}

static void ring_drain(char *base)
{
	struct perf_event_mmap_page *mp = (void *)base;
	uint64_t head = __atomic_load_n(&mp->data_head, __ATOMIC_ACQUIRE);
	uint64_t tail = mp->data_tail;

	while (tail < head) {
		struct perf_event_header *hd;
		char buf[64];
		size_t off = tail % (PAGES * psz), k;

		for (k = 0; k < sizeof(buf); k++)
			buf[k] = base[psz + (off + k) % (PAGES * psz)];
		hd = (void *)buf;
		if (!hd->size)
			break;
		switch (hd->type) {
		case PERF_RECORD_THROTTLE: throttle++; break;
		case PERF_RECORD_UNTHROTTLE: unthrottle++; break;
		case PERF_RECORD_LOST: lost++; break;
		case PERF_RECORD_ITRACE_START: rec_itrace++; break;
		case PERF_RECORD_AUX: {
			/* header, aux_offset, aux_size, flags */
			uint64_t flags;

			memcpy(&flags, buf + sizeof(*hd) + 16, sizeof(flags));
			rec_aux++;
			if (flags & PERF_AUX_FLAG_TRUNCATED)
				truncated++;
			break;
		}
		}
		tail += hd->size;
	}
	__atomic_store_n(&mp->data_tail, tail, __ATOMIC_RELEASE);
}

static __attribute__((noinline)) uint64_t step(uint64_t x)
{
	return x * 3 + 1;
}

/* file offset and size of the executable mapping of <exe> in this process */
static int text_map(const char *exe, unsigned long *off, unsigned long *size)
{
	FILE *f = fopen("/proc/self/maps", "r");
	char line[PATH_MAX + 128], perms[8], path[PATH_MAX];
	unsigned long a, b, o;
	int ret = -1;

	if (!f)
		return -1;
	while (fgets(line, sizeof(line), f)) {
		path[0] = 0;
		if (sscanf(line, "%lx-%lx %7s %lx %*s %*s %s", &a, &b, perms, &o, path) < 4)
			continue;
		if (perms[2] == 'x' && !strcmp(path, exe)) {
			*off = o;
			*size = b - a;
			ret = 0;
			break;
		}
	}
	fclose(f);
	return ret;
}

static int sysfs_int(const char *path)
{
	FILE *f = fopen(path, "r");
	int v = -1;

	if (f) {
		if (fscanf(f, "%d", &v) != 1)
			v = -1;
		fclose(f);
	}
	return v;
}

int main(int argc, char **argv)
{
	struct perf_event_attr l, s;
	struct perf_event_mmap_page *mp;
	char exe[PATH_MAX], flt[2][PATH_MAX + 64];
	uint64_t end, calls = 0, errs = 0, aux_bytes = 0, last_head = 0, head;
	uint64_t phase_end = 0, phase_bytes[2] = { 0, 0 };
	unsigned long toff, tsize;
	int phase = 1;
	int cpu, secs, mode, snap, pt_type, cyc_type, fl, fs, pfd[2];
	char *base, *aux;
	struct stat st;
	cpu_set_t set;
	ssize_t n;
	pid_t pid;

	if (argc < 6) {
		fprintf(stderr, "usage: ptflt <cpu> <seconds> <period> <mode> <snapshot> [cycles pmu type]\n");
		return 2;
	}
	cpu = atoi(argv[1]);
	secs = atoi(argv[2]);
	mode = atoi(argv[4]);
	snap = atoi(argv[5]);
	cyc_type = argc > 6 ? atoi(argv[6]) : PERF_TYPE_HARDWARE;
	psz = sysconf(_SC_PAGESIZE);
	pt_type = sysfs_int("/sys/bus/event_source/devices/intel_pt/type");
	if (pt_type < 0) {
		fprintf(stderr, "no intel_pt PMU\n");
		return 1;
	}
	n = readlink("/proc/self/exe", exe, sizeof(exe) - 1);
	if (n < 0 || stat("/proc/self/exe", &st)) {
		perror("/proc/self/exe");
		return 1;
	}
	exe[n] = 0;
	/*
	 * The kernel fits a file filter to the first mapping of the file
	 * which it overlaps, so start at the text mapping.
	 */
	if (text_map(exe, &toff, &tsize)) {
		fprintf(stderr, "no text mapping of %s\n", exe);
		return 1;
	}
	snprintf(flt[0], sizeof(flt[0]), "filter 0x%lx/0x%lx@%s", toff, tsize, exe);
	if (mode == 2)
		snprintf(flt[1], sizeof(flt[1]), "filter 0x0/0x%lx@%s", (unsigned long)psz, exe);
	else
		snprintf(flt[1], sizeof(flt[1]), "filter 0x%lx/0x%lx@%s", toff, tsize - 16, exe);

	if (pipe(pfd)) {
		perror("pipe");
		return 1;
	}
	pid = fork();
	if (pid == 0) {
		volatile uint64_t sink = 0;
		char c;

		CPU_ZERO(&set);
		CPU_SET(cpu, &set);
		sched_setaffinity(0, sizeof(set), &set);
		close(pfd[1]);
		if (read(pfd[0], &c, 1) != 1)
			_exit(1);
		/* calls and returns, so that PT has something to write */
		for (;;)
			sink = step(sink);
	}
	close(pfd[0]);

	memset(&l, 0, sizeof(l));
	l.size = sizeof(l);
	l.type = pt_type;
	l.exclude_kernel = 1;
	l.exclude_hv = 1;
	l.disabled = 1;
	memset(&s, 0, sizeof(s));
	s.size = sizeof(s);
	s.type = cyc_type;
	s.config = cyc_type == PERF_TYPE_HARDWARE ? PERF_COUNT_HW_CPU_CYCLES : 0x3c;
	s.sample_period = strtoull(argv[3], NULL, 0);
	s.sample_type = PERF_SAMPLE_IP;
	s.exclude_kernel = 1;
	s.exclude_hv = 1;

	fl = syscall(SYS_perf_event_open, &l, pid, -1, -1, 0);
	fs = fl < 0 ? -1 : syscall(SYS_perf_event_open, &s, pid, -1, fl, 0);
	if (fl < 0 || fs < 0) {
		perror("perf_event_open");
		kill(pid, SIGKILL);
		return 1;
	}
	base = mmap(NULL, (PAGES + 1) * psz, PROT_READ | PROT_WRITE, MAP_SHARED, fl, 0);
	if (base == MAP_FAILED) {
		perror("mmap");
		kill(pid, SIGKILL);
		return 1;
	}
	mp = (void *)base;
	mp->aux_offset = (PAGES + 1) * psz;
	mp->aux_size = AUX_PAGES * psz;
	aux = mmap(NULL, mp->aux_size, snap ? PROT_READ : PROT_READ | PROT_WRITE,
		   MAP_SHARED, fl, mp->aux_offset);
	if (aux == MAP_FAILED) {
		perror("mmap aux");
		kill(pid, SIGKILL);
		return 1;
	}
	if (ioctl(fl, PERF_EVENT_IOC_SET_FILTER, flt[0])) {
		perror("PERF_EVENT_IOC_SET_FILTER");
		kill(pid, SIGKILL);
		return 1;
	}
	ioctl(fl, PERF_EVENT_IOC_ENABLE, PERF_IOC_FLAG_GROUP);
	if (write(pfd[1], "x", 1) != 1)
		return 1;

	end = now_ns() + secs * 1000000000ull;
	while (now_ns() < end) {
		if (mode == 1) {
			if (ioctl(fl, PERF_EVENT_IOC_SET_FILTER, flt[calls & 1]))
				errs++;
			calls++;
		} else if (mode == 2 && now_ns() >= phase_end) {
			phase = !phase;
			if (ioctl(fl, PERF_EVENT_IOC_SET_FILTER, flt[phase]))
				errs++;
			calls++;
			phase_end = now_ns() + 500000000ull;
		} else {
			usleep(200);
		}
		head = __atomic_load_n(&mp->aux_head, __ATOMIC_ACQUIRE);
		if (head != last_head) {
			aux_bytes += head - last_head;
			phase_bytes[phase] += head - last_head;
			last_head = head;
			if (!snap)
				__atomic_store_n(&mp->aux_tail, head, __ATOMIC_RELEASE);
		}
		if (!(calls & 63) || mode != 1)
			ring_drain(base);
	}
	ioctl(fl, PERF_EVENT_IOC_DISABLE, PERF_IOC_FLAG_GROUP);
	head = __atomic_load_n(&mp->aux_head, __ATOMIC_ACQUIRE);
	aux_bytes += head - last_head;
	ring_drain(base);
	kill(pid, SIGKILL);
	waitpid(pid, NULL, 0);

	if (mode == 2)
		printf("aux_bytes_filter_A=%llu aux_bytes_filter_B=%llu ",
		       (unsigned long long)phase_bytes[0],
		       (unsigned long long)phase_bytes[1]);
	printf("mode=%d snapshot=%d period=%s secs=%d filter_calls=%llu errors=%llu aux_bytes=%llu AUX_records=%llu truncated=%llu ITRACE_START=%llu throttle=%llu unthrottle=%llu lost=%llu\n",
	       mode, snap, argv[3], secs, (unsigned long long)calls,
	       (unsigned long long)errs, (unsigned long long)aux_bytes,
	       (unsigned long long)rec_aux, (unsigned long long)truncated,
	       (unsigned long long)rec_itrace, (unsigned long long)throttle,
	       (unsigned long long)unthrottle, (unsigned long long)lost);
	return 0;
}
---- end of ptflt.c ----

 kernel/events/core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index b09bde73d36f..d8260173a426 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -3454,8 +3454,11 @@ static int __perf_event_stop(void *info)
 	 *
 	 * Since this is happening on an event-local CPU, no trace is lost
 	 * while restarting.
+	 *
+	 * A throttled event stays stopped. The unthrottle starts it, and
+	 * that start picks up the new filters.
 	 */
-	if (sd->restart)
+	if (sd->restart && !READ_ONCE(event->hw.throttled))
 		event->pmu->start(event, 0);
 
 	return 0;
-- 
2.56.1

