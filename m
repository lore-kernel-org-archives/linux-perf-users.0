Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373460;
	b=kX3Ft/+5NFgbbpWdr1j211WQ7evqPHHMwilnRCQlggMjG0JDRwXUC4wvHBYsPXST8DZd
	 hEuV5loDqPS+z8u8kCDXsfdU1CKyqMbil1NMpNv1ZDj83ZhVLFPws67z9exynheZO3dxU
	 BiJdcS3/Jr4Z1cT9FeyTAMztGDi/mLbp0gnw5wSW4vLdrzMc8aw4QBDXDniWUJVK3NFdn
	 AUWjWWQh9xkSAC8AXUfRH4Scafk61aK1ko/W3qYs/mbiugmrDwshAIppS5dxPBrcs8mgE
	 UGGH+cNjLIPX5iu9cxt7FAImHMjK65/dDgZLUADgdmMIJL4BsgZWxm7ZC5JII1lESUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XmNib2bloWi5217gJRkshNic9fFFgMUCJbE6NFwBz/E=;
	b=YOyPKUEitLe/FH18LrrIV1gChYbioT/AeKWw3yWiO9r6/BWjRIZfL/NhEXGH/4FbdFos
	 hLQ0J15tDZtvoP5O3GsXpgx/hDixdI/piI9e80h7P/mT1w6MQlQ/jjxsCvAHJiYr1SkU6
	 BDJjb3aqiMDTpoV2rEQXIKBELylnPTNeRnuB7D9z/vDta1d+rTmtMRs7S6SQ27ZnyWiJU
	 6y5BLeKMEf3n8HcFFmuJzvemmAQSiaess/pSjBmrORWODTW75ZCfRTAKd17n+95zbjJAO
	 nJXGBIi+24ZvnizhdfUTNs2Yi/ol/YI73VqAShumOJmCInUSbwy3hpL9Xzq+b/vD9EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JL/Pcppk";
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D232D606A31A
	for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 12:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D232D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JL/Pcppk
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ccca948203aso1463752a12.3
        for <linux-perf-users@vger.kernel.org>; Sun, 27 Dec 2026 04:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798373459; x=1798978259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmNib2bloWi5217gJRkshNic9fFFgMUCJbE6NFwBz/E=;
        b=JL/PcppkK9wh1eQmoFNKWEPuVQqkJ+RaKy19ikpErNISWDpf9ZnovEWppLiiyP9kia
         nE8/qqjVn5ofjQj4kZXp/Wo4S7om742U1fM2s9Kiks7oBm/QQLnxZYJFxKThh3GstAWE
         Gw+b8K/eLrT/eDT3qN/vsbE4iUouJiIBWRjBWki6/MfLtvy7t0RK/6hHi4QZM23oqXoM
         q75xXaeZpA159KltRm3l3/H5W6pfantmYwriyG2C2K2PxpHIeJsKY6pzAD3gcnenPBNY
         zcBlcga3Sa0ZrbbsxDgIeu+6bDjPb76LFzqKT97+mrE64YhaVBwg0JAi71i99CDamHO7
         tPMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373459; x=1798978259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmNib2bloWi5217gJRkshNic9fFFgMUCJbE6NFwBz/E=;
        b=sq7qdlNOoLMmxr3w5jEeno6jKpSfykhuCUeeEbaJg/GXlCJjE31V5lbxbgqcJk7MVK
         AB3Oqs4cQOqy5vbyalKLfNVNPi2TS4v3vNdehn4oq6+QdO2nlqpv8E+NviT+1iczuw2L
         9tWr/wApO7h6KBux7o/gNNMKW+ZM46eqaWyTc7TtqU+ZNwjgARstrTdBlKZZcuYg/x1o
         m8JjLAnRLtloaihvp0mpQerv5+1HVo4Wtq/wNqnLxuny+O2vDcy7pluOoa0eBKaTNpta
         miFS07l6Mf5FGyznlAFOhyc3avzgjXcFKgxzz+oP4t/gxOr9WN8tt192zt/dCPSwb02U
         BBNg==
X-Forwarded-Encrypted: i=1; AL+hErHU1785sULrM5Owus2k8oWe4QRanFlnw23KBOj36uXhDWSTSJUZVYAV4hB+BtYRh2DlJOingODoC5+fbcdiG/EF@vger.kernel.org
X-Gm-Message-State: AB4q+uF5yJajvI8NiJZhK11q6oUnsuF64tHJR2kOpg0mx3g2rfd4HIuy
	MSRJ9cQZ5gGbC1KmEuxIAN1r79Jkcnag/YUz2dfysK1SKD0mFUzv3SSD
