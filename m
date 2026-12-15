Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317244;
	b=yqgdQ/JjHaRjosWshJlGQhiBSWIwegdDRYJ7DEYRK8tvnE9NsfYhvde3HqBtPPs/f3Fv
	 V7ySzNDFCGuat5nAsA3F+UQZezhfBpf22MrH1W0DS2AnZXcsClnY64pDsmt0dKD3X0/9W
	 Wz0JUahNKRwlGPl7xIopQoQBY6ZGrkCNsTe985kIDQsqYdw/UrQDfxaDm4oLjHvVU5OaZ
	 DJmbN+L2dxd7WWOVVGcFMroCW9gObQsduJpCxS7bHmx7vE2A2lmkLFbxHt4w6sQA6s1gJ
	 iD+4rQOHl26KoKKvYklZb6p/uxR2Wnlct7PjycFfbmKJgTc5upOjiXzbi9Wbod4vq+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317244;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-ID:X-MBO-RS-META;
	bh=/sAm3TdD8OrhqCHD8TQLCF6l8GDXf/ZPtxVQcrjwSmo=;
	b=NtYLtjLtjp0UC3UmUenZYbZv9fy3NrW7kUM1t2K2i/V3ohd5vfNPIeOHpjZ4I+Ixp9z2
	 ccXrBtibE7fKiFZmcdfcIg1zuvsutFk0JmgZP9Wj7LqRLKTu4jQIwO2GSfo9n5Nlvhtdl
	 0ou8OxnUesx5eG3kHV1Sleade1suiHQBGXxW5BQSwBBPlIe49ojRcwT0tgA01R6lSkDRS
	 mtk7jTtYTIYW+9oExaxM8lCgNdh5CcLOEwectaPbyi4Oq6Lr1/gWVMthzC+zne7WDIQMC
	 KD0U0UjzAJu4EQvHXdU67ObE0RB+Md5lOL67nY2aWgHvLvjsPIyjJU/qFPZwRgSNrPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=HkUkqmRu;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB62606A331;
	Tue, 15 Dec 2026 06:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB62606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=HkUkqmRu
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jpSK341dCzKmHC;
	Tue, 15 Dec 2026 07:47:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797317239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/sAm3TdD8OrhqCHD8TQLCF6l8GDXf/ZPtxVQcrjwSmo=;
	b=HkUkqmRuwcJ+H3tXWJgK8erfZPlD5/Wzynad6LSxuMXfpBSeN1mTPrrrFDMl6MDXD5+QUO
	TALpSEu7PDNmV8NReEJHKX0OYV9alV1dIDdc7E6aL054Yyqo6LEkGnw3hxLfmjh0IbgHub
	5Yf58/7FqBl1ZPhmHtHOmgLJRPIN/dlOIK4IhpF9yBcRecMvBqUNCd5oqziQQPXkA/LgzP
	r4YYkPeHPneaqn018LqMKZ77N4PkMB5pnaAde8Pzc+Q7hslNly7DfxHrEt37nvjWMLZ2hI
	muJ6yWsOODrXjEUCAVHd43Z6eBKeRLFgiOzCgi7dzsyk4sDTWiGwn0VSNkCXsQ==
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
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [PATCH v7 1/4] perf/core: Keep the throttle mark out of hwc->interrupts
Date: Tue, 15 Dec 2026 08:47:09 +0200
Message-ID: <20261215064712.2176-2-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215064712.2176-1-john3@mailbox.org>
References: <20261215064712.2176-1-john3@mailbox.org>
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
X-MBO-RS-ID: e366fb1561266ca2489
X-MBO-RS-META: 86eqgndx94rxf5983pt8j5m6qafez598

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
sched_stat_runtime tracepoint sibling got 1532 THROTTLE and 1283
UNTHROTTLE records in 20 seconds. With the fix it got 19975 of each.

An AI coding assistant (Claude Code) was used in the analysis and in
writing the patch.

Fixes: 9734e25fbf5a ("perf: Fix the throttle logic for a group")
Signed-off-by: Oancea Catalin <john3@mailbox.org>
Cc: stable@vger.kernel.org
---
No change since v6.

The test of the changelog counts the kernel, so it needs root or
perf_event_paranoid at 1 or lower. The program (swloop.c) is in the
notes of v5 2/8:
https://lore.kernel.org/all/20261205133221.3294-3-john3@mailbox.org/

"Without the fix" is mainline (09a36f3815fa), "with it" is mainline
with this patch alone. This patch alone still gives the warning which
patch 2 fixes.

