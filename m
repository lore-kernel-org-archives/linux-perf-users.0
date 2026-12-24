Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080523;
	b=INK8LQxmAUPv/JDCzF2el36sDCM/JeO0Ny+0/NPwZHtyNIL+1Kj4bkQnKnCbKVjTIyTQ
	 AINeuQIkl2b3dKO170FJHfTXSkZ7uke36e7tJDs1P9xReRsw/8RgkMA1nr0VuW32UbPlY
	 UTmi+Xz6jMQN7pWsFi05PwhaFPUC6D95I+0p9sr8aKruHcy5SX3DJgPkEVX6of3PuBLQm
	 tGU108uMrhwC/+cHoUwQZrqFg6NDQkDTM3iWOvOLCLEB+nwaMe8sx1gU1nHk3KUcE0rMr
	 TJVQZdgXfO5pU8oJhFqnlZvyKAlqKLZMb0CDNq6nwo5ao1MXzpirTLamSS7KAbHU/mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SokKl33QzSqliOO91leOywnp0+v/BwyEpR3a+8s/T/E=;
	b=QXZs42m2j9rQilV6kstOlXJH21jSsfaW0zl47iN8gz4TEM+e7s12Bundb9N3Il9/p6zK
	 zQuORd6HktlWC3V/LS6FSq0oBQAbUgAT7afi7QKM8czpzNLssVjHUMfkel+jxC6qCPOEI
	 7GpcTcBLxCEP6HENdn0lV7kh1h1LlMxE7B1h8lnIXTMv3xhLSovJRT9LxgMYCKy8/NPqg
	 U989lHPXN1TAtZVfdMlURtmCTSvYvkBhykeQs512IszZ0HhjvGj0JHhCUVm+jv8HtRB5O
	 RPVD1R3BV31t4GsS3MakvojNOfWYj3PlQDycG/vnOlqjx2CRG1ngENnMaCD3AspsoeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=po98do3M;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD085606A339
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 02:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD085606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=po98do3M
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so5667764eec.0
        for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 18:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080522; x=1798685322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SokKl33QzSqliOO91leOywnp0+v/BwyEpR3a+8s/T/E=;
        b=po98do3MA8Wi8f1UsnVsyjFfXgnzAy6g9AZMcXuQBIFLJoY4Dmnxwni67H/CAVKr4k
         54JlKYjVjuP4R8/mBP4TT/RLnW7GprSk28eqM+UAWZTEZHILRG3/yEAhlNDwX4R2/dCM
         MYGb7wkAACjeb+nmNUC1UFqG7QtWa/lnPFWpiP88XyVJDWLULn63iN68JeDUgpwvhTHi
         BcTdZCoWm79vwjYjAv73momxzPocmBnKrH5GIr1mhBVHYgoXOTcGguQRYEbKDgefQ3Y4
         vUqHJGvsH2JPUr83czpBOboXAumKuyL7aYhrQBZ/tSxX367Lr4oXcnqlR4mJIqGeIY5v
         F68w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080522; x=1798685322;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SokKl33QzSqliOO91leOywnp0+v/BwyEpR3a+8s/T/E=;
        b=TlCdC+0W4HJTilcT3nARBYBh/RBizUkWDH367PKDAs45kIZJGxxKZ/2I27VqC8SLge
         b+hCfcNW5T/euH0gsmHJ2+4NZBkWZ7AzKlgMzdp+RPTiH85F8mBUku9pKekxK+c8X1TO
         1g/ZP0DrH1xrNO/zMxnl6KW5C11x5FpCftX2A5GEq9xGK+QPxfylCqMu1q0VNi2W0eMY
         qf/jVf6cCjhrQ1X8sC361LynuEyGRTH4dF23sJT71MHqB2Glkb1firIud1ehpdwIkVxO
         qqfIS8vppr1PyHt6jaI2VMQH6u0fJbl3F2m/3UoGAYlFWWcNzyysS90uupfu/niWTXMW
         z9EA==
X-Forwarded-Encrypted: i=1; AL+hErE/P/eFb40ZFVJrJQdx/CN72IgSEjmQ2iA9/wykSY90e4tgHAdKn0I6aZq2AMq7zZXBN8z5rkTkK6EMd2L5RUWG@vger.kernel.org
X-Gm-Message-State: AB4q+uF2RpxlfceYPMLbZ2RoIwpmdXrs9SKc3Z5OsD0a4+/ySRSlLpoQ
	iuQ6ZAhPfkiP9Mj8+jwJs1EoAjzxinQ1KfqaLSmRCUWxD4yDFC4O92jKqfQcPoXR5SQUmQ==
