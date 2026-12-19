Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656771;
	b=NxaWgTD5NWHnMV+Aa4qDCPI7rPeDH+2YOoFwdvxdgW9OpmKtABRQn7lAXIBjN8TVTHZe
	 UoZpDYw9bm/fvqg8Dig93CQ9KWfw1vBapqcv6LNRi38iCQYsquGutzKH78SaDw1hYuT83
	 zDtMNQWuXfhhlXODP0WKVHqlJ0/Kq5hA+w7ihuN+K4aL62NHXTbW/4lNjFJ1izar8TAcY
	 Kn1dloPk+PCW8ypbz73r+udtzO8RAR3YtAGuCzRZy0i0rWkTk4cJfUwRiX5U7HbK7OTjV
	 CojhZkL+GjwQLvc6jUyInfyqgAdieUedTn9kph1DnFZeOi0Hnqj2p0XDOVR4XOI6TnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o7N0IttR84BCvCP/EjkbL/E4C1ofFN3ZBZKmHfY0Otw=;
	b=YIDpJEuM4wwvlbvk5EcR8n/RrIzbCGz7H05P9npU1xz0TGhvjkmevaRkJQmZSGfgGVOr
	 Rn+bBX2tPf3YoSqQkMKQFrEbFL/ndMf7rDiAZhdY7GB7zfogECD7p9+F88lxT3YQvpaB6
	 IQY/SsBaIbBARVy+/CUDgELKNISUNHAEWd7yCorwapY8OkAnHeYFdaVIqJfLgVYnExsnl
	 FT1R65R8vK1E+zfQIHLXvnyxmj+W7Eo+SlEmlk4L3+i0+pQ+yUrj652l2Thd7Qa20jvFw
	 HRRovc5U0MFMX63KuAzW6X4B5o0cLzW/tJbN4ZALBFiFYZQVgOxkvEeTk0RSEs6l39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=heapracer.io;
	spf=pass smtp.mailfrom=heapracer.io;
	dkim=pass header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hxbsS5B+;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04861606A32D
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 05:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04861606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=heapracer.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heapracer.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=heapracer-io.20260707.gappssmtp.com header.i=@heapracer-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hxbsS5B+
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949935f5542so27994385a.2
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 21:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=heapracer-io.20260707.gappssmtp.com; s=20260707; t=1797656770; x=1798261570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o7N0IttR84BCvCP/EjkbL/E4C1ofFN3ZBZKmHfY0Otw=;
        b=hxbsS5B+T1ZqPfx9vlgnmecTL5las+lesmnT6HsIVUKUN1NtQzxaTOQspY5GY77TUP
         tLAzeY308fDgSzlAWWOS2zbzIm3rPaSF4YLcVIuJ1DCasZfxKmbb1FU5x/Oa670c4dCO
         xXKVqwtiVEKHBjUPOaHeTEHFwNdZie9bhUx1/Z4gpHMUj0VLCSaRTfU1eI6gjqlrH0ca
         EktkIa/XW40NUynJNQRnPJQLkss46/WCTnzkq740f0NJBdsAKiWltIRkGpjy61YqQa1+
         QWADL6vdDOPZpowWncNEYrsSvnQe+Ku2xg8YzeRC8SA1yKD1GExQunHWQDSo2mdq7KXZ
         dj/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797656770; x=1798261570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o7N0IttR84BCvCP/EjkbL/E4C1ofFN3ZBZKmHfY0Otw=;
        b=tJPuPGJol4/P11FR8DC/8ftdbM928t5nC4YGnwY3D4H7G02rLUvB2MqgJ2adkjNsDS
         /IfQ4zXMD0pweKipDZkjiP05bYeK93SNaTXtmZ1gZyCLBT7JgA5q2XQHtCWJt5JHvnsS
         467EDPYtXXRIDAOeJ/zY5lgO5HXSI4dD1stms81QD94/9mGdZGKDmi2c99S9yK5p2dj3
         Z5jM1ySaVjPtZi0SaZcHYQa9zq+zynmXrpw/9InWhtkxCImTH9LC6TAUkm/VixbG3TjS
         z5EMqwBAHyQd6Z/aZ3Jm1MpHxCrx1uxNXW3vu9M3vEc3DaS5okwjh2UU6HQJqdd6kWZL
         V6BA==
