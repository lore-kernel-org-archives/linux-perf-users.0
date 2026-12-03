Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324027;
	b=X0A8Jk9YCBIlR4F8q3cIhgOqos+ahxQ+8xIG/8xyEdsSfoEJoimUtPYWAf1yZ6+dYcDM
	 ePhRZslc+TxDTR3t4wtNbKSOq6z3tVXsJx0CxfXo41WDlCDwOS4en7LZ7qPfOXvsB9jiT
	 VjKtU5nBwA2lIscckdkq7WXRjl0M+NkO1Cnq5VabkXvpbjZOrxTpVShQ9WcEnRG6LCxSG
	 TRdgT6yDARpPcjrlfrQi0OLKVLowpMWYaCS3M6zRnOOuucF7pxiirj6LiW2qqiQEy4HzW
	 +cFPEoHcqrINXhjZyNW2NGOuXwzbMQ+8LcpxgT6LoZYAVQhyTvALBf/JjNLUHP99g4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6WJT2yhCIu4XdbNsnzyP8mkvtD5moA177ovGZlzhtUI=;
	b=QydEBeucTmJE9I23FYGs+jEtAJEW6E/cpTX3D/dijxclUsDKKtndomeyMZyL0eIxdCkf
	 XBK/bmxNx0EXuI/fgMfsu0bt52DhSDlIdWsl+M0tFbXzfCxvz2LgtW++6vifw9/PJ0e2m
	 9pJuElSaDHZAj4Rouu2PUQhRZKqwH0W6AbKgEw+FC1uRZ/VwuTb7MjqcQsr3qtlxmdbZe
	 jdEhyCc1Edgchm3BnSiAyP25te8GOQCwU8PFsQ5NGhfKhzIdjy+YTvBkGkzTQhFjWBlox
	 7qPM98xOw/XkBz0ECVKSp/iy3i/nrxHYorFDSqeWepuvQ2IgVZdabOyDj8xJTbfDE0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="WTjL+UB/";
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B90606A32D
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 18:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B90606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WTjL+UB/
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57eac2a0602so147869b6e.2
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 10:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324025; x=1796928825; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6WJT2yhCIu4XdbNsnzyP8mkvtD5moA177ovGZlzhtUI=;
        b=WTjL+UB/FbStDvKi3W8TC0VyYrLqPoFMzRmnzJ81woPBt6LLCVW7E5RPTVE6CiAWNw
         TlHfRPhTSqJXsKIUSlyZIzht7ZjSUn3BcVNmZygpNwFRAxXyCcGrhjOPt+9aSpE9am9j
         T/n0609dz3oCqvmERiDJpFrjerIkcVbjQEvF5GoUQCgQuRx8Mhxv/geDO9vrnqsObMCw
         uCXcW3FWCdijt1qKN7+qpyF7c+0sEAbG3bc4ozaptNrPcoVyMsvHPDiOftshz1qCc40K
         mruwsdRPVUYqSzZp4436TnDqEH/mVMp+rn0jkfBQKdjKOUwLfWV1IPXF6EcsRaz/1qY2
         4KeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324025; x=1796928825;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6WJT2yhCIu4XdbNsnzyP8mkvtD5moA177ovGZlzhtUI=;
        b=nLmW9GOGtl7nb2APPiClP4Z7v6HIBqIjkkLkUAs3jAlQx+tgRdcmERqzkpNHosLv0X
         lDjKYK3YatedL0ULAv8H5/tUuWPkgyLvItXk4BDlJRJ61mtP+wAIOMbW3W3hMle4F9s9
         GIq82XB+sB3ZfUKKRmRgeqI9FDNs8PAJ8eLS5bVQXyM/TJVKngVm+tJOlmohm9s1IIzu
         +rFpMbWefzMooCI7VtrPUfidVRFisaE+YJF5qPETszyUdXw+rJQUmrdBt44E5jMqHqgq
         3V0c7BHwEt1o47Z/OIsWXOQ6oJUgxXiO2W3Gt10KGnz9ZA9EnYoTAxjvCU29M8liPBGR
         atLw==
