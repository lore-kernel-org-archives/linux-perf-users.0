Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676521;
	b=42SBFTaB8csS5uCJe019Bhh8eucW4tt+ISjK4AYhbct2ZMOoRv3XHIjBSE1MkYsFOZTJ
	 ojqEmWXFa4rtJMkNDrhLCXSYFUc098w1jFzsU9oZhWT9iLEqmE8Uj7WHoZFwkOjVYEi4A
	 T68x8UevTLeBN8FT3Z6XJPOBiXCrvz51Ixm1ZlqIzLcu4bYJtwpEE7j9vik880QM4abq7
	 yW8EMFn3r+hwcTTHkTPLlY29CBW1wt94Y669oUT4RS4v1+IrhRtLBk84lRsr9Fg09sekx
	 BYUIPFw1gIiqOf8STcUWk1OcOczZIuzldjknnlfj7xZNhy6O3WfN1OfeX4XPt99iwlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676521;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=12spCBX1Ols3cngSdQnlNh6y2ZvqHcUVAj7Pb2E4SuM=;
	b=oKAk4g7w+esmArwXZLX0X27/cOy91HdIhhm6lX9jmJIElsvoXicGg+QMf37E5f1+5vsH
	 r5UcQCL2LUnH+6yWEvz/IqHf7X3jVm0GRq+bu+UqhCMajqyPxQDZakU4rE8rK/WZJlMn1
	 6B6La6IcKZhcV/0mqmoh5L+UGCzOwG3x46DE5f/q3yrpYlkoP2agl+onM7njU9nU16qCw
	 ni+TEm8eT5QFYynI58yQJoxb2YHd3iPNtCv55cfp6VtBEtOGSq2XRtI7yBLXAKV2FVYn5
	 wTxdagELPmNEaiNMiY1AHw+TZPIJIiDm/b6da6Bmx9X16LB02z4kYZ7MSE6nyb6Hhwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvFA4Ymk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B2C606A31C
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 20:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvFA4Ymk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A042E1F00936;
	Mon,  7 Dec 2026 20:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676520;
	bh=12spCBX1Ols3cngSdQnlNh6y2ZvqHcUVAj7Pb2E4SuM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VvFA4YmkwUaf8283sJipLwsT/HhEtH/G8WqwFxcZUaq9x6OZxrWhhN5qLdZ8ZeoHm
	 uoMB2COqbnaqOAu/2usuVK7w7/XGHmsAovh6DNbFpkVl6yFBQT9Yb5eXufc0XgKh5v
	 ACoeNn8b846g7Ld+p4P/jlQ/gTtZbvx6WlkKpoT2JJFw9P7FZwuYp5tRJmndDtATo5
	 ppLneC3k5pdkbP+H16TOlbbuflNrAop0BbN0miVHynp824yFvcXDmQsV7H/8LHw43h
	 MHm+7kxUv2hbV9aEP11cb38jcijDv+gXHXr6pVdIT8nso4v/AGF6owMBBCEKtW598x
	 Mj5b1Ndont/iQ==
Message-ID: <sashiko-outbox-255063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] perf/core: Add PERF_PMU_SCOPE_DEVICE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haris Okanovic" <harisokn@amazon.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207195206.1641865-2-harisokn@amazon.com>
References: <20261207195206.1641865-1-harisokn@amazon.com>
 <20261207195206.1641865-2-harisokn@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:48:40 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] perf/core: stale offline pmu->cpu and missed migrate_cpu() on
  rebind
- [Medium] perf/core: cpumask_any_distribute() called preemptibly in
  perf_pmu_set_cpu()
- [Medium] perf/core: data race on pmu->cpu and double read in
  cpumask_show()
- [Medium] perf/core: perf_pmu_register() exposes sysfs before
  perf_pmu_set_cpu()
- [Medium] perf/core: cpuctx->online checked before
  perf_event_pmu_moved() masks -EBUSY
- [Medium] perf/core: cpumask_any_distribute() causes O(N) migration
  storms on offline
