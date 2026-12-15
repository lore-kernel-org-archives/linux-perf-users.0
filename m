Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307852;
	b=EXkxL3eDfZmsze8ho1tABMEKF7lvDIeP0BYegjsY4XKNmVgSAhSDsRVWfyTg8oLgDj9+
	 Et0MEkqbqVRHalr/nvoVKR+Vy3+KmjYb3ExsRcJve6Ewyr7U+OTXmI3d73we05VLKSWfb
	 zq5aB8/Epkl4xudwr1P5KMiroL8rOkETiVP42z/KqRcPYKw4UPEBPPoGqOu4TNw5oTQMc
	 eQQfpz0/6JVjj0QkptPGGAXe+KpX7dvnx07dzo3bIKy7Mh8/Zq1YftzdaT4xlNnsZm4N9
	 PjgoWad1dlyAEHcjQ4xOAfBklZ/Efbg/OEwtOKpkHkFdvppDwO/ETkj3hwQ2iOaEKBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307852;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lwS7w1t4+W0b4H/lbiCFcTpdkKMHka+juTwQDjRmhVY=;
	b=xjR/PoQWcy6eaUKzu5WhwjuJH1Kvm7UvrHB2ySqbLK7X2t5ZVIe+atZLuPfJtVcj4ren
	 Fu2ZzxTObcC9YpFHkYsbX+goLWTVQH4LjE9+4/GwIroQAvEG1FO5HEaQUdC+RWvjsSAFp
	 yJ5+ZCmNOmHEI48gu2rtS9YcMFxf2/Rb7IuqBiXcbyldJYbSfdASaOsgxy5vNecCM0Ung
	 9hoG7RMRTG8IVr19ZgXOoVMup5BDok8mXCeeHEbCVUo0WOnC+IxxTy44qKXgTECPGuiQI
	 AvxrIl2NhcIbtj7ad+uiueEj59jKIoL8bzI7+FhhzEm/htQW8k2PAgG9eXoNF9vlNzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lm8OMlsb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A84606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 04:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lm8OMlsb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BE691F00936;
	Tue, 15 Dec 2026 04:10:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797307851;
	bh=lwS7w1t4+W0b4H/lbiCFcTpdkKMHka+juTwQDjRmhVY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lm8OMlsbbuDrCkwrOZKMiq9y/7NaqAB/lYYlNyhKH5MFwAsEt8gftJFZbZdTr2R5N
	 3zhxlnWuzk/p36/6FDFoLf6Li+XpLUq7YVFGwDfNxWMoObTEQK3jYCbb8HiLQQnG2a
	 Nj0VlL0F3hNWRaQcWhCYP280JvOGFN04Db6CtGjPhfSlKXg18O62mx4Eo0JWBJ/SNM
	 TVW93mm0ZmPHriyS7yfAUJav6RxWdJEpbMgGm1oyH9W5oEX9s7VsuyQnp9dizbPuzW
	 esGHXLpna+YCx+r1l0wI4RwJLQYtM9E6BVbZsr9fH5u7mpXSs+JuiZHqNc36nIzPIo
	 kyqlTlA0DAJfA==
Message-ID: <sashiko-outbox-269969@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 1/2] drivers/perf: riscv-iommu: add risc-v iommu pmu
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Li" <zong.li@sifive.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261215035156.3008945-2-zong.li@sifive.com>
References: <20261215035156.3008945-1-zong.li@sifive.com>
 <20261215035156.3008945-2-zong.li@sifive.com>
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
Date: Tue, 15 Dec 2026 04:10:51 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] perf/riscv-iommu: missing IRQF_NO_THREAD breaks PREEMPT_RT and
  shared IRQs
- [Medium] perf/riscv-iommu: missing select AUXILIARY_BUS breaks Patch 1
  link
- [Medium] perf/riscv-iommu: riscv_iommu_pmu_bind_cpu() fails on UP or
  no affinity
- [Medium] perf/riscv-iommu: live counter reprogram and races in
  overflow handling
- [Medium] perf/riscv-iommu: riscv_iommu_pmu_stop() loses counts without
  update
- [Medium] perf/riscv-iommu: teardown frees shared IRQ with pending PMIP
  latch