X-Forwarded-Encrypted: i=1; AL+hErGof4I5JnkXr9V2XuiP15Cxs8RHsMZ8KOld7E6iWvuxHZXoUpFRGAmy3nRLZzQnspO6IX7AaLSmxrmGv8J4Ap89@vger.kernel.org
X-Gm-Message-State: APuU4Z8RalTEiS6V6eoAYP/hdYO6qbIFCAyADR7qQCuS3Hnc2IZkHgiS
	+TTWphR8I6pe1PG/Gfm5VIlbid1Rf+tAHAKoqCGhE8EtwWMYAmc6WZPnzdg91ETfYiimbdrmuTg
	IbCAXVepBIQ==
X-Received: from oahs23-n2.prod.google.com ([2002:a05:6871:8897:20b0:49f:2b22:bea])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:3026:b0:567:e716:dd53
 with SMTP id 5614622812f47-57a0be9ac42mr44670358b6e.46.1796324024847; Thu, 03
 Dec 2026 10:53:44 -0800 (PST)
Date: Thu,  3 Dec 2026 10:53:39 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <6e0c4ab555fda856605bd818854a6ef8ced4fcbd.1796323635.git.irogers@google.com>
Subject: [PATCH v5 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Perf events that are filtered out during sched_in (via pmu->filter() on
hybrid/heterogeneous systems, or event_filter_match() for task+CPU and
cgroup events) remain unscheduled while the context is active. Because
enabled events previously rested in PERF_EVENT_STATE_INACTIVE, context
time accrued into total_time_enabled even when the event could not be
scheduled on the current CPU or PMU, while total_time_running did not
increase. Tools assume total_time_enabled > total_time_running implies
counter multiplexing and scale counts by enabled / running, producing
severely inaccurate counts:
https://lore.kernel.org/lkml/20250627192417.1157736-13-irogers@google.com/

For example:
- A task+CPU event opened on 1 CPU of a 128-CPU system accrues enabled
  time whenever the task runs on the other 127 CPUs, potentially scaling
  the count 128x.
- On hybrid systems, unpinned task events accrue enabled time while the
  task runs on a different core type, causing bogus multiplexing scaling
  (such as the 28.05% / 96.79% scaling on cpu_atom and cpu_core seen in
  commit d9db9c8db56c ("perf test: Fix perf stat --bpf-counters on
  hybrid machines"), which caused count mismatches until
  commit b02027776ac5 ("perf tests: Fix flakiness in BPF counters test
  on hybrid systems") pinned the workload to a single CPU) and
  preventing perf stat from accurately merging common hybrid events
  across core types.

Enabled time has accrued for any state > PERF_EVENT_STATE_OFF since the
original event state machine, so this isn't a regression from a
particular commit; hybrid and big.LITTLE PMU support just made the
problem far more visible in practice.

Introduce PERF_EVENT_STATE_ON (0) for events that are enabled and not
scheduled, reserving PERF_EVENT_STATE_INACTIVE (1) for flexible events
that matched filters during merge_sched_in() but failed to go onto the
PMU due to insufficient counters or exclusivity constraints:

- total_time_enabled only accrues in PERF_EVENT_STATE_INACTIVE and
  PERF_EVENT_STATE_ACTIVE; filtered-out events stay in
  PERF_EVENT_STATE_ON and accrue neither enabled nor running time.
- During sched_in, merge_sched_in() is the only place moving events from
  ON to {ERROR, INACTIVE}: pinned groups that fail to schedule enter ERROR,
  while flexible groups that fail move (with their enabled siblings) to
  INACTIVE via group_set_inactive(), which replaces
  group_update_userpage(), and are placed on epc->flexible_active
  behind the ACTIVE groups. event_sched_in() and partial group rollback
  in group_sched_in() return events to ON.
- event_sched_out() and group_sched_out() handle INACTIVE events by
  moving them back to ON without calling pmu->del() or adjusting
  active_oncpu/nr_freq, so context switch and rotation reset INACTIVE
  groups via the existing flexible_active walk.
- Enabling a sibling whose group leader is INACTIVE moves it straight to
  INACTIVE in __perf_event_enable() so it accrues enabled time with the
  group.
- perf_promote_sibling_to_leader() adds promoted ACTIVE siblings to the
  head and INACTIVE siblings to the tail of flexible_active so
  ctx_event_to_rotate() keeps picking an ACTIVE group first.
- perf_event_read() serializes on ctx->lock for both ON and INACTIVE
  events.

Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Ian Rogers <irogers@google.com>
---
v5: Rework following Peter Zijlstra's simplified version and review on
    v3/v4:
    https://lore.kernel.org/all/20261202142639.GE83911@noisy.programming.kicks-ass.net/
    https://lore.kernel.org/all/20261203121520.GN2883950@noisy.programming.kicks-ass.net/
  - Drop epc->flexible_inactive and put INACTIVE flexible groups on
    epc->flexible_active after the ACTIVE ones.
  - Drop the __perf_effective_state()/perf_event_set_state() sibling
    inheritance from v4 and instead set siblings INACTIVE directly in
    group_set_inactive() (replacing event_update_userpage() and
    group_update_userpage() in place).
  - Roll back to ON in event_sched_in() and group_sched_in() so
    merge_sched_in() does the only sched_in ON -> {ERROR, INACTIVE}
    transition, avoiding siblings stuck in INACTIVE after pinned ERROR or
    pending_disable rollback, and avoiding enabling OFF siblings.
  - Match an INACTIVE leader when enabling a sibling in
    __perf_event_enable(), and document this transition in perf_event.h.
  - Use list_add() for promoted ACTIVE siblings and list_add_tail() for
    INACTIVE siblings in perf_promote_sibling_to_leader().
  - Drop the Fixes: tag, as enabled time has always accrued for states
    > PERF_EVENT_STATE_OFF.

v4: Address review feedback from Peter Zijlstra on v3:
    https://lore.kernel.org/all/20261125123712.GP1813469@noisy.programming.kicks-ass.net/
    https://lore.kernel.org/all/20261125130233.GO2669272@noisy.programming.kicks-ass.net/
  - Update the state diagram and comments in perf_event.h as suggested.
  - Extend __perf_effective_state() and perf_event_set_state() so enabled
    (ON) siblings inherit INACTIVE from their group leader.
  - De-duplicate pending_disable handling in event_sched_out().
  - Make merge_sched_in() branch directly on group_can_go_on() and
    group_sched_in().

v3: No changes.

v2: Make the untested RFC v1 functional, tested, and handle all state
    transitions:
    https://lore.kernel.org/lkml/20250716223924.825772-1-irogers@google.com/
---
 include/linux/perf_event.h |  63 ++++++++++-----
 kernel/events/core.c       | 161 ++++++++++++++++++++++---------------
 2 files changed, 136 insertions(+), 88 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index e1e11500df09..a8094f02edb8 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -639,28 +639,48 @@ struct perf_addr_filter_range {
 /*
  * The normal states are:
  *
- *            ACTIVE    --.
- *               ^        |
- *               |        |
- *       sched_{in,out}() |
- *               |        |
- *               v        |
- *      ,---> INACTIVE  --+ <-.
- *      |                 |   |
- *      |                {dis,en}able()
- *   sched_in()           |   |
- *      |       OFF    <--' --+
- *      |                     |
- *      `--->  ERROR    ------'
+ *                 OFF <----disable()---.
+ *                  |         |         |
+ *    .----------enable()     |         |
+ *    |             |  .------'         |
+ *    |             v /                 |
+ *  ERROR           ON <----------.     |
+ *    ^             |             |     |
+ *    |         sched_in()  sched_out() |
+ *    |             |             |     |
+ *    +-(no space)--+             |     |
+ *    |             |             |     |
+ *    v             v             |     |
+ *  INACTIVE      ACTIVE          |     |
+ *    |             |             |     |
+ *    '-------------+-------------+-----'
  *
  * That is:
  *
- * sched_in:       INACTIVE          -> {ACTIVE,ERROR}
- * sched_out:      ACTIVE            -> INACTIVE
- * disable:        {ACTIVE,INACTIVE} -> OFF
- * enable:         {OFF,ERROR}       -> INACTIVE
+ * sched_in:       ON                   -> {ERROR,INACTIVE,ACTIVE}
+ * sched_out:      {INACTIVE,ACTIVE}    -> ON
+ * disable:        {ON,INACTIVE,ACTIVE} -> OFF
+ * enable:         {OFF,ERROR}          -> ON
  *
- * Where {OFF,ERROR} are disabled states.
+ * Where {ON,INACTIVE,ACTIVE} are enabled states and {OFF,ERROR} are disabled
+ * states.
+ *
+ * ON differs from INACTIVE as enabled time only increases for INACTIVE and
+ * ACTIVE events, running time only increases for ACTIVE events. A filter,
+ * such as the task, cgroup, CPU, or PMU an event should be scheduled on, can
+ * cause an event during sched_in to remain in the ON state, while lack of
+ * counters or exclusivity constraints move pinned events to ERROR and
+ * flexible events to INACTIVE.
+ *
+ * Additional special-case transitions not shown above:
+ *
+ *  - sched_out() with pending_disable moves {INACTIVE,ACTIVE} directly to OFF;
+ *
+ *  - enable() of a group sibling whose leader is INACTIVE moves it directly
+ *    to INACTIVE;
+ *
+ *  - detaching a group sibling that requires a group leader (such as
+ *    aux_output or PERF_EV_CAP_SIBLING) disables it into ERROR.
  *
  * Then we have the {EXIT,REVOKED,DEAD} states which are various shades of
  * defunct events:
@@ -682,9 +702,10 @@ enum perf_event_state {
 	PERF_EVENT_STATE_REVOKED	= -4, /* pmu gone, must not touch */
 	PERF_EVENT_STATE_EXIT		= -3, /* task died, still inherit */
 	PERF_EVENT_STATE_ERROR		= -2, /* scheduling error, can enable */
-	PERF_EVENT_STATE_OFF		= -1,
-	PERF_EVENT_STATE_INACTIVE	=  0,
-	PERF_EVENT_STATE_ACTIVE		=  1,
+	PERF_EVENT_STATE_OFF		= -1, /* regular disabled event */
+	PERF_EVENT_STATE_ON		=  0, /* enabled but not scheduled */
+	PERF_EVENT_STATE_INACTIVE	=  1, /* not scheduled due to lack of counters */
+	PERF_EVENT_STATE_ACTIVE		=  2, /* scheduled and counting */
 };
 
 struct file;
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 366fca000ff0..c67d346206a4 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -2023,7 +2023,7 @@ list_add_event(struct perf_event *event, struct perf_event_context *ctx)
 static inline void perf_event__state_init(struct perf_event *event)
 {
 	event->state = event->attr.disabled ? PERF_EVENT_STATE_OFF :
-					      PERF_EVENT_STATE_INACTIVE;
+					      PERF_EVENT_STATE_ON;
 }
 
 static int __perf_event_read_size(u64 read_format, int nr_siblings)
@@ -2373,6 +2373,8 @@ static void perf_promote_sibling_to_leader(struct perf_event *sibling,
 		add_event_to_groups(sibling, ctx);
 
 		if (sibling->state == PERF_EVENT_STATE_ACTIVE)
+			list_add(&sibling->active_list, get_event_list(sibling));
+		else if (sibling->state == PERF_EVENT_STATE_INACTIVE)
 			list_add_tail(&sibling->active_list, get_event_list(sibling));
 	}
 
@@ -2473,14 +2475,15 @@ event_sched_out(struct perf_event *event, struct perf_event_context *ctx)
 {
 	struct perf_event_pmu_context *epc = event->pmu_ctx;
 	struct perf_cpu_pmu_context *cpc = this_cpc(epc->pmu);
-	enum perf_event_state state = PERF_EVENT_STATE_INACTIVE;
+	enum perf_event_state state = PERF_EVENT_STATE_ON;
+	bool active = (event->state == PERF_EVENT_STATE_ACTIVE);
 
 	// XXX cpc serialization, probably per-cpu IRQ disabled
 
 	WARN_ON_ONCE(event->ctx != ctx);
 	lockdep_assert_held(&ctx->lock);
 
-	if (event->state != PERF_EVENT_STATE_ACTIVE)
+	if (event->state < PERF_EVENT_STATE_INACTIVE)
 		return;
 
 	/*
@@ -2490,10 +2493,11 @@ event_sched_out(struct perf_event *event, struct perf_event_context *ctx)
 	 */
 	list_del_init(&event->active_list);
 
-	perf_pmu_disable(event->pmu);
-
-	event->pmu->del(event, 0);
-	event->oncpu = -1;
+	if (active) {
+		perf_pmu_disable(event->pmu);
+		event->pmu->del(event, 0);
+		event->oncpu = -1;
+	}
 
 	if (event->pending_disable) {
 		event->pending_disable = 0;
@@ -2503,16 +2507,23 @@ event_sched_out(struct perf_event *event, struct perf_event_context *ctx)
 
 	perf_event_set_state(event, state);
 
-	if (!is_software_event(event))
-		cpc->active_oncpu--;
-	if (is_event_in_freq_mode(event)) {
-		ctx->nr_freq--;
-		epc->nr_freq--;
-	}
-	if (event->attr.exclusive || !cpc->active_oncpu)
-		cpc->exclusive = 0;
+	if (active) {
+		if (!is_software_event(event))
+			cpc->active_oncpu--;
+		if (is_event_in_freq_mode(event)) {
+			ctx->nr_freq--;
+			epc->nr_freq--;
+		}
+		if (event->attr.exclusive || !cpc->active_oncpu)
+			cpc->exclusive = 0;
 
-	perf_pmu_enable(event->pmu);
+		perf_pmu_enable(event->pmu);
+	} else {
+		/*
+		 * active events get this through ->del().
+		 */
+		perf_event_update_userpage(event);
+	}
 }
 
 static void
@@ -2520,7 +2531,7 @@ group_sched_out(struct perf_event *group_event, struct perf_event_context *ctx)
 {
 	struct perf_event *event;
 
-	if (group_event->state != PERF_EVENT_STATE_ACTIVE)
+	if (group_event->state < PERF_EVENT_STATE_INACTIVE)
 		return;
 
 	perf_assert_pmu_disabled(group_event->pmu_ctx->pmu);
@@ -2702,7 +2713,7 @@ static void __perf_event_disable(struct perf_event *event,
 				 struct perf_event_context *ctx,
 				 void *info)
 {
-	if (event->state < PERF_EVENT_STATE_INACTIVE)
+	if (event->state < PERF_EVENT_STATE_ON)
 		return;
 
 	perf_pmu_disable(event->pmu_ctx->pmu);
@@ -2716,8 +2727,7 @@ static void __perf_event_disable(struct perf_event *event,
 		group_sched_out(event, ctx);
 
 	/*
-	 * But only mark the leader OFF; the siblings will remain
-	 * INACTIVE.
+	 * But only mark the leader OFF; the siblings will remain ON.
 	 */
 	__event_disable(event, ctx, PERF_EVENT_STATE_OFF);
 
@@ -2859,7 +2869,7 @@ event_sched_in(struct perf_event *event, struct perf_event_context *ctx)
 	perf_log_itrace_start(event);
 
 	if (event->pmu->add(event, PERF_EF_START)) {
-		perf_event_set_state(event, PERF_EVENT_STATE_INACTIVE);
+		perf_event_set_state(event, PERF_EVENT_STATE_ON);
 		event->oncpu = -1;
 		ret = -EAGAIN;
 		goto out;
@@ -2886,7 +2896,7 @@ group_sched_in(struct perf_event *group_event, struct perf_event_context *ctx)
 	struct perf_event *event, *partial_group = NULL;
 	struct pmu *pmu = group_event->pmu_ctx->pmu;
 
-	if (group_event->state == PERF_EVENT_STATE_OFF)
+	if (group_event->state <= PERF_EVENT_STATE_OFF)
 		return 0;
 
 	pmu->start_txn(pmu, PERF_PMU_TXN_ADD);
@@ -3261,13 +3271,13 @@ static void __perf_event_enable(struct perf_event *event,
 	struct perf_event *leader = event->group_leader;
 	struct perf_event_context *task_ctx;
 
-	if (event->state >= PERF_EVENT_STATE_INACTIVE ||
+	if (event->state >= PERF_EVENT_STATE_ON ||
 	    event->state <= PERF_EVENT_STATE_ERROR)
 		return;
 
 	ctx_time_freeze(cpuctx, ctx);
 
-	perf_event_set_state(event, PERF_EVENT_STATE_INACTIVE);
+	perf_event_set_state(event, PERF_EVENT_STATE_ON);
 	perf_cgroup_event_enable(event, ctx);
 
 	if (!ctx->is_active)
@@ -3278,10 +3288,17 @@ static void __perf_event_enable(struct perf_event *event,
 
 	/*
 	 * If the event is in a group and isn't the group leader,
-	 * then don't put it on unless the group is on.
-	 */
-	if (leader != event && leader->state != PERF_EVENT_STATE_ACTIVE)
+	 * then don't put it on unless the group is on. If the leader
+	 * is INACTIVE (waiting for counters), match its state so the
+	 * sibling accrues enabled time with the group.
+	 */
+	if (leader != event && leader->state != PERF_EVENT_STATE_ACTIVE) {
+		if (leader->state == PERF_EVENT_STATE_INACTIVE) {
+			perf_event_set_state(event, PERF_EVENT_STATE_INACTIVE);
+			perf_event_update_userpage(event);
+		}
 		return;
+	}
 
 	task_ctx = cpuctx->task_ctx;
 	if (ctx->task)
@@ -3304,7 +3321,7 @@ static void _perf_event_enable(struct perf_event *event)
 	struct perf_event_context *ctx = event->ctx;
 
 	raw_spin_lock_irq(&ctx->lock);
-	if (event->state >= PERF_EVENT_STATE_INACTIVE ||
+	if (event->state >= PERF_EVENT_STATE_ON ||
 	    event->state <  PERF_EVENT_STATE_ERROR) {
 out:
 		raw_spin_unlock_irq(&ctx->lock);
@@ -4107,26 +4124,27 @@ static noinline int visit_groups_merge(struct perf_event_context *ctx,
  *
  * IOW, we must not miss EVENT_TIME edges.
  */
-static inline bool event_update_userpage(struct perf_event *event)
+static inline void event_set_inactive(struct perf_event *event)
 {
+	perf_event_set_state(event, PERF_EVENT_STATE_INACTIVE);
+
 	if (likely(!refcount_read(&event->mmap_count)))
-		return false;
+		return;
 
-	perf_event_update_time(event);
 	perf_event_update_userpage(event);
-
-	return true;
 }
 
-static inline void group_update_userpage(struct perf_event *group_event)
+static inline void group_set_inactive(struct perf_event *group_event)
 {
 	struct perf_event *event;
 
-	if (!event_update_userpage(group_event))
-		return;
+	event_set_inactive(group_event);
+	for_each_sibling_event(event, group_event) {
+		if (event->state <= PERF_EVENT_STATE_OFF)
+			continue;
 
-	for_each_sibling_event(event, group_event)
-		event_update_userpage(event);
+		event_set_inactive(event);
+	}
 }
 
 struct merge_sched_data {
@@ -4154,29 +4172,38 @@ static int merge_sched_in(struct perf_event *event, void *data)
 	    !(msd->event_type & EVENT_GUEST))
 		return 0;
 
-	if (group_can_go_on(event, msd->can_add_hw)) {
-		if (!group_sched_in(event, ctx))
-			list_add_tail(&event->active_list, get_event_list(event));
+	if (group_can_go_on(event, msd->can_add_hw) &&
+	    !group_sched_in(event, ctx)) {
+		list_add_tail(&event->active_list, get_event_list(event));
+		return 0;
 	}
 
-	if (event->state == PERF_EVENT_STATE_INACTIVE) {
-		msd->can_add_hw = 0;
-		if (event->attr.pinned) {
-			perf_cgroup_event_disable(event, ctx);
-			perf_event_set_state(event, PERF_EVENT_STATE_ERROR);
+	/*
+	 * Partial group rollback in group_sched_in() may have consumed
+	 * pending_disable and moved the event to OFF.
+	 */
+	if (event->state <= PERF_EVENT_STATE_OFF)
+		return 0;
 
-			if (*perf_event_fasync(event))
-				event->pending_kill = POLL_ERR;
+	msd->can_add_hw = 0;
+	if (event->attr.pinned) {
+		perf_cgroup_event_disable(event, ctx);
+		perf_event_set_state(event, PERF_EVENT_STATE_ERROR);
 
-			event->pending_wakeup = 1;
-			irq_work_queue(&event->pending_irq);
-		} else {
-			struct perf_cpu_pmu_context *cpc = this_cpc(event->pmu_ctx->pmu);
+		if (*perf_event_fasync(event))
+			event->pending_kill = POLL_ERR;
 
-			event->pmu_ctx->rotate_necessary = 1;
-			perf_mux_hrtimer_restart(cpc);
-			group_update_userpage(event);
-		}
+		event->pending_wakeup = 1;
+		irq_work_queue(&event->pending_irq);
+	} else {
+		struct perf_cpu_pmu_context *cpc = this_cpc(event->pmu_ctx->pmu);
+
+		event->pmu_ctx->rotate_necessary = 1;
+		perf_mux_hrtimer_restart(cpc);
+
+		group_set_inactive(event);
+		list_add_tail(&event->active_list,
+			      &event->pmu_ctx->flexible_active);
 	}
 
 	return 0;
@@ -4702,10 +4729,10 @@ static int event_enable_on_exec(struct perf_event *event,
 		return 0;
 
 	event->attr.enable_on_exec = 0;
-	if (event->state >= PERF_EVENT_STATE_INACTIVE)
+	if (event->state >= PERF_EVENT_STATE_ON)
 		return 0;
 
-	perf_event_set_state(event, PERF_EVENT_STATE_INACTIVE);
+	perf_event_set_state(event, PERF_EVENT_STATE_ON);
 
 	return 1;
 }
@@ -5032,13 +5059,13 @@ static int perf_event_read(struct perf_event *event, bool group)
 		preempt_enable();
 		ret = data.ret;
 
-	} else if (state == PERF_EVENT_STATE_INACTIVE) {
+	} else if (state >= PERF_EVENT_STATE_ON) {
 		struct perf_event_context *ctx = event->ctx;
 		unsigned long flags;
 
 		raw_spin_lock_irqsave(&ctx->lock, flags);
-		state = event->state;
-		if (state != PERF_EVENT_STATE_INACTIVE) {
+		if (event->state != state) {
+			state = event->state;
 			raw_spin_unlock_irqrestore(&ctx->lock, flags);
 			goto again;
 		}
@@ -9155,7 +9182,7 @@ perf_iterate_ctx(struct perf_event_context *ctx,
 
 	list_for_each_entry_rcu(event, &ctx->event_list, event_entry) {
 		if (!all) {
-			if (event->state < PERF_EVENT_STATE_INACTIVE)
+			if (event->state < PERF_EVENT_STATE_ON)
 				continue;
 			if (!event_filter_match(event))
 				continue;
@@ -9179,7 +9206,7 @@ static void perf_iterate_sb_cpu(perf_iterate_f output, void *data)
 		if (!smp_load_acquire(&event->ctx))
 			continue;
 
-		if (event->state < PERF_EVENT_STATE_INACTIVE)
+		if (event->state < PERF_EVENT_STATE_ON)
 			continue;
 		if (!event_filter_match(event))
 			continue;
@@ -13554,7 +13581,7 @@ perf_event_alloc(struct perf_event_attr *attr, int cpu,
 	event->ns		= get_pid_ns(task_active_pid_ns(current));
 	event->id		= atomic64_inc_return(&perf_event_id);
 
-	event->state		= PERF_EVENT_STATE_INACTIVE;
+	event->state		= PERF_EVENT_STATE_ON;
 
 	if (parent_event)
 		event->event_caps = parent_event->event_caps;
@@ -14600,7 +14627,7 @@ static void __perf_pmu_install_event(struct pmu *pmu,
 	event->pmu_ctx = epc;
 
 	if (event->state >= PERF_EVENT_STATE_OFF)
-		event->state = PERF_EVENT_STATE_INACTIVE;
+		event->state = PERF_EVENT_STATE_ON;
 	perf_install_in_context(ctx, event, cpu);
 
 	/*
@@ -15038,8 +15065,8 @@ inherit_event(struct perf_event *parent_event,
 	 * not its attr.disabled bit.  We hold the parent's mutex,
 	 * so we won't race with perf_event_{en, dis}able_family.
 	 */
-	if (parent_state >= PERF_EVENT_STATE_INACTIVE)
-		child_event->state = PERF_EVENT_STATE_INACTIVE;
+	if (parent_state >= PERF_EVENT_STATE_ON)
+		child_event->state = PERF_EVENT_STATE_ON;
 	else
 		child_event->state = PERF_EVENT_STATE_OFF;
 
-- 
2.56.1.915.g69d5ec7298-goog