X-Gm-Gg: AZFdTZfMScl6PvFiaK0p664Ky3I/TV3RiXfb0BxczL6dphvL4XASITakkE/PumLKWg/
	FUEm5h3SVY6ccDDRItmIRCb7v2eNq+wkGZD3Cj7JEjZKZzdXHGpkB2BYIhcJj8kjDq+R1FVoOiR
	aPSWF4ZjgDZaBBnM/00G+gunhJdYTXrdkZLqvQVzIeG0riXaVu53ociGQN7+1jBqD39+QUzQtxk
	Xo+kanC3hCBD1D/Occ/22vHvMQsQB2iugXo33K6720S7xBHWNxueEeUQSZxaYFJLZAHB4JnXtZY
	o8V8RSPAY0QQcqztt1/18jssbw3/s2+ELWvLVSDU2FF7o2ZnBvqtUrfXbmCrs7O1vOMWbOXQOrU
	R17IF/x761P3C/sDE9MknGTaCfOaYYudC4yK9oj1PYIAIYn5sauT3mWCHDhXWal2H036GPWaHHb
	d/hTkdpz+gCsgTVqXiCfpzzdoJbVI4C8WrQ1iapjMcpPKbmFvtQhp/8MyQXFeYMQSw/RTpSosWo
	AiE/dLboMLeOwPWfp4cxXJLlkrMgRg0JVjdOHEG4HfyC7S3biCmhotWTOk5b7SHhBTq29h6irtN
	A+5U7WZsunRmnUYsGYtFhMOTEkhH3dnXs9AfOB6M2rr7/5g2oD/NGCl1sJPHR6KQQ27sk5nTQYu
	Mw93eBC34iIbkkztF+Y2Vj2UNFl7/AvRZnkhxRWV8YEaIL9VJ6mMqSCO/nJaQ6JHqEQ==
X-Received: by 2002:a17:90b:1847:b0:3b5:d94a:fdeb with SMTP id 98e67ed59e1d1-3bbbaeb5620mr12581290a91.6.1798373458792;
        Sun, 27 Dec 2026 04:10:58 -0800 (PST)
Received: from gmail.com ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm37854970a91.17.2026.12.27.04.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:10:58 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Haris Okanovic <harisokn@amazon.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>,
	"Mark Rutland" <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	"Ingo Molnar" <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] perf/core: Add PERF_PMU_SCOPE_DEVICE
Date: Sun, 27 Dec 2026 20:10:48 +0800
Message-ID: <20261227121049.3357616-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209204223.2830795-2-harisokn@amazon.com>
References: 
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

On Wed, 9 Dec 2026 14:42:21 -0600 Haris Okanovic <harisokn@amazon.com> wrote:

