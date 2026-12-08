Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771844;
	b=MuZKyBr9UvAFA6H4BzgI4ZQid5XqNkFAz3sYIVaShtnMSwG6cKjLg39Uc50j7XdzsidO
	 ioIqPi5pvP4rx/J6/cIJZyn+6i0yqLzPgZd1ZRcGdrwd8onMaKlw2GfI9J+v4rrjFzDcA
	 wFyQ4Y51dob3wEu5XIq0Xcjhryt+EecDc35PQaiN5Y0bG2LzIF6dSm41/uFRIr97E8DMS
	 bbRVyaen0oGPMX5Af28ldqvV06YGGmUb0RxGZeiBrlfrW7mDE0Glaqcero0X+Ip5bsRos
	 IR1DpknoLHJphx434hCTA12lhSqIyriHfAF8tQJld52bwRKJIM55gcPOvqwDyntmdTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771844;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=UvWb6Y0sHSryE7w/WGZzkVKkhPg8SX73DPehtxPOIJs=;
	b=c2RsrziwldX9gdhELFqoePwKhLk3RBqstdYFMW+jd+//ZTYJr3NouaQqF8K4FTBX9XxA
	 OOg8Ya38eB4tH7mXCBXfqHjB75tsfUczVqGXJf7dH5zpNFZx7HqXbHsbQvSYTOpz1Fl03
	 k8gMyafWlapmCwXmHh7lZVRAbsKebHE7JVYtM0hFwdv5zUQTr7bQPtpCBEMbDUmwL8OUs
	 Op+cqaWmecT9fM30I25sY0aKZ8i738bVok0bbHXFlcOniSG7OcmVEJl5hDfOf6mNwXnfw
	 nbvBG7SAwj1/xy6WACALzAlYjXvdFXpxCfx174vt4KFQBL4llxdFxVnUjQCBQ6L/I6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=tcL3G+EX;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E410D606A335;
	Tue,  8 Dec 2026 23:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E410D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=tcL3G+EX
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jkZcc30fMzKn6Y;
	Wed, 09 Dec 2026 00:17:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796771840;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UvWb6Y0sHSryE7w/WGZzkVKkhPg8SX73DPehtxPOIJs=;
	b=tcL3G+EXBUiZASUCc21A9X1sheYzYs50GxOAxkA2/gTetOhDqIxKXhLzMXZMdL7jUf5nCB
	rS6QKNDDzdsJzpBu4Ti21Y0DX6FJSye/9xAyYjP0wFKRv12qFoEwBp5/bq86Qvhf4C8cBr
	z7UTzCTB7aFfBMLNC1PocvA+PIpv8n++wW2nQT8qt6e7KHYsWTGXnq2wUhLFQA0eF5e7SK
	hFAtPbNcv7oGOq5XNeRXjQF3hOnKpKmaUGXNzZ8/J1CZyXGWxDfIP6hb9j9skL0NTaluQk
	LlJjI2V04dvahyf/B3AOyZH+ViFEydh1lS4ZBc9AVWIOm2bZeWU2Ph4m4g4pCw==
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
Subject: [PATCH v6 5/5] perf/core: Do not stop an event ahead of its group at the rate limit
Date: Wed,  9 Dec 2026 01:17:07 +0200
Message-ID: <20261208231707.58243-6-john3@mailbox.org>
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
X-MBO-RS-META: gziuwgmn8rfp5rg7nhzc739zpfnir69b
X-MBO-RS-ID: 2da29f834a3cc993774

A group is throttled from an irq_work. An event which overflows again
before the irq_work has run is stopped at once, so that it does not
keep the CPU in its interrupt handler. Its siblings count on until
the irq_work, so the events of the group no longer count over the
same time. With a kernel cycles leader at a period of 2000 and one
sample per tick, a counting cycles sibling counted 26.2 million in 10
seconds in a KVM guest on a Ryzen 9 7945HX, and its leader 19.5
million. On mainline the two count the same.

