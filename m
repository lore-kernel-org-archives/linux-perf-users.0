Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771839;
	b=dpybF3laZSNDL+KrVB+C2uC76jtKlGDI+1sYRA08ZLT8zDoITTD+ERJYGqitDD9UWZO4
	 QX8NCxz28uqcMmihsnloAVJL7l2fWDtRO0hJhtBy1L8fKWTE/5cMJvJZ39Eo9yZc0WK1y
	 imS2U40hTUVPPv35RguRmLrlZwkZvmNoYnoj27E+SfUNOv8gwu5tcINW5sHhK2q0ClvLJ
	 2OC43kggbTknfgf8NsZ4mlgmbQAz/IeJpaLXy2onxcn6hB1sBbchPPwC6pUGvYV+8TLm+
	 RusPNm5bkvExB8eHIaNs9qnwZWBazOSpbbIoBhXIt1NS6vqSaYxwuRmLsCV9lfaKLCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771839;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=gaUFmi9F7bJ7eZUzUGOetKFa8pfkqPzJyDB0bX6v4/Y=;
	b=tBiu0cEch0tWLPEHWc5KBkR24OdXJQUs0UlMdLaH7x3K/ZZXYfsTqH+07arrNwTcozFh
	 VQL68WjD7swTBOMLE4gvEuWP3ZeM691Pj1aWtVQgzLuNu1Sv2nOlYhUOTYoEHsgxHL5Nc
	 1Pp3ekJ6wAnHNEhdKj1ysf0TFNXCukOKb2j/+Z8v9dkwiEVNAvLjinAIn3CW3TgNwCK2A
	 1+21UCdvm0k2l0sqUww4ttXB8qOH/h2NPdbHejLJ8V6orSqbo37JUCL4v2EkxcG7SThRc
	 V3BaHw4+K4udbyeONjJ59o5P1skUsgZR9CYmqQq5ZLuKoVWUHPBIhvpiY2wygqys0Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Q9dUQMWf;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62BA606A686;
	Tue,  8 Dec 2026 23:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62BA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=Q9dUQMWf
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jkZcV5bSwzMlkn;
	Wed, 09 Dec 2026 00:17:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796771834;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gaUFmi9F7bJ7eZUzUGOetKFa8pfkqPzJyDB0bX6v4/Y=;
	b=Q9dUQMWfFi9pH2xLKCK8nuU4AKBN3Vd9DB+Qta0rEMlf+ce7h2vLBHDmmR8HgLnchjOFJC
	a1cyb8ZHvXJW9a4OAmoNGvFv6K3gmMLYzEELGuyFku6xkfJ9W3C8PWP/JP7GV+TfQXHOMq
	Pm1kO5/GuiUC8AFS8tJnOAjnEuBcrOaJJp42onS4iMn9WIsf5Mio1H873sehNfiwl9v0n+
	S2ueSh8AYipw4wioQFZkA2hhmhnLNJGV4VhUDnQwPDERtofRdMh+a/TOPV2N0iZu9X+ee1
	XASijQbz70Sc4H30FrB1q5GVaCK2gTH9wFmjEP3rjgy4xbmdoGgTYL6NKn6Dew==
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
Subject: [PATCH v6 2/5] perf/core: Throttle a group from an irq_work
Date: Wed,  9 Dec 2026 01:17:04 +0200
Message-ID: <20261208231707.58243-3-john3@mailbox.org>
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
X-MBO-RS-META: yuidr6hfcru6gduqi9e5zact9gn5jxw9
X-MBO-RS-ID: fa26b9657b53447029b

Since commit 9734e25fbf5a ("perf: Fix the throttle logic for a group")
an event which reaches the sample rate limit stops its whole group
from the overflow path. For a hardware event that is the interrupt
handler of the PMU, and the handlers do not expect that other
counters are stopped under them. The x86 ones skip a counter which is
not active any more, also when it has overflowed in the same
interrupt:

 - amd_pmu_v2_handle_irq() leaves the status bit set and warns (see
   below);
 - x86_pmu_handle_irq() notices the overflow in a later NMI, or never;
 - handle_pmi_common() acks the overflow and does not set the period
   up again, and the event delivers no samples until it is scheduled
   in again.

  New overflows for inactive PMCs: 2
  WARNING: arch/x86/events/amd/core.c:1031 at amd_pmu_v2_handle_irq+0x86e/0x9a0

An unprivileged task can trigger this with perf_event_paranoid at its
default of 2: a group of two sampling events with short periods on
the task itself, which spins in user space.

Throttle a group from an irq_work, with the PMU disabled. The event
which reached the limit asks for the irq_work and counts on until it
runs, so the events of the group still stop together.

