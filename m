Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848979;
	b=X52NhnGRLe57pmE3LvBnfv2fH8BR0dNXmgm/QYoeUGcPowe6Kt561PVaDyEfnoYlMvvG
	 ped0yJq3N+3w+QcAxauZRqxfGoDcD/tAnPJnOZEKohRpMYMfrk/ODjAD7gyinAfcNvryM
	 9JzmFAIFlWeErGfu2cT7Mqtyy8o05X1E/sLKwX2jRoeVgUNkZMmjcUB56LWO+OCDQ9LnC
	 d8JFlGRmlMGp3oSOXFGtMpj/xhOxe5TCkb81YUGG1ct+q4y49IOzyYIbrDfRbX9Upe//M
	 46UHWhcPqkpTYwzTj4IqfKCqTyiTVJhYOgqr1W+TUycpJwuauWeTsxIHfmK0/mLMrtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848979;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QZJ4KcD0K5T3Y6Hvy8biYh0NwnPAnZzvWQVaL+fX5QI=;
	b=GRTuYSk2DdymKsnbhEQCEtFr/LZRkMFyCmMTtOu1fAvRld/sKOYL7MRreiZZOgg734rB
	 pRzDsG2l1Nx9V/Oxr661qv7p2vcqu5TIRa7OfFAAox9/mVvIXFQ+1mKph1u66vVf5tiwp
	 3g7NxZQnBHTiqkt8rkFO4D9Xy0ROrGy/X6G8xiCYATYiQaSoroVAeOSlPkDB8ZQO/e2eT
	 lT04/sprRmde+ho/T/hRYSf6fM0U/Wmrx0hT7f/aSevJT49z0oz+/eAdJTKoiH0F/FbV2
	 xa64BJFntcWiZ6idEtdROMngiguq0M4WwdlkJx6f/UZ7zVny+W9SlwgCO6C4TTJAAXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YFvslfwx;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B423E606A31A;
	Wed,  9 Dec 2026 20:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B423E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YFvslfwx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796848978; x=1828384978;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QZJ4KcD0K5T3Y6Hvy8biYh0NwnPAnZzvWQVaL+fX5QI=;
  b=YFvslfwx/5g+TFcciWHOg0VM7PzarB3KOC2qjvqWWGY+XHWW3OS4m8TS
   zf/vtDTw89jrPL9CfaNy53q61IF1USjG2GsuXH2lOCsttUyK50tCXIfuR
   OlRKw+0BSfMQNqUyXhFXXZXEHhAFv5nVWWK8Pggx83S9Fworcy5m15K8f
   4fwexuuVGbDCvk5EJB8vewcAjH5NhM0Gcl/uFCst2mHpfXS+782KjYQVO
   wtTkqyxa2zCnLrPqjRtItZlHoSDlDlKJBJpJLiIbCkXkg+AN54n30ZLMr
   GR7+hBuLXiTp4jNbpGU3pugYhknEvFEKiE/Ekw5bwhRKUHO64A13wHGs1
   Q==;
X-CSE-ConnectionGUID: djETeSFtTYCEL9zBbauqCA==
X-CSE-MsgGUID: iGy4z0ImTfmex0PfdyCeUg==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36463096"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:42:58 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:27964]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id b9bc2c79-3564-4ff6-b053-bd317477117a; Wed, 9 Dec 2026 20:42:58 +0000 (UTC)
X-Farcaster-Flow-ID: b9bc2c79-3564-4ff6-b053-bd317477117a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 20:42:57 +0000
Received: from u34cccd802f2d52.amazon.com (10.106.239.16) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 20:42:55 +0000
From: Haris Okanovic <harisokn@amazon.com>
To: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
CC: Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
	<jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
	<adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-perf-users@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <harisokn@amazon.com>
Subject: [PATCH v4 1/3] perf/core: Add PERF_PMU_SCOPE_DEVICE
Date: Wed, 9 Dec 2026 14:42:21 -0600
Message-ID: <20261209204223.2830795-2-harisokn@amazon.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209204223.2830795-1-harisokn@amazon.com>
References: <20261209204223.2830795-1-harisokn@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Add a "device" pmu::scope for PMUs counted on a single CPU drawn
from a driver-supplied set instead of a fixed topology.

