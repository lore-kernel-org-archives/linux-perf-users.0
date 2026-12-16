Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402343;
	b=QEx2EIag8NodKqZZc8mJP2HsivVRLBcCaaBm+lXNnSSlnQ2NVcyjWESF7EdGhrda3CCS
	 tJepBQA1MkKqbegcbB9mPC1MG6CTDVtqt6SIOyRppb+Omfac/7gtp39h+8QPfzMxzeU0h
	 xwQaNNkxIfMLsge+e63PYVbGbcQ5i3f/WrGN5BF3YvO36Opg1+D9ObdoybH4pLaPybEpY
	 9BgEdntNZTiJoxbI54gGd5OYFnFVRm4SNfVCVpdoUbMrtriQM7uUjZhUmLWVjzFuma7Hw
	 T40wOqRG5fMHqKdOhz21flhJF9IAcIxJBxosRFXI0vAWH9ubpKZ98BHPPQPVDhOTnCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tYLOo75XFI7SyKJ8Vb22kJOaxPIOrkUqlo7rRWbrTvA=;
	b=HLFvGjhqbDuSEay1Qus86OcS9n1AgsYzKRFX0x98zVJ2zrYStOfZDbcFHNP/gbiDmD72
	 pnkSMD+/5hpfWfIKCkvLA7D8DGdoYsWkemcwQOWkyuRnSMjvXQNiQU+/w3EGkTPiAdzvY
	 7V+ELOMQ2TXyHQoTBdP2q6gDcfftAFfsCr9bpQLxfbs7XboQil2Fx24MGaGWIEg5MLdZV
	 gaEKxmC17e5WZPyVdAmr0EvSU0eMyy9fnwCvdrzqJGrOHWPqCDjvUAH1wnPCCMpjhX8nl
	 WHMzGwJOEQDZ09Plld73s8s/iRUav+2dPQnojvplPU4u8YSpyggFgq6FTU7arKIHkYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="X/jkrxGZ";
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70AA606A338
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 06:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D70AA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X/jkrxGZ
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f27b91so1401798c88.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797402342; x=1798007142; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYLOo75XFI7SyKJ8Vb22kJOaxPIOrkUqlo7rRWbrTvA=;
        b=X/jkrxGZuqKdMY4L5D+xDa29DDdmzz0RrR2rUkpE6Az5GgNcCH0AMgOkGk0bZ7oyeG
         zenJHJHjVQquQxcWsE/G5wcSdy/qR2VINnNM8Ki3o8yZgK1WpVA07pRumW7na/qaWA/x
         Du/5BtgkGBdOHD/FqRlbhE7vHO2ZrGTPaxB+MLR1wQIp2Sj2VsirxO3FN1FaAlLOWA5w
         wl2kAsREq/60UXPRedIb/eeIJuYeGQIPIprNmGrZg/oE7I85/zh6RGh7z56BGFr49Szd
         wVwWSheP84gnfk7ad5fnJ0GYozPKW2i+BaItm/GZnyWMktDFSuzzL0/FOS/JeTJMh1db
         OZ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402342; x=1798007142;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tYLOo75XFI7SyKJ8Vb22kJOaxPIOrkUqlo7rRWbrTvA=;
        b=zJo/26NAgMhoRgHt7C9yx5WmnM2daPSG22nx6C/iGrJzwdayEM13/lwG9N72plHcei
         jP82Ck0CbpYmBSASFpVpk0NbH2O+Pq9yb4upSzxeaIrLmFbW6ipS2l5R3DvZtsJzH796
         Kb0nHnNruNUeSiOsRXJhGy5YwrpMIS9+7e9/IVqPioXGqnCDkMPENHNLiRaVhKzC+oFo
         Pur45smnz7tTEdJMFL6P4KxdGw1val519JidvYolqnHYrYF81opJ/oK5unqFVLjMErxd
         uve8pl+uC95gjAM7IKG/KUPiErfEUC/ZR8qZjTwbRdAy5WWXXTkUPdzmtHjY5E0tbboe
         K2Qg==
X-Forwarded-Encrypted: i=1; AL+hErHaDB4PjzQ9br2ngQvrF61+Pg5RMhYc/qpBjp1tXDrzuuQM7cmkMKS2trLKqLnyE7A9C6NDlzI4FXJwrxLPyXv5@vger.kernel.org
X-Gm-Message-State: AB4q+uF6wXnyi39kO2kxPtsuVqyd8kSBxVVsXJjyu0bx0Rx4IpudIl10
	NHKWVTm+ZORsfZlE90EmUWRHk95bI5FaTOH8S4XDYs3ZxMPSi4ffkKKPQTehQlNvDV6NWsvKaeq
	sb1JjNxdSpQ==
X-Received: from dlgp5-n2.prod.google.com ([2002:a05:7022:b145:20b0:161:df69:3983])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:cd0:10b0:1b7:7f36:456a
 with SMTP id a92af1059eb24-1b8eaf72e12mr1135974c88.11.1797402341390; Tue, 15
 Dec 2026 22:25:41 -0800 (PST)
Date: Tue, 15 Dec 2026 22:25:31 -0800
In-Reply-To: <20261216062531.488569-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216062531.488569-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216062531.488569-3-irogers@google.com>
Subject: [PATCH v2 2/2] perf/bpf: Fix racy event->prog dereference in __perf_event_overflow()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>, linux-perf-users@vger.kernel.org, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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
index ba63fa39ea9b..7be986afeacf 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10871,13 +10871,16 @@ static int bpf_overflow_handler(struct perf_event *event,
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
@@ -10973,6 +10976,15 @@ static inline void perf_event_free_bpf_handler(struct perf_event *event)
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
@@ -10996,7 +11008,7 @@ static int __perf_event_overflow(struct perf_event *event,
 	if (event->attr.aux_pause)
 		perf_event_aux_pause(event->aux_event, true);
 
-	if (event->prog && event->prog->type == BPF_PROG_TYPE_PERF_EVENT &&
+	if (!perf_event_is_tracing(event) && READ_ONCE(event->prog) &&
 	    !bpf_overflow_handler(event, data, regs))
 		goto out;
 
@@ -11908,7 +11920,7 @@ static void perf_event_free_filter(struct perf_event *event)
  * returns true if the event is a tracepoint, or a kprobe/upprobe created
  * with perf_event_open()
  */
-static inline bool perf_event_is_tracing(struct perf_event *event)
+static bool perf_event_is_tracing(struct perf_event *event)
 {
 	if (event->pmu == &perf_tracepoint)
 		return true;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