With a short period, or with interrupts disabled, the event overflows
again before the irq_work has run, and would keep the CPU in its
handler. Stop that event at once then; the rest of its group follows
from the irq_work. An event without a group is stopped in the
overflow path as before.

A tick can come before the irq_work. It begins a new period of the
limit, so the irq_work does nothing unless its event is still at the
limit of the current period. The tick can also have used up
perf_throttled_count, so the irq_work counts the throttle again. A
request is dropped when its event is scheduled out.

The irq_work stops events while they run, not from their own
handler, which has set the next period up. The counter of a sampling
event can then be past an overflow which no handler has seen: on a
Core i7-14700T the interrupt of an overflow gets lost now and then
when the period is short, on mainline too. Started as it is, such an
event would count on without a period until it is scheduled in
again. So the irq_work stops a sampling event of a hardware PMU with
PERF_EF_UPDATE and the unthrottle starts it with PERF_EF_RELOAD, as
the tick does for an event in frequency mode. Every other event is
stopped and started as before.

A group can be throttled in part now, when one of its events was
stopped at once. So perf_event_unthrottle() starts only events which
a throttle has stopped, and the tick unthrottles a group when any of
its events is throttled, not only when its leader is.

Where an architecture has no interrupt for irq_work, the irq_work
runs from the tick, which unthrottles right after it. Throttle the
group in the overflow path there, as today. x86 is not among them:
without a local APIC it has no PMU interrupt either.

The problem was found with syzkaller. An AI coding assistant (Claude
Code) was used in the analysis and in writing the reproducer and the
patch.

Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Signed-off-by: Oancea Catalin <john3@mailbox.org>
Cc: stable@vger.kernel.org
---
New in v6. It replaces v5 2/8 to 5/8 and 8/8, and is built on the
sketch Peter sent in review of v5:
https://lore.kernel.org/all/20261207120612.GO2668564@noisy.programming.kicks-ass.net/

As in the sketch, the event which reached the limit is not stopped
in the overflow path, and the irq_work stops the group as a whole.
What differs, with the tests behind it (KVM guest on a Ryzen 9
7945HX, 292ac9b693fa, unless another machine is named):

 - An event which overflows again before the irq_work has run is
   stopped at once. With the sketch as it is, a group of a kernel
   cycles and a kernel instructions event with a period of 2000 got
   9 throttles in 8 seconds (mainline: 598), and with periods of
   1000 and 500 the guest ended in a soft lockup. Dapeng expected
   that:
   https://lore.kernel.org/all/3e78efc4-0732-4532-943c-34d92e66a003@linux.intel.com/
   With this patch periods of 2 and 1 run. With the stop taken out
   again by a test-only switch the guest no longer answers at those
   periods. Patch 5 replaces the stop for most events.
 - The irq_work throttles only if its event is still at the limit
   of the current period, and it counts the throttle again. A tick
   between the overflow and the irq_work begins a new period and
   takes the count; without a count the next tick does not look at
   the group. With the count cleared before every third group
   throttle and no second count (test-only), a group of a cpu-clock
   leader and a kernel cycles sibling got 32682 cycles
   samples in 8 seconds; with the second count, 294883.
 - A request is dropped when its event is scheduled out. The irq_work
   would run on the CPU where the event runs next, and compare with
   a period of the limit from the old one. This is from reading the
   code.
 - A sampling hardware event which the irq_work stops is stopped
   with PERF_EF_UPDATE and started with PERF_EF_RELOAD. On the
   i7-14700T a kernel cycles leader with a period of 2000 and one
   sample per tick, started as it is, now and then counted for 50 to
   250 ms without a sample: its counter had wrapped, the overflow
   bit was set in GLOBAL_STATUS, and no interrupt had come. That was
   in 14 of 57 runs of 5 seconds before the reload was added, in 2
   of 80 with it switched off again (test-only), and in none of 159
   with it. The lost interrupt is not from this series: see below.
 - The tick unthrottles a group when any of its events is marked.
   Only leaders are on the lists which the tick walks, and a sibling
   can be stopped alone now. A CPU-wide group of a counting cycles
   leader and a sched:sched_stat_runtime sibling with a period of 1,
   which overflows many times within one tick handler: with the test
   of the leader alone the sibling did not count in 79 of 80
   intervals of 100 ms. With this patch and on mainline it counted in
   all of them, also on the i7.
 - The irq_work clears pending_throttle before it looks at the
   event. The event can reach the limit again in an NMI right after,
   and that request must not be lost. With the clear at the end and
   that window forced (test-only), the tick found a group throttled
   in part with no request pending 1544 times; with the clear first,
   never.
 - The irq_work throttles before it disables. An event can reach its
   event_limit in the overflow which reaches the sample rate limit,
   and the disable schedules it out, which drops the request. A
   sibling armed with PERF_EVENT_IOC_REFRESH, one sample per tick:
   the leader got a THROTTLE record in 391 of 393 rounds, on the i7
   in 391 of 392, on mainline in 393 of 393. With the disable first
   (test-only) it is 0 of 395. The rounds without a record are
   requests which a tick overtook.
 - perf_event_throttle() sets the field of patch 1 with cmpxchg(),
   and perf_event_unthrottle() starts only marked events. With
   unmarked events started too, x86_pmu_start() warns.

