Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673136;
	b=CP0OsmPg9gAptiW/Sx9KjxTZX8WjNLRNCvzrLVdaRHZsgffqWefTKIpE2QUWdujHciUT
	 n6DZAHcTup+Cw7taPtKqb6MnwMMHFoJZv7P0kCMC+dQ1CgdKnwPdIGRi2YafNlpYTk7Aj
	 86uM5vsIhMgHbnFzUsd4hnN7oiypUGJSEN9DF59Ttr5mQJiewWJDnnlkrMK6GnD2cOB2R
	 sdPOMRB+sUOET0hAwx8Y3z8M+w+N0PbooyRgx5kMc6eWCiBMiVeM+5QRk2M37wz+CVIPl
	 YyBi+vLSvN5LVdJPV00TnMRIMpljgn4VfkW3fhGdcp0YKpsmWb2+m6j9tfLv05f+vZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QTIbhuRLIMIw22ylXCfNeivn8EMkINVMll7jnT5K58Q=;
	b=tF5Z7n5Dc6Q9EdltU23cqXBGcLyexkcq9l8SQNLQsoxahCXZVDpY7JvKhwubpaq5Jiq/
	 fWnCUf9IaomWStXUigssFdc02hE8hSxlniRCE2+UCLTvY9r08fkLKOPLF2gXvpdmA2TDx
	 yTwTCQchdxGsgEEKJTXa7oko4FWE92P6xid+APqCXTRuEsnZ/aPxvCYjfRZItTyeH+22Q
	 S8S5LMCq1DMfEFnRJqOsmI3LimM6tQXfE+o3O7g20utyiOsD1G3PuutEFyOm4eAi2CSiu
	 Xo+3wYUh+31mtGNJr8p+igMiVW3HqRb1vEr2UvhMz36vWCRuoVcW+/9BKC2nCvXQ6jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oT3oJxMi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC87606A331
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 09:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oT3oJxMi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76F31F000D9;
	Sat, 19 Dec 2026 09:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797673135;
	bh=QTIbhuRLIMIw22ylXCfNeivn8EMkINVMll7jnT5K58Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oT3oJxMiz8roN+gD7bfbMUCkVitSMTRiYqrn92MHDepr/SIh9KBcYzqkca4Gzl9R/
	 SN/n0IW1Wywghd90OwEY675JNzdanP1uB9qAFwi1P55R+J2DlNde6k6cWDpiWILHIY
	 ZHfDraOJ2Js9933yXr710wQqL1twIYF5EmQBi78LR2dH6NlgsA+z/8yY/mBokUSu5E
	 pEGbi3a6JrhLc0/meYPp2UMHGWETXsvk5+C75YHKU2Zi3VbKeldsLhXUnIZTA6rusa
	 9DaIX5qHM/2yNJiamaa53YcKwKXCHGi2y85INTAjepOzDI9cD8XryTWTwQXAfB0M1V
	 9IK1E1q7Xi2Qg==
Message-ID: <sashiko-outbox-279282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] devfreq: hisi: Add devfreq-event support via L3C
 PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junjun Mo" <mojunjun4@huawei.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261219092230.1730096-3-mojunjun4@huawei.com>
References: <20261219092230.1730096-1-mojunjun4@huawei.com>
 <20261219092230.1730096-3-mojunjun4@huawei.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 09:38:55 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [Medium] devfreq: hisi: SCCL-only PMU matching breaks related-cluster
  domains
- [Medium] devfreq: hisi: hisi_uncore_event_get() scales deltas with
  cumulative ratios
- [Medium] devfreq: hisi: hisi_uncore_event_get() returns 0/1 when all
  d_total are zero
- [Medium] devfreq: hisi: stale previous_freq in get_dev_status() after
  hisi_platform
- [Medium] devfreq: hisi: partial perf events leaked on fallback in
  event registration
- [Medium] devfreq: hisi: TOCTOU race on PMU type lookup in
  create_pmu_events()
