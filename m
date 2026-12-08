Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729221;
	b=k8XgCkRcwzD/HBpE5TppmyAxjV0LSiOEXiS+fnS0TLh9ioMNSni94bWyDG+DZwCNrnYQ
	 wEGSXWIkJna/cfeq1yOweSaEq4UvOGhNY78un4evN3MqmySMMmOKuMpDRsl6k97Oac/0s
	 Bm2/rBb7Y4kLtEVLpafVC3W01/BYOiRCSsmpc02zxN7HKriGhvV82/Q6YTnAnY9bzYib0
	 Vutj+ajUkYtcSgXwBfEkCgZJc1rs9obLul6NAj1mPrEvxdztrDRzY/0w4w1OHOZxNzOwd
	 Pu1bXQnJBvZPxnJcyB0mARqP7gMln1F/vU/vNNWfoIct344tnOR1vsnCGkuwf5cAxvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729221;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=eMS+dCpASmg+izQR4yPHfyy403mRNhkArQwV4TfKNus=;
	b=BYxJAZKN3/MJcG6cnG3tDCSAfrRFrxK8CAAF3BpB/3+/2GS2K8VxlRe+ECuYEXEQEG16
	 EtW2jgVWnuPYKjExUoTnizp1pWmyyh9Hi3RcaO/sN80uUKMK49c90zBf3qWj9H6vfTMgo
	 t+zPshqT6BMyERroVRHOm7MJZ98d114D3PKtwpAnJYp2wsDJjQayYBO6+eoAZKrPGiKlI
	 8Hm8fwT7SseUNcDi9sa496CJqx5zJ881PPE3SdH90wUK914ecehZsWZ9TDxsYz8ZKw7zF
	 4KoFcJY4WFRnIXlRUD4jnhFcg5zpjOS/5rYngbQoQvSQirM/hi+OdZnZk4YqWHZxYYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GYCC4bUg;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8800606A31D;
	Tue,  8 Dec 2026 11:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8800606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GYCC4bUg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=eMS+dCpASmg+izQR4yPHfyy403mRNhkArQwV4TfKNus=; b=GYCC4bUgdgA9pxMzA/KURyC4wF
	J5XMBA+oLNk6Jhslh/+65+A4Ju60TCU6/OIZ2IhSMvd4I4GZzCAmrSlB1uaH3QDwotPGHreEwXzaw
	TabQYeuhuyqU3jsva7c/NW8s9Ly4pi84itnQgVzL8DRIXLRnZzmJptHZlpgJbmk/oa0baNLHxwjK7
	FeicYUoCBE16+bA3pooBF60BwvCOhucxYIDbOLwL8E/VZDEcld0N+xtcjZOq2/HEWwBIZ8XLJjvPT
	vjWi1iSRAQR0F6x5Mjl0uMjt/mzOUYmIlsn0uPZdFVGokFYPxO4Vy+/3Km4OIN/BNWgXng78sbUhM
	R1PCOZXQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatLQ-0000000HK6L-3Ij8;
	Tue, 08 Dec 2026 11:26:53 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id E575D30120E; Tue, 08 Dec 2026 12:26:50 +0100 (CET)
Date: Tue, 8 Dec 2026 12:26:50 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Weiming Shi <bestswngs@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org,
	co+6bf73c6ff8ad908c@bugs.sh
Subject: Re: [PATCH] perf/core: Snapshot cgroup pmu_ctx set across
 perf_cgroup_switch()
Message-ID: <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
References: <20261208081151.347658-2-bestswngs@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208081151.347658-2-bestswngs@gmail.com>

