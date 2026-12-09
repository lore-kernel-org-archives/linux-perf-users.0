Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811571;
	b=pJaeM4uBedgHUYOqw/qrMCrLON/OvT2m6vBU0Gob23uBMYR+Pq5whF5HAT/3c9VlkOi7
	 pq3yqG4WyNg5P6LTPycxkfGrm+GvGhHTkg51W1aj/ZOYdT16GNFZ72gPmkYl7D/qTd+1H
	 6lwCOfgSdts0yl3A7HwJBD5nqlvQZ04Ks9KJIoL2kd3LBo7p3KNmY4m7LsDKcdNjz7Xgq
	 hsOTjaGUMHXX79TjHTAUuqcjTjGDZF0peOH4g5hXCPBvaMsmCNoZ0/DVbd6yA8qd6XA8v
	 eA04cC4t9k9q4/9gYg2DfXGbTYyjlOByUVGiUuc5vnNYaKP1ZyYsuDp9WqMjYnrjmww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811571;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EBY2Z07jslN8mZTZ6ciSii+KHjGckDKYX87e7yiF4hs=;
	b=FsaDfF+td53pgzuLteRNOvhw6+YlA5iIxDtbOsIiMHpEmzCIztjDdwTlY/w0EY/Ts0r8
	 4Fk8uSa9rS9spVVmXFw59InHJ023Ku7c6Y4F5Zt115jp5jyFyh/l7dJNb6OgM5JCYO1YW
	 qvUj4k8kY7kadIJMNjo1GtJr0a/MiCoCU9F6hRu/97uMZrbPJ0VwKKhPzOWCycmzQRGte
	 qUqKkdqUGVyIlSdfS2A4zPGSRZlaozOs1qggRsxjAVKCoY3vxKnCo3lWr1ZouNrRFxJaG
	 xJjJapMZsBfbTKp1EydGQli8oVT/xkjO8p0447RdtIj6LDCxF4W/vP/kZo5kVv06yaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=EGdT1zlY;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D2E606A32D;
	Wed,  9 Dec 2026 10:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D2E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=EGdT1zlY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=EBY2Z07jslN8mZTZ6ciSii+KHjGckDKYX87e7yiF4hs=; b=EGdT1zlYQE3UQ+vfc8HUemL3ZL
	bx029G27e37w93K37rW1d4diji2Xc3qtjDzRkGuvHaO7ZyM832V+9xSX9tXzvhiV51zSUM2fTWT84
	XxBjdmCJtuXtKDiMmJ646JP5/1gAAcersXJ3BpLM7v+6UqNrOV4Ua/U1em7qAPjSmpmYOnnUPvlNA
	FTUD47d/eb94Q4QtpgClNZ0UR1jB9l10NySucIR9d2JXejK+lJhonBmb09CaSC8huSz8oUWg86up9
	9cDeNg/Qtgb/H5GTZpjGPoKFoDDlR52B9HJ2Ut5sGkhOxCkS6Aa67nTSnxfUUmJ4FjeAO4wjQa0d+
	hunsjYgw==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEld-00000000as5-3mwb;
	Wed, 09 Dec 2026 10:19:22 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 5111A3003DE; Wed, 09 Dec 2026 11:19:20 +0100 (CET)
Date: Wed, 9 Dec 2026 11:19:20 +0100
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
Message-ID: <20261209101920.GS2669272@noisy.programming.kicks-ass.net>
References: <20261208081151.347658-2-bestswngs@gmail.com>
 <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
 <CANgPUi0Byb90-0=+pX-HZj6QsPh5Q9exf5uJW-R=TB34kW8qaQ@mail.gmail.com>
 <20261209082121.GC2668564@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261209082121.GC2668564@noisy.programming.kicks-ass.net>

On Wed, Dec 09, 2026 at 09:21:21AM +0100, Peter Zijlstra wrote:
> On Tue, Dec 08, 2026 at 09:05:17AM -0800, Weiming Shi wrote:
> 
> > This still leaves ctx_sched_in() in perf_cgroup_switch() skipping the
> > pmu_ctx once nr_cgroups drops to 0.
> > 
> > ctx_sched_in() also walks for_each_epc() with EVENT_CGROUP, so if
> > ctx_sched_out() (or the EVENT_PINNED pass) drops nr_cgroups to 0,
> > ctx_sched_in() skips that pmu_ctx and leaves any non-cgroup per-CPU
> > events that ctx_sched_out() just scheduled out stuck in INACTIVE. With
> > your diff as-is, a non-cgroup flexible event on CPU 0 stops counting
> > after the cgroup switch.
> 
> Ah, reading is hard. Let me wake up and think a bit about this.

