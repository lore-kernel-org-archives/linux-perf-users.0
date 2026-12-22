Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906287;
	b=swX5fOV2xnt9wUOMLPh6+cwUerJZDvbB1druEFEtOb+F2grcsVfGKU/N2jWh5zY+ZUxK
	 IPYj46ZkPKWV2bAND22HgyrIarJvsVKzWbf36lmiZiiNiOZpdPW2BCUUAWk0ocuhCnjRu
	 wj6zowR0xnrRpQcy2Qx8RUXyOSF9eoYex0Lc+OWsX29g9mFZvmHA7gMov9DzG7Zc7XFam
	 UZ9PTIhnUV5fMaR3cmWwC3DfIWi6bVwfeA3SJmCt4Mfdn4Q+c1GZFfR+Ey+ekuB3skjrh
	 WrdO5BFLcZZVF3gycnbI5ZzBj78zSbeDI9xJpXwL9T1oaaGTy5KCLDfLWpbQZwxDU3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906287;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CoJm87AEtB8q2vM3dNQhRQwDtO4BoeossNaT+BT72io=;
	b=uZ7s414Xf0ecKbhvsU1MbYqJLnZ6LFk94ITuom6NrjApcHZWmetrgR5ihF7ERirKILzA
	 Wc8eAgAHiRb1cZyDYiPhulkIY9Tl0sfByAWwSodxNHr8PxNeWrMMdOYXNYVdHCnNaoKmF
	 P22IdryNPoS87L8i7R3RtqyVp8TkdeoIXXYavV0HEzr56n/zh6FT6+zsU3z47YCG5Ne6h
	 2yQnbHx3b3zc0Z9HiCkXeXjvMJXQbpSMXMEwDzgrcS3N7qUoQ14z96CebnExUjdCmK3e4
	 mM+1kETG8Z0FeFmPn4sNG1m5QvzvbyDEhW1Uz+XDE+HfYKBzfIApJSv3nVWYnRAl/ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCFiACIN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511BF606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 02:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCFiACIN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CEB71F000D9;
	Tue, 22 Dec 2026 02:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797906286;
	bh=CoJm87AEtB8q2vM3dNQhRQwDtO4BoeossNaT+BT72io=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hCFiACINvJHEGQMQcEdl68To+jz0XS2dagM0kPQhI2NotEJLhqft2TAvQmPTqjGa7
	 7lcBQfei1kGoCBloqpKJVXXxHlhlSzU+Wv1d2uTAIJBR1AfkokkMZ/tM7LFRrD8F8t
	 L5dJxt6PVX1QIjwWDW7cgj8oSUw9OgrWNzxMPPNdHfChHbjrxUpENVhZPGVI1JYqlM
	 uNvOlehExEBw3MAFF2avH8Y8Dnfky9uau9ZQf8/SjUdhexeh/GzCSZU9NHAsrF4G2z
	 LFY4nKInBRHfFF6sdjMm4xzXMFJ8K5+VAjwYcPcGXV+2Gn7/he+xt6zzX3o9CTS9yZ
	 52iUypEPV9KyA==
Message-ID: <sashiko-outbox-283624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 1/2] drivers/perf: riscv-iommu: add risc-v iommu pmu
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Li" <zong.li@sifive.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261222020248.80240-2-zong.li@sifive.com>
References: <20261222020248.80240-1-zong.li@sifive.com>
 <20261222020248.80240-2-zong.li@sifive.com>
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
Date: Tue, 22 Dec 2026 02:24:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf/riscv_iommu: stale on_cpu during CPU offline races with
  event_init()
- [Medium] perf: riscv-iommu: cross-CPU irq_work_queue_on() ABA breaks
  irq_work_sync()
--

commit 5e60b711218c2ba3af4b51b178e5c4992305c1d9
Author: Zong Li <zong.li@sifive.com>

drivers/perf: riscv-iommu: add risc-v iommu pmu driver

This commit adds a perf PMU auxiliary driver for the RISC-V IOMMU hardware
performance monitor and moves the private PMU register definitions out of
the shared IOMMU header into the new driver.

Link: https://lore.kernel.org/linux-riscv/20260618143634.7f3dd6c5@pumpkin/

> diff --git a/drivers/perf/riscv_iommu_pmu.c b/drivers/perf/riscv_iommu_pm=
u.c
> new file mode 100644
> index 0000000000000..4513f667c269f
> --- /dev/null
> +++ b/drivers/perf/riscv_iommu_pmu.c

[ ... ]