- [Medium] devfreq: hisi: missing cpus_read_lock() in
  hisi_uncore_create_pmu_events()
- [Medium] devfreq: hisi: missing max_pmus bounds check on second ACPI
  scan pass
- [Medium] devfreq: hisi: per-CPU IPI storm in build_domain_sccl() on
  deferred probes
- [Medium] devfreq: hisi: 2*nr_ev blocking cross-CPU IPIs per poll in
  event_get()
- [Medium] devfreq: hisi: L3C PMU counters unconditionally enabled under
  idle governors
- [Low] devfreq: hisi: hard PERF_EVENTS dependency narrows
  ARM_HISI_UNCORE_DEVFREQ
- [Low] devfreq: hisi: hisi_uncore_cpu_sccl_ccl() duplicates MPIDR
  decode sans TSV110
- [Low] devfreq: hisi: HISI_MAX_SCCL=3D32 silently truncates valid 6-bit
  SCCL IDs
- [Low] devfreq: hisi: unlocked concurrent access to uncore->devfreq
  during probe
--

commit c9d1ff86936a78dd7c325fe48561845f17c5124c
Author: Jie Zhan <zhanjie9@hisilicon.com>

devfreq: hisi: Add devfreq-event support via L3C PMU

This commit registers a devfreq-event device backed by in-kernel perf
events on matching HiSilicon L3C PMUs so that uncore frequency can be
driven by simple_ondemand.  It matches L3C PMUs to each uncore domain via
an MPIDR-derived SCCL bitmap and restricts the driver to ARM64.

> diff --git a/drivers/devfreq/Kconfig b/drivers/devfreq/Kconfig
> index c999c4a1e5675..7ad222b8449b7 100644
> --- a/drivers/devfreq/Kconfig
> +++ b/drivers/devfreq/Kconfig
> @@ -92,9 +92,12 @@ config ARM_EXYNOS_BUS_DEVFREQ
> =20
>  config ARM_HISI_UNCORE_DEVFREQ
>  	tristate "HiSilicon uncore DEVFREQ Driver"
> -	depends on ACPI && ACPI_PPTT && PCC
> +	depends on ARM64 && ACPI && ACPI_PPTT && PCC && PERF_EVENTS
> +	depends on HISI_PMU || !HISI_PMU

[Severity: Low]
Is the new hard dependency on PERF_EVENTS intentional, and should it be
mentioned in the commit message?

Before this patch, ARM_HISI_UNCORE_DEVFREQ could be built without
CONFIG_PERF_EVENTS for PCC-based uncore frequency scaling, and the driver
still treats L3C PMU support as optional.  Because HISI_PMU already
depends on PERF_EVENTS, guarding the perf-backed event code under
#if IS_ENABLED(CONFIG_HISI_PMU) with a stub for
hisi_uncore_devfreq_event_register() would avoid dropping !PERF_EVENTS
configurations.

> diff --git a/drivers/devfreq/hisi_uncore_freq.c b/drivers/devfreq/hisi_un=
core_freq.c
> index 4941d50881737..94145bc21f52d 100644
> --- a/drivers/devfreq/hisi_uncore_freq.c
> +++ b/drivers/devfreq/hisi_uncore_freq.c

[ ... ]

> +#define HISI_MAX_SCCL		32

[Severity: Low]
Will HISI_MAX_SCCL =3D 32 silently drop valid SCCL IDs on larger platforms?

Documentation/admin-guide/perf/hisi-pmu.rst documents a 6-bit SCCL-ID
(0..63) shared across CPU and I/O dies, while MPIDR affinity fields are
8-bit (0..255).  On ARM64, DECLARE_BITMAP(domain_sccl, 32) already
allocates a 64-bit unsigned long, so raising HISI_MAX_SCCL to 64 costs no
extra memory and avoids silently ignoring SCCLs >=3D 32.

[ ... ]

