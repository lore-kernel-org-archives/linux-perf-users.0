Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771843;
	b=IfGP4X3EVYE529NuTBAXiZNCPdLPfiDSGBZ/afGxhOQPkUoEZnkFP0SIW6zWN3jyr00U
	 b0t4hXKaRXEWtI4c8ZfxDFCDoGCd15nvSuW5pLXG+LaZxLeBRBJOp0n6KiPU0UWHBFnQh
	 FZ53fWrhhzEwU3x1OF/Mk8Jg/KwBlvI5x8RXW6I2ErOOtFesMcKsAsfse44VM+RxR5tIY
	 dPSgolMpJTj5zcVFGw/lOQpB3v4mr+oDVQ0t4ufltmQtQ7r6Tv+O3qLykimWZdd/ewdyd
	 Qs7KOrenRViXObJDEdGi5pJoOmRaGXAC/OagDtOJ/3UrqEzRY0ywvfjMbgu+q+nIQ+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771843;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=j14JRcBV9T1kuQrp1q0HUHBfzKI2qL8bsh4zChTp6Ow=;
	b=TMhY4CLjw6kuvy513beSx5/QyXlRstNcMVZ6vxRmH0eN09CNzOhAOmq2YVtj8VFm4Anf
	 v6jer7AazD2t1psTq+gCNShDf3admePcQFXYq91wqIyT+dNavDychkVM58UrUVjbB39Ad
	 PBXbAvsAh6C3AVWIImT3NF77hGry5Wb3/nc7ewBRyZ83JhgEArhlesoAXsCeMSLnglzAC
	 rv5rsya+AXHtO6ylsqYemuWklfwFNkOK9ieTlbPMoZpQdDPX4S+VwEHnPwrTVJRiWwAE3
	 mvOBl3K1WHIXFhypO762XSmhBZCSK6Slbz8XDpmaY9uGXSy32UTI8U+GJAdRWNsHXmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=dV5fxWaS;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8331606A333;
	Tue,  8 Dec 2026 23:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8331606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=dV5fxWaS
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jkZcT00f4zKnr1;
	Wed, 09 Dec 2026 00:17:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796771833;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j14JRcBV9T1kuQrp1q0HUHBfzKI2qL8bsh4zChTp6Ow=;
	b=dV5fxWaSHXQ0CE6+qFuQYeU/bU1zi61v2BDmddmdB6iFqX54z/vgYrEqUjYa8CMVRx7bpk
	a2WNBYvLI2u0ZxcCza68WjbZpy+MIEedqUtmrfP55iWEkjcZ7nfl7Wq6CSGySM7PjGgCYt
	ci3tGISRhz3B9AyBbxuzR6M/ZoGafdTCXSgksCwH3ZQ3d4umxpz9NGaHhFAxgn8K2R2p94
	i2BHJyAcrk5fDZ8OY0Am+sNks273+4z726tF5ahPBJh2NSZ1l5hR15LSFMGCiheP2D3L2S
	h1YmAZ7SFW8ffc/IbK2MMG/+ohXOc+U3nVO8ofuQLSweRCEyDZ68GcWvRioKCA==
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
Subject: [PATCH v6 1/5] perf/core: Keep the throttle mark out of hwc->interrupts
Date: Wed,  9 Dec 2026 01:17:03 +0200
Message-ID: <20261208231707.58243-2-john3@mailbox.org>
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
X-MBO-RS-META: o7npy4baza4d5s454mepnut9h615d815
X-MBO-RS-ID: 52971a925318a8bc2a5

perf_event_throttle() marks an event by setting hwc->interrupts to
MAX_INTERRUPTS, and the tick unthrottles a group when it finds that
value on the group leader. The same field counts the overflows of the
event, and code which writes the count can remove the mark. The group
then stays stopped until the task is scheduled in again:

 - __perf_event_account_interrupt() increments the count of an event
   which an NMI has marked a moment before, and MAX_INTERRUPTS becomes
   0. That happens to a software event whose hardware sibling
   throttles the group, and to a hardware event whose NMI arrives
   while a software sibling throttles the group, between the mark and
   the stop.
 - watchdog_overflow_callback() sets the field to 0. With a limit of
   one sample per tick the NMI watchdog's event is throttled at its
   first overflow, and it never fires again.
 - intel_pmu_drain_bts_buffer() increments the count when a throttle
   stops a BTS event. A BTS leader with a cpu-clock sibling is never
   unthrottled.
 - On 32-bit the mark is not stored atomically.