- [Medium] perf/riscv-iommu: stale ovf_pending bits persist across
  counter reuse
- [Medium] perf/riscv-iommu: wrong hotplug order in
  riscv_iommu_pmu_offline_cpu()
- [Medium] perf/riscv-iommu: out-of-bounds idx in riscv_iommu_pmu_read()
- [Medium] perf/riscv-iommu: probe fails to clear stale IOHPMEVT.OF and
  IPSR.PMIP
- [Low] perf/riscv-iommu: riscv_iommu_pmu_event_init() ignores reserved
  bit 63
- [Low] perf/riscv-iommu: riscv_iommu_pmu_probe() skips IOCOUNTINH.CY
  bit check
- [Low] perf/riscv-iommu: request_irq() runs before on_cpu is set to -1
- [Low] perf/riscv-iommu: missing READ_ONCE() on pmu->on_cpu loads
- [Low] perf/riscv-iommu: quadratic NUMA CPU scan in
  riscv_iommu_pmu_bind_cpu()
--

commit 04b42357f5aa9fe3ad73151ba8b731829e396fe1
Author: Zong Li <zong.li@sifive.com>

drivers/perf: riscv-iommu: add risc-v iommu pmu driver

This commit adds a perf PMU driver for the RISC-V IOMMU hardware performance
monitor as an auxiliary device driver, and moves the PMU register definitio=
ns
out of the IOMMU header into the perf driver.

Link: https://lore.kernel.org/linux-riscv/20260618143634.7f3dd6c5@pumpkin/

> diff --git a/drivers/perf/Kconfig b/drivers/perf/Kconfig
> index 8cef4bdef76ae..259fef8ab2533 100644
> --- a/drivers/perf/Kconfig
> +++ b/drivers/perf/Kconfig
> @@ -105,6 +105,18 @@ config RISCV_PMU_SBI
>  	  full perf feature support i.e. counter overflow, privilege mode
>  	  filtering, counter configuration.
> =20
> +config RISCV_IOMMU_PMU
> +	depends on RISCV || COMPILE_TEST
> +	depends on RISCV_IOMMU
> +	bool "RISC-V IOMMU Hardware Performance Monitor"
> +	default y

[Severity: Medium]
Should RISCV_IOMMU_PMU select AUXILIARY_BUS?  riscv_iommu_pmu_init() calls
auxiliary_driver_register(), which has no stub when CONFIG_AUXILIARY_BUS=3D=
n,
so building this commit with CONFIG_RISCV_IOMMU=3Dy, CONFIG_PERF_EVENTS=3Dy=
, and
CONFIG_AUXILIARY_BUS=3Dn fails to link with an undefined reference to
__auxiliary_driver_register.

Commit "iommu/riscv: create a auxiliary device for HPM" adds select
AUXILIARY_BUS to RISCV_IOMMU later in the series, but this commit does not
build on its own and breaks git bisection.

> diff --git a/drivers/perf/riscv_iommu_pmu.c b/drivers/perf/riscv_iommu_pm=
u.c
> new file mode 100644
> index 0000000000000..bbe2ff4f6c1ff
> --- /dev/null
> +++ b/drivers/perf/riscv_iommu_pmu.c

[ ... ]

> +static ssize_t riscv_iommu_cpumask_show(struct device *dev,
> +					struct device_attribute *attr,
> +					char *buf)
> +{
> +	struct riscv_iommu_pmu *pmu =3D to_riscv_iommu_pmu(dev_get_drvdata(dev)=
);
> +	int on_cpu =3D pmu->on_cpu;
> +
> +	/*
> +	 * riscv_iommu_pmu_offline_cpu() leaves on_cpu at -1 when it cannot
> +	 * find another online CPU to migrate to. Report an empty mask rather
> +	 * than feeding -1 to cpumask_of(), which indexes out of bounds.
> +	 */
> +	if (on_cpu < 0)
> +		return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(cpu_none_mask));
> +
> +	return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(cpumask_of(on_cpu)));
> +}