An event which is stopped at once counts less than its siblings from
there to the irq_work. Patch 5 is about that, with the numbers.

The lost interrupt on the i7 is there on mainline as well. With the
same leader at the default limit, mainline takes about 121500 samples
in 3 seconds at periods of 1800 and more, and 100 to 560 at periods
from 1000 to 1600: after every sched-in the event samples a few
times, then its counter wraps and no interrupt comes until the next
sched-in. At 2000 that happens a few times in 5 seconds. I will
report it on its own.

The group throttle, the tick and PERF_EVENT_IOC_PERIOD all run with
interrupts off now, so they do not interleave. That is why v5 1/8 and
8/8 are gone. What can still come in between is an NMI. Those
windows were forced with a test-only change, 24713 cases with the
PerfMonV2 handler and 27565 with the generic one
(clearcpuid=perfmon_v2) in the guest, and 11.1 million on the i7: no
event overflowed with its mark set, the tick found no group
throttled in part without a request pending, no warning.

x86 takes the branch for !arch_irq_work_has_interrupt() only without
a local APIC. A guest booted with nolapic, a group of two cpu-clock
events, the leader reaching a limit of 5 per tick and the sibling
(period 300 us) not, 8 seconds: the sibling got 34 and 50 samples,
on mainline 43, and 26600 with the default limit. For hardware events
the branch was forced by a test-only switch: no group stayed
stopped, and a counting sibling counted exactly what its throttled
leader did. The warnings of mainline come back with it, as they
must.

The architectures which take it for real (those on the generic
asm/irq_work.h, MIPS other than Loongson64, and ARM, RISC-V and
LoongArch without SMP) keep what they do today. Only x86 was tested.

The reproducer, reduced from a syzkaller program:

---- repro.c ----
// Reproducer for "WARNING in amd_pmu_v2_handle_irq" (New overflows for inactive PMCs).
// Reduced from a program found by syzkaller.
//
// Each worker opens a group of two hardware sampling events on its own task,
// both with a short fixed period, enables them and burns CPU in user space
// for a moment, then exits. NPROC workers do this in a loop.
//
// Build: gcc -O2 -static -o repro repro.c        Run: ./repro   (stop with ^C)
#define _GNU_SOURCE
#include <linux/perf_event.h>
#include <string.h>
#include <sys/prctl.h>
#include <sys/syscall.h>
#include <sys/wait.h>
#include <unistd.h>

#define NPROC 6

static int ev(unsigned long long config, unsigned long long period, int group)
{
	struct perf_event_attr a;

	memset(&a, 0, sizeof(a));
	a.type = PERF_TYPE_RAW;		/* CPU hardware counter */
	a.size = sizeof(a);
	a.config = config;
	a.sample_period = period;	/* short fixed period: many interrupts per tick */
	a.sample_type = PERF_SAMPLE_IP;
	a.disabled = 1;
	a.exclude_kernel = 1;		/* what an unprivileged user may ask for */
	return syscall(SYS_perf_event_open, &a, 0 /* this task */, -1 /* any CPU */, group, 0);
}

static void once(void)
{
	volatile unsigned long n;
	int leader = ev(0x76, 20000, -1);	/* 0x76: CPU cycles */

	ev(0x76, 20011, leader);
	prctl(PR_TASK_PERF_EVENTS_ENABLE, 0, 0, 0, 0);
	for (n = 0; n < 30000000; n++)
		;
}

