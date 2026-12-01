Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109431;
	b=MRdlz9hNpU73VhSe24qETwGS9fCLS7tCU5me+2vF+9J3z8HIQElaDAMWO/Ph5/dbNBXB
	 Fn2DIlQChDgfxXFtUT8jttgbg0dciWMk9CO03i2CxlCYC4oGQB8symRXlFIsxUYMksbC6
	 MlThcFSXdoy9PFMn/2ansceNgnIaJEKJa7S98F0OBS+JWa/SneDveIy0MqHlMep9SpyCO
	 QUDWIvyghC0I0XUIFf+iyPxw6vicNOYEZlkK+0jKKMto3mgOyr4ZNvqdWjUwp0rjikv4j
	 cbOXwcucplo4tdcJtgWfeaCesxrC445skTBephNv8QON/QG95Yw6t4wHLwb7UCwBMng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=C8+9WqPrLLXpgBOk7biKM7LuDMFjILO5nrrUoQY2AV4=;
	b=dViLG2vjZhRgH5JHbZP7ITzIwl4+qpKbuxywuOIyDzJ6TGp1hW8QZHIN0BUphXMGRLFK
	 fSF2vvLWbogY3g6Kh/Isyecb4g2OgacIp6fD5J7xzf85jlcFNCZpLgUPbgykK4Urj6xGI
	 80nc9pZOGgY21+2xRkYtc2KjPv8CkgWq6K+JPDjiRmEyp88RnaW4oaFHYmc0DMxZN2Tfq
	 uPSZmoBs1FTAYQyZ5/RkLdT+/s8jJ72SbEWVB39Fiim/W0aXuO2pAHdYaSIGV1vY/Rogw
	 A0y9AIv7oUnb4F4KBCQLowR24xuWqc487M68mVm722Pr+u4gbdWurPfKhgBGUG8amZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L7HAm4j6;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B461606A334
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 07:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B461606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L7HAm4j6
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so10887662eec.0
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 23:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796109425; x=1796714225; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C8+9WqPrLLXpgBOk7biKM7LuDMFjILO5nrrUoQY2AV4=;
        b=L7HAm4j65URR5er0LdWVndiGYShnurnBOgY6AFwr2BeZo415gY7/TOVzUaEaqM5ZYr
         EvwyTpVvKYoP/pUAhq4HV8lCy9zehErav6y2n37wlJLLkm4LzGP/v8Idf7/RnL6I7f+f
         S2Ycs+4GsPSQy3X09KQkMWSu5H/VUtgUJ0jjQ3tJWfm5eFSzKnlzTn1u40+2E2gfUctB
         bst/sWTWXsTmxGrZdCXF5TD6HT3jhDYX/Fn3jn4Muxyc/tvyCO+mgGMLWTDAjPHvW9jL
         9si0rpIMBW9222g493qcEBSRxUhZL0DDeEeJCzszrVHxUDXrrfRk/RFzHERvEDB/gCDQ
         fjnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109425; x=1796714225;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8+9WqPrLLXpgBOk7biKM7LuDMFjILO5nrrUoQY2AV4=;
        b=hZ3vOGKY2gMEyqJuQLxRr+CDLZaxQr3EnpvTIj4bzZ/kWD4kJ1WsaaSANhm4n6OoQp
         8cparJfgm8xcvFRHZo8WWeFciCDjpeTUGY+KPu3toLcmyWtzXUmO72KpSv0JbYcACioa
         lSoqyCZRXHiaJsasUnioLwKvZt9FmeQXFipThmYYUkRauGu7xcRZAvAfmCk1P0Xbl24V
         YTpoA9rV5iA9LkNOcKJWvEaOWeWM9nAltGTfhNSkp2wN4AWbzzQzlkYwfZLiVmArYbhn
         tsokUVj8Cqx3JBpNF0h5MlPmQcHuAIE1/USxoXoTVNMAhXshvoYPgO6wzvxInJF8v4o9
         gv0w==
X-Forwarded-Encrypted: i=1; AL+hErFCIz51NA60N7DPsMkI7VJRWsCkcZJ0fnWqdKr6HVwkR14T2DwYdXyeWviUEwKA0HcEJPvTp3stElcsk5/CPnD5@vger.kernel.org
X-Gm-Message-State: APuU4Z+UDkrm/TyCDZkolet3EzdlPMfmm362Hc6barHDPJiQvrxCzGjL
	TzqMH0xNyQVmHEzznyBuSUoo8YmnqW7cIA6sE9gCYKgPTheazQ9mjiT4wt/KS0Sxrn6fmQg/dZu
	FgIkZj7eDDw==
