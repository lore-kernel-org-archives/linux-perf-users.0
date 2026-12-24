Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082245;
	b=tQpSTRAb0oLxad7LwZBRePKvNIP0MLEJtvE5fD+D4d0prVP0r+nluVXyK2wM0/+Z30Ky
	 RpUxppz2DE7KXUjtFLExSfLMF7mNlaymtGX7G1/nNH+w2pxYfAWUoEqkWJidUFy1/LBWR
	 MwaEf+VWP3NNLX3Fp8953Jl3qmxxabz1PMzIY99gTmZ+9RGRo7nKVL6AvzuJ8tH7jR+WL
	 KfoIDmHRHCNlPn++zHzc+qh/qZcWN4b6wRX6yjKYNGj/XuSJDSooqOpvmj/A/2LepwU+6
	 ZS7CSSyWYC1vVq4YHzf90TvNcSEN616L+qXf/qEtcySNwW2aJCF2lhVUgY4T/atH74A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RTQyLMzeMYfXLfZIdq/Tczb45T8H8bZa55oeyq6mV4g=;
	b=DlgxyfZgSXL6+zoubBErEds+L3PFbPWOp436Tx2Tmc25w+ikGjScwaR6Qk+diCj1e0vF
	 pQgJV1PhVX087payunMIqS3vhqmxTX+qbcCpcn8AMDxvvzh8wXdNKPSXAXdq9GwaFqDp0
	 goKmwLhL/PqpasfhMEPajKv4w+dZAKcbGvR6jzG65sqDsO5YkHSEJ6j5tIJf2CYs5XoTE
	 G2N4xIChY3d5OMAYcMuH0Ky24i3Yb952MEQbb4VYm736b0c0Y9oqMbF6FxERGcUwSWC+E
	 fkzIRyngZpct6FWB9294KxyjMRgw7rgFESQTiPJOJOPPxMp45Rli3MmgIFdR9WrzNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hV9Rtv+T;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0BB606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 03:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hV9Rtv+T
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so2160503eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 19:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798082244; x=1798687044; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTQyLMzeMYfXLfZIdq/Tczb45T8H8bZa55oeyq6mV4g=;
        b=hV9Rtv+T0c3VpivnkwxdLtHuvou35lbu8FOAeS012yNa7bbQMlKmTu8shV/cZTHP7i
         EAmnv69X6F4nVKCZB738sF3yyQVrUSs465LdRxA9fKmKIF3PQrQxS4CE4s2nfgQKCLI8
         XlI8en3bjBcc7xi1cOQPvqcFsjfQ+AXvgI9jvm193RmVBSUNK/M7lJVCwG38cs/UeC76
         xCf3JgKUXaa673dlVkOkVx/HQA/3tXGkwsnZ23OL8d5b0cp3O+xWR/b7I885cR629Clv
         Ay+ulfvDTshGWw5cwPkyMLbEvx+ylC9VQJbtjks/e0eSx0zzDd9ZFI3VT2HPLQIVyO14
         G/sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798082244; x=1798687044;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RTQyLMzeMYfXLfZIdq/Tczb45T8H8bZa55oeyq6mV4g=;
        b=I6hR8NLnUAJ2svF7hbHjsuwbe3xtVkkpOf9XiDEKffFL5UDo6ht3KpMfPQWXE7YKXx
         5B3vAmBLoqbvQSz+Fv6KuuvhYDTv/YCJypMDIJJyoYwmzEZbGb9ztwQp3VhDVDeqhq/E
         WmFk9nMlpf5qzgCslPAbFny8MQokuNHIgMsHF80JlAOtEI496MdCHVi/eboPn0/fHtQA
         5cSBbGWs5omCprYKM3NMrmQSuOpFyl/HOiCBdYL5/20q1nFvGwkaCcJhjZ5y0TOpSrAm
         C4KDxbkHIc+z+Y/vCoGNb1XWeUdh6X1gd68fHIWPaoqZsKGxBrEB15gYrFxe5DwfUkMp
         ruZA==
X-Forwarded-Encrypted: i=1; AL+hErGmufD6+rnYTt9uEwC2ZSj6uixwHw7HwaSbbbQFYiUuaVq7f6nDY1c2C6KgX1rGGW/1vwaCEwHxYfrsgwHw3Dmr@vger.kernel.org
X-Gm-Message-State: AB4q+uFGVlTOojq1GcfFSq2vo4Nk2mdvGAy0F9zCc8DR0d33k5w6VxYl
	BfYApxoQwslsjmFXl8gqhdR7tKe09XsHEQAQj3qsRRhvY7U4FX4SkeUc