> +static int riscv_iommu_pmu_offline_cpu(unsigned int cpu, struct hlist_no=
de *node)
> +{
> +	struct riscv_iommu_pmu *iommu_pmu;
> +	unsigned int target_cpu;
> +
> +	iommu_pmu =3D hlist_entry_safe(node, struct riscv_iommu_pmu, node);
> +
> +	if (READ_ONCE(iommu_pmu->on_cpu) !=3D (int)cpu)
> +		return 0;
> +
> +	target_cpu =3D riscv_iommu_pmu_bind_cpu(iommu_pmu, cpu);
> +	if (WARN_ON_ONCE(target_cpu >=3D nr_cpu_ids)) {
> +		WRITE_ONCE(iommu_pmu->on_cpu, -1);
> +	} else {
> +		perf_pmu_migrate_context(&iommu_pmu->pmu, cpu, target_cpu);
> +		WRITE_ONCE(iommu_pmu->on_cpu, target_cpu);
> +	}

[Severity: Medium]
Can updating iommu_pmu->on_cpu after perf_pmu_migrate_context() leave a
concurrently opened event stranded on the outgoing CPU?

This driver registers at CPUHP_AP_ONLINE_DYN, which tears down before
CPUHP_AP_PERF_ONLINE clears cpuctx->online.  While perf_pmu_migrate_context=
()
holds src_ctx->mutex and dst_ctx->mutex across synchronize_rcu(),
iommu_pmu->on_cpu still points to the outgoing CPU:

CPU0 (offline)                      CPU1 (perf_event_open)
riscv_iommu_pmu_offline_cpu()
  perf_pmu_migrate_context()
    mutex_lock(src_ctx, dst_ctx)
    __perf_pmu_remove()
    synchronize_rcu()
                                    riscv_iommu_pmu_event_init()
                                      on_cpu =3D READ_ONCE(pmu->on_cpu)
                                      event->cpu =3D CPU0  <-- stale
                                    mutex_lock(&src_ctx->mutex) (blocks)
    __perf_pmu_install(dst_ctx)
    mutex_unlock(dst_ctx, src_ctx)
                                    cpuctx->online =3D=3D true
                                    installs event on CPU0  <-- stranded
  WRITE_ONCE(pmu->on_cpu, target)

When CPUHP_AP_PERF_ONLINE then runs, perf_event_exit_cpu() detaches the
newly installed event from CPU0 instead of running it on target_cpu.  A
concurrent sibling open for a migrated group can also fail spuriously with
-EINVAL because group_leader->cpu is already target_cpu while event->cpu is
still CPU0.

Updating iommu_pmu->on_cpu to target_cpu before calling
perf_pmu_migrate_context() directs concurrent opens to target_cpu.

[ ... ]

> +static void riscv_iommu_pmu_process_pending(struct riscv_iommu_pmu *pmu)
> +{

[ ... ]

> +	/*
> +	 * If counters are pending for several CPUs, which only happens while
> +	 * events are being migrated, the one forwarded to here forwards again.
> +	 *
> +	 * Checking cpu_online() and queueing happen in the same interrupts
> +	 * disabled section, which CPU offlining via stop_machine() cannot
> +	 * interleave with. An event is never left on an offline CPU: they are
> +	 * migrated away before it goes down.
> +	 */
> +	if (remote_cpu < nr_cpu_ids && cpu_online(remote_cpu))
> +		irq_work_queue_on(&pmu->work, remote_cpu);
> +
> +	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
> +}

[Severity: Medium]
Can re-queueing the single shared pmu->work onto another CPU trigger an
IRQ_WORK_BUSY ABA race that lets irq_work_sync() return early during
teardown?

irq_work_single() clears IRQ_WORK_PENDING before calling work->func() and
later clears IRQ_WORK_BUSY via atomic_cmpxchg() against the saved flags.
When events exist on two CPUs during migration or removal and
riscv_iommu_pmu_work() forwards pmu->work to CPU1, both CPUs can execute
irq_work_single() on the same work item:

CPU0                      CPU1                      CPU2 (teardown)
irq_work_single()
  clear IRQ_WORK_PENDING
  process_pending()
    irq_work_queue_on(1)
      set IRQ_WORK_PENDING
                          irq_work_single()
                            clear IRQ_WORK_PENDING
                            riscv_iommu_pmu_work()
  cmpxchg clears
    IRQ_WORK_BUSY (ABA)
                                                    irq_work_sync()
                                                      !IRQ_WORK_BUSY
                                                    devm_kfree(pmu)
                            lock(&pmu->lock)
                              <-- use-after-free

Because pmu->work uses IRQ_WORK_HARD_IRQ and RISC-V SMP defines
arch_irq_work_has_interrupt() as true, irq_work_sync() in
riscv_iommu_pmu_flush_work() only spins on IRQ_WORK_BUSY without calling
synchronize_rcu().  Once CPU0 clears IRQ_WORK_BUSY, devres frees iommu_pmu
while CPU1 is still running riscv_iommu_pmu_work() and irq_work_single() on
freed memory.

Using per-CPU struct irq_work instances, or calling synchronize_rcu() after
irq_work_sync() once the PMU is unregistered, quiesced, and its IRQ freed,
avoids this use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222020248.8024=
0-1-zong.li@sifive.com?part=3D1