Do not stop such an event. Start it again with the longest period its
counter can take, so that it counts on with its group and does not
interrupt. The irq_work stops the events of the group together, and
the unthrottle gives the event its own period back. This is the
restart which perf_adjust_period() does from the overflow path for an
event in frequency mode.

A PMU marks the events which it can restart like this with
PERF_EV_CAP_PARK. The x86 core PMU does, except for an event whose
counter the hardware reloads itself: a PEBS event, and an event with
an auto counter reload mask. An event without the mark is stopped as
before, and so is an event which overflows once more with the long
period.

An event which is scheduled out, or gets a new period from
PERF_EVENT_IOC_PERIOD, continues with a period of its own. The tick
looks for such events as well: the irq_work does nothing when a tick
has come before it, and the event must not keep the long period then.
The tick does not adjust the period of an event in frequency mode
which an NMI has restarted after it looked at the group.

With this patch the leader and the sibling of the test above count
the same at periods from 2000 to 100000, in that guest, on the Ryzen
on bare metal and on a Core i7-14700T.

An AI coding assistant (Claude Code) was used in the analysis and in
writing the patch.

Signed-off-by: Oancea Catalin <john3@mailbox.org>
Cc: stable@vger.kernel.org
---
New in v6. It has no Fixes: tag because what it corrects comes with
patch 2 of this series; the Cc: stable is there so that it follows
patch 2.

Dapeng's objection to an event which stops ahead of its group:
https://lore.kernel.org/all/65b360c3-32f4-4c91-9d8c-b3b658943acc@linux.intel.com/

A cycles leader which is throttled and a counting cycles sibling,
kernel cycles, 10 seconds. What the sibling counted more than the
leader with patches 1 to 4, on an i7-14700T, on a Ryzen 9 7945HX on
bare metal and in its KVM guest (PerfMonV2 handler), 292ac9b693fa:

  period   limit        i7-14700T     7945HX      guest
  100000   1 per tick           0       3623          0
   20000   1 per tick           0      10442       8969
    8000   1 per tick       69499      20757     430466
    2000   1 per tick     6336352   11834076    6736247
   20000   default              0          0          0
    2000   default        2878501    7629358    5204342

With this patch, and on mainline, it is 0 in every line on all
three.

The generic AMD handler (clearcpuid=perfmon_v2) does not stop the
other counters while it runs, and there the two differ on mainline
as well. On the 7945HX on bare metal with one sample per tick,
mainline has 2.3 to 2.4 million at periods of 8000, 20000 and
100000; the series has 12.6, 2.6 and 2.4 million there, and 20.8
million at 2000. Mainline's run at 2000 is left out: its leader
counted 45 billion there. At the default limit and a period of 20000
it is 432 million on mainline and 242 million with the series.

A PEBS event is not restarted like this. On the i7, a PEBS leader
(precise_ip 2) which interrupts for every record, one sample per
tick: the sibling counted 8.6 million more at a period of 2000 and
0.6 million more at 8000, 20000 and 100000. Mainline has 0.6 million
in all four. A first draft marked the whole PMU and not the event;
with it the PEBS leader came out with counts off by 10^16 and more,
because the drain of the PEBS buffer works the count out from the
value the hardware reloads.

The windows which an NMI has around the restart were forced with a
test-only change: 4.2 million restarts in the guest and
23.2 million on the i7. No event kept the long period after the
unthrottle of its group, none overflowed with it, no warning.

