Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798430592;
	b=yjlF9168mcAOlNxV3W5M9qMY9T0egvcfuIrcqTPc+J1FkB00bjSJfhe5zRfPs0RCzS85
	 eh5eNWOvviFz2iOJ1nnoFSkhCoS7DyjPamwEHe7h+ymnFsqOdaxzXRFvEJRm4QHmakkpm
	 NuinFiZylFK1n00wgzD4Kf0zMlmslrzo3krmw4MvNmUcv6r9YnKcPJ/dB0NxqZRcfvo1v
	 lhfzF8jSDx/YElVDbteFJvVG4ihx34bzLpDefJM4POFcZAmSTc+KXA3lEZ8q1WLB/fYO9
	 2oSsR+GNs5xAqRRls3NFUwsI+3Nkkn7Etauh/i0njDv+cbvxyfV1ESDiioccDlFHAjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798430592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0GUdlqRDXTaSHDasfI1lELCzWiEZgsZYCXlMhAnrkM4=;
	b=DFzb2foOU85fWxD8qqtoeZ4Ca7A6XriV+Fvj5Ga4U8LYFOmVTbSwLKDJDyZFObS4phEz
	 EWlVMwFyqF2/di9jW4WW/lKY5j57uI8t9FQUBtAF3e9bIgFB04bW4dVcsjSkryFQometw
	 pKVqKwgfBxp8YssFrxehBpGPxWYrDCoEgZqTnDiiuu4/guxYkxmat1cOeHTL609HTfWYs
	 7mAfRYpaBXTGhY2gkxXcIdZ97FjNjV/w59S3MLUbeOOXbBXwNfKzaEesXc/7ON37TheIe
	 mEhepOev4YR23/fHiepKBacT3j/cR2A9tvfQGw2tKR9KNjIZz6CnH1ey0DQ60zdeEHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmoYEONv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EF2F606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 04:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmoYEONv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41DD71F000D9;
	Mon, 28 Dec 2026 04:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798430591;
	bh=0GUdlqRDXTaSHDasfI1lELCzWiEZgsZYCXlMhAnrkM4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WmoYEONv4xMuYnXLOAYfzUGihgtOwo9+l8oi6r3gICWXxolFBPs+4VyztHNG4bC3c
	 P2boy7UYULLlyjHen0ehvs8TX4bPhN4ABrH/Cb7nJmoPgjtKxkYNzOH8uRi50QWaJ+
	 6t1+3trEUXlthRmqK1ilR0IEkMU/FCd+Vbmi1km9/phe3agXJk0nbjCE7xk11F1iBc
	 6Wbq4AD7PnnKj4Upk/ppINuRc1Iltxz0varBLH8ijoH/FGJ4KuPKLkdqmf0ICnV/6Z
	 xyVwtOEZ3uH90SCaYdbxJ2OM5lNMS/zPnRbC+OP12u++2plfDkp3ILehIepEGLuFTK
	 q0QRJCC5TT/8w==
Message-ID: <sashiko-outbox-289964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 1/2] drivers/perf: riscv-iommu: add risc-v iommu pmu
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Li" <zong.li@sifive.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261228034100.3734698-2-zong.li@sifive.com>
References: <20261228034100.3734698-1-zong.li@sifive.com>
 <20261228034100.3734698-2-zong.li@sifive.com>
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
Date: Mon, 28 Dec 2026 04:03:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf/riscv-iommu: TOCTOU race between event_init() and
  offline_cpu()
- [Medium] perf/riscv-iommu: shutdown leaves events active without
  HOTPLUG_CPU/KEXEC
- [Low] perf/riscv-iommu: commit message contradicts devres unbind
  cleanup
- [Low] perf/riscv-iommu: missing PERF_SAMPLE_BRANCH_STACK check in
  event_init()
--

commit 79a78c1f2764eb90374f0825891ecd5854036484
Author: Zong Li <zong.li@sifive.com>

drivers/perf: riscv-iommu: add risc-v iommu pmu driver

This commit adds an auxiliary perf PMU driver for the RISC-V IOMMU hardware
performance monitor and moves the private PMU register definitions out of
iommu-bits.h into drivers/perf/riscv_iommu_pmu.c.

Link: https://lore.kernel.org/linux-riscv/20260618143634.7f3dd6c5@pumpkin/

> Leave out all the dead cleanup code (i.e. .remove() operation) if the
> PMU driver is tied to the IOMMU driver and can never realistically be
> removed.

[Severity: Low]
Does this paragraph contradict the driver's devres teardown?  Although
iommu_pmu_driver omits a .remove callback, riscv_iommu_pmu_probe() registers
devres unbind actions (including riscv_iommu_pmu_do_unregister() and
riscv_iommu_pmu_remove_cpuhp_instance() at the end of probe specifically for
LIFO execution on unbind).

> diff --git a/drivers/perf/riscv_iommu_pmu.c b/drivers/perf/riscv_iommu_pm=
u.c
> new file mode 100644
> index 0000000000000..d701831445778
> --- /dev/null
> +++ b/drivers/perf/riscv_iommu_pmu.c

[ ... ]