This mechanism is implemented by new callbacks: filter_allowed_cpus()
is invoked to constrain the running CPU set to an allowed set for a
particular device; migrate_cpu() is used to perform any device specific
migration steps. Both are optional, e.g. for devices that can run on
any CPU or have no additional migration steps.

Placement initially happens in perf_pmu_register(), before the PMU's
device is created and before it becomes visible to perf_try_init_event(),
and is subsequently re-evaluated on hotplug events. A new CPU selection
is made only when the previous one is offline or no longer allowed by
filter_allowed_cpus(), and starts from a cursor so that several devices
spread out rather than piling onto one CPU.

PMU events of these devices follow the chosen CPU. They are initially
bound to a CPU in perf_try_init_event() then reassigned by
perf_pmu_migrate_context() when a new CPU is selected.

A PMU whose allowed CPUs are all offline is left without one, rather
than counted on an offline CPU. Its 'cpumask' attribute then reads
empty, perf_try_init_event() fails with -ENODEV, and a later hotplug
event places it again. The same happens while the system is shutting
down, where following every dying CPU in turn would cost an RCU grace
period per hop for counters nobody will read again.

The initial CPU assignment can race with migration, leaving a stranded
event. A sequence counter is added to close this gap without additional
locks. A count in struct pmu increments on each migration and is copied
to struct perf_event on init. The copied count is checked again before
the event is installed, under the same context mutex, which causes
perf_event_open() and perf_event_create_kernel_counter() to return -EBUSY
during migration periods.

Signed-off-by: Haris Okanovic <harisokn@amazon.com>
---
 include/linux/perf_event.h |  39 ++++++
 kernel/events/core.c       | 257 +++++++++++++++++++++++++++++++++++--
 2 files changed, 286 insertions(+), 10 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef1..46cf11176c306 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -317,6 +317,7 @@ enum perf_pmu_scope {
 	PERF_PMU_SCOPE_CLUSTER,
 	PERF_PMU_SCOPE_PKG,
 	PERF_PMU_SCOPE_SYS_WIDE,
+	PERF_PMU_SCOPE_DEVICE,
 	PERF_PMU_MAX_SCOPE,
 };
 