> Add a "device" pmu::scope for PMUs counted on a single CPU drawn
> from a driver-supplied set instead of a fixed topology.
> 
> This mechanism is implemented by new callbacks: filter_allowed_cpus()
> is invoked to constrain the running CPU set to an allowed set for a
> particular device; migrate_cpu() is used to perform any device specific
> migration steps. Both are optional, e.g. for devices that can run on
> any CPU or have no additional migration steps.
> 
> Placement initially happens in perf_pmu_register(), before the PMU's
> device is created and before it becomes visible to perf_try_init_event(),
> and is subsequently re-evaluated on hotplug events. A new CPU selection
> is made only when the previous one is offline or no longer allowed by
> filter_allowed_cpus(), and starts from a cursor so that several devices
> spread out rather than piling onto one CPU.
> 
> PMU events of these devices follow the chosen CPU. They are initially
> bound to a CPU in perf_try_init_event() then reassigned by
> perf_pmu_migrate_context() when a new CPU is selected.
> 
> A PMU whose allowed CPUs are all offline is left without one, rather
> than counted on an offline CPU. Its 'cpumask' attribute then reads
> empty, perf_try_init_event() fails with -ENODEV, and a later hotplug
> event places it again. The same happens while the system is shutting
> down, where following every dying CPU in turn would cost an RCU grace
> period per hop for counters nobody will read again.
> 
> The initial CPU assignment can race with migration, leaving a stranded
> event. A sequence counter is added to close this gap without additional
> locks. A count in struct pmu increments on each migration and is copied
> to struct perf_event on init. The copied count is checked again before
> the event is installed, under the same context mutex, which causes
> perf_event_open() and perf_event_create_kernel_counter() to return -EBUSY
> during migration periods.
> 
> Signed-off-by: Haris Okanovic <harisokn@amazon.com>
> ---
>  include/linux/perf_event.h |  39 ++++++
>  kernel/events/core.c       | 257 +++++++++++++++++++++++++++++++++++--
>  2 files changed, 286 insertions(+), 10 deletions(-)
> 
> diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> index b52348eca6ef1..46cf11176c306 100644
> --- a/include/linux/perf_event.h
> +++ b/include/linux/perf_event.h
> @@ -317,6 +317,7 @@ enum perf_pmu_scope {
>  	PERF_PMU_SCOPE_CLUSTER,
>  	PERF_PMU_SCOPE_PKG,
>  	PERF_PMU_SCOPE_SYS_WIDE,
> +	PERF_PMU_SCOPE_DEVICE,
>  	PERF_PMU_MAX_SCOPE,
>  };
>  
> @@ -351,6 +352,15 @@ struct pmu {
>  	 */
>  	unsigned int			scope;
>  
> +	/* The CPU this PMU counts on for PERF_PMU_SCOPE_DEVICE */
> +	int				cpu;
> +
> +	/*
> +	 * Ticks before and after changes to pmu::cpu, so that an event
> +	 * being created can tell whether the PMU moved under it.
> +	 */
> +	unsigned int			migrate_seq;
> +
>  	struct perf_cpu_pmu_context * __percpu *cpu_pmu_context;
>  	atomic_t			exclusive_cnt; /* < 0: cpu; > 0: tsk */
>  	int				task_ctx_nr;
> @@ -589,6 +599,29 @@ struct pmu {
>  	 * Check period value for PERF_EVENT_IOC_PERIOD ioctl.
>  	 */
>  	int (*check_period)		(struct perf_event *event, u64 value); /* optional */
> +
> +	/*
> +	 * Narrow @allowed_cpus (a set of candidate CPUs) down to the ones this
> +	 * PMU can be counted on. Called when CPU assignment needs to be
> +	 * reconsidered. Returning an error, or an empty @allowed_cpus, leaves
> +	 * the PMU without a CPU until the next hotplug event.
> +	 * Runs on PERF_PMU_SCOPE_DEVICE PMUs only, with pmus_lock held, and may
> +	 * be called from a CPU hotplug notifier with cpu_hotplug_lock held.
> +	 * It must therefore not take cpus_read_lock(), nor register or
> +	 * unregister a PMU.
> +	 */
> +	int (*filter_allowed_cpus)(struct pmu *pmu, struct cpumask *allowed_cpus); /* optional */
> +
> +	/*
> +	 * Called when the PMU is assigned @cpu, with its events stopped: for
> +	 * the first assignment while pmu::cpu is still -1, and afterwards
> +	 * from inside perf_pmu_migrate_context(), before pmu::cpu is updated.
> +	 * Runs on PERF_PMU_SCOPE_DEVICE PMUs only, with pmus_lock held, and may
> +	 * be called from a CPU hotplug notifier with cpu_hotplug_lock held.
> +	 * It must therefore not take cpus_read_lock(), nor register or
> +	 * unregister a PMU.
> +	 */
> +	void (*migrate_cpu)(struct pmu *pmu, unsigned int cpu); /* optional */
>  };
>  
>  enum perf_addr_filter_action_t {
> @@ -855,6 +888,12 @@ struct perf_event {
>  	int				oncpu;
>  	int				cpu;
>  
> +	/*
> +	 * Copy of pmu::migrate_seq on event init to detect migration of the
> +	 * PMU under PERF_PMU_SCOPE_DEVICE.
> +	 */
> +	unsigned int			pmu_migrate_seq;
> +
>  	struct list_head		owner_entry;
>  	struct task_struct		*owner;
>  
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 365fe0e38ae45..cd39c8e48f64e 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -470,8 +470,18 @@ static cpumask_var_t perf_online_die_mask;
>  static cpumask_var_t perf_online_cluster_mask;
>  static cpumask_var_t perf_online_pkg_mask;
>  static cpumask_var_t perf_online_sys_mask;
> +static cpumask_var_t perf_device_scope_mask;
>  static struct kmem_cache *perf_event_cache;
>  
> +/*
> + * Where to start looking for the next PERF_PMU_SCOPE_DEVICE PMU's CPU,
> + * so that several of them spread out instead of piling onto one CPU.
> + */
> +static int perf_device_scope_cursor = -1;
> +
> +/* Set by perf_reboot() while the system is on its way down. */
> +static bool perf_shutting_down __read_mostly;
> +
>  #ifdef CONFIG_PERF_GUEST_MEDIATED_PMU
>  static DEFINE_PER_CPU(bool, guest_ctx_loaded);
>  
> @@ -12874,12 +12884,99 @@ static inline struct cpumask *perf_scope_cpumask(unsigned int scope)
>  	return NULL;
>  }
>  
> +/*
> + * Move a PERF_PMU_SCOPE_DEVICE PMU to one of @requested_cpus.
> + *
> + * Uses the pre-allocated perf_device_scope_mask global to avoid
> + * allocation during hotplug; protected by pmus_lock.
> + */
> +static int perf_pmu_set_cpu(struct pmu *pmu,
> +			    const struct cpumask *requested_cpus)
> +{
> +	struct cpumask *allowed_cpus = perf_device_scope_mask;
> +	int new_cpu, ret;
> +
> +	lockdep_assert_held(&pmus_lock);
> +
> +	/* A PMU can only be counted on a CPU that perf has online. */
> +	cpumask_and(allowed_cpus, requested_cpus, perf_online_mask);
> +	if (cpumask_empty(allowed_cpus))
> +		return -ENODEV;
> +
> +	if (pmu->filter_allowed_cpus) {
> +		ret = pmu->filter_allowed_cpus(pmu, allowed_cpus);
> +		if (ret)
> +			return ret;
> +
> +		if (cpumask_empty(allowed_cpus))
> +			return -ENODEV;
> +	}
> +
> +	/* Stay where we are for as long as that CPU is still allowed. */
> +	if ((unsigned int)pmu->cpu < nr_cpu_ids &&
> +	    cpumask_test_cpu(pmu->cpu, allowed_cpus))
> +		return 0;
> +
> +	new_cpu = cpumask_next_wrap(perf_device_scope_cursor, allowed_cpus);
> +	if ((unsigned int)new_cpu >= nr_cpu_ids)
> +		return -ENODEV;
> +
> +	perf_device_scope_cursor = new_cpu;
> +
> +	WRITE_ONCE(pmu->migrate_seq, pmu->migrate_seq + 1);
> +	smp_wmb(); /* pairs with the smp_rmb() in perf_try_init_event() */
> +
> +	/*
> +	 * A PMU being placed for the first time (pmu->cpu = -1) has no events
> +	 * yet, and no CPU to migrate them from.
> +	 */
> +	if ((unsigned int)pmu->cpu < nr_cpu_ids) {
> +		perf_pmu_migrate_context(pmu, pmu->cpu, new_cpu);
> +	} else {
> +		if (pmu->migrate_cpu)
> +			pmu->migrate_cpu(pmu, new_cpu);
> +
> +		WRITE_ONCE(pmu->cpu, new_cpu);
> +	}
> +
> +	smp_wmb(); /* pairs with the smp_rmb() in perf_try_init_event() */
> +	WRITE_ONCE(pmu->migrate_seq, pmu->migrate_seq + 1);
> +
> +	return 0;
> +}
> +
> +/* Did the PMU move after the event was initialized? */
> +static bool perf_event_pmu_moved(struct perf_event *event)
> +{
> +	struct pmu *pmu = event->pmu;
> +
> +	if (pmu->scope != PERF_PMU_SCOPE_DEVICE)
> +		return false;
> +
> +	/*
> +	 * An odd seq means the event was created during a move, so treat it
> +	 * as moved.
> +	 */
> +	return (event->pmu_migrate_seq & 1) ||
> +	       READ_ONCE(pmu->migrate_seq) != event->pmu_migrate_seq;

Would event->cpu != READ_ONCE(pmu->cpu) suffice here?

Both callers hold ctx->mutex through installation, and
perf_pmu_migrate_context() takes both context mutexes. If we
install on A first, the move to B picks up the event.

perf_try_init_event() can read an odd migrate_seq and CPU B
after perf_pmu_migrate_context() has dropped both mutexes.
We'd still fail the open even if migrate_seq is even again
by the time we take B's mutex. Why return -EBUSY here?


> +}
> +
>  static ssize_t cpumask_show(struct device *dev, struct device_attribute *attr,
>  			    char *buf)
>  {
>  	struct pmu *pmu = dev_get_drvdata(dev);
> -	struct cpumask *mask = perf_scope_cpumask(pmu->scope);
> +	struct cpumask *mask;
> +
> +	/* These PMU devices count on a single CPU; see pmu::cpu. */
> +	if (pmu->scope == PERF_PMU_SCOPE_DEVICE) {
> +		int cpu = READ_ONCE(pmu->cpu);
>  
> +		if ((unsigned int)cpu >= nr_cpu_ids)
> +			return 0;
> +		return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(cpumask_of(cpu)));
> +	}
> +
> +	mask = perf_scope_cpumask(pmu->scope);
>  	if (mask)
>  		return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(mask));
>  	return 0;
> @@ -13037,6 +13134,12 @@ int perf_pmu_register(struct pmu *_pmu, const char *name, int type)
>  		      "Can not register a pmu with an invalid scope.\n"))
>  		return -EINVAL;
>  
> +	if (WARN_ONCE(pmu->scope != PERF_PMU_SCOPE_DEVICE &&
> +		      (pmu->filter_allowed_cpus || pmu->migrate_cpu),
> +		      "Can not register a pmu with CPU callbacks outside device scope.\n"))
> +		return -EINVAL;
> +
> +	pmu->cpu = -1; /* chosen below for PERF_PMU_SCOPE_DEVICE */
>  	pmu->name = name;
>  
>  	if (type >= 0)
> @@ -13069,6 +13172,16 @@ int perf_pmu_register(struct pmu *_pmu, const char *name, int type)
>  		__perf_mux_hrtimer_init(cpc, cpu);
>  	}
>  
> +	/*
> +	 * Pick the initial CPU to count on. Failure is not fatal: the PMU
> +	 * registers without a CPU and the next hotplug event places it.
> +	 */
> +	if (pmu->scope == PERF_PMU_SCOPE_DEVICE) {
> +		int ret = perf_pmu_set_cpu(pmu, perf_online_mask);
> +
> +		WARN_ON(ret);
> +	}
> +
>  	if (pmu_bus_running && !pmu->dev) {
>  		int ret = pmu_dev_alloc(pmu);
>  		if (ret)
> @@ -13311,7 +13424,27 @@ static int perf_try_init_event(struct pmu *pmu, struct perf_event *event)
>  		goto err_destroy;
>  	}
>  
> -	if (pmu->scope != PERF_PMU_SCOPE_NONE && event->cpu >= 0) {
> +	if (pmu->scope == PERF_PMU_SCOPE_DEVICE) {
> +		int cpu;
> +
> +		/* A device is not per-task; its counters cannot follow one. */
> +		if (event->attach_state & PERF_ATTACH_TASK) {
> +			ret = -EINVAL;
> +			goto err_destroy;
> +		}
> +
> +		event->pmu_migrate_seq = READ_ONCE(pmu->migrate_seq);
> +		smp_rmb(); /* pairs with the smp_wmb()s in perf_pmu_set_cpu() */
> +
> +		cpu = READ_ONCE(pmu->cpu);
> +		if ((unsigned int)cpu >= nr_cpu_ids) {
> +			/* No CPU this PMU may be counted on is online. */
> +			ret = -ENODEV;
> +			goto err_destroy;
> +		}
> +
> +		event->cpu = cpu;
> +	} else if (pmu->scope != PERF_PMU_SCOPE_NONE && event->cpu >= 0) {
>  		const struct cpumask *cpumask;
>  		struct cpumask *pmu_cpumask;
>  		int cpu;
> @@ -14270,6 +14403,12 @@ SYSCALL_DEFINE5(perf_event_open,
>  		goto err_locked;
>  	}
>  
> +	/* The PMU may have moved since it was picked; retry if so. */
> +	if (perf_event_pmu_moved(event)) {
> +		err = -EBUSY;
> +		goto err_locked;
> +	}
> +
>  	if (!task) {
>  		/*
>  		 * Check if the @cpu we're creating an event for is online.
> @@ -14574,6 +14713,12 @@ perf_event_create_kernel_counter(struct perf_event_attr *attr, int cpu,
>  	}
>  	event->pmu_ctx = pmu_ctx;
>  
> +	/* The PMU may have moved since it was picked; retry if so. */
> +	if (perf_event_pmu_moved(event)) {
> +		err = -EBUSY;
> +		goto err_pmu_ctx;
> +	}
> +
>  	if (!task) {
>  		/*
>  		 * Check if the @cpu we're creating an event for is online.
> @@ -14703,15 +14848,24 @@ void perf_pmu_migrate_context(struct pmu *pmu, int src_cpu, int dst_cpu)
>  
>  	__perf_pmu_remove(src_ctx, pmu, &events);
>  
> -	if (!list_empty(&events)) {
> -		/*
> -		 * Wait for the events to quiesce before re-instating them.
> -		 */
> +	/*
> +	 * Wait for the events to quiesce before re-instating them.
> +	 */
> +	if (!list_empty(&events))
>  		synchronize_rcu();
>  
> -		__perf_pmu_install(dst_ctx, dst_cpu, pmu, &events);
> +	if (pmu->scope == PERF_PMU_SCOPE_DEVICE) {
> +		lockdep_assert_held(&pmus_lock);
> +
> +		if (pmu->migrate_cpu)
> +			pmu->migrate_cpu(pmu, dst_cpu);
> +
> +		WRITE_ONCE(pmu->cpu, dst_cpu);
>  	}
>  
> +	if (!list_empty(&events))
> +		__perf_pmu_install(dst_ctx, dst_cpu, pmu, &events);
> +
>  	mutex_unlock(&dst_ctx->mutex);
>  	mutex_unlock(&src_ctx->mutex);
>  }
> @@ -15349,6 +15503,7 @@ static void __init perf_event_init_all_cpus(void)
>  	zalloc_cpumask_var(&perf_online_cluster_mask, GFP_KERNEL);
>  	zalloc_cpumask_var(&perf_online_pkg_mask, GFP_KERNEL);
>  	zalloc_cpumask_var(&perf_online_sys_mask, GFP_KERNEL);
> +	zalloc_cpumask_var(&perf_device_scope_mask, GFP_KERNEL);
>  
>  
>  	for_each_possible_cpu(cpu) {
> @@ -15385,6 +15540,65 @@ static void perf_swevent_init_cpu(unsigned int cpu)
>  	mutex_unlock(&swhash->hlist_mutex);
>  }
>  
> +/*
> + * Leave @pmu without a CPU, because none of the CPUs it is allowed to
> + * count on are presently online.
> + */
> +static void perf_pmu_unplace(struct pmu *pmu)
> +{
> +	lockdep_assert_held(&pmus_lock);
> +
> +	/*
> +	 * Nothing to do if it is already unplaced, and nothing to be done
> +	 * while its CPU is still online
> +	 */
> +	if ((unsigned int)pmu->cpu >= nr_cpu_ids ||
> +	    cpumask_test_cpu(pmu->cpu, perf_online_mask))
> +		return;
> +
> +	WRITE_ONCE(pmu->migrate_seq, pmu->migrate_seq + 1);
> +	smp_wmb(); /* pairs with the smp_rmb() in perf_try_init_event() */
> +
> +	WRITE_ONCE(pmu->cpu, -1);
> +
> +	smp_wmb(); /* pairs with the smp_rmb() in perf_try_init_event() */
> +	WRITE_ONCE(pmu->migrate_seq, pmu->migrate_seq + 1);
> +}
> +
> +static void perf_pmu_rebind(struct pmu *pmu)
> +{
> +	lockdep_assert_held(&pmus_lock);
> +
> +	/*
> +	 * An empty mask legitimately happens for the last CPU in the
> +	 * perf_reboot() teardown, when there is nothing left to migrate to.
> +	 * Avoid a migration storm on shutdown by unplacing the PMU when
> +	 * perf_shutting_down is set.
> +	 */
> +	if (READ_ONCE(perf_shutting_down) || cpumask_empty(perf_online_mask)) {
> +		perf_pmu_unplace(pmu);
> +		return;
> +	}
> +
> +	/* A PMU may be constrained to CPUs that are all presently offline. */
> +	if (perf_pmu_set_cpu(pmu, perf_online_mask))
> +		perf_pmu_unplace(pmu);
> +}
> +
> +static void perf_pmu_rebind_all(void)
> +{
> +	struct pmu *pmu;
> +
> +	lockdep_assert_held(&pmus_lock);
> +
> +	list_for_each_entry(pmu, &pmus, entry) {
> +		if (pmu->scope != PERF_PMU_SCOPE_DEVICE)
> +			continue;
> +
> +		perf_pmu_rebind(pmu);
> +	}
> +}
> +
>  #if defined CONFIG_HOTPLUG_CPU || defined CONFIG_KEXEC_CORE
>  static void __perf_event_exit_context(void *__info)
>  {
> @@ -15408,10 +15622,17 @@ static void perf_event_clear_cpumask(unsigned int cpu)
>  	cpumask_clear_cpu(cpu, perf_online_mask);
>  
>  	for (scope = PERF_PMU_SCOPE_NONE + 1; scope < PERF_PMU_MAX_SCOPE; scope++) {
> -		const struct cpumask *cpumask = perf_scope_cpu_topology_cpumask(scope, cpu);
> -		struct cpumask *pmu_cpumask = perf_scope_cpumask(scope);
> +		const struct cpumask *cpumask;
> +		struct cpumask *pmu_cpumask;
>  
>  		target[scope] = -1;
> +
> +		if (scope == PERF_PMU_SCOPE_DEVICE)
> +			continue;
> +
> +		cpumask = perf_scope_cpu_topology_cpumask(scope, cpu);
> +		pmu_cpumask = perf_scope_cpumask(scope);
> +
>  		if (WARN_ON_ONCE(!pmu_cpumask || !cpumask))
>  			continue;
>  
> @@ -15428,6 +15649,12 @@ static void perf_event_clear_cpumask(unsigned int cpu)
>  		    WARN_ON_ONCE(pmu->scope >= PERF_PMU_MAX_SCOPE))
>  			continue;
>  
> +		if (pmu->scope == PERF_PMU_SCOPE_DEVICE) {
> +			if (pmu->cpu == (int)cpu)
> +				perf_pmu_rebind(pmu);
> +			continue;
> +		}
> +
>  		if (target[pmu->scope] >= 0 && target[pmu->scope] < nr_cpu_ids)
>  			perf_pmu_migrate_context(pmu, cpu, target[pmu->scope]);
>  	}
> @@ -15473,6 +15700,9 @@ static void perf_event_setup_cpumask(unsigned int cpu)
>  	 */
>  	if (cpumask_empty(perf_online_mask)) {
>  		for (scope = PERF_PMU_SCOPE_NONE + 1; scope < PERF_PMU_MAX_SCOPE; scope++) {
> +			if (scope == PERF_PMU_SCOPE_DEVICE)
> +				continue;
> +
>  			pmu_cpumask = perf_scope_cpumask(scope);
>  			if (WARN_ON_ONCE(!pmu_cpumask))
>  				continue;
> @@ -15482,8 +15712,12 @@ static void perf_event_setup_cpumask(unsigned int cpu)
>  	}
>  
>  	for (scope = PERF_PMU_SCOPE_NONE + 1; scope < PERF_PMU_MAX_SCOPE; scope++) {
> -		const struct cpumask *cpumask = perf_scope_cpu_topology_cpumask(scope, cpu);
> +		const struct cpumask *cpumask;
> +
> +		if (scope == PERF_PMU_SCOPE_DEVICE)
> +			continue;
>  
> +		cpumask = perf_scope_cpu_topology_cpumask(scope, cpu);
>  		pmu_cpumask = perf_scope_cpumask(scope);
>  
>  		if (WARN_ON_ONCE(!pmu_cpumask || !cpumask))
> @@ -15512,6 +15746,7 @@ int perf_event_init_cpu(unsigned int cpu)
>  	mutex_lock(&ctx->mutex);
>  	cpuctx->online = 1;
>  	mutex_unlock(&ctx->mutex);
> +	perf_pmu_rebind_all();
>  	mutex_unlock(&pmus_lock);
>  
>  	return 0;
> @@ -15528,6 +15763,8 @@ perf_reboot(struct notifier_block *notifier, unsigned long val, void *v)
>  {
>  	int cpu;
>  
> +	WRITE_ONCE(perf_shutting_down, true);
> +
>  	for_each_online_cpu(cpu)
>  		perf_event_exit_cpu(cpu);
>  
> -- 
> Haris Okanovic
> AWS Graviton
> 
> 