X-Gm-Gg: AZFdTZeazrWpJhC8nohmF2qjvreAM4cGtqgSo5de0E5zQj34mb7td6VE6KoB051u8kW
	2HK7yrJM+tjKDhAZINzPxmoJ/SxH1B42T5eMEtNNcaI4UWJJcX2iYUcNSc0Zm1yBi3yqd0bJEWn
	XHpIoaYHPTqsbH6wvBBZFMRK+rwjyDnJtNngOcBly7xAy5+eMyj7ogldf5kIedaIxpjTyZwA5wf
	opvKfe3kJ4SabmJgjHDokPsLKoBf+cQ0sP2FaqhlHs/GSicXBfNZaeKcQR0vTqMUZLLlYykiNXN
	eRuekfOYknmolnnGKtEEECMrXjRXthjlk6VqL5M1lEWJwu9dP+lODe8zMxfVOE0iLz3ErFnotmm
	XGBF/R01PQJxrgEF/5wGX+jdiVFGYeX0z+LKXWJke7CYm+aYx/Wx60eAUA9bh0UUvNOdO/tab2R
	GEKcMySjwDGIk+37zMNuTdtK/RhjNyAQJgFY7iPEy5aZlJAoBJIbD01IkYPowiRHsZO/phVDYKE
	vuOgRdNQMKal72FXu2aWcmePwv57+Kf8LuuOsd7e8+8rQ1nFhik8jQsRCBt/qfD8L56fxbOwzUf
	vY1Cd+qmGB/6odyWIsBdONUQl04lumXyT0lDXqG5gqSvMdfIc7vQ+/AolzSi6SAj0b+H2iHJHud
	fyPgUUeTbHaJnaHeqn+CtwnE=
X-Received: by 2002:a05:7300:50a:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38b27918350mr10438665eec.30.1798082243522;
        Wed, 23 Dec 2026 19:17:23 -0800 (PST)