> +static int riscv_iommu_pmu_event_init(struct perf_event *event)
> +{
> +	struct riscv_iommu_pmu *pmu =3D to_riscv_iommu_pmu(event->pmu);
> +	struct hw_perf_event *hwc =3D &event->hw;
> +	struct perf_event *sibling;
> +	unsigned int nr_cycles =3D 0;
> +	unsigned int nr_events =3D 0;
> +	int on_cpu;
> +
> +	if (event->attr.type !=3D event->pmu->type)
> +		return -ENOENT;
> +
> +	if (is_sampling_event(event))
> +		return -EOPNOTSUPP;

[Severity: Low]
Should this also reject events where has_branch_stack(event) is true?
Userspace can pass PERF_SAMPLE_BRANCH_STACK on a counting event
(sample_period =3D=3D 0), bypassing is_sampling_event() and causing
account_event() in kernel/events/core.c to enable the global
perf_sched_events static branch for an uncore PMU that does not support
branch sampling.

[ ... ]

> +	on_cpu =3D READ_ONCE(pmu->on_cpu);
> +	if (on_cpu < 0)
> +		return -ENODEV;
> +
> +	event->cpu =3D on_cpu;

[Severity: Medium]
Can a standalone event still be installed on an outgoing CPU after
riscv_iommu_pmu_offline_cpu() finishes migrating and draining irq_work?

perf_event_alloc() calls riscv_iommu_pmu_event_init() without holding
cpus_read_lock() or the target CPU's ctx->mutex.  Because
riscv_iommu_pmu_offline_cpu() runs at CPUHP_AP_ONLINE_DYN, before
CPUHP_AP_PERF_ONLINE clears cpuctx->online, a racing perf_event_open() that
read the old pmu->on_cpu can still pass the cpuctx->online check after
migration and irq_work_sync() have completed:

CPU0 (going offline)              CPU1 (perf_event_open)
----                              ----
                                  perf_event_alloc()
                                    riscv_iommu_pmu_event_init()
                                      on_cpu =3D READ_ONCE(pmu->on_cpu)
                                      event->cpu =3D 0
CPUHP_AP_ONLINE_DYN:
riscv_iommu_pmu_offline_cpu(0)
  pmu->on_cpu =3D 1
  perf_pmu_migrate_context(0, 1)
  irq_work_sync(work[0])
                                  mutex_lock(&ctx[0]->mutex)
                                  cpuctx[0]->online =3D=3D 1
                                  perf_install_in_context()
                                    riscv_iommu_pmu_add()
                                      pmu->event_cpu[idx] =3D 0
                                      <-- added after migration

An overflow interrupt on CPU1 can then queue pmu->work back onto CPU0 after
irq_work_sync() already returned, and perf_event_exit_cpu_context() will
later detach the event instead of migrating it (or if CPU offline aborts
before CPUHP_AP_PERF_ONLINE, the event stays stranded on CPU0).

[ ... ]

> +/*
> + * Runs before the shutdown of the parent iommu device. perf core has re=
moved
> + * every event from its reboot notifier by now, so nothing starts a coun=
ter
> + * again. Taking the lock keeps an interrupt handler which is still runn=
ing from
> + * restoring an older inhibit state afterwards.
> + *
> + * The counters are deliberately not zeroed, unlike in riscv_iommu_pmu_r=
eset_hw():
> + * that would be mistaken for a wraparound if an event was still read.
> + */
> +static void riscv_iommu_pmu_shutdown(struct auxiliary_device *auxdev)
> +{
> +	struct riscv_iommu_pmu *pmu =3D auxiliary_get_drvdata(auxdev);
> +	unsigned long irqflags;
> +
> +	raw_spin_lock_irqsave(&pmu->lock, irqflags);
> +	writel(pmu->inhibit_all, pmu->reg + RISCV_IOMMU_REG_IOCOUNTINH);
> +	writel(RISCV_IOMMU_IPSR_PMIP, pmu->reg + RISCV_IOMMU_REG_IPSR);
> +	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
> +}

[Severity: Medium]
Can active perf events re-enable hardware counters and issue MMIO accesses =
to
pmu->reg after riscv_iommu_pmu_shutdown() when both CONFIG_HOTPLUG_CPU and
CONFIG_KEXEC_CORE are disabled?

In kernel/events/core.c, perf_event_exit_cpu_context() compiles to an empty
stub unless CONFIG_HOTPLUG_CPU or CONFIG_KEXEC_CORE is enabled, so
perf_reboot() leaves events attached and cpuctx->online set to 1.  During
device_shutdown(), a multiplexing hrtimer (perf_mux_hrtimer_handler()) or
pending overflow irq_work can still invoke riscv_iommu_pmu_start() or
riscv_iommu_pmu_process_pending(), re-enabling counters in IOCOUNTINH and
touching pmu->reg even after parent IOMMU and PCIe host controller shutdown
(for example fu740_pcie_shutdown() asserting reset), which can trigger a bus
fault or hang.

Unregistering the PMU or gating counter callbacks on a shut-down flag under
pmu->lock and flushing pmu->work here would prevent post-shutdown MMIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228034100.3734=
698-1-zong.li@sifive.com?part=3D1