@@ -351,6 +352,15 @@ struct pmu {
 	 */
 	unsigned int			scope;
 
+	/* The CPU this PMU counts on for PERF_PMU_SCOPE_DEVICE */
+	int				cpu;
+
+	/*
+	 * Ticks before and after changes to pmu::cpu, so that an event
+	 * being created can tell whether the PMU moved under it.
+	 */
+	unsigned int			migrate_seq;
+
 	struct perf_cpu_pmu_context * __percpu *cpu_pmu_context;
 	atomic_t			exclusive_cnt; /* < 0: cpu; > 0: tsk */
 	int				task_ctx_nr;
@@ -589,6 +599,29 @@ struct pmu {
 	 * Check period value for PERF_EVENT_IOC_PERIOD ioctl.
 	 */
 	int (*check_period)		(struct perf_event *event, u64 value); /* optional */
+
+	/*
+	 * Narrow @allowed_cpus (a set of candidate CPUs) down to the ones this
+	 * PMU can be counted on. Called when CPU assignment needs to be
+	 * reconsidered. Returning an error, or an empty @allowed_cpus, leaves
+	 * the PMU without a CPU until the next hotplug event.
+	 * Runs on PERF_PMU_SCOPE_DEVICE PMUs only, with pmus_lock held, and may
+	 * be called from a CPU hotplug notifier with cpu_hotplug_lock held.
+	 * It must therefore not take cpus_read_lock(), nor register or
+	 * unregister a PMU.
+	 */
+	int (*filter_allowed_cpus)(struct pmu *pmu, struct cpumask *allowed_cpus); /* optional */
+
+	/*
+	 * Called when the PMU is assigned @cpu, with its events stopped: for
+	 * the first assignment while pmu::cpu is still -1, and afterwards
+	 * from inside perf_pmu_migrate_context(), before pmu::cpu is updated.
+	 * Runs on PERF_PMU_SCOPE_DEVICE PMUs only, with pmus_lock held, and may
+	 * be called from a CPU hotplug notifier with cpu_hotplug_lock held.
+	 * It must therefore not take cpus_read_lock(), nor register or
+	 * unregister a PMU.
+	 */
+	void (*migrate_cpu)(struct pmu *pmu, unsigned int cpu); /* optional */
 };
 
 enum perf_addr_filter_action_t {
@@ -855,6 +888,12 @@ struct perf_event {
 	int				oncpu;
 	int				cpu;
 
+	/*
+	 * Copy of pmu::migrate_seq on event init to detect migration of the
+	 * PMU under PERF_PMU_SCOPE_DEVICE.
+	 */
+	unsigned int			pmu_migrate_seq;
+
 	struct list_head		owner_entry;
 	struct task_struct		*owner;
 
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 365fe0e38ae45..cd39c8e48f64e 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -470,8 +470,18 @@ static cpumask_var_t perf_online_die_mask;
 static cpumask_var_t perf_online_cluster_mask;
 static cpumask_var_t perf_online_pkg_mask;
 static cpumask_var_t perf_online_sys_mask;
+static cpumask_var_t perf_device_scope_mask;
 static struct kmem_cache *perf_event_cache;
 
+/*
+ * Where to start looking for the next PERF_PMU_SCOPE_DEVICE PMU's CPU,
+ * so that several of them spread out instead of piling onto one CPU.
+ */
+static int perf_device_scope_cursor = -1;
+
+/* Set by perf_reboot() while the system is on its way down. */
+static bool perf_shutting_down __read_mostly;
+
 #ifdef CONFIG_PERF_GUEST_MEDIATED_PMU
 static DEFINE_PER_CPU(bool, guest_ctx_loaded);
 
@@ -12874,12 +12884,99 @@ static inline struct cpumask *perf_scope_cpumask(unsigned int scope)
 	return NULL;
 }
 
+/*
+ * Move a PERF_PMU_SCOPE_DEVICE PMU to one of @requested_cpus.
+ *
+ * Uses the pre-allocated perf_device_scope_mask global to avoid
+ * allocation during hotplug; protected by pmus_lock.
+ */
+static int perf_pmu_set_cpu(struct pmu *pmu,
+			    const struct cpumask *requested_cpus)
+{
+	struct cpumask *allowed_cpus = perf_device_scope_mask;
+	int new_cpu, ret;
+
+	lockdep_assert_held(&pmus_lock);
+
+	/* A PMU can only be counted on a CPU that perf has online. */
+	cpumask_and(allowed_cpus, requested_cpus, perf_online_mask);
+	if (cpumask_empty(allowed_cpus))
+		return -ENODEV;
+
+	if (pmu->filter_allowed_cpus) {
+		ret = pmu->filter_allowed_cpus(pmu, allowed_cpus);
+		if (ret)
+			return ret;
+
+		if (cpumask_empty(allowed_cpus))
+			return -ENODEV;
+	}
+
+	/* Stay where we are for as long as that CPU is still allowed. */
+	if ((unsigned int)pmu->cpu < nr_cpu_ids &&
+	    cpumask_test_cpu(pmu->cpu, allowed_cpus))
+		return 0;
+
+	new_cpu = cpumask_next_wrap(perf_device_scope_cursor, allowed_cpus);
+	if ((unsigned int)new_cpu >= nr_cpu_ids)
+		return -ENODEV;
+
+	perf_device_scope_cursor = new_cpu;
+
+	WRITE_ONCE(pmu->migrate_seq, pmu->migrate_seq + 1);
+	smp_wmb(); /* pairs with the smp_rmb() in perf_try_init_event() */
+
+	/*
+	 * A PMU being placed for the first time (pmu->cpu = -1) has no events
+	 * yet, and no CPU to migrate them from.
+	 */
+	if ((unsigned int)pmu->cpu < nr_cpu_ids) {
+		perf_pmu_migrate_context(pmu, pmu->cpu, new_cpu);
+	} else {
+		if (pmu->migrate_cpu)
+			pmu->migrate_cpu(pmu, new_cpu);
+
+		WRITE_ONCE(pmu->cpu, new_cpu);
+	}
+
+	smp_wmb(); /* pairs with the smp_rmb() in perf_try_init_event() */
+	WRITE_ONCE(pmu->migrate_seq, pmu->migrate_seq + 1);
+
+	return 0;
+}
+
+/* Did the PMU move after the event was initialized? */
+static bool perf_event_pmu_moved(struct perf_event *event)
+{
+	struct pmu *pmu = event->pmu;
+
+	if (pmu->scope != PERF_PMU_SCOPE_DEVICE)
+		return false;
+
+	/*
+	 * An odd seq means the event was created during a move, so treat it
+	 * as moved.
+	 */
+	return (event->pmu_migrate_seq & 1) ||
+	       READ_ONCE(pmu->migrate_seq) != event->pmu_migrate_seq;
+}
+
 static ssize_t cpumask_show(struct device *dev, struct device_attribute *attr,
 			    char *buf)
 {
 	struct pmu *pmu = dev_get_drvdata(dev);
-	struct cpumask *mask = perf_scope_cpumask(pmu->scope);
+	struct cpumask *mask;
+
+	/* These PMU devices count on a single CPU; see pmu::cpu. */
+	if (pmu->scope == PERF_PMU_SCOPE_DEVICE) {
+		int cpu = READ_ONCE(pmu->cpu);
 
+		if ((unsigned int)cpu >= nr_cpu_ids)
+			return 0;
+		return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(cpumask_of(cpu)));
+	}
+
+	mask = perf_scope_cpumask(pmu->scope);
 	if (mask)
 		return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(mask));
 	return 0;
@@ -13037,6 +13134,12 @@ int perf_pmu_register(struct pmu *_pmu, const char *name, int type)
 		      "Can not register a pmu with an invalid scope.\n"))
 		return -EINVAL;
 