[Severity: Low]
Should this load pmu->on_cpu with READ_ONCE(), and do the same in
riscv_iommu_pmu_event_init()?  CPU hotplug callbacks update pmu->on_cpu
locklessly with WRITE_ONCE(), so plain loads here and in event_init() cause
a data race and allow the compiler to reload pmu->on_cpu after the on_cpu <=
 0
check before passing it to cpumask_of() or assigning event->cpu.

[ ... ]

> +	if (get_event(event) >=3D RISCV_IOMMU_HPMEVENT_MAX &&
> +	    get_event(event) < RISCV_IOMMU_HPMEVENT_CUSTOM_FIRST)
> +		return -EINVAL;

[Severity: Low]
Does riscv_iommu_pmu_event_init() accept reserved bit 63
(RISCV_IOMMU_IOHPMEVT_OF) in event->attr.config for non-cycle events?  The
format attributes only expose bits 0-62, and riscv_iommu_pmu_set_event()
silently masks bit 63 off via FIELD_GET(RISCV_IOMMU_IOHPMEVT_EVENT, value).
Rejecting event->attr.config & ~RISCV_IOMMU_IOHPMEVT_EVENT with -EINVAL kee=
ps
bit 63 available for future UAPI use.

[ ... ]

> +static void riscv_iommu_pmu_stop(struct perf_event *event, int flags)
> +{
> +	struct riscv_iommu_pmu *pmu =3D to_riscv_iommu_pmu(event->pmu);
> +	struct hw_perf_event *hwc =3D &event->hw;
> +	unsigned long irqflags;
> +	int idx =3D hwc->idx;
> +
> +	if (hwc->state & PERF_HES_STOPPED)
> +		return;
> +
> +	raw_spin_lock_irqsave(&pmu->lock, irqflags);
> +	riscv_iommu_pmu_disable_counter(pmu, idx);
> +	if ((flags & PERF_EF_UPDATE) && !(hwc->state & PERF_HES_UPTODATE))
> +		riscv_iommu_pmu_update(event);
> +	hwc->state |=3D PERF_HES_STOPPED | PERF_HES_UPTODATE;
> +	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
> +}

[Severity: Medium]
Can riscv_iommu_pmu_stop() lose accumulated counts when called with
flags =3D=3D 0?  When a riscv_iommu_pmu event is a sibling of a sampling so=
ftware
group leader that gets throttled, perf_event_throttle_group() calls
stop(event, 0), which skips riscv_iommu_pmu_update() yet still sets
PERF_HES_UPTODATE.

If the event is then deleted, riscv_iommu_pmu_del() calls
stop(event, PERF_EF_UPDATE), which returns early because PERF_HES_STOPPED is
set; if the group is instead unthrottled, perf_event_unthrottle() calls
start(event, 0), which unconditionally reloads the counter in
riscv_iommu_pmu_set_period() and discards the uncollected counts.  Only set
PERF_HES_UPTODATE when the update actually runs, and allow
stop(event, PERF_EF_UPDATE) to update an already-stopped event.

[ ... ]

> +static void riscv_iommu_pmu_read(struct perf_event *event)
> +{
> +	/*
> +	 * No lock here, deliberately.
> +	 *
> +	 * perf core always invokes ->read() on event->cpu with interrupts
> +	 * disabled
> +	 *
> +	 * Do not take pmu->lock here: a BPF program reading this event from NMI
> +	 * context via bpf_perf_event_read() enters ->read() directly and would
> +	 * self-deadlock against a CPU already holding the lock. A trylock is no
> +	 * answer either - it would silently skip the update and report a stale
> +	 * count.
> +	 */
> +	riscv_iommu_pmu_update(event);
> +}

[Severity: Medium]
Can riscv_iommu_pmu_read() index pmu->cntr_mask[] and MMIO out of bounds wh=
en
hwc->idx is -1?  event_sched_in() sets event->oncpu to smp_processor_id()
before calling event->pmu->add(), so hwc->idx remains -1 until
riscv_iommu_pmu_add() assigns a counter (and across its -EAGAIN return path=
).