Keep the mark in a field of its own, hwc->throttled, which only
perf_event_throttle() and perf_event_unthrottle() write. An NMI can
write it at any point, so use READ_ONCE() and WRITE_ONCE() for it.

Set it with xchg() and leave an event alone which has it already. An
NMI can throttle a group while a software event is on its way through
the same group. The events are then stopped twice, and the leader
gets two THROTTLE records.

Tested in a KVM guest on a Ryzen 9 7945HX. A cycles leader with a
sched_stat_runtime tracepoint sibling got 6004 THROTTLE and 3066
UNTHROTTLE records in 20 seconds, and 2866 of the throttles were
logged twice. With the fix it got 4075 of each, none of them twice.

An AI coding assistant (Claude Code) was used in the analysis and in
writing the patch.

Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Signed-off-by: Oancea Catalin <john3@mailbox.org>
Cc: stable@vger.kernel.org
---
v6: READ_ONCE() and WRITE_ONCE() for the new field (Sashiko, Dapeng).
The field is in the hole after 'state' now, so struct hw_perf_event
does not grow. The xchg() was v5 7/8, which is merged into this patch
because patch 2 needs both. Dapeng's Reviewed-by for 7/8 is not
carried over for that reason.

This answers Sashiko's review of v4 patch 1:
https://lore.kernel.org/all/sashiko-outbox-247691@kernel.org/

The tests count the kernel, so they need root or perf_event_paranoid
at 1 or lower. The programs are in the notes of v5 2/8 (swloop.c, the
test of the changelog) and v5 6/8 (swlead.c):
https://lore.kernel.org/all/20261205133221.3294-3-john3@mailbox.org/
https://lore.kernel.org/all/20261205133221.3294-7-john3@mailbox.org/

"Without the fix" is mainline (292ac9b693fa), "with it" is mainline
with this patch alone. This patch alone still gives the warnings
which patch 2 fixes.

A software leader (raw_syscalls:sys_enter or cpu-clock) with a kernel
cycles sibling, 8 runs of 20 seconds in the same guest: on mainline
173 of 26601 throttles were not followed by an unthrottle and 7
groups stayed stopped; with the patch none of 27715.

32-bit I could only check in the object code: an i386 build stores
the mark with two instructions. With this patch it is one.

On a Core i7-14700T, bare metal, same commit: a BTS leader with a
cpu-clock sibling got 958 throttles and no unthrottle on mainline and
633 groups stayed stopped; with the patch 20004 and 19996, and none
stayed stopped.