int main(void)
{
	int i;

	for (i = 0; i < NPROC; i++) {
		if (fork())
			continue;
		for (;;) {
			pid_t p = fork();

			if (p == 0) {
				once();
				_exit(0);
			}
			waitpid(p, NULL, 0);
		}
	}
	pause();
	return 0;
}
---- end of repro.c ----

 include/linux/perf_event.h |   7 +-
 kernel/events/core.c       | 137 +++++++++++++++++++++++++++++++++----
 2 files changed, 129 insertions(+), 15 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index a1aac99e39fc..20edd3f07935 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -231,9 +231,9 @@ struct hw_perf_event {
 	int				state;
 
 	/*
-	 * Set while the event is throttled. It is not kept in 'interrupts',
-	 * which an overflow handler updates even if an NMI has throttled the
-	 * event in the meantime.
+	 * Not zero while the event is throttled, see perf_event_throttle().
+	 * It is not kept in 'interrupts', which an overflow handler updates
+	 * even if an NMI has throttled the event in the meantime.
 	 */
 	unsigned int			throttled;
 
@@ -882,6 +882,7 @@ struct perf_event {
 	unsigned int			pending_wakeup;
 	unsigned int			pending_kill;
 	unsigned int			pending_disable;
+	unsigned int			pending_throttle;
 	unsigned long			pending_addr;	/* SIGTRAP */
 	struct irq_work			pending_irq;
 	struct irq_work			pending_disable_irq;
diff --git a/kernel/events/core.c b/kernel/events/core.c
index ca2f3a71a063..687bdc015489 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -2505,6 +2505,9 @@ event_sched_out(struct perf_event *event, struct perf_event_context *ctx)
 	event->pmu->del(event, 0);
 	event->oncpu = -1;
 
+	/* A throttle request is for this run of the event only. */
+	WRITE_ONCE(event->pending_throttle, 0);
+
 	if (event->pending_disable) {
 		event->pending_disable = 0;
 		perf_cgroup_event_disable(event, ctx);
@@ -2790,32 +2793,72 @@ void perf_event_disable_inatomic(struct perf_event *event)
 static void perf_log_throttle(struct perf_event *event, int enable);
 static void perf_log_itrace_start(struct perf_event *event);
 
+/*
+ * hw_perf_event::throttled says how the event was stopped, which is how
+ * the unthrottle starts it, see perf_event_throttle().
+ */
+#define PERF_THROTTLED_STOP	1	/* stop(0), start(0) */
+#define PERF_THROTTLED_UPDATE	2	/* PERF_EF_UPDATE, PERF_EF_RELOAD */
+
 static void perf_event_unthrottle(struct perf_event *event, bool start)
 {
+	unsigned int throttled;
+
 	if (event->state != PERF_EVENT_STATE_ACTIVE)
 		return;
 
 	event->hw.interrupts = 0;
+
+	/*
+	 * A group can be throttled in part: an event which overflows again
+	 * before the irq_work has stopped its group is stopped at once.
+	 * Start only what a throttle has stopped.
+	 */
+	throttled = READ_ONCE(event->hw.throttled);
+	if (!throttled)
+		return;
+
 	WRITE_ONCE(event->hw.throttled, 0);
 	if (start)
-		event->pmu->start(event, 0);
+		event->pmu->start(event, throttled == PERF_THROTTLED_UPDATE ?
+					 PERF_EF_RELOAD : 0);
 	if (event == event->group_leader)
 		perf_log_throttle(event, 1);
 }
 
-static void perf_event_throttle(struct perf_event *event)
+/*
+ * The overflow handler of an event has set its next period up, and the
+ * event is started again as it is.
+ *
+ * With @reload the event is stopped from outside its handler, while it runs,
+ * and its counter can be past an overflow which no handler has seen: on
+ * Intel the interrupt of an overflow can get lost when the period is short.
+ * Started as it is, the event would count on without a period. So a
+ * sampling event of a hardware PMU is stopped as the tick stops an event in
+ * frequency mode, and the unthrottle has its period set up again.
+ *
+ * Software events have no period of that kind, nor have the AUX events,
+ * which are in the software context too: they are stopped as before.
+ */
+static void perf_event_throttle(struct perf_event *event, bool reload)
 {
+	int flags = 0;
+
 	if (event->state != PERF_EVENT_STATE_ACTIVE)
 		return;
 
+	if (reload && is_sampling_event(event) && !is_software_event(event))
+		flags = PERF_EF_UPDATE;
+
 	/*
-	 * An NMI can throttle the group while a throttle from another context
-	 * is half way through it. Each event is stopped by one of them only.
+	 * An event can reach the limit in an NMI while its group is being
+	 * throttled. Stop each event only once.
 	 */
-	if (xchg(&event->hw.throttled, 1))
+	if (cmpxchg(&event->hw.throttled, 0, flags ? PERF_THROTTLED_UPDATE :
+						     PERF_THROTTLED_STOP))
 		return;
 
-	event->pmu->stop(event, 0);
+	event->pmu->stop(event, flags);
 	if (event == event->group_leader)
 		perf_log_throttle(event, 0);
 }
@@ -2829,13 +2872,29 @@ static void perf_event_unthrottle_group(struct perf_event *event, bool skip_star
 		perf_event_unthrottle(sibling, skip_start_event ? sibling != event : true);
 }
 
-static void perf_event_throttle_group(struct perf_event *event)
+static void perf_event_throttle_group(struct perf_event *event, bool reload)
 {
 	struct perf_event *sibling, *leader = event->group_leader;
 
-	perf_event_throttle(leader);
+	perf_event_throttle(leader, reload);
 	for_each_sibling_event(sibling, leader)
-		perf_event_throttle(sibling);
+		perf_event_throttle(sibling, reload);
+}
+
+/* A group can be throttled in part, with a leader which is not. */
+static bool perf_event_group_throttled(struct perf_event *leader)
+{
+	struct perf_event *sibling;
+
+	if (READ_ONCE(leader->hw.throttled))
+		return true;
+
+	for_each_sibling_event(sibling, leader) {
+		if (READ_ONCE(sibling->hw.throttled))
+			return true;
+	}
+
+	return false;
 }
 
 static int
@@ -4496,7 +4555,7 @@ static void perf_adjust_freq_unthr_events(struct list_head *event_list)
 
 		hwc = &event->hw;
 
-		if (READ_ONCE(hwc->throttled))
+		if (perf_event_group_throttled(event))
 			perf_event_unthrottle_group(event, is_event_in_freq_mode(event));
 
 		if (!is_event_in_freq_mode(event))
@@ -7708,6 +7767,34 @@ static void __perf_pending_disable(struct perf_event *event)
 	 * Yay, we hit home and are in the context of the event.
 	 */
 	if (cpu == smp_processor_id()) {
+		if (READ_ONCE(event->pending_throttle)) {
+			struct pmu *pmu = event->group_leader->pmu_ctx->pmu;
+			struct hw_perf_event *hwc = &event->hw;
+
+			/*
+			 * Clear the request first: the event can reach the
+			 * limit again in an NMI right here.
+			 */
+			WRITE_ONCE(event->pending_throttle, 0);
+			perf_pmu_disable(pmu);
+			/*
+			 * Nothing to do if a tick has begun a new period or
+			 * the event was unthrottled since the request. The
+			 * tick may have used up the count which makes it
+			 * unthrottle, so count again.
+			 */
+			if (hwc->interrupts_seq == __this_cpu_read(perf_throttled_seq) &&
+			    hwc->interrupts >= max_samples_per_tick) {
+				__this_cpu_inc(perf_throttled_count);
+				tick_dep_set_cpu(smp_processor_id(), TICK_DEP_BIT_PERF_EVENTS);
+				perf_event_throttle_group(event, true);
+			}
+			perf_pmu_enable(pmu);
+		}
+		/*
+		 * Throttle before the disable, as the overflow path did: the
+		 * disable schedules the event out, which drops the request.
+		 */
 		if (event->pending_disable) {
 			event->pending_disable = 0;
 			perf_event_disable_local(event);
@@ -10791,8 +10878,34 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
 	if (unlikely(throttle && hwc->interrupts >= max_samples_per_tick)) {
 		__this_cpu_inc(perf_throttled_count);
 		tick_dep_set_cpu(smp_processor_id(), TICK_DEP_BIT_PERF_EVENTS);
-		perf_event_throttle_group(event);
-		ret = 1;
+		/*
+		 * The events of a group are stopped together, from an
+		 * irq_work: the interrupt handler of a PMU does not expect
+		 * other counters to be stopped under it. This event runs on
+		 * until then.
+		 *
+		 * It is stopped here if it has no group, or if it overflows
+		 * again before the irq_work has run: with a short period, or
+		 * with interrupts disabled, it would keep the CPU in its
+		 * handler. Without an interrupt for it the irq_work runs from
+		 * the tick, which unthrottles right after it: throttle the
+		 * group here.
+		 */
+		if (!arch_irq_work_has_interrupt()) {
+			perf_event_throttle_group(event, false);
+			ret = 1;
+		} else {
+			bool grouped = event->group_leader->nr_siblings;
+
+			if (grouped) {
+				WRITE_ONCE(event->pending_throttle, 1);
+				irq_work_queue(&event->pending_disable_irq);
+			}
+			if (!grouped || hwc->interrupts > max_samples_per_tick) {
+				perf_event_throttle(event, false);
+				ret = 1;
+			}
+		}
 	}
 
 	if (event->attr.freq) {
-- 
2.56.1