- [Medium] perf/core: perf_pmu_set_cpu() migrates events before
  pmu->migrate_cpu()
- [Low] perf/core: missing locking and order docs for device-scope pmu
  callbacks
--

commit 79ff19a11f959e1fefc7e9ac202d6523c91f5047
Author: Haris Okanovic <harisokn@amazon.com>

perf/core: Add PERF_PMU_SCOPE_DEVICE

This commit adds PERF_PMU_SCOPE_DEVICE for PMUs that count on a single
driver-filtered CPU, along with filter_allowed_cpus() and migrate_cpu()
callbacks, CPU hotplug rebinding, and a migrate_seq counter to detect
concurrent migrations during event initialization.

> diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> index b52348eca6ef1..8d016c63b5f74 100644
> --- a/include/linux/perf_event.h
> +++ b/include/linux/perf_event.h

[ ... ]

> @@ -589,6 +599,16 @@ struct pmu {
>  	 * Check period value for PERF_EVENT_IOC_PERIOD ioctl.
>  	 */
>  	int (*check_period)		(struct perf_event *event, u64 value); /* optional=
 */
> +
> +	/*
> +	 * Narrow @allowed_cpus (a set of candidate CPUs) down to the ones this
> +	 * PMU can be counted on. Called on PERF_PMU_SCOPE_DEVICE PMUs when CPU
> +	 * assignment needs to be reconsidered.
> +	 */
> +	int (*filter_allowed_cpus)(struct pmu *pmu, struct cpumask *allowed_cpu=
s); /* optional */
> +
> +	/* Called when a PERF_PMU_SCOPE_DEVICE PMU is assigned a different CPU =
*/
> +	void (*migrate_cpu)(struct pmu *pmu, unsigned int cpu); /* optional */
>  };

[Severity: Low]
Should these callback comments document the locking context and invocation
ordering?