On a Core i7-14700T, bare metal, same commit:

 - A BTS leader with a cpu-clock sibling, at a limit of 1000 samples
   per second, two runs of 10 seconds: mainline 284 throttles, no
   unthrottle, and the group stayed stopped 110 times. With the patch
   5054 throttles and 5052 unthrottles, and it never stayed stopped.

 - The NMI watchdog is throttled like any other event when the limit
   is one sample per tick. On mainline it then fired once in 20
   seconds and never again, also with the default limit back. With
   this patch the tick starts it again (61 NMIs in 20 seconds).
   Without a tick, in a hard lockup, nothing does, so at that limit it
   still cannot report one. Whether it should be throttled at all is a
   different question and not part of this series.

 include/linux/perf_event.h |  7 +++++++
 kernel/events/core.c       | 23 ++++++++++++++---------
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index aa8ce4f29bc8..32b4ebb7ee17 100644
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
index 0b015a868df6..48ca4d9b9c76 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -2810,8 +2810,6 @@ void perf_event_disable_inatomic(struct perf_event *event)
 	irq_work_queue(&event->pending_disable_irq);
 }
 
-#define MAX_INTERRUPTS (~0ULL)
-
 static void perf_log_throttle(struct perf_event *event, int enable);
 static void perf_log_itrace_start(struct perf_event *event);
 
@@ -2821,6 +2819,7 @@ static void perf_event_unthrottle(struct perf_event *event, bool start)
 		return;
 
 	event->hw.interrupts = 0;
+	WRITE_ONCE(event->hw.throttled, 0);
 	if (start)
 		event->pmu->start(event, 0);
 	if (event == event->group_leader)
@@ -2832,7 +2831,13 @@ static void perf_event_throttle(struct perf_event *event)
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
@@ -2884,7 +2889,7 @@ event_sched_in(struct perf_event *event, struct perf_event_context *ctx)
 	 * ticks already, also for a heavily scheduling task there is little
 	 * guarantee it'll get a tick in a timely manner.
 	 */
-	if (unlikely(event->hw.interrupts == MAX_INTERRUPTS))
+	if (unlikely(READ_ONCE(event->hw.throttled)))
 		perf_event_unthrottle(event, false);
 
 	perf_pmu_disable(event->pmu);
@@ -4514,7 +4519,7 @@ static void perf_adjust_freq_unthr_events(struct list_head *event_list)
 
 		hwc = &event->hw;
 
-		if (hwc->interrupts == MAX_INTERRUPTS)
+		if (READ_ONCE(hwc->throttled))
 			perf_event_unthrottle_group(event, is_event_in_freq_mode(event));
 
 		if (!is_event_in_freq_mode(event))
@@ -6613,7 +6618,7 @@ static void __perf_event_period(struct perf_event *event,
 		 * event/group now to avoid the next tick trying to unthrottle
 		 * while we already re-started the event/group.
 		 */
-		if (event->hw.interrupts == MAX_INTERRUPTS)
+		if (READ_ONCE(event->hw.throttled))
 			perf_event_unthrottle_group(event, true);
 		perf_pmu_enable(event->pmu);
 	}
@@ -11118,7 +11123,7 @@ static void perf_swevent_overflow(struct perf_event *event, u64 overflow,
 	if (!overflow)
 		overflow = perf_swevent_set_period(event);
 
-	if (hwc->interrupts == MAX_INTERRUPTS)
+	if (READ_ONCE(hwc->throttled))
 		return;
 
 	for (; overflow; overflow--) {
@@ -11126,7 +11131,7 @@ static void perf_swevent_overflow(struct perf_event *event, u64 overflow,
 					    data, regs)) {
 			/*
 			 * We inhibit the overflow from happening when
-			 * hwc->interrupts == MAX_INTERRUPTS.
+			 * the event is throttled.
 			 */
 			break;
 		}
@@ -12538,7 +12543,7 @@ static void perf_swevent_cancel_hrtimer(struct perf_event *event)
 	 * which guarantees that perf_swevent_hrtimer() will stop the
 	 * hrtimer once it sees the PERF_HES_STOPPED flag.
 	 */
-	if (is_sampling_event(event) && (hwc->interrupts != MAX_INTERRUPTS)) {
+	if (is_sampling_event(event) && !READ_ONCE(hwc->throttled)) {
 		ktime_t remaining = hrtimer_get_remaining(&hwc->hrtimer);
 		local64_set(&hwc->period_left, ktime_to_ns(remaining));
 
-- 
2.56.1