+	if (WARN_ONCE(pmu->scope != PERF_PMU_SCOPE_DEVICE &&
+		      (pmu->filter_allowed_cpus || pmu->migrate_cpu),
+		      "Can not register a pmu with CPU callbacks outside device scope.\n"))
+		return -EINVAL;
+
+	pmu->cpu = -1; /* chosen below for PERF_PMU_SCOPE_DEVICE */
 	pmu->name = name;
 
 	if (type >= 0)
@@ -13069,6 +13172,16 @@ int perf_pmu_register(struct pmu *_pmu, const char *name, int type)
 		__perf_mux_hrtimer_init(cpc, cpu);
 	}
 
+	/*
+	 * Pick the initial CPU to count on. Failure is not fatal: the PMU
+	 * registers without a CPU and the next hotplug event places it.
+	 */
+	if (pmu->scope == PERF_PMU_SCOPE_DEVICE) {
+		int ret = perf_pmu_set_cpu(pmu, perf_online_mask);
+
+		WARN_ON(ret);
+	}
+
 	if (pmu_bus_running && !pmu->dev) {
 		int ret = pmu_dev_alloc(pmu);
 		if (ret)
@@ -13311,7 +13424,27 @@ static int perf_try_init_event(struct pmu *pmu, struct perf_event *event)
 		goto err_destroy;
 	}
 