The NMI watchdog is still throttled like any other event when the
limit is one sample per tick. On mainline it then fired once in 20
seconds on that machine and never again, also with the default limit
back. With this patch the tick starts it again (61 NMIs in 20
seconds). Without a tick, in a hard lockup, nothing does, so at that
limit it still cannot report one. Whether it should be throttled at
all is a different question and not part of this series.

 include/linux/perf_event.h |  7 +++++++
 kernel/events/core.c       | 23 ++++++++++++++---------
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..a1aac99e39fc 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -230,6 +230,13 @@ struct hw_perf_event {
 
 	int				state;
 
+	/*
+	 * Set while the event is throttled. It is not kept in 'interrupts',
+	 * which an overflow handler updates even if an NMI has throttled the
+	 * event in the meantime.
+	 */
+	unsigned int			throttled;
+
 	/*
 	 * The last observed hardware counter value, updated with a
 	 * local64_cmpxchg() such that pmu::read() can be called nested.
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 365fe0e38ae4..ca2f3a71a063 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -2787,8 +2787,6 @@ void perf_event_disable_inatomic(struct perf_event *event)
 	irq_work_queue(&event->pending_disable_irq);
 }
 
-#define MAX_INTERRUPTS (~0ULL)
-
 static void perf_log_throttle(struct perf_event *event, int enable);
 static void perf_log_itrace_start(struct perf_event *event);
 
@@ -2798,6 +2796,7 @@ static void perf_event_unthrottle(struct perf_event *event, bool start)
 		return;
 
 	event->hw.interrupts = 0;
+	WRITE_ONCE(event->hw.throttled, 0);
 	if (start)
 		event->pmu->start(event, 0);
 	if (event == event->group_leader)
@@ -2809,7 +2808,13 @@ static void perf_event_throttle(struct perf_event *event)
 	if (event->state != PERF_EVENT_STATE_ACTIVE)
 		return;
 
-	event->hw.interrupts = MAX_INTERRUPTS;
+	/*
+	 * An NMI can throttle the group while a throttle from another context
+	 * is half way through it. Each event is stopped by one of them only.
+	 */
+	if (xchg(&event->hw.throttled, 1))
+		return;
+
 	event->pmu->stop(event, 0);
 	if (event == event->group_leader)
 		perf_log_throttle(event, 0);
@@ -2861,7 +2866,7 @@ event_sched_in(struct perf_event *event, struct perf_event_context *ctx)
 	 * ticks already, also for a heavily scheduling task there is little
 	 * guarantee it'll get a tick in a timely manner.
 	 */
-	if (unlikely(event->hw.interrupts == MAX_INTERRUPTS))
+	if (unlikely(READ_ONCE(event->hw.throttled)))
 		perf_event_unthrottle(event, false);
 
 	perf_pmu_disable(event->pmu);
@@ -4491,7 +4496,7 @@ static void perf_adjust_freq_unthr_events(struct list_head *event_list)
 
 		hwc = &event->hw;
 
-		if (hwc->interrupts == MAX_INTERRUPTS)
+		if (READ_ONCE(hwc->throttled))
 			perf_event_unthrottle_group(event, is_event_in_freq_mode(event));
 
 		if (!is_event_in_freq_mode(event))
@@ -6580,7 +6585,7 @@ static void __perf_event_period(struct perf_event *event,
 		 * event/group now to avoid the next tick trying to unthrottle
 		 * while we already re-started the event/group.
 		 */
-		if (event->hw.interrupts == MAX_INTERRUPTS)
+		if (READ_ONCE(event->hw.throttled))
 			perf_event_unthrottle_group(event, true);
 		perf_pmu_enable(event->pmu);
 	}
@@ -11085,7 +11090,7 @@ static void perf_swevent_overflow(struct perf_event *event, u64 overflow,
 	if (!overflow)
 		overflow = perf_swevent_set_period(event);
 
-	if (hwc->interrupts == MAX_INTERRUPTS)
+	if (READ_ONCE(hwc->throttled))
 		return;
 
 	for (; overflow; overflow--) {
@@ -11093,7 +11098,7 @@ static void perf_swevent_overflow(struct perf_event *event, u64 overflow,
 					    data, regs)) {
 			/*
 			 * We inhibit the overflow from happening when
-			 * hwc->interrupts == MAX_INTERRUPTS.
+			 * the event is throttled.
 			 */
 			break;
 		}
@@ -12505,7 +12510,7 @@ static void perf_swevent_cancel_hrtimer(struct perf_event *event)
 	 * which guarantees that perf_swevent_hrtimer() will stop the
 	 * hrtimer once it sees the PERF_HES_STOPPED flag.
 	 */
-	if (is_sampling_event(event) && (hwc->interrupts != MAX_INTERRUPTS)) {
+	if (is_sampling_event(event) && !READ_ONCE(hwc->throttled)) {
 		ktime_t remaining = hrtimer_get_remaining(&hwc->hrtimer);
 		local64_set(&hwc->period_left, ktime_to_ns(remaining));
 
-- 
2.56.1