X-Forwarded-Encrypted: i=1; AL+hErFqgYfueoirmxEVoqUnYg0JShcv9Io/xoLGstb9Eaz9bVgoxoutgcrf3f+hYLAv5x/p2KzmDceoCisMiCQICJ/P@vger.kernel.org
X-Gm-Message-State: AB4q+uG51f3gSJUKQ8t9OZNG8sbSvbOsXDx9K/ktWZRKtL5r8TYRVbLY
	l0s1uP1R8TMb+Iw9Qh0KWmFszBDXtqzhfhYFwKeahuzFIp+QLShZYv3nSteNktZLFNcb
X-Gm-Gg: AZFdTZc1ffBLq/+rFaplVQnrmGYlwKKgSRXJeOjgudJf0laLCjHkh2xvaLdiTA9VdqU
	DvjOViCR3gVB294mZBSwN/bSo3tcVpsXi7ZA4PEf4HybOGhJgbVRri8/VgXGZeN+26a6kUOJLG6
	2rG1pJBinM7ZYQ8xTpmtgWGoYyKqYKZq/buOuLgQP4bUk3hqz3xn4ZPte7FnIKPmROXW6dHfDPZ
	fTe22i0iv6G9e33WMM0JdlKILkaC6qt9XROoeTT9NjsFMRK+7t3KaFmGXkdikUU7+FYIpHX2EMs
	B+CXb6lV1qZZifeHPkdiXLI32wvK98yzlCxB9puaQlSrcYXvAaoYvkmhd8YZbZ3psSdzBG3AvK9
	4fZIDr4UzouM8jU7NjGezREBB9BxgzqcMEbn0Q22Ta/G4Kti6BzP7O7uxHM3+K7DcZxOSvGdLvS
	UXCxsDeGND0hO+LB1wdvJEyzc2bQa/2b1vwITgyUux0w0Tcz4Vov57WmquVcool0hYb4XGVoq1z
	86H0gmBJgGTe+1OSn/RaLz4R7ljCUwKQwiqe1+e9E3kE17Q0+V2EnRHKpvpT7UQRTc0wYTsBORW
	L2jeGZDmws9QI1dF5+Vu1lB+jd8XMAlm
X-Received: by 2002:a05:620a:230c:20b0:949:6e6a:e85c with SMTP id af79cd13be357-951de57cf90mr120280885a.4.1797656769934;
        Fri, 18 Dec 2026 21:06:09 -0800 (PST)
Received: from heapracer.io ([152.232.133.162])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm53613485a.25.2026.12.18.21.06.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:06:09 -0800 (PST)
From: Xin Yi Hsu <xy@heapracer.io>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf/core: Prevent swevent hrtimer cross-CPU overflow
Date: Sat, 19 Dec 2026 05:06:08 +0000
Message-ID: <20261219050608.88375-1-xy@heapracer.io>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Two issues in the software-event hrtimer path allow
perf_swevent_hrtimer() to invoke perf_event_overflow() on a foreign CPU
after a task migrates:

1. perf_swevent_cancel_hrtimer() skips hrtimer_try_to_cancel() whenever
   hwc->interrupts == MAX_INTERRUPTS. When a sibling event throttles the
   perf group (perf_event_throttle() sets hwc->interrupts to
   MAX_INTERRUPTS before calling event->pmu->stop()), the leader's pinned
   hrtimer is never cancelled on stop or sched-out and remains armed on
   the old CPU.

2. perf_swevent_hrtimer() checks event->state and PERF_HES_STOPPED, but
   does not verify that the event is still scheduled on the current CPU
   (READ_ONCE(event->oncpu) != smp_processor_id()). If the single
   embedded hwc->hrtimer callback fires or is already executing on the
   old CPU while the task migrates to another CPU and event_sched_in()
   unthrottles the event and clears PERF_HES_STOPPED, the callback on the
   old CPU passes the guard and calls perf_event_overflow() while
   event->ctx->task is already running on the new CPU.