On Tue, Dec 08, 2026 at 12:11:52AM -0800, Weiming Shi wrote:
> perf_cgroup_switch() brackets ctx_sched_out() and ctx_sched_in() with
> perf_ctx_disable() and perf_ctx_enable() using EVENT_CGROUP, where
> perf_skip_pmu_ctx() skips any pmu_ctx with !pmu_ctx->nr_cgroups. Inside
> that bracket, perf_cgroup_event_disable() can drop pmu_ctx->nr_cgroups
> to 0 via event_sched_out() consuming event->pending_disable or
> merge_sched_in() disabling an inactive pinned cgroup event. Subsequent
> EVENT_CGROUP walks then skip that pmu_ctx, leaving scheduled-out
> non-cgroup per-CPU events inactive and leaking pmu_disable_count. On
> x86, a later active hardware event never gets hw.idx assigned by
> x86_pmu_enable(), so x86_pmu_del() accesses hw.idx == -1:
> 
>   BUG: KASAN: wild-memory-access in x86_pmu_del (arch/x86/events/core.c:1818)
>   Write of size 8 at addr 1fff88806c829440 by task cgroup_pmu_test/129
>   Call Trace:
>    x86_pmu_del (arch/x86/events/core.c:1818)
>    event_sched_out (kernel/events/core.c:2503)
>    group_sched_out (kernel/events/core.c:2536)
>    __perf_event_disable.part.0 (kernel/events/core.c:2724)
>    event_function (kernel/events/core.c:320)
>    remote_function (kernel/events/core.c:96 kernel/events/core.c:76)
>    ...
>    event_function_call (kernel/events/core.c:157 kernel/events/core.c:348)
>    perf_event_for_each_child (kernel/events/core.c:6529)
>    _perf_ioctl (kernel/events/core.c:6751)
>    perf_ioctl (kernel/events/core.c:6768)
>    __x64_sys_ioctl (fs/ioctl.c:52 fs/ioctl.c:598 fs/ioctl.c:584)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> 
> Mark each disabled pmu_ctx in pmu_ctx->cgrp_switch during
> perf_ctx_disable(), do not skip it in perf_skip_pmu_ctx(), and clear
> cgrp_switch in perf_ctx_enable().
> 
> Fixes: f06cc667f799 ("perf: Optimize perf_cgroup_switch()")
> Cc: stable@vger.kernel.org
> Reported-by: <co+6bf73c6ff8ad908c@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>


How about something like so? This makes is less about
perf_cgroup_switch() and more about perf_skip_pmu_ctx() filter
conditions.

Note that we have the exact pattern with EVENT_GUEST as well; except of
course that condition is currently unlikely to change between
disable/enable.

---

It is possible for the perf_skip_pmu_ctx() filter conditions to change
between perf_ctx_{dis,en}able()), causing an imbalance in
perf_pmu_{dis,en}able() calls.

Therefore mark each disabled pmu_ctx and double check the state on
enable.

Signed-off-by: Peter Zijlstra <peterz@infradead.org>
---

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..e21abd652350 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -972,6 +972,7 @@ struct perf_event_pmu_context {
 
 	/* Used to identify the per-cpu perf_event_pmu_context */
 	unsigned int			embedded : 1;
+	unsigned int			disabled : 1;
 
 	unsigned int			nr_events;
 	unsigned int			nr_cgroups;
diff --git a/kernel/events/core.c b/kernel/events/core.c
index b9053434ad0a..9f465d022f51 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -807,8 +807,8 @@ do {									\
 	___p;								\
 })
 
-static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
-			      enum event_type_t event_type)
+static inline bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
+				     enum event_type_t event_type)
 {
 	if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
 		return true;
@@ -831,8 +831,11 @@ static void perf_ctx_disable(struct perf_event_context *ctx,
 {
 	struct perf_event_pmu_context *pmu_ctx;
 
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	for_each_epc(pmu_ctx, ctx, NULL, event_type) {
+		WARN_ON_ONCE(pmu_ctx->disabled);
+		pmu_ctx->disabled = 1;
 		perf_pmu_disable(pmu_ctx->pmu);
+	}
 }
 
 static void perf_ctx_enable(struct perf_event_context *ctx,
@@ -840,8 +843,18 @@ static void perf_ctx_enable(struct perf_event_context *ctx,
 {
 	struct perf_event_pmu_context *pmu_ctx;
 
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	for_each_epc(pmu_ctx, ctx, NULL, 0) {
+		if (!pmu_ctx->disabled) {
+			/*
+			 * Warn if we would want to enable a context that
+			 * wasn't disabled first.
+			 */
+			WARN_ON_ONCE(!perf_skip_pmu_ctx(pmu_ctx, event_type));
+			continue;
+		}
+		pmu_ctx->disabled = 0;
 		perf_pmu_enable(pmu_ctx->pmu);
+	}
 }
 
 static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pmu, enum event_type_t event_type);