Both filter_allowed_cpus() and migrate_cpu() run with pmus_lock held and
may be called from CPU hotplug notifiers with cpu_hotplug_lock held, so
drivers cannot take cpus_read_lock() or register/unregister PMUs inside
them.  Also, migrate_cpu() is called during initial placement in
perf_pmu_register() while pmu->cpu is still -1, and during migrations
before pmu->cpu is updated to the new CPU.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 365fe0e38ae45..11c50b686764c 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -12874,12 +12875,93 @@ static inline struct cpumask *perf_scope_cpumas=
k(unsigned int scope)
>  	return NULL;
>  }
> =20
> +/*
> + * Move a PERF_PMU_SCOPE_DEVICE PMU to one of @requested_cpus.
> + *
> + * Uses the pre-allocated perf_device_scope_mask global to avoid
> + * allocation during hotplug; protected by pmus_lock.
> + */
> +static int perf_pmu_set_cpu(struct pmu *pmu,
> +			    const struct cpumask *requested_cpus)
> +{
> +	struct cpumask *allowed_cpus =3D perf_device_scope_mask;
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
> +		ret =3D pmu->filter_allowed_cpus(pmu, allowed_cpus);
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

[Severity: High]
What happens when all CPUs allowed by filter_allowed_cpus() go offline
while other CPUs remain online, and the old pmu->cpu later comes back
online?

When allowed_cpus becomes empty, perf_pmu_set_cpu() returns -ENODEV without
clearing pmu->cpu, so perf_pmu_rebind() hits WARN_ON_ONCE(ret) and
cpumask_show() keeps advertising an offline CPU.  When that same CPU comes
back online (for example on suspend/resume), cpumask_test_cpu(pmu->cpu,
allowed_cpus) succeeds and perf_pmu_set_cpu() returns early without calling
pmu->migrate_cpu().  Because irq_restore_affinity_of_irq() does not restore
affinity for non-managed IRQs, the PMU overflow IRQ stays stranded on an
unrelated CPU while perf runs events on pmu->cpu, breaking single-CPU
IRQ-disable serialization.

Clearing pmu->cpu to -1 (with migrate_seq updated) when no allowed CPU is
online avoids the stale CPU and missed migrate_cpu() call;
perf_try_init_event() would then also need to reject
(unsigned int)cpu >=3D nr_cpu_ids with -ENODEV.

> +	/* Spreads PMUs across allowed CPUs. */
> +	new_cpu =3D cpumask_any_distribute(allowed_cpus);

[Severity: Medium]
Can cpumask_any_distribute() be called here in preemptible context?

perf_pmu_set_cpu() runs with only pmus_lock held (for example from
perf_pmu_register()), while cpumask_any_distribute() uses __this_cpu_read()
and __this_cpu_write() on distribute_cpu_mask_prev.  On SMP kernels with
CONFIG_DEBUG_PREEMPT, this triggers a "using __this_cpu_read() in
preemptible code" BUG splat.

A static CPU cursor protected by pmus_lock with cpumask_next_wrap() would
avoid both the preemption check failure and per-CPU rotor skew.

> +	WRITE_ONCE(pmu->migrate_seq, pmu->migrate_seq + 1);
> +	smp_wmb(); /* pairs with the smp_rmb() in perf_try_init_event() */
> +
> +	/*
> +	 * A PMU being placed for the first time (pmu->cpu =3D -1) has no events
> +	 * yet, and no CPU to migrate them from.
> +	 */
> +	if ((unsigned int)pmu->cpu < nr_cpu_ids)
> +		perf_pmu_migrate_context(pmu, pmu->cpu, new_cpu);
> +
> +	if (pmu->migrate_cpu)
> +		pmu->migrate_cpu(pmu, new_cpu);
> +
> +	pmu->cpu =3D new_cpu;

[Severity: Medium]
Can calling perf_pmu_migrate_context() before pmu->migrate_cpu() allow the
PMU overflow IRQ on the old CPU to race with PMU callbacks on new_cpu?

CPU0 (migrating)          CPU1 (old_cpu)            CPU2 (new_cpu)
perf_pmu_set_cpu()
  perf_pmu_migrate_context()
    __perf_pmu_remove()
    synchronize_rcu()
    __perf_pmu_install()
      ... -> pmu->add()                             counters active
    unlock(dst_ctx->mutex)
                                                    pmu->read() / pmu->del()
                                                      local_irq_save()
                          <hardirq>
                            pmu irq handler         <-- races with CPU2
  pmu->migrate_cpu()
    irq_set_affinity(CPU2)

perf_pmu_migrate_context() restarts events on new_cpu and drops
dst_ctx->mutex while old_cpu is still online and servicing interrupts.
Device PMU drivers such as arm-cmn (converted in commit "perf/arm-cmn:
Convert to PERF_PMU_SCOPE_DEVICE") rely on local_irq_save() without a
spinlock, so a concurrent hardirq on old_cpu and pmu->read() or pmu->del()
on new_cpu can corrupt counter state or dereference a cleared counter
pointer.

Invoking pmu->migrate_cpu() and updating pmu->cpu between
__perf_pmu_remove() and __perf_pmu_install() while both context mutexes are
held would keep counters quiesced across the affinity change.

[ ... ]

>  static ssize_t cpumask_show(struct device *dev, struct device_attribute =
*attr,
>  			    char *buf)
>  {
>  	struct pmu *pmu =3D dev_get_drvdata(dev);
> -	struct cpumask *mask =3D perf_scope_cpumask(pmu->scope);
> +	struct cpumask *mask;
> =20
> +	/* These PMU devices count on a single CPU, see pmu::cpu. */
> +	if (pmu->scope =3D=3D PERF_PMU_SCOPE_DEVICE) {
> +		if ((unsigned int)pmu->cpu >=3D nr_cpu_ids)
> +			return 0;
> +		return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(cpumask_of(pmu->cpu)=
));
> +	}

[Severity: Medium]
Is there a data race on pmu->cpu here and in perf_try_init_event()?

perf_pmu_set_cpu() updates pmu->cpu with a plain store while cpumask_show()
and perf_try_init_event() read it without pmus_lock using plain loads,
triggering KCSAN data-race warnings.  In addition, cpumask_show() reads
pmu->cpu twice without a local snapshot, so if pmu->cpu is reset to -1
between the bounds check and cpumask_of(), it would index out of bounds.

Using WRITE_ONCE() in perf_pmu_set_cpu() and reading pmu->cpu once with
READ_ONCE() into a local variable in both readers fixes both issues.

[ ... ]

> @@ -13106,6 +13194,14 @@ int perf_pmu_register(struct pmu *_pmu, const ch=
ar *name, int type)
>  	INIT_LIST_HEAD(&pmu->events);
>  	spin_lock_init(&pmu->events_lock);
> =20
> +	/* Pick the initial CPU to count on */
> +	if (pmu->scope =3D=3D PERF_PMU_SCOPE_DEVICE) {
> +		int ret =3D perf_pmu_set_cpu(pmu, perf_online_mask);
> +
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does perf_pmu_register() publish the PMU in sysfs before perf_pmu_set_cpu()
selects its initial CPU?

Earlier in perf_pmu_register(), pmu_dev_alloc() calls device_add(), which
exposes the cpumask sysfs attribute and emits KOBJ_ADD while pmu->cpu is
still -1.  Userspace reading cpumask on device creation can observe an
empty 0-byte file, and if perf_pmu_set_cpu() fails, the sysfs device is
briefly exposed and then torn down.  Moving perf_pmu_set_cpu() before
pmu_dev_alloc() avoids exposing an unplaced PMU.

[ ... ]

> @@ -14285,6 +14392,12 @@ SYSCALL_DEFINE5(perf_event_open,
>  		}
>  	}
> =20
> +	/* The PMU may have moved since it was picked, retry if so. */
> +	if (perf_event_pmu_moved(event)) {
> +		err =3D -EBUSY;
> +		goto err_locked;
> +	}

[Severity: Medium]
Can checking !cpuctx->online before perf_event_pmu_moved() mask a
concurrent migration race with -ENODEV instead of -EBUSY?

CPU0 (perf_event_open)              CPU1 (CPU offline)
perf_try_init_event()
  event->pmu_migrate_seq =3D seq
  event->cpu =3D old_cpu
                                    perf_event_exit_cpu_context()
                                      perf_event_clear_cpumask()
                                        perf_pmu_rebind() -> migrate_seq +=
=3D 2
                                      mutex_lock(&old_ctx->mutex)
                                      cpuctx->online =3D 0
                                      mutex_unlock(&old_ctx->mutex)
mutex_lock(&old_ctx->mutex)
if (!cpuctx->online)
  return -ENODEV;  <-- masks -EBUSY

The same ordering appears in perf_event_create_kernel_counter().  Checking
perf_event_pmu_moved(event) before !cpuctx->online preserves the retryable
-EBUSY when the PMU moved away from the offlined CPU.

[ ... ]

> @@ -15428,6 +15585,12 @@ static void perf_event_clear_cpumask(unsigned in=
t cpu)
>  		    WARN_ON_ONCE(pmu->scope >=3D PERF_PMU_MAX_SCOPE))
>  			continue;
> =20
> +		if (pmu->scope =3D=3D PERF_PMU_SCOPE_DEVICE) {
> +			if (pmu->cpu =3D=3D (int)cpu)
> +				perf_pmu_rebind(pmu);
> +			continue;
> +		}

[Severity: Medium]
Can using cpumask_any_distribute() during CPU-offline rebinding cause O(N)
migration storms on kexec, reboot, and suspend?

Because cpumask_any_distribute() starts from per-CPU
distribute_cpu_mask_prev (0) and skips CPU 0 on the first selection,
ascending offline loops like smp_shutdown_nonboot_cpus() and perf_reboot()
march an active device PMU across CPU 1 -> 2 -> ... -> N-1 -> 0 instead of
jumping directly to CPU 0 as cpumask_any_but() does for other scopes.  Each
hop calls perf_pmu_migrate_context() and blocks in synchronize_rcu() while
holding pmus_lock, causing multi-second stalls on high-core-count systems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195206.1641=
865-1-harisokn@amazon.com?part=3D1