X-Received: from dycph1.prod.google.com ([2002:a05:7300:dd41:b0:36a:ead:4dcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a228:b0:386:6685:1492
 with SMTP id 5a478bee46e88-386668523cfmr34438317eec.12.1796109424916; Mon, 30
 Nov 2026 23:17:04 -0800 (PST)
Date: Mon, 30 Nov 2026 23:16:53 -0800
In-Reply-To: <20261201071653.827828-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201071653.827828-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201071653.827828-3-irogers@google.com>
Subject: [PATCH v1 2/2] perf/bpf: Fix racy event->prog dereference in __perf_event_overflow()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

__perf_event_overflow() checks event->prog and dereferences
event->prog->type using plain loads outside an RCU read-side critical
section before calling bpf_overflow_handler(). When a BPF perf link
attached to an active sampling event is released concurrently via
bpf_perf_link_release() -> perf_event_free_bpf_handler(), event->prog
can be cleared and freed on another CPU between the check and the
dereference (causing a NULL dereference or use-after-free in IRQ/NMI
context), or cleared just before bpf_overflow_handler() reads it (causing
bpf_overflow_handler() to return 0 and silently drop the sample).

Guard the fast path in __perf_event_overflow() with
!perf_event_is_tracing(event) && READ_ONCE(event->prog) without
dereferencing event->prog outside RCU, and move the
prog->type == BPF_PROG_TYPE_PERF_EVENT check inside
bpf_overflow_handler() under rcu_read_lock() using smp_load_acquire().
If event->prog was cleared before bpf_overflow_handler() reads it, return
1 so normal overflow sample delivery is not suppressed.

Fixes: 100bff23818e ("perf/bpf: Don't call bpf_overflow_handler() for tracing events")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 kernel/events/core.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 369595d95b97..526c486d1647 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10836,13 +10836,16 @@ static int bpf_overflow_handler(struct perf_event *event,
 	if (unlikely(__this_cpu_inc_return(bpf_prog_active) != 1))
 		goto out;
 	rcu_read_lock();
-	prog = READ_ONCE(event->prog);
-	if (prog) {
+	/* Pairs with smp_store_release() in perf_event_set_bpf_handler() */
+	prog = smp_load_acquire(&event->prog);
+	if (prog && prog->type == BPF_PROG_TYPE_PERF_EVENT) {
 		perf_prepare_sample(data, event, regs);
 		/* bpf_perf_event_data::addr is readable without PERF_SAMPLE_ADDR */
 		if (!(data->sample_flags & PERF_SAMPLE_ADDR))
 			data->addr = 0;
 		ret = bpf_prog_run(prog, &ctx);
+	} else {
+		ret = 1;
 	}
 	rcu_read_unlock();
 out:
@@ -10919,6 +10922,15 @@ static inline void perf_event_free_bpf_handler(struct perf_event *event)
 }
 #endif
 
+#ifdef CONFIG_EVENT_TRACING
+static bool perf_event_is_tracing(struct perf_event *event);
+#else
+static inline bool perf_event_is_tracing(struct perf_event *event)
+{
+	return false;
+}
+#endif
+
 /*
  * Generic event overflow handling, sampling.
  */
@@ -10942,7 +10954,7 @@ static int __perf_event_overflow(struct perf_event *event,
 	if (event->attr.aux_pause)
 		perf_event_aux_pause(event->aux_event, true);
 
-	if (event->prog && event->prog->type == BPF_PROG_TYPE_PERF_EVENT &&
+	if (!perf_event_is_tracing(event) && READ_ONCE(event->prog) &&
 	    !bpf_overflow_handler(event, data, regs))
 		goto out;
 
@@ -11854,7 +11866,7 @@ static void perf_event_free_filter(struct perf_event *event)
  * returns true if the event is a tracepoint, or a kprobe/upprobe created
  * with perf_event_open()
  */
-static inline bool perf_event_is_tracing(struct perf_event *event)
+static bool perf_event_is_tracing(struct perf_event *event)
 {
 	if (event->pmu == &perf_tracepoint)
 		return true;
-- 
2.56.1.839.g22a8290db9-goog