X-Gm-Gg: AZFdTZeHuTZnT9BAOaVABLJiqoG0BVRGAk5ryKH+mNSak0lDevbuWBpqZMUEt+7zF9A
	Du8d8VRQVW6jsAv0FmJm1UIC+cCXGDtoRzpOaNRzoOimrDIAI82jfjMFxgcmbWLCW7ttZRnymz8
	lUXvZ/MHSPP2S4waxrC/0hD7IJY5JDNn1XTF8v3fkFbZLCpFOR79tYEa+Ktr+Ulx68lLJApB10/
	eLYica6lQqZGMZEhmpfF1ghlmbq0rgohD7Kg3IYaQDeRRlt6KH7nB+sJmp9K9LlaFry0EWowZF3
	pexlZZuP16RWosJXwEjSN75g7DfdG/oMvp6yQ2H6nkf9VcPitii6z0+EMqvgSO3DWRtrjQGJedK
	OpCK1ZQOIxJ/e+hKCZZeqNMFlso4N62OtdNnI4XPVfbL5YASusgwhCzpvLVgIzLpgdD69/+7fGo
	fUd9AGjWZecqllOz2R/UKfVtnLkf+YKQ64HXH9gWvREySs5ks67d39Mpe1KtzAY4Dig76PEH/XY
	EX+vBPSDEWhCAL0feppQNcZ5+6FnL3OBPRlNwpS7UqQlXl46O0mxFWlas80ayW7ouU4eXzLuzsN
	00IAXYIbVA7jKznWQteUXVuPzWh1BwugPnix9Sr/gbhAbtqwBIodeaMmCbI0fQMoCf1YYyYE30w
	ske71GC/r/AJgWSGpsIVBoiU=
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr10685947eec.5.1798080521790;
        Wed, 23 Dec 2026 18:48:41 -0800 (PST)
Received: from [169.254.88.66] (172-235-44-97.ip.linodeusercontent.com. [172.235.44.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm47054348eec.18.2026.12.23.18.48.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:48:41 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, syzbot+ef889e7199356cfa917c@syzkaller.appspotmail.com, linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] perf/core: Cancel swevent hrtimer on throttled events outside
 NMI
Date: Thu, 24 Dec 2026 10:48:19 +0800
Message-ID: <179808049948.2176.12837112947833025041@gmail.com>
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

Commit eb3182ef0405 ("perf/core: Fix system hang caused by cpu-clock
usage") already switched perf_swevent_cancel_hrtimer() to
hrtimer_try_to_cancel(), which does not deadlock when invoked from inside
the hrtimer callback.

Replace the hwc->interrupts != MAX_INTERRUPTS check with !in_nmi(). This
ensures throttled software clock events cancel their hrtimers in hardirq
and scheduling paths before CPU migration, while avoiding taking
hrtimer_cpu_base::lock if a hardware sibling throttles a mixed group from
NMI context (in which case PERF_HES_STOPPED stops the callback and
event_sched_out() cancels any remaining timer outside NMI). Also update
hwc->period_left only when hrtimer_try_to_cancel() actually cancelled a
queued timer so repeated stops or self-throttling do not overwrite it.

Fixes: bc4394e5e79c ("perf: Fix the throttle error of some clock events")
Reported-by: syzbot+ef889e7199356cfa917c@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b287650.17e21be8.380889.01f6.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
Note: Antigravity/Gemini assisted with root-cause analysis, auditing
mixed hardware/software group NMI paths, reproducing the warning in
QEMU x86_64 SMP, writing the fix and changelog, and running the
verification tests.

 kernel/events/core.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 466f76ba5..692e3d36e 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12537,20 +12537,22 @@ static void perf_swevent_cancel_hrtimer(struct perf_event *event)
 	struct hw_perf_event *hwc = &event->hw;
 
 	/*
-	 * Careful: this function can be triggered in the hrtimer handler,
-	 * for cpu-clock events, so hrtimer_cancel() would cause a
-	 * deadlock.
+	 * Careful: this function can be triggered in the hrtimer handler
+	 * itself (for cpu-clock/task-clock events), where hrtimer_cancel()
+	 * would deadlock, or from an NMI when a hardware sibling throttles
+	 * the group, where acquiring hrtimer_cpu_base::lock would deadlock.
 	 *
-	 * So use hrtimer_try_to_cancel() to try to stop the hrtimer,
-	 * and the cpu-clock handler also sets the PERF_HES_STOPPED flag,
-	 * which guarantees that perf_swevent_hrtimer() will stop the
-	 * hrtimer once it sees the PERF_HES_STOPPED flag.
+	 * Skip hrtimer cancellation in NMI context and use
+	 * hrtimer_try_to_cancel() otherwise. Callers set PERF_HES_STOPPED
+	 * beforehand so perf_swevent_hrtimer() stops on its own if it fires
+	 * or is already running, and event_sched_out() will cancel any
+	 * remaining timer outside NMI before the event can migrate CPUs.
 	 */
-	if (is_sampling_event(event) && (hwc->interrupts != MAX_INTERRUPTS)) {
+	if (is_sampling_event(event) && !in_nmi()) {
 		ktime_t remaining = hrtimer_get_remaining(&hwc->hrtimer);
-		local64_set(&hwc->period_left, ktime_to_ns(remaining));
 
-		hrtimer_try_to_cancel(&hwc->hrtimer);
+		if (hrtimer_try_to_cancel(&hwc->hrtimer) > 0)
+			local64_set(&hwc->period_left, ktime_to_ns(remaining));
 	}
 }
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