Since commit 34dc983cc162 ("perf: Fix sigtrap vs fast-switch"),
__perf_event_overflow() queues event->pending_task onto event->ctx->task
before incrementing event->refcount and event->ctx->nr_no_switch_fast.
That ordering relies on perf_event_overflow() running on the CPU that
owns the context, so task_work_run() cannot execute until the current IRQ
handler returns. When perf_swevent_hrtimer() runs on a foreign CPU,
task_work_add(event->ctx->task, ...) wakes the CPU running the task,
which can execute perf_pending_task() -> put_event(event) before
__perf_event_overflow() calls atomic_long_inc_not_zero(&event->refcount).
This drops the open file descriptor's sole reference (1 -> 0) and frees
the live perf_event via RCU while it remains installed in ctx and
referenced by the open fd, causing a slab-use-after-free.

Fix both defects in the swevent hrtimer path:

- In perf_swevent_cancel_hrtimer(), always invoke hrtimer_try_to_cancel()
  for sampling events even when throttled (hwc->interrupts ==
  MAX_INTERRUPTS). Commit eb3182ef0405 ("perf/core: Fix system hang
  caused by cpu-clock usage") already replaced hrtimer_cancel() with
  non-deadlocking hrtimer_try_to_cancel(), so skipping cancellation when
  throttled is no longer needed to avoid self-deadlock (keep the
  MAX_INTERRUPTS guard only around saving period_left).

- In perf_swevent_hrtimer(), return HRTIMER_NORESTART if
  READ_ONCE(event->oncpu) != smp_processor_id(), and use READ_ONCE() for
  event->state and event->hw.state. Because migration necessarily runs
  event_sched_out() (setting oncpu = -1) on the old CPU before
  event_sched_in() on the new CPU, a callback executing on the old CPU
  always observes oncpu != smp_processor_id() and aborts before calling
  perf_event_overflow(). Once overflow is restored to same-CPU execution
  with hardirqs disabled, __perf_event_overflow() is serialized with
  perf_pending_task() and event teardown.

This issue was discovered by an AI-assisted code review agent and
validated on an unmodified v7.4-rc7 (c562ba94045a) KASAN kernel in QEMU
without kernel modifications or error injection. A standalone reproducer
is available and shared separately in private with the maintainers. The
fix was verified against the reproducer on a rebuilt v7.4-rc7 KASAN
kernel; kernel selftests were not run.

Fixes: eb3182ef0405 ("perf/core: Fix system hang caused by cpu-clock usage")
Fixes: 34dc983cc162 ("perf: Fix sigtrap vs fast-switch")
Cc: stable@vger.kernel.org
Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
---
 kernel/events/core.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..08081907960e 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12482,8 +12482,9 @@
 
 	event = container_of(hrtimer, struct perf_event, hw.hrtimer);
 
-	if (event->state != PERF_EVENT_STATE_ACTIVE ||
-	    event->hw.state & PERF_HES_STOPPED)
+	if (READ_ONCE(event->state) != PERF_EVENT_STATE_ACTIVE ||
+	    READ_ONCE(event->hw.state) & PERF_HES_STOPPED ||
+	    READ_ONCE(event->oncpu) != smp_processor_id())
 		return HRTIMER_NORESTART;
 
 	event->pmu->read(event);
@@ -12538,10 +12539,12 @@
 	 * which guarantees that perf_swevent_hrtimer() will stop the
 	 * hrtimer once it sees the PERF_HES_STOPPED flag.
 	 */
-	if (is_sampling_event(event) && (hwc->interrupts != MAX_INTERRUPTS)) {
-		ktime_t remaining = hrtimer_get_remaining(&hwc->hrtimer);
-		local64_set(&hwc->period_left, ktime_to_ns(remaining));
+	if (is_sampling_event(event)) {
+		if (hwc->interrupts != MAX_INTERRUPTS) {
+			ktime_t remaining = hrtimer_get_remaining(&hwc->hrtimer);
 
+			local64_set(&hwc->period_left, ktime_to_ns(remaining));
+		}
 		hrtimer_try_to_cancel(&hwc->hrtimer);
 	}
 }