-	if (pmu->scope != PERF_PMU_SCOPE_NONE && event->cpu >= 0) {
+	if (pmu->scope == PERF_PMU_SCOPE_DEVICE) {
+		int cpu;
+
+		/* A device is not per-task; its counters cannot follow one. */
+		if (event->attach_state & PERF_ATTACH_TASK) {
+			ret = -EINVAL;
+			goto err_destroy;
+		}
+
+		event->pmu_migrate_seq = READ_ONCE(pmu->migrate_seq);
+		smp_rmb(); /* pairs with the smp_wmb()s in perf_pmu_set_cpu() */
+
+		cpu = READ_ONCE(pmu->cpu);
+		if ((unsigned int)cpu >= nr_cpu_ids) {
+			/* No CPU this PMU may be counted on is online. */
+			ret = -ENODEV;
+			goto err_destroy;
+		}
+
+		event->cpu = cpu;
+	} else if (pmu->scope != PERF_PMU_SCOPE_NONE && event->cpu >= 0) {
 		const struct cpumask *cpumask;
 		struct cpumask *pmu_cpumask;
 		int cpu;
@@ -14270,6 +14403,12 @@ SYSCALL_DEFINE5(perf_event_open,
 		goto err_locked;
 	}
 
+	/* The PMU may have moved since it was picked; retry if so. */
+	if (perf_event_pmu_moved(event)) {
+		err = -EBUSY;
+		goto err_locked;
+	}
+
 	if (!task) {
 		/*
 		 * Check if the @cpu we're creating an event for is online.
@@ -14574,6 +14713,12 @@ perf_event_create_kernel_counter(struct perf_event_attr *attr, int cpu,
 	}
 	event->pmu_ctx = pmu_ctx;
 
+	/* The PMU may have moved since it was picked; retry if so. */
+	if (perf_event_pmu_moved(event)) {
+		err = -EBUSY;
+		goto err_pmu_ctx;
+	}
+
 	if (!task) {
 		/*
 		 * Check if the @cpu we're creating an event for is online.
@@ -14703,15 +14848,24 @@ void perf_pmu_migrate_context(struct pmu *pmu, int src_cpu, int dst_cpu)
 
 	__perf_pmu_remove(src_ctx, pmu, &events);
 
-	if (!list_empty(&events)) {
-		/*
-		 * Wait for the events to quiesce before re-instating them.
-		 */
+	/*
+	 * Wait for the events to quiesce before re-instating them.
+	 */
+	if (!list_empty(&events))
 		synchronize_rcu();
 
-		__perf_pmu_install(dst_ctx, dst_cpu, pmu, &events);
+	if (pmu->scope == PERF_PMU_SCOPE_DEVICE) {
+		lockdep_assert_held(&pmus_lock);
+
+		if (pmu->migrate_cpu)
+			pmu->migrate_cpu(pmu, dst_cpu);
+
+		WRITE_ONCE(pmu->cpu, dst_cpu);
 	}
 
+	if (!list_empty(&events))
+		__perf_pmu_install(dst_ctx, dst_cpu, pmu, &events);
+
 	mutex_unlock(&dst_ctx->mutex);
 	mutex_unlock(&src_ctx->mutex);
 }
@@ -15349,6 +15503,7 @@ static void __init perf_event_init_all_cpus(void)
 	zalloc_cpumask_var(&perf_online_cluster_mask, GFP_KERNEL);
 	zalloc_cpumask_var(&perf_online_pkg_mask, GFP_KERNEL);
 	zalloc_cpumask_var(&perf_online_sys_mask, GFP_KERNEL);
+	zalloc_cpumask_var(&perf_device_scope_mask, GFP_KERNEL);
 
 
 	for_each_possible_cpu(cpu) {
@@ -15385,6 +15540,65 @@ static void perf_swevent_init_cpu(unsigned int cpu)
 	mutex_unlock(&swhash->hlist_mutex);
 }
 
+/*
+ * Leave @pmu without a CPU, because none of the CPUs it is allowed to
+ * count on are presently online.
+ */
+static void perf_pmu_unplace(struct pmu *pmu)
+{
+	lockdep_assert_held(&pmus_lock);
+
+	/*
+	 * Nothing to do if it is already unplaced, and nothing to be done
+	 * while its CPU is still online
+	 */
+	if ((unsigned int)pmu->cpu >= nr_cpu_ids ||
+	    cpumask_test_cpu(pmu->cpu, perf_online_mask))
+		return;
+
+	WRITE_ONCE(pmu->migrate_seq, pmu->migrate_seq + 1);
+	smp_wmb(); /* pairs with the smp_rmb() in perf_try_init_event() */
+
+	WRITE_ONCE(pmu->cpu, -1);
+
+	smp_wmb(); /* pairs with the smp_rmb() in perf_try_init_event() */
+	WRITE_ONCE(pmu->migrate_seq, pmu->migrate_seq + 1);
+}
+
+static void perf_pmu_rebind(struct pmu *pmu)
+{
+	lockdep_assert_held(&pmus_lock);
+
+	/*
+	 * An empty mask legitimately happens for the last CPU in the
+	 * perf_reboot() teardown, when there is nothing left to migrate to.
+	 * Avoid a migration storm on shutdown by unplacing the PMU when
+	 * perf_shutting_down is set.
+	 */
+	if (READ_ONCE(perf_shutting_down) || cpumask_empty(perf_online_mask)) {
+		perf_pmu_unplace(pmu);
+		return;
+	}
+
+	/* A PMU may be constrained to CPUs that are all presently offline. */
+	if (perf_pmu_set_cpu(pmu, perf_online_mask))
+		perf_pmu_unplace(pmu);
+}
+
+static void perf_pmu_rebind_all(void)
+{
+	struct pmu *pmu;
+
+	lockdep_assert_held(&pmus_lock);
+
+	list_for_each_entry(pmu, &pmus, entry) {
+		if (pmu->scope != PERF_PMU_SCOPE_DEVICE)
+			continue;
+
+		perf_pmu_rebind(pmu);
+	}
+}
+
 #if defined CONFIG_HOTPLUG_CPU || defined CONFIG_KEXEC_CORE
 static void __perf_event_exit_context(void *__info)
 {
@@ -15408,10 +15622,17 @@ static void perf_event_clear_cpumask(unsigned int cpu)
 	cpumask_clear_cpu(cpu, perf_online_mask);
 
 	for (scope = PERF_PMU_SCOPE_NONE + 1; scope < PERF_PMU_MAX_SCOPE; scope++) {
-		const struct cpumask *cpumask = perf_scope_cpu_topology_cpumask(scope, cpu);
-		struct cpumask *pmu_cpumask = perf_scope_cpumask(scope);
+		const struct cpumask *cpumask;
+		struct cpumask *pmu_cpumask;
 
 		target[scope] = -1;
+
+		if (scope == PERF_PMU_SCOPE_DEVICE)
+			continue;
+
+		cpumask = perf_scope_cpu_topology_cpumask(scope, cpu);
+		pmu_cpumask = perf_scope_cpumask(scope);
+
 		if (WARN_ON_ONCE(!pmu_cpumask || !cpumask))
 			continue;
 
@@ -15428,6 +15649,12 @@ static void perf_event_clear_cpumask(unsigned int cpu)
 		    WARN_ON_ONCE(pmu->scope >= PERF_PMU_MAX_SCOPE))
 			continue;
 
+		if (pmu->scope == PERF_PMU_SCOPE_DEVICE) {
+			if (pmu->cpu == (int)cpu)
+				perf_pmu_rebind(pmu);
+			continue;
+		}
+
 		if (target[pmu->scope] >= 0 && target[pmu->scope] < nr_cpu_ids)
 			perf_pmu_migrate_context(pmu, cpu, target[pmu->scope]);
 	}
@@ -15473,6 +15700,9 @@ static void perf_event_setup_cpumask(unsigned int cpu)
 	 */
 	if (cpumask_empty(perf_online_mask)) {
 		for (scope = PERF_PMU_SCOPE_NONE + 1; scope < PERF_PMU_MAX_SCOPE; scope++) {
+			if (scope == PERF_PMU_SCOPE_DEVICE)
+				continue;
+
 			pmu_cpumask = perf_scope_cpumask(scope);
 			if (WARN_ON_ONCE(!pmu_cpumask))
 				continue;
@@ -15482,8 +15712,12 @@ static void perf_event_setup_cpumask(unsigned int cpu)
 	}
 
 	for (scope = PERF_PMU_SCOPE_NONE + 1; scope < PERF_PMU_MAX_SCOPE; scope++) {
-		const struct cpumask *cpumask = perf_scope_cpu_topology_cpumask(scope, cpu);
+		const struct cpumask *cpumask;
+
+		if (scope == PERF_PMU_SCOPE_DEVICE)
+			continue;
 
+		cpumask = perf_scope_cpu_topology_cpumask(scope, cpu);
 		pmu_cpumask = perf_scope_cpumask(scope);
 
 		if (WARN_ON_ONCE(!pmu_cpumask || !cpumask))
@@ -15512,6 +15746,7 @@ int perf_event_init_cpu(unsigned int cpu)
 	mutex_lock(&ctx->mutex);
 	cpuctx->online = 1;
 	mutex_unlock(&ctx->mutex);
+	perf_pmu_rebind_all();
 	mutex_unlock(&pmus_lock);
 
 	return 0;
@@ -15528,6 +15763,8 @@ perf_reboot(struct notifier_block *notifier, unsigned long val, void *v)
 {
 	int cpu;
 
+	WRITE_ONCE(perf_shutting_down, true);
+
 	for_each_online_cpu(cpu)
 		perf_event_exit_cpu(cpu);
 
-- 
Haris Okanovic
AWS Graviton