Received: from [169.254.88.66] (172-235-44-97.ip.linodeusercontent.com. [172.235.44.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm14846383eec.29.2026.12.23.19.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:17:23 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, syzbot+ef889e7199356cfa917c@syzkaller.appspotmail.com, linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] perf/core: Cancel swevent hrtimer on PERF_EF_UPDATE stops
Date: Thu, 24 Dec 2026 11:17:00 +0800
Message-ID: <179808222081.19732.17745762154649520677@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit bc4394e5e79c ("perf: Fix the throttle error of some clock events")
skipped hrtimer cancellation in perf_swevent_cancel_hrtimer() whenever
hwc->interrupts == MAX_INTERRUPTS to avoid deadlocking on hrtimer_cancel()
from the hrtimer handler.

However, perf_event_throttle_group() sets hwc->interrupts = MAX_INTERRUPTS
on every event in the group, including siblings whose hrtimers are still
queued, and hwc->interrupts remains MAX_INTERRUPTS through
event_sched_out(). Those sibling timers are never cancelled before the
task migrates to another CPU. On the new CPU, event_sched_in() unthrottles
the event, clears PERF_HES_STOPPED, and calls perf_swevent_start_hrtimer()
while the stale hrtimer fires perf_swevent_hrtimer() on the old CPU.
hrtimer_start() then re-enqueues the timer before perf_swevent_hrtimer()
calls hrtimer_forward_now(), triggering WARN_ON(timer->is_queued) in
hrtimer_forward().

At the same time, overflow-driven stops (perf_event_throttle() and the
event_limit path in __perf_event_overflow(), both passing flags == 0)
cannot safely acquire hrtimer_cpu_base::lock: they can execute inside the
hrtimer handler itself, in NMI context when a hardware sibling throttles a
mixed group, or inside timer:hrtimer_* tracepoints while
hrtimer_cpu_base::lock is already held.

Move perf_swevent_cancel_hrtimer() under PERF_EF_UPDATE in
cpu_clock_event_stop() and task_clock_event_stop() and drop the
hwc->interrupts != MAX_INTERRUPTS check. Overflow stops set
PERF_HES_STOPPED so perf_swevent_hrtimer() stops on its own if it fires on
the same CPU, while PERF_EF_UPDATE callers (event_sched_out() -> del() and
_perf_event_period()) always run outside overflow, NMI, and hrtimer-lock
contexts and cancel any remaining armed timer before CPU migration.

Also check hrtimer_try_to_cancel() before calling hrtimer_get_remaining()
so already-inactive timers take the lockless !hrtimer_active() fast path
without taking hrtimer_cpu_base::lock, reading ktime_get(), or overwriting
hwc->period_left.

Fixes: bc4394e5e79c ("perf: Fix the throttle error of some clock events")
Reported-by: syzbot+ef889e7199356cfa917c@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b287650.17e21be8.380889.01f6.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
Changes in v2:
- Move perf_swevent_cancel_hrtimer() under PERF_EF_UPDATE in
  cpu_clock_event_stop() and task_clock_event_stop() instead of gating
  on !in_nmi(), avoiding self-deadlock on hrtimer_cpu_base::lock if a
  timer:hrtimer_* tracepoint throttles a grouped clock sibling.
- Call hrtimer_try_to_cancel() before hrtimer_get_remaining() so
  already-inactive timers take the lockless fast path.

Note: Antigravity/Gemini assisted with root-cause analysis, addressing
the Sashiko review findings, reproducing the warning in QEMU x86_64 SMP,
writing the fix and changelog, and running the verification tests.

 kernel/events/core.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 466f76ba5..ce390759b 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12537,20 +12537,18 @@ static void perf_swevent_cancel_hrtimer(struct perf_event *event)
 	struct hw_perf_event *hwc = &event->hw;
 
 	/*
-	 * Careful: this function can be triggered in the hrtimer handler,
-	 * for cpu-clock events, so hrtimer_cancel() would cause a
-	 * deadlock.
-	 *
-	 * So use hrtimer_try_to_cancel() to try to stop the hrtimer,
-	 * and the cpu-clock handler also sets the PERF_HES_STOPPED flag,
-	 * which guarantees that perf_swevent_hrtimer() will stop the
-	 * hrtimer once it sees the PERF_HES_STOPPED flag.
-	 */
-	if (is_sampling_event(event) && (hwc->interrupts != MAX_INTERRUPTS)) {
+	 * Use hrtimer_try_to_cancel() and only read the remaining time when
+	 * a queued timer was actually removed. Callers only invoke this on
+	 * PERF_EF_UPDATE paths (outside overflow/NMI/hrtimer-lock contexts),
+	 * while overflow stops rely on PERF_HES_STOPPED so the callback
+	 * stops on its own until event_sched_out() cancels any armed timer
+	 * before CPU migration.
+	 */
+	if (is_sampling_event(event) &&
+	    hrtimer_try_to_cancel(&hwc->hrtimer) > 0) {
 		ktime_t remaining = hrtimer_get_remaining(&hwc->hrtimer);
-		local64_set(&hwc->period_left, ktime_to_ns(remaining));
 
-		hrtimer_try_to_cancel(&hwc->hrtimer);
+		local64_set(&hwc->period_left, ktime_to_ns(remaining));
 	}
 }
 
@@ -12608,9 +12606,10 @@ static void cpu_clock_event_start(struct perf_event *event, int flags)
 static void cpu_clock_event_stop(struct perf_event *event, int flags)
 {
 	event->hw.state = PERF_HES_STOPPED;
-	perf_swevent_cancel_hrtimer(event);
-	if (flags & PERF_EF_UPDATE)
+	if (flags & PERF_EF_UPDATE) {
+		perf_swevent_cancel_hrtimer(event);
 		cpu_clock_event_update(event);
+	}
 }
 
 static int cpu_clock_event_add(struct perf_event *event, int flags)
@@ -12689,9 +12688,10 @@ static void task_clock_event_start(struct perf_event *event, int flags)
 static void task_clock_event_stop(struct perf_event *event, int flags)
 {
 	event->hw.state = PERF_HES_STOPPED;
-	perf_swevent_cancel_hrtimer(event);
-	if (flags & PERF_EF_UPDATE)
+	if (flags & PERF_EF_UPDATE) {
+		perf_swevent_cancel_hrtimer(event);
 		task_clock_event_update(event, event->ctx->time.time);
+	}
 }
 
 static int task_clock_event_add(struct perf_event *event, int flags)

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