If a BPF program calls bpf_perf_event_read() -> perf_event_read_local() from
an NMI or kprobe during that window, riscv_iommu_pmu_update() casts hwc->idx
(-1) to u32 0xffffffff and dereferences pmu->cntr_mask[0xffffffff] and the
corresponding MMIO address, causing a kernel oops.  Because
riscv_iommu_pmu_read() also skips checking PERF_HES_STOPPED, a local read
between add() and start() or during del() reads a stopped or reassigned
counter and corrupts event->count.

> +static void riscv_iommu_pmu_del(struct perf_event *event, int flags)
> +{
> +	struct riscv_iommu_pmu *pmu =3D to_riscv_iommu_pmu(event->pmu);
> +	struct hw_perf_event *hwc =3D &event->hw;
> +	unsigned long irqflags;
> +	int idx =3D hwc->idx;
> +
> +	riscv_iommu_pmu_stop(event, PERF_EF_UPDATE);
> +
> +	raw_spin_lock_irqsave(&pmu->lock, irqflags);
> +	pmu->events[idx] =3D NULL;
> +	clear_bit(idx, pmu->used_counters);
> +	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
> +
> +	perf_event_update_userpage(event);
> +}

[Severity: Medium]
Should riscv_iommu_pmu_stop() or riscv_iommu_pmu_del() clear bit idx in
pmu->ovf_pending?  If an overflow IRQ lands off on_cpu, sets
pmu->ovf_pending[idx], and queues pmu->work while on_cpu deletes eventA and
schedules eventB onto the same counter idx with interrupts disabled, the
deferred riscv_iommu_pmu_process_pending() will see the stale bit and
spuriously update and reprogram eventB's running counter.

[ ... ]

> +static unsigned int riscv_iommu_pmu_bind_cpu(struct riscv_iommu_pmu *pmu,
> +					     unsigned int skip_cpu)
> +{
> +	unsigned int cpu, i;
> +
> +	for (i =3D 0; i < num_online_cpus(); i++) {
> +		cpu =3D cpumask_local_spread(i, pmu->numa_node);
> +		if (cpu =3D=3D skip_cpu)
> +			continue;
> +		if (!irq_set_affinity(pmu->irq, cpumask_of(cpu)))
> +			return cpu;
> +	}
> +
> +	return nr_cpu_ids;
> +}

[Severity: Medium]
Does riscv_iommu_pmu_bind_cpu() leave the PMU permanently unusable on
!CONFIG_SMP kernels or irqchips without .irq_set_affinity?  In both cases
irq_set_affinity() unconditionally returns -EINVAL, so bind_cpu() returns
nr_cpu_ids, on_cpu stays at -1, sysfs cpumask is empty, and every
perf_event_open() fails with -ENODEV even though riscv_iommu_pmu_irq_handle=
r()
already decouples IRQ delivery from on_cpu via pmu->lock and
irq_work_queue_on().