I have the feeling this is somewhat over engineered, but at the same
time, it seems we need more checks :-)

Basically, this ensures we always iterate the same set we disabled and
ensures the flags are consistent throughout.

WDYT?

---
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -972,6 +972,7 @@ struct perf_event_pmu_context {
 
 	/* Used to identify the per-cpu perf_event_pmu_context */
 	unsigned int			embedded : 1;
+	unsigned int			disabled : 1;
 
 	unsigned int			nr_events;
 	unsigned int			nr_cgroups;
@@ -1016,6 +1017,7 @@ struct perf_event_context {
 	 * nr_active, and the list:
 	 */
 	raw_spinlock_t			lock;
+	int				disabled;
 	/*
 	 * Protect the list of events.  Locking either mutex or lock
 	 * is sufficient to ensure the list doesn't change; to change
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -807,20 +807,28 @@ do {									\
 	___p;								\
 })
 
-static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
-			      enum event_type_t event_type)
-{
+static inline bool perf_skip_pmu_ctx(struct perf_event_context *ctx,
+				     struct perf_event_pmu_context *pmu_ctx,
+				     enum event_type_t event_type)
+{
+	if (ctx->disabled) {
+		WARN_ON_ONCE((ctx->disabled & EVENT_FLAGS) != (event_type & EVENT_FLAGS));
+		return !pmu_ctx->disabled;
+	}
+
 	if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
 		return true;
+
 	if ((event_type & EVENT_GUEST) &&
 	    !(pmu_ctx->pmu->capabilities & PERF_PMU_CAP_MEDIATED_VPMU))
 		return true;
+
 	return false;
 }
 
 #define for_each_epc(_epc, _ctx, _pmu, _event_type)			\
 	list_for_each_entry(_epc, &((_ctx)->pmu_ctx_list), pmu_ctx_entry) \
-		if (perf_skip_pmu_ctx(_epc, _event_type))		\
+		if (perf_skip_pmu_ctx(_ctx, _epc, _event_type))		\
 			continue;					\
 		else if (_pmu && _epc->pmu != _pmu)			\
 			continue;					\
@@ -831,8 +839,15 @@ static void perf_ctx_disable(struct perf
 {
 	struct perf_event_pmu_context *pmu_ctx;
 
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	WARN_ON_ONCE(ctx->disabled);
+
+	for_each_epc(pmu_ctx, ctx, NULL, event_type) {
+		WARN_ON_ONCE(pmu_ctx->disabled);
+		pmu_ctx->disabled = 1;
 		perf_pmu_disable(pmu_ctx->pmu);
+	}
+
+	ctx->disabled = EVENT_ALL | (event_type & EVENT_FLAGS);
 }
 
 static void perf_ctx_enable(struct perf_event_context *ctx,
@@ -840,8 +855,12 @@ static void perf_ctx_enable(struct perf_
 {
 	struct perf_event_pmu_context *pmu_ctx;
 
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	for_each_epc(pmu_ctx, ctx, NULL, event_type) {
+		pmu_ctx->disabled = 0;
 		perf_pmu_enable(pmu_ctx->pmu);
+	}
+
+	ctx->disabled = 0;
 }
 
 static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pmu, enum event_type_t event_type);
@@ -6473,11 +6492,9 @@ void perf_load_guest_context(void)
 	if (cpuctx->task_ctx) {
 		perf_ctx_disable(cpuctx->task_ctx, EVENT_GUEST);
 		task_ctx_sched_out(cpuctx->task_ctx, NULL, EVENT_GUEST);
+		perf_ctx_enable(cpuctx->task_ctx, EVENT_GUEST);
 	}
-
 	perf_ctx_enable(&cpuctx->ctx, EVENT_GUEST);
-	if (cpuctx->task_ctx)
-		perf_ctx_enable(cpuctx->task_ctx, EVENT_GUEST);
 
 	__this_cpu_write(guest_ctx_loaded, true);
 }