What the single parts are for, each taken away by a test-only switch,
in the guest:

 - Without the restart the counts differ as in the table.
 - The tick looks for events with the long period too. Without that,
   a group of a tracepoint leader and a cycles sibling got
   90671 cycles samples in place of 643046:
   the irq_work drops a request which a tick has overtaken, and
   nothing gives the period back.
 - perf_adjust_period() is not called for an event which was
   restarted in the same overflow: it would give the event its own
   period back at once. With the call and the windows forced, 131
   overflows of such events were accounted; without it, none.
 - A sched-out ends the long period. Without that, the leader of a
   task which changes its CPU all the time delivered no sample in 99
   of 100 intervals of 100 ms at the default limit; with it, in none.
 - PERF_EVENT_IOC_PERIOD ends it as well. This is from reading the
   code: the tests show no difference without it.
 - The tick's period adjustment leaves out an event which an NMI
   has restarted after the tick looked at its group, or the event
   would run with its own period and still count as restarted. This
   is from reading the code.

Only x86 sets PERF_EV_CAP_PARK. Other architectures keep what patch
2 gives them. Auto counter reload was not tested: I have no machine
with it.

 arch/x86/events/core.c     |  18 +++++++
 include/linux/perf_event.h |  10 ++++
 kernel/events/core.c       | 100 +++++++++++++++++++++++++++++++------
 3 files changed, 114 insertions(+), 14 deletions(-)

diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
index 4e344fb1ae3e..37aa357c4ff9 100644
--- a/arch/x86/events/core.c
+++ b/arch/x86/events/core.c
@@ -2984,6 +2984,22 @@ static int validate_group(struct perf_event *event)
 	return ret;
 }
 
+/*
+ * An event can be parked, see perf_event_park(), unless the hardware reloads
+ * its counter: a PEBS event, and an event with an auto counter reload mask.
+ * The count of a PEBS event is worked out from the value which is reloaded.
+ */
+static void x86_pmu_set_park_cap(struct perf_event *event)
+{
+	if (event->attr.precise_ip)
+		return;
+
+	if (hybrid(event->pmu, acr_cause_mask64) && event->attr.config2)
+		return;
+
+	event->event_caps |= PERF_EV_CAP_PARK;
+}
+
 static int x86_pmu_event_init(struct perf_event *event)
 {
 	struct x86_hybrid_pmu *pmu = NULL;
@@ -3018,6 +3034,8 @@ static int x86_pmu_event_init(struct perf_event *event)
 	    !(event->hw.config & ARCH_PERFMON_EVENTSEL_RDPMC_USER_DISABLE))
 		event->hw.flags |= PERF_EVENT_FLAG_USER_READ_CNT;
 
+	x86_pmu_set_park_cap(event);
+
 	return err;
 }
 
diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index 20edd3f07935..4fd3e35e05fe 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -237,6 +237,13 @@ struct hw_perf_event {
 	 */
 	unsigned int			throttled;
 
+	/*
+	 * Set while the event runs with the longest period of its PMU in
+	 * place of its own: it reached the sample rate limit and overflowed
+	 * again before its group was throttled.
+	 */
+	unsigned int			parked;
+
 	/*
 	 * The last observed hardware counter value, updated with a
 	 * local64_cmpxchg() such that pmu::read() can be called nested.
@@ -712,11 +719,14 @@ typedef void (*perf_overflow_handler_t)(struct perf_event *,
  * group it is scheduled out and moved into an unrecoverable ERROR state.
  * PERF_EV_CAP_READ_SCOPE: A CPU event that can be read from any CPU of the
  * PMU scope where it is active.
+ * PERF_EV_CAP_PARK: An event which its PMU can restart from its overflow
+ * handler with a period_left of any length, see perf_event_park().
  */
 #define PERF_EV_CAP_SOFTWARE		BIT(0)
 #define PERF_EV_CAP_READ_ACTIVE_PKG	BIT(1)
 #define PERF_EV_CAP_SIBLING		BIT(2)
 #define PERF_EV_CAP_READ_SCOPE		BIT(3)
+#define PERF_EV_CAP_PARK		BIT(4)
 
 #define SWEVENT_HLIST_BITS		8
 #define SWEVENT_HLIST_SIZE		(1 << SWEVENT_HLIST_BITS)
diff --git a/kernel/events/core.c b/kernel/events/core.c
index d8260173a426..3e7427303852 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -2508,6 +2508,12 @@ event_sched_out(struct perf_event *event, struct perf_event_context *ctx)
 	/* A throttle request is for this run of the event only. */
 	WRITE_ONCE(event->pending_throttle, 0);
 
+	/* So is a park: the next run begins with a period of its own. */
+	if (READ_ONCE(event->hw.parked)) {
+		WRITE_ONCE(event->hw.parked, 0);
+		local64_set(&event->hw.period_left, 0);
+	}
+
 	if (event->pending_disable) {
 		event->pending_disable = 0;
 		perf_cgroup_event_disable(event, ctx);
@@ -2810,9 +2816,31 @@ static void perf_event_unthrottle(struct perf_event *event, bool start)
 	event->hw.interrupts = 0;
 
 	/*
-	 * A group can be throttled in part: an event which overflows again
-	 * before the irq_work has stopped its group is stopped at once.
-	 * Start only what a throttle has stopped.
+	 * A parked event gets its own period back. It may be running, and a
+	 * caller which passes @start as false may start it without a reload,
+	 * so restart it here in any case. Stop it first: no NMI can park it
+	 * again in between then.
+	 *
+	 * event_sched_out() and __perf_event_period() end a park themselves,
+	 * so an event which they restart is not seen as parked here.
+	 */
+	if (READ_ONCE(event->hw.parked)) {
+		bool throttled;
+
+		event->pmu->stop(event, PERF_EF_UPDATE);
+		WRITE_ONCE(event->hw.parked, 0);
+		local64_set(&event->hw.period_left, 0);
+		throttled = xchg(&event->hw.throttled, 0);
+		event->pmu->start(event, PERF_EF_RELOAD);
+		if (throttled && event == event->group_leader)
+			perf_log_throttle(event, 1);
+		return;
+	}
+
+	/*
+	 * A group can be throttled in part: an event which cannot be parked
+	 * is stopped before the irq_work has stopped its group. Start only
+	 * what a throttle has stopped.
 	 */
 	throttled = READ_ONCE(event->hw.throttled);
 	if (!throttled)
@@ -2826,6 +2854,35 @@ static void perf_event_unthrottle(struct perf_event *event, bool start)
 		perf_log_throttle(event, 1);
 }
 
+/* Longer than a counter is wide: the PMU cuts it to its longest period. */
+#define PERF_PARK_PERIOD	(1LL << 60)
+
+/*
+ * A grouped event has overflowed again before the irq_work could throttle
+ * its group. Do not stop it ahead of the others: restart it with the longest
+ * period, so that it counts on with them and does not interrupt again. This
+ * is how perf_adjust_period() restarts an event from its overflow.
+ *
+ * A PMU sets PERF_EV_CAP_PARK on an event which it can restart like that,
+ * with a period_left of any length. Other events, and an event which
+ * overflows once more although it is parked, are stopped.
+ */
+static bool perf_event_park(struct perf_event *event)
+{
+	struct hw_perf_event *hwc = &event->hw;
+
+	if (!(event->event_caps & PERF_EV_CAP_PARK) ||
+	    READ_ONCE(hwc->throttled) || READ_ONCE(hwc->parked))
+		return false;
+
+	event->pmu->stop(event, PERF_EF_UPDATE);
+	WRITE_ONCE(hwc->parked, 1);
+	local64_set(&hwc->period_left, PERF_PARK_PERIOD);
+	event->pmu->start(event, PERF_EF_RELOAD);
+
+	return true;
+}
+
 /*
  * The overflow handler of an event has set its next period up, and the
  * event is started again as it is.
@@ -2881,16 +2938,20 @@ static void perf_event_throttle_group(struct perf_event *event, bool reload)
 		perf_event_throttle(sibling, reload);
 }
 
-/* A group can be throttled in part, with a leader which is not. */
+/*
+ * A group can be throttled in part, with a leader which is not, and it can
+ * have a parked event when the irq_work did not throttle it.
+ */
 static bool perf_event_group_throttled(struct perf_event *leader)
 {
 	struct perf_event *sibling;
 
-	if (READ_ONCE(leader->hw.throttled))
+	if (READ_ONCE(leader->hw.throttled) || READ_ONCE(leader->hw.parked))
 		return true;
 
 	for_each_sibling_event(sibling, leader) {
-		if (READ_ONCE(sibling->hw.throttled))
+		if (READ_ONCE(sibling->hw.throttled) ||
+		    READ_ONCE(sibling->hw.parked))
 			return true;
 	}
 
@@ -4579,8 +4640,11 @@ static void perf_adjust_freq_unthr_events(struct list_head *event_list)
 		 * we have stopped the event so tell that
 		 * to perf_adjust_period() to avoid stopping it
 		 * twice.
+		 *
+		 * An NMI can have parked the event after the test above. It
+		 * keeps its long period then, as in the overflow path.
 		 */
-		if (delta > 0)
+		if (delta > 0 && !READ_ONCE(hwc->parked))
 			perf_adjust_period(event, period, delta, false);
 
 		event->pmu->start(event, delta > 0 ? PERF_EF_RELOAD : 0);
@@ -6640,6 +6704,8 @@ static void __perf_event_period(struct perf_event *event,
 	local64_set(&event->hw.period_left, 0);
 
 	if (active) {
+		/* The event is stopped, and the new period ends a park. */
+		WRITE_ONCE(event->hw.parked, 0);
 		event->pmu->start(event, PERF_EF_RELOAD);
 		/*
 		 * Once the period is force-reset, the event starts immediately.
@@ -10867,6 +10933,7 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
 			       u64 period)
 {
 	struct hw_perf_event *hwc = &event->hw;
+	bool parked = false;
 	int ret = 0;
 	u64 seq;
 
@@ -10887,24 +10954,28 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
 		 * other counters to be stopped under it. This event runs on
 		 * until then.
 		 *
-		 * It is stopped here if it has no group, or if it overflows
-		 * again before the irq_work has run: with a short period, or
+		 * It is stopped here if it has no group. If it overflows
+		 * again before the irq_work has run, with a short period or
 		 * with interrupts disabled, it would keep the CPU in its
-		 * handler. Without an interrupt for it the irq_work runs from
-		 * the tick, which unthrottles right after it: throttle the
-		 * group here.
+		 * handler: park it then, and stop it if that cannot be done.
+		 * Without an interrupt for it the irq_work runs from the
+		 * tick, which unthrottles right after it: throttle the group
+		 * here.
 		 */
 		if (!arch_irq_work_has_interrupt()) {
 			perf_event_throttle_group(event, false);
 			ret = 1;
 		} else {
 			bool grouped = event->group_leader->nr_siblings;
+			bool again = hwc->interrupts > max_samples_per_tick;
 
 			if (grouped) {
 				WRITE_ONCE(event->pending_throttle, 1);
 				irq_work_queue(&event->pending_disable_irq);
+				if (again)
+					parked = perf_event_park(event);
 			}
-			if (!grouped || hwc->interrupts > max_samples_per_tick) {
+			if (!grouped || (again && !parked)) {
 				perf_event_throttle(event, false);
 				ret = 1;
 			}
@@ -10920,8 +10991,9 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
 		/*
 		 * An event which was throttled above is stopped. Tell that to
 		 * perf_adjust_period(), which would stop it and start it again.
+		 * An event which was parked above keeps its long period.
 		 */
-		if (delta > 0 && delta < 2*TICK_NSEC)
+		if (delta > 0 && delta < 2*TICK_NSEC && !parked)
 			perf_adjust_period(event, delta, period, !ret);
 	}
 
-- 
2.56.1