> +static int riscv_iommu_pmu_online_cpu(unsigned int cpu, struct hlist_nod=
e *node)
> +{
> +	struct riscv_iommu_pmu *iommu_pmu;
> +	unsigned int target_cpu;
> +
> +	iommu_pmu =3D hlist_entry_safe(node, struct riscv_iommu_pmu, node);
> +
> +	if (READ_ONCE(iommu_pmu->on_cpu) !=3D -1)
> +		return 0;
> +
> +	target_cpu =3D riscv_iommu_pmu_bind_cpu(iommu_pmu, nr_cpu_ids);

[Severity: Low]
Can riscv_iommu_pmu_online_cpu() avoid rescanning all online CPUs on every
callback?  During probe, cpuhp_state_add_instance() invokes this callback
once per online CPU, and riscv_iommu_pmu_bind_cpu() calls
cpumask_local_spread() inside a loop over num_online_cpus().  When
irq_set_affinity() fails across online CPUs, probe performs N^2
irq_set_affinity() calls and O(N^2 * sched_domains_numa_levels * log N) NUMA
lookups; using for_each_numa_hop_mask() in bind_cpu() and checking only the
incoming cpu on later online callbacks avoids the quadratic scan.

[ ... ]

> +	irq_work_sync(&iommu_pmu->work);
> +
> +	/*
> +	 * The last online CPU cannot be taken offline, and this callback runs
> +	 * before __cpu_disable() clears the outgoing CPU from cpu_online_mask,
> +	 * so there is always another online CPU to move to.
> +	 *
> +	 * Should that ever fail, unset on_cpu rather than leaving it pointing =
at
> +	 * the CPU which is going away. That keeps events from being bound to a
> +	 * dead CPU and lets riscv_iommu_pmu_online_cpu() pick again once a CPU
> +	 * comes back.
> +	 */
> +	target_cpu =3D riscv_iommu_pmu_bind_cpu(iommu_pmu, cpu);
> +	if (WARN_ON_ONCE(target_cpu >=3D nr_cpu_ids)) {
> +		WRITE_ONCE(iommu_pmu->on_cpu, -1);
> +	} else {
> +		WRITE_ONCE(iommu_pmu->on_cpu, target_cpu);
> +		/*
> +		 * perf_pmu_migrate_context() runs ->del() on cpu and ->add()
> +		 * on target_cpu with a synchronize_rcu() gap in between.
> +		 * riscv_iommu_pmu_irq_handler() can run concurrently with
> +		 * either step, on whichever CPU the interrupt physically
> +		 * lands on - pmu->lock serialises it against them instead of
> +		 * racing. The software update it defers here follows on_cpu, so
> +		 * it lands on target_cpu once this returns.
> +		 */
> +		perf_pmu_migrate_context(&iommu_pmu->pmu, cpu, target_cpu);
> +	}

[Severity: Medium]
Can updating pmu->on_cpu and IRQ affinity before perf_pmu_migrate_context()
race overflow reprogramming on target_cpu against lockless reads on the
outgoing CPU?  Events remain active on cpu until perf_pmu_migrate_context()
acquires both context mutexes and removes them:

CPU0 (outgoing)                     CPU1 (target_cpu)
offline_cpu()
  bind_cpu() -> IRQ to CPU1
  on_cpu =3D CPU1
                                    irq_handler() -> process_pending()
                                      set_period()
                                        set_counter(idx, period)
read() -> update()
  prev =3D prev_count (old)
  now =3D get_counter() =3D=3D period
  event->count +=3D (now - prev)  <-- ~counter_mask >> 1 bogus delta
                                        prev_count =3D period
  perf_pmu_migrate_context()

Because irq_work_sync() also runs before on_cpu leaves cpu with no follow-up
drain, an IRQ firing before on_cpu is updated can re-queue pmu->work onto c=
pu
and run it after events have migrated to target_cpu.  In the same window
after on_cpu =3D target_cpu, a concurrent perf_event_open() assigns
event->cpu =3D target_cpu before existing events leave cpu, letting new eve=
nts
start on target_cpu early or failing sibling opens with -EINVAL.

Migrating the perf context before updating on_cpu and IRQ affinity, and
draining irq_work after on_cpu no longer points to cpu, avoids these window=
s.

[ ... ]

> +	for_each_set_bit(idx, pending, RISCV_IOMMU_HPM_COUNTER_NUM) {
> +		struct perf_event *event =3D pmu->events[idx];
> +
> +		/*
> +		 * pmu->events[idx] only means the counter is allocated, not
> +		 * that it is counting. A counter which has not been started has
> +		 * no valid prev_count to compute a delta against, and one which
> +		 * has been stopped must not be reprogrammed here.
> +		 */
> +		if (event && !(event->hw.state & PERF_HES_STOPPED)) {
> +			riscv_iommu_pmu_update(event);
> +			riscv_iommu_pmu_set_period(event);
> +		}
> +	}

[Severity: Medium]
Is it safe for riscv_iommu_pmu_process_pending() to call
riscv_iommu_pmu_set_period() while the hardware counter is running?
riscv_iommu_pmu_ack_overflow() already re-enabled active counters via
riscv_iommu_pmu_start_all(), and set_period() writes period =3D counter_mas=
k >> 1
using hi_lo_writeq() (two separate 32-bit writes, high then low).  If the
running counter's low half wraps between the two writes, it carries +1 into
the freshly written high half before the low half is overwritten, leaving t=
he
counter at period + (1ULL << 32) and injecting a phantom +2^32 jump on the
next read; counts between update() and set_period() are also lost, and for
IOHPMCYCLES writing the upper half clears IOHPMCYCLES_OF without accounting
for an intervening overflow.

Separately, because riscv_iommu_pmu_read() is lockless for NMI
bpf_perf_event_read() while pmu->lock only masks regular IRQs, an NMI on
on_cpu can preempt set_period() between riscv_iommu_pmu_set_counter() and
local64_set(&hwc->prev_count, period), pairing the old prev_count with the
new period and adding roughly counter_mask >> 1 to event->count.  Inhibiting
counter idx around update() and set_period() fixes the live hi_lo_writeq()
corruption.

[ ... ]

> +	return devm_request_irq(&auxdev->dev, pmu->irq, riscv_iommu_pmu_irq_han=
dler,
> +				IRQF_SHARED | IRQF_NOBALANCING,
> +				dev_name(iommu->dev), pmu);

[Severity: High]
As reported by Yicong Yang on v4 [1], should devm_request_irq() pass
IRQF_NO_THREAD?  Without it, irq_setup_forced_threading() moves
riscv_iommu_pmu_irq_handler() into a forced IRQ thread on CONFIG_PREEMPT_RT
and threadirqs kernels.

On CONFIG_PREEMPT_RT, irq_forced_thread_fn() runs the handler preemptibly
with IRQs enabled, which breaks the cpu_online() check and can hang
irq_work_sync() forever:

forced IRQ thread (CPU0)            CPU hotplug (CPU1)
target_cpu =3D READ_ONCE(pmu->on_cpu)
cpu_online(target_cpu) =3D=3D true
  <preempted>
                                    offline_cpu(target_cpu)
                                      irq_work_sync(&pmu->work)
                                      ... target_cpu goes offline ...
irq_work_queue_on(&pmu->work, target_cpu)
  WARN_ON_ONCE(cpu_is_offline)
  enqueues on offline CPU  <-- IRQ_WORK_BUSY never cleared
                                    next irq_work_sync()  <-- spins forever

Preemption right before riscv_iommu_pmu_process_pending() also lets hotplug
migrate events so process_pending() races with lockless riscv_iommu_pmu_rea=
d().
In addition, when iommu->irqs_count < 4 shares the vector with cmdq or fltq,
irq_default_primary_handler wakes the PMU kthread on every IOMMU queue
interrupt and keeps the shared wired line masked under IRQF_ONESHOT until t=
he
spurious thread runs.

[ ... ]

> +static void riscv_iommu_pmu_do_unregister(void *data)
> +{
> +	struct riscv_iommu_pmu *pmu =3D data;
> +
> +	perf_pmu_unregister(&pmu->pmu);
> +}

[Severity: Medium]
Can teardown free the shared IRQ with a latched overflow still asserting
RISCV_IOMMU_IPSR_PMIP?  perf_pmu_unregister() stops active events via
riscv_iommu_pmu_disable_counter(), which inhibits the counters but does not
clear IOHPMCYCLES_OF, IOHPMEVT_OF, or IPSR.PMIP.

If a counter overflows just before being inhibited on unbind or during the
post-registration probe unwind, devm frees riscv_iommu_pmu_irq_handler()
while the parent IOMMU's shared riscv_iommu_queue_ipsr() handler ignores
IPSR.PMIP and returns IRQ_NONE, causing an unhandled level-triggered
interrupt storm on wired-interrupt IOMMUs sharing vectors (irqs_count < 4).
Inhibiting all counters and acknowledging any pending overflows and IPSR.PM=
IP
after perf_pmu_unregister() closes this window.

[ ... ]

> +	addr =3D iommu_pmu->reg + RISCV_IOMMU_REG_IOCOUNTINH;
> +	writel(RISCV_IOMMU_IOCOUNTINH_HPM, addr);
> +	inhibit =3D readl(addr);
> +	bitmap_from_arr32(iommu_pmu->implemented_counters, &inhibit,
> +			  RISCV_IOMMU_HPM_COUNTER_NUM);
> +
> +	/* Bit 63 of IOHPMCYCLES is the OF bit, not part of the counter */
> +	addr =3D iommu_pmu->reg + RISCV_IOMMU_REG_IOHPMCYCLES;
> +	riscv_iommu_pmu_writeq(RISCV_IOMMU_IOHPMCYCLES_COUNTER, addr);
> +	iommu_pmu->cntr_mask[RISCV_IOMMU_HPM_CYCLE_IDX] =3D
> +		riscv_iommu_pmu_readq(addr) & RISCV_IOMMU_IOHPMCYCLES_COUNTER;
> +	if (!iommu_pmu->cntr_mask[RISCV_IOMMU_HPM_CYCLE_IDX]) {
> +		dev_err(&auxdev->dev, "cycles counter is not implemented\n");
> +		return -ENODEV;
> +	}

[Severity: Low]
Should riscv_iommu_pmu_probe() verify that bit 0 (IOCOUNTINH.CY) is set in
implemented_counters before probing IOHPMCYCLES?  If non-compliant hardware
reads back IOCOUNTINH.CY as 0 alongside non-zero IOHPMCYCLES and two or more
event counters, IOHPMCYCLES is probed while uninhibited, inhibit_all omits
bit 0 even though riscv_iommu_pmu_add() still hands out index 0, and
riscv_iommu_pmu_claim_counter() undercounts event counters via
num_counters - 1.

> +	/* Detect the width of each implemented event counter individually */
> +	idx =3D RISCV_IOMMU_HPM_CYCLE_IDX + 1;
> +	for_each_set_bit_from(idx, iommu_pmu->implemented_counters,
> +			      RISCV_IOMMU_HPM_COUNTER_NUM) {
> +		addr =3D iommu_pmu->reg + RISCV_IOMMU_REG_IOHPMCTR(idx);
> +		riscv_iommu_pmu_writeq(RISCV_IOMMU_IOHPMCTR_COUNTER, addr);
> +		iommu_pmu->cntr_mask[idx] =3D riscv_iommu_pmu_readq(addr);
> +
> +		/* A counter with no writable bits is not really there */
> +		if (!iommu_pmu->cntr_mask[idx])
> +			clear_bit(idx, iommu_pmu->implemented_counters);
> +	}

[Severity: Medium]
Should probe also clear RISCV_IOMMU_REG_IOHPMEVT(idx - 1) (including its OF
bit) and RISCV_IOMMU_IPSR_PMIP before requesting the IRQ?  Neither
riscv_iommu_disable() nor riscv_iommu_queue_enable() touches HPM registers =
or
IPSR.PMIP, so on a kexec/kdump boot or after firmware activity, IPSR.PMIP c=
an
already be latched at 1.

On an MSI-signaled IOMMU, a pre-existing IPSR.PMIP prevents any future 0->1
transition and permanently silences all PMU overflow interrupts; on a
wired-interrupt IOMMU, it fires an immediate spurious IRQ at
devm_request_irq().

[ ... ]

> +	ret =3D riscv_iommu_pmu_request_irq(auxdev, iommu_dev, iommu_pmu);
> +	if (ret) {
> +		dev_err(&auxdev->dev, "Failed to request irq %s: %d\n", name, ret);
> +		return ret;
> +	}
> +
> +	/*
> +	 * Bind all events to the same cpu context to avoid race enabling.
> +	 * riscv_iommu_pmu_online_cpu() picks the CPU and sets the irq
> +	 * affinity for us once the instance is registered below.
> +	 */
> +	iommu_pmu->on_cpu =3D -1;

[Severity: Low]
Should iommu_pmu->on_cpu be initialized to -1 before
riscv_iommu_pmu_request_irq()?  Because iommu_pmu comes from devm_kzalloc(),
on_cpu is 0 when the shared IRQ handler is registered; if a latched IPSR.PM=
IP
interrupt fires before on_cpu =3D -1 runs, riscv_iommu_pmu_irq_handler() ra=
ces
with this plain store and can observe on_cpu =3D=3D 0, running
riscv_iommu_pmu_process_pending() or queuing pmu->work on CPU 0 before
cpuhp_state_add_instance() selects a CPU.

[1] https://lore.kernel.org/r/6a5dc092-d0b5-4304-acfb-9de161f2bfd6@picohear=
t.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215035156.3008=
945-1-zong.li@sifive.com?part=3D1