> +static int hisi_uncore_cpu_sccl_ccl(int cpu, int *sccl, int *ccl)
> +{
> +	u64 mpidr;
> +	int rc;
> +
> +	rc =3D smp_call_function_single(cpu, hisi_uncore_read_mpidr_cb,
> +				      &mpidr, 1);
> +	if (rc)
> +		return rc;
> +
> +	if (mpidr & MPIDR_MT_BITMASK) {
> +		*sccl =3D MPIDR_AFFINITY_LEVEL(mpidr, 3);
> +		*ccl  =3D MPIDR_AFFINITY_LEVEL(mpidr, 2);
> +	} else {
> +		*sccl =3D MPIDR_AFFINITY_LEVEL(mpidr, 2);
> +		*ccl  =3D MPIDR_AFFINITY_LEVEL(mpidr, 1);
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Could this reuse hisi_read_sccl_and_ccl_id() from
drivers/perf/hisilicon/hisi_uncore_pmu.c via include/linux/perf/hisi_pmu.h
instead of duplicating the MPIDR decoding?

The copy here omits the MT HISI_CPU_PART_TSV110 case (where SCCL is
Aff2[7:3] and CCL is Aff2[2:0]), which will produce wrong IDs if HISI0213
or an MT TSV110 platform is supported later.

> +static void hisi_uncore_build_domain_sccl(struct hisi_uncore_freq *uncor=
e)
> +{
> +	int cpu;
> +
> +	bitmap_zero(uncore->domain_sccl, HISI_MAX_SCCL);
> +
> +	for_each_cpu_and(cpu, &uncore->related_cpus, cpu_online_mask) {
> +		int sccl, ccl;
> +
> +		if (hisi_uncore_cpu_sccl_ccl(cpu, &sccl, &ccl))
> +			continue;
> +		if (sccl >=3D 0 && sccl < HISI_MAX_SCCL)
> +			set_bit(sccl, uncore->domain_sccl);
> +	}
> +}

[Severity: Medium]
Can this trigger repeated O(N_CPUs) synchronous IPI storms during boot?

hisi_uncore_build_domain_sccl() issues a blocking
smp_call_function_single() to every online CPU in related_cpus even though
all cores in a cluster share the same SCCL ID.  Because
hisi_uncore_devfreq_event_register() runs this loop before checking
whether any L3C PMU has registered, every -EPROBE_DEFER retry triggered
by unrelated driver binds during boot repeats the full IPI wave across all
domains.  Checking PMU availability first and sampling one online CPU per
cluster would avoid this.

> +static bool hisi_uncore_pmu_in_domain(struct hisi_uncore_freq *uncore,
> +				      struct acpi_device *adev)
> +{
> +	u32 pmu_sccl;
> +
> +	if (fwnode_property_read_u32(acpi_fwnode_handle(adev),
> +				     "hisilicon,scl-id", &pmu_sccl))
> +		return false;
> +
> +	return pmu_sccl < HISI_MAX_SCCL &&
> +	       test_bit(pmu_sccl, uncore->domain_sccl);
> +}

[Severity: Medium]
Does matching L3C PMUs solely by hisilicon,scl-id break per-cluster
domains configured via related-cluster?

hisi_uncore_mark_related_cpus_wrap() supports both related-package and
related-cluster domains, and each L3C PMU is scoped to an
(sccl_id, ccl_id) pair.  Because hisi_uncore_build_domain_sccl() discards
ccl and hisi_uncore_pmu_in_domain() ignores hisilicon,ccl-id, every
related-cluster domain in the same SCCL claims all L3C PMUs in that SCCL:
idle clusters scale up on unrelated cluster load, and with more than 4
cluster domains per SCCL, opening 2 counters per domain per L3C PMU
exceeds L3C_NR_COUNTERS (8) and forces permanent hardware multiplexing.

[ ... ]

> +static int hisi_uncore_event_get(struct devfreq_event_dev *edev,
> +				 struct devfreq_event_data *edata)
> +{
> +	struct hisi_uncore_event *event =3D devfreq_event_get_drvdata(edev);
> +	u64 cur_util, cur_total, d_util, d_total;
> +	u64 max_load =3D 0, max_total =3D 1;

[Severity: Medium]
If every PMU in the domain has d_total =3D=3D 0 during a poll interval (for
example when multiplexed out), does initializing max_total to 1 cause
simple_ondemand to drop to the minimum frequency?

When every iteration hits if (!d_total) continue, this returns
load_count =3D 0 and total_count =3D 1.  devfreq_simple_ondemand_func() only
holds DEVFREQ_MAX_FREQ on missing data when stat->total_time =3D=3D 0; with
0/1 it treats the domain as 0% busy and computes *freq =3D 0.

> +	for (i =3D 0; i < event->nr_ev; i++) {
> +		e =3D &event->evset[i];
> +
> +		cur_util  =3D perf_event_read_value(e->util,  &ena_u, &run_u);
> +		cur_total =3D perf_event_read_value(e->total, &ena_t, &run_t);

[Severity: Medium]
Does reading two ungrouped perf events per L3C PMU generate 2 * nr_ev
blocking cross-CPU IPIs on every simple_ondemand poll?

hisi_uncore_pmu does not advertise local or package read capabilities, so
each perf_event_read_value() on a remote event issues a synchronous
smp_call_function_single() to event->oncpu.  On Kunpeng domains with 6+
L3C PMUs per SCCL, that is 12 to 24+ blocking IPIs per domain every 100 ms,
stalling devfreq_wq, interrupting idle or isolated cores, and introducing
skew between the paired util and total reads.

> +		d_util  =3D cur_util  - e->prev_util;
> +		d_total =3D cur_total - e->prev_total;
> +		e->prev_util  =3D cur_util;
> +		e->prev_total =3D cur_total;
> +
> +		if (!d_total)
> +			continue;
> +
> +		/*
> +		 * If the PMU was multiplexed (running < enabled), scale the
> +		 * raw delta up to estimate the full-interval count.
> +		 */
> +		if (run_u && run_u !=3D ena_u)
> +			d_util =3D mul_u64_u64_div_u64(d_util, ena_u, run_u);
> +		if (run_t && run_t !=3D ena_t)
> +			d_total =3D mul_u64_u64_div_u64(d_total, ena_t, run_t);

[Severity: Medium]
Does scaling per-interval deltas by cumulative enabled/running times
corrupt utilization whenever the PMU is multiplexed?

perf_event_read_value() returns cumulative lifetime total_time_enabled
and total_time_running since event creation, not per-interval deltas.
Because e->util and e->total are ungrouped and multiplex independently,
brief multiplexing after long uptime is under-scaled, any past
multiplexing permanently distorts all later un-multiplexed intervals, and
an interval where e->util had zero running time is not skipped (reporting
100% load for HUCF_UTIL_IDLE or 0% for HUCF_UTIL_BUSY).  Saving previous
enabled and running times in struct evset and scaling by per-interval
deltas (skipping when either delta running time is zero) avoids this.

[ ... ]

> +	type =3D pmu_dev ? hisi_uncore_pmu_get_type(pmu_dev) : -ENODEV;
> +	if (pmu_dev)
> +		put_device(pmu_dev);
> +	if (type < 0)
> +		return driver_deferred_probe_check_state(uncore->dev);

[Severity: Medium]
Can concurrent L3C PMU unregistration race between
hisi_uncore_pmu_get_type() and perf_event_create_kernel_counter()?

hisi_uncore_pmu_get_type() drops hisi_pmu_list_lock before returning an
unpinned type ID, and put_device(pmu_dev) drops the device reference right
away:

CPU0                              CPU1
hisi_uncore_create_pmu_events()
  hisi_uncore_pmu_get_type()
    return type (lock released)
  put_device(pmu_dev)
                                  hisi_l3c_pmu_remove()
                                    perf_pmu_unregister()
                                      idr_remove(&pmu_idr, type)
                                  other_pmu_probe()
                                    perf_pmu_register()
                                      idr_alloc(&pmu_idr, ...) -> type
  perf_event_create_kernel_counter()
    attaches to unrelated PMU  <-- wrong PMU

If another PMU reuses the freed IDR slot, the L3C event IDs attach to an
unrelated PMU because pe_util->pmu->parent is never checked against
pmu_dev.  If the slot is not reused, perf_event_create_kernel_counter()
returns -ENOENT, which hisi_uncore_devfreq_event_register() does not treat
as optional PMU unavailability and therefore fails the entire probe.

> +	cpu =3D cpumask_first_and(&uncore->related_cpus, cpu_online_mask);
> +	if (cpu >=3D nr_cpu_ids)
> +		return -EAGAIN;
> +
> +	attr.type =3D type;
> +	attr.config =3D info->util_event;
> +	pe_util =3D perf_event_create_kernel_counter(&attr, cpu, NULL, NULL, NU=
LL);
> +	if (IS_ERR(pe_util))
> +		return PTR_ERR(pe_util);
> +
> +	attr.config =3D HISI_L3C_EVENT_CYCLES;
> +	pe_total =3D perf_event_create_kernel_counter(&attr, cpu, NULL, NULL, N=
ULL);

[Severity: Medium]
Can calling perf_event_create_kernel_counter() without cpus_read_lock()
strand a counter on an offline CPU or abort probe during CPU hot-unplug?

hisi_l3c_pmu_offline_cpu() runs at CPUHP_AP_ONLINE_DYN, before
CPUHP_AP_PERF_ONLINE clears cpuctx->online:

CPU0                              CPU1
hisi_uncore_create_pmu_events()
  perf_event_create_kernel_counter()
    hisi_uncore_pmu_event_init()
      event->cpu =3D hisi_pmu->on_cpu (C)
                                  cpu_down(C)
                                    hisi_uncore_pmu_offline_cpu(C)
                                      perf_pmu_migrate_context(C -> T)
                                      hisi_pmu->on_cpu =3D T
    cpuctx->online is still 1
    perf_install_in_context(C)  <-- installed on offlining CPU C
                                    perf_event_exit_cpu_context(C)
                                      cpuctx->online =3D 0 (no migrate)

Alternatively, if hisi_uncore_pmu_event_init() observes
hisi_pmu->on_cpu =3D=3D -1 while CPU1 is in perf_pmu_migrate_context(), it
returns -EINVAL and aborts hisi_uncore_freq_probe().  Holding
cpus_read_lock() across CPU selection and both counter creations prevents
both races.

[ ... ]

> +	for_each_acpi_dev_match(adev, pmu_info->hid, NULL, -1)
> +		max_pmus++;
> +
> +	if (!max_pmus)
> +		return 0;
> +
> +	hisi_uncore_build_domain_sccl(uncore);
> +
> +	event =3D devm_kzalloc(dev, sizeof(*event), GFP_KERNEL);
> +	if (!event)
> +		return -ENOMEM;
> +
> +	event->evset =3D devm_kcalloc(dev, max_pmus, sizeof(*event->evset),
> +				    GFP_KERNEL);
> +	if (!event->evset)
> +		return -ENOMEM;
> +
> +	/* Release any partially created perf events on probe failure. */
> +	rc =3D devm_add_action_or_reset(dev, hisi_uncore_release_perf_events,
> +				      event);
> +	if (rc)
> +		return rc;
> +
> +	for_each_acpi_dev_match(adev, pmu_info->hid, NULL, -1) {
> +		if (!hisi_uncore_pmu_in_domain(uncore, adev))
> +			continue;
> +
> +		rc =3D hisi_uncore_create_pmu_events(uncore, adev, pmu_info,
> +						   &event->evset[event->nr_ev]);

[Severity: Medium]
Can the second for_each_acpi_dev_match() loop write past the end of
event->evset[]?

acpi_scan_lock is not held between the two passes, while
hisi_uncore_build_domain_sccl() and GFP_KERNEL allocations run in between.
If dynamic ACPI table loading (acpi_table_events_fn()) or ACPI hotplug
adds matching devices before the second loop, indexing
&event->evset[event->nr_ev] without checking event->nr_ev < max_pmus
causes a heap buffer out-of-bounds write.

> +		if (rc) {
> +			acpi_dev_put(adev);
> +			/*
> +			 * PMU event support is optional. Defer the probe while
> +			 * the PMU may still show up, otherwise carry on.
> +			 */
> +			if (rc =3D=3D -ETIMEDOUT || rc =3D=3D -ENODEV || rc =3D=3D -EAGAIN) {
> +				dev_info(dev, "PMU unavailable, continue without devfreq-event suppo=
rt\n");
> +				return 0;
> +			}
> +			return rc;
> +		}
> +		event->nr_ev++;
> +	}

[Severity: Medium]
Does returning 0 here leak the perf events already created for earlier
PMUs in the same domain?

Because probe succeeds, devm does not run hisi_uncore_release_perf_events,
so the earlier counters stay installed and pin module references on
hisi_uncore_l3c_pmu until hisi_uncore_freq is unbound.  Calling
devm_release_action(dev, hisi_uncore_release_perf_events, event) before
returning 0 would release them immediately.

[ ... ]

> +	rc =3D devfreq_event_enable_edev(edev);
> +	if (rc)
> +		return dev_err_probe(dev, rc, "Failed to enable devfreq-event\n");

[Severity: Medium]
Should the L3C PMU counters stay disabled until a polling governor is
actually active?

Both default governors (hisi_platform and performance) never call
get_dev_status(), yet enabling edev unconditionally at probe permanently
occupies 2 of L3C_NR_COUNTERS (8) hardware counters on every matched L3C
PMU.  That keeps L3C PMU hardware active unnecessarily and forces 7-8
event userspace perf sessions into 4 ms multiplexing.

[ ... ]

> +	stat->busy_time =3D edata.load_count;
> +	stat->total_time =3D edata.total_count;
> +	stat->current_frequency =3D uncore->devfreq ?
> +				  uncore->devfreq->previous_freq : 0;

[Severity: Medium]
Will stat->current_frequency be stale on the first simple_ondemand poll
after switching out of hisi_platform mode?

While hisi_platform is active, firmware scales the uncore frequency
without updating devfreq->previous_freq, and neither
hisi_platform_gov_handler(DEVFREQ_GOV_STOP) nor devfreq_monitor_start()
refreshes it.  Refreshing df->previous_freq via hisi_uncore_get_cur_freq()
on hisi_platform DEVFREQ_GOV_STOP would keep the first evaluation accurate
without adding PCC traffic to steady-state polls.

[ ... ]

>  	if (data =3D=3D HUCF_MODE_PLATFORM)
>  		uncore->devfreq =3D devm_devfreq_add_device(dev, profile,
> -					  hisi_platform_governor.name, NULL);
> +					  hisi_platform_governor.name,
> +					  uncore->ondemand_data);
>  	else
>  		uncore->devfreq =3D devm_devfreq_add_device(dev, profile,
> -					  DEVFREQ_GOV_PERFORMANCE, NULL);
> +					  DEVFREQ_GOV_PERFORMANCE,
> +					  uncore->ondemand_data);

[Severity: Low]
Can hisi_uncore_get_dev_status() race with this unlocked store to
uncore->devfreq?

devfreq_add_device() registers sysfs and QoS notifiers and releases
devfreq_list_lock before returning, so a concurrent governor switch to
simple_ondemand followed by a QoS update (qos_notifier_call()) can invoke
hisi_uncore_get_dev_status() and read uncore->devfreq without
synchronization while hisi_uncore_devfreq_register() is writing it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219092230.1730=
096-1-mojunjun4@huawei.com?part=3D2
