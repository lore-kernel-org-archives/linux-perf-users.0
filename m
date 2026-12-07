Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680002;
	b=Hbqg9GEL3V8PS3YkiXY90Rxac+lUWqyCT8sKdzuuDP6HWtr+vjmZwtcD3hSM+J1oOO2U
	 f70jswwYtB1Kb/IWSpFYAjK+dTvqv+OFsGVQpzcXo0vAd/HxSDTEXx5vz6KFHrA+HsDVl
	 t+ZEUPJSdW3lbgIR0bzluEJMoExatj1bMRn6YZL6+H65SiODSa1bBs5txhMAnyiGrkspq
	 3HFPW3iLEWo8scNrm4WkD/fPWvUjNEGy75wNXp92s14Tp/v0xojEFCvqc5b3qCPFWyglq
	 ERVoqei41KukNMJnL8WrHdYodEHu6TD5QaZCwB4EK2si967VQKumn3ns+y/mjj9TjJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680002;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=herBMyFqLPLLVr9sqgH0s065eEDR0+wzAxrLwUe24g8=;
	b=xP3RFTNq0yV8EE114WlvuZyhdyUbTkxJjFkuqx6sj5XG9gU6q81C7UQU0y1XYkkIOkQI
	 rYz7tD/+nBB+WZ261wq/2u54MQ0d5pEA15EHJ+QzGeCPr2tgnsGxjyWKP6duzGo202AMz
	 FYEXPhKZAMvNkV85+uKTwwAAYbWE1E93N/nD18P6QH7tDhdRMb8HGJLW7CRNHbtSrVz4F
	 CtRaCIJfTU8c50W0EPY0PB5l8XRE/6V9O/KRZmtKU6NkjJTtZjxNNJ/PmjcIkZ/TCbFpV
	 Hr55Da9SAchgmSOw2RQ8rvfL5Tft6LVjK43xKkjSUKiOOD8G3fsXfqQUBNrjEkOpKAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpbOfREj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB9D606A699
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 21:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpbOfREj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3815F1F00936;
	Mon,  7 Dec 2026 21:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680002;
	bh=herBMyFqLPLLVr9sqgH0s065eEDR0+wzAxrLwUe24g8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jpbOfREjARfR+tYYTVbITQMN7CCB8zOCV6LD3stSVAHlozx3lxqVRuZDyM6344851
	 3GI10geWWnbvtVjLsQOxRwJThnd/35DkrZPU1Ub37AtOtFZwLgDU62A6xdVBTBHqs4
	 WrQmBLt5rR54n+fUdtZe4dvN++NSM4NKaSaii1GDU6CqWGPdJ7P/Khw0WlA+DldA71
	 yYzq24PDU4oCIblloZa/6Jnps5J4hSft4rj/jBjQSP5EYRIPjLmXyGJvAykqidntLV
	 KzIpRpiDE5+o491jQv89lRYIlWrVH0p5n669qM9/KiSIWcrEzaHfa7F44sjd/9XdCB
	 bA8JuXt00DO1w==
Message-ID: <sashiko-outbox-255202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] perf/arm-cmn: Convert to PERF_PMU_SCOPE_DEVICE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haris Okanovic" <harisokn@amazon.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207195206.1641865-4-harisokn@amazon.com>
References: <20261207195206.1641865-1-harisokn@amazon.com>
 <20261207195206.1641865-4-harisokn@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:46:41 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf/arm-cmn: DTC IRQ races with migrated events in
  arm_cmn_migrate_cpu()
- [Medium] perf/arm-cmn: O(N) synchronize_rcu() migration cascade during
  perf_reboot()
- [Medium] perf/core: AB-BA deadlock between pmus_lock and kernfs
  kn->active
- [Medium] perf/core: premature sysfs exposure before perf_pmu_set_cpu()
- [Low] perf/core: data race on pmu->cpu in perf_pmu_set_cpu() and
  readers
--

commit 147bfc60b24d3fafc66313b776d54426358385d9
Author: Haris Okanovic <harisokn@amazon.com>

perf/arm-cmn: Convert to PERF_PMU_SCOPE_DEVICE

This commit converts the Arm CMN PMU driver to use PERF_PMU_SCOPE_DEVICE,
removing its own CPU tracking, hotplug hooks, and cpumask sysfs attribute in
favor of perf core's filter_allowed_cpus() and migrate_cpu() callbacks.

> diff --git a/drivers/perf/arm-cmn.c b/drivers/perf/arm-cmn.c
> index 68a096c1fe6b0..b17470c4f5da3 100644
> --- a/drivers/perf/arm-cmn.c
> +++ b/drivers/perf/arm-cmn.c

[ ... ]

> @@ -2243,48 +2222,26 @@ static int arm_cmn_commit_txn(struct pmu *pmu)
>  	return 0;
>  }
> =20
> -static void arm_cmn_migrate(struct arm_cmn *cmn, unsigned int cpu)
> +static int arm_cmn_filter_allowed_cpus(struct pmu *pmu, struct cpumask *=
allowed_cpus)
>  {
> -	unsigned int i;
> +	struct arm_cmn *cmn =3D to_cmn(pmu);
> +	int node =3D dev_to_node(cmn->dev);
> =20
> -	perf_pmu_migrate_context(&cmn->pmu, cmn->cpu, cpu);
> -	for (i =3D 0; i < cmn->num_dtcs; i++)
> -		irq_set_affinity(cmn->dtc[i].irq, cpumask_of(cpu));
> -	cmn->cpu =3D cpu;
> -}
> +	/* Any CPU can drive the CMN, but prefer local ones */
> +	if (node !=3D NUMA_NO_NODE &&
> +	    cpumask_intersects(allowed_cpus, cpumask_of_node(node)))
> +		cpumask_and(allowed_cpus, allowed_cpus, cpumask_of_node(node));
> =20
> -static int arm_cmn_pmu_online_cpu(unsigned int cpu, struct hlist_node *c=
puhp_node)
> -{
> -	struct arm_cmn *cmn;
> -	int node;
> -
> -	cmn =3D hlist_entry_safe(cpuhp_node, struct arm_cmn, cpuhp_node);
> -	node =3D dev_to_node(cmn->dev);
> -	if (cpu_to_node(cmn->cpu) !=3D node && cpu_to_node(cpu) =3D=3D node)
> -		arm_cmn_migrate(cmn, cpu);
> -	return 0;
> +	return cpumask_empty(allowed_cpus) ? -ENODEV : 0;
>  }
> =20
> -static int arm_cmn_pmu_offline_cpu(unsigned int cpu, struct hlist_node *=
cpuhp_node)
> +static void arm_cmn_migrate_cpu(struct pmu *pmu, unsigned int cpu)
>  {
> -	struct arm_cmn *cmn;
> -	unsigned int target;
> -	int node;
> -
> -	cmn =3D hlist_entry_safe(cpuhp_node, struct arm_cmn, cpuhp_node);
> -	if (cpu !=3D cmn->cpu)
> -		return 0;
> -
> -	node =3D dev_to_node(cmn->dev);
> -
> -	target =3D cpumask_any_and_but(cpumask_of_node(node), cpu_online_mask, =
cpu);
> -	if (target >=3D nr_cpu_ids)
> -		target =3D cpumask_any_but(cpu_online_mask, cpu);
> -
> -	if (target < nr_cpu_ids)
> -		arm_cmn_migrate(cmn, target);
> +	struct arm_cmn *cmn =3D to_cmn(pmu);
> +	unsigned int i;
> =20
> -	return 0;
> +	for (i =3D 0; i < cmn->num_dtcs; i++)
> +		WARN_ON_ONCE(irq_set_affinity(cmn->dtc[i].irq, cpumask_of(cpu)));
>  }

[Severity: Medium]
Can an in-flight DTC interrupt on the old CPU race with migrated events on
the new CPU and trigger a NULL pointer dereference or use-after-free in
arm_cmn_handle_irq()?

arm-cmn relies on local IRQ disablement on pmu->cpu rather than a spinlock
to serialize DTC register accesses and dtc->counters[] / dtc->cycles
against arm_cmn_handle_irq().  In kernel/events/core.c, perf_pmu_set_cpu()
calls perf_pmu_migrate_context() before pmu->migrate_cpu(), so events are
already active on the new CPU before irq_set_affinity() runs, and
arm_cmn_migrate_cpu() never calls synchronize_irq() to wait for an
in-flight handler on the old CPU:

CPU0 (old_cpu)                    CPU1 (new_cpu)
                                  perf_pmu_set_cpu()
                                    perf_pmu_migrate_context()
                                      __perf_pmu_install()
                                      unlock(dst_ctx->mutex)
<hardirq>
arm_cmn_handle_irq()
  if (WARN_ON(!dtc->counters[i]))
  arm_cmn_read_counter(dtc, i)
                                  arm_cmn_event_del()
                                    arm_cmn_event_clear()
                                      dtc->counters[i] =3D NULL
  local64_add(...,
    &dtc->counters[i]->count)  <-- NULL deref / use-after-free
                                  arm_cmn_migrate_cpu()
                                    irq_set_affinity(...)

Concurrent arm_cmn_event_read() on the new CPU can also corrupt counter
values because local_irq_save() does not exclude the old CPU.  With
PERF_PMU_SCOPE_DEVICE, live runtime migrations while both CPUs remain
online are now triggerable via the writable cpumask sysfs attribute.
Quiescing or migrating the DTC IRQs with synchronize_irq() between event
removal and re-installation would close this window.

[ ... ]

> @@ -2876,6 +2828,7 @@ static int arm_cmn_probe(struct platform_device *pd=
ev)
>  		.attr_groups =3D arm_cmn_attr_groups,
>  		.capabilities =3D PERF_PMU_CAP_NO_EXCLUDE,
>  		.task_ctx_nr =3D perf_invalid_context,
> +		.scope =3D PERF_PMU_SCOPE_DEVICE,

[Severity: Medium]
Does opting into PERF_PMU_SCOPE_DEVICE introduce an O(N) migration cascade
during reboot and kexec when CMN events are active?

Previously, arm-cmn handled migrations via CPUHP_AP_ONLINE_DYN, which
perf_reboot() does not run.  With PERF_PMU_SCOPE_DEVICE, perf_reboot()
exits CPUs in ascending order via perf_event_exit_cpu() ->
perf_event_clear_cpumask(), which calls perf_pmu_rebind() whenever
pmu->cpu is cleared.  Because perf_pmu_set_cpu() picks the next CPU with
cpumask_any_distribute() (cpumask_next_wrap()) and
arm_cmn_filter_allowed_cpus() falls back to remote CPUs once local ones are
gone, the PMU migrates step by step across every remaining CPU.

When CMN events are active, each step triggers cross-CPU IPIs, a full
synchronize_rcu() grace period in perf_pmu_migrate_context(), and
irq_set_affinity() for every DTC IRQ, causing multi-second reboot or kexec
delays on large multi-core servers.  Skipping device-scope rebinding during
perf_reboot() teardown would avoid this regression.

[Severity: Low]
Is there a data race on pmu->cpu between perf_pmu_set_cpu() and its
lockless readers, introduced in commit "perf/core: Add
PERF_PMU_SCOPE_DEVICE" and first exercised here?

perf_pmu_set_cpu() updates pmu->cpu with a plain store while
perf_try_init_event() (paired with smp_rmb()) and cpumask_show() read it
without pmus_lock or READ_ONCE(), and cpumask_show() loads pmu->cpu twice
(once for the bounds check and again for cpumask_of()).  Concurrent reads
during CPU hotplug or cpumask writes will trigger KCSAN data race warnings;
using WRITE_ONCE() in perf_pmu_set_cpu() and a single READ_ONCE() snapshot
in both readers would fix this.

[ ... ]

> @@ -2894,17 +2849,13 @@ static int arm_cmn_probe(struct platform_device *=
pdev)
>  	if (!name)
>  		return -ENOMEM;
> =20
> -	err =3D cpuhp_state_add_instance(arm_cmn_hp_state, &cmn->cpuhp_node);
> +	err =3D perf_pmu_register(&cmn->pmu, name, -1);
>  	if (err)
>  		return err;

[Severity: Medium]
Can registering a PERF_PMU_SCOPE_DEVICE PMU trigger an ABBA deadlock
between pmus_lock and kernfs kn->active (introduced in commit "perf/core:
Allow userspace to select a device PMU's CPU" and first exposed here)?

perf_pmu_register() holds pmus_lock across pmu_dev_alloc() -> device_add().
Once bus_add_device() exposes the writable cpumask attribute, an error
unwind calling device_remove_groups() (or device_del() on attr_update
failure) waits in kernfs_drain() for kn->active while holding pmus_lock,
whereas a concurrent cpumask_store() holds kn->active and blocks on
pmus_lock:

CPU0                              CPU1
----                              ----
lock(&pmus_lock)
                                  lock(kn->active)
lock(kn->active)
                                  lock(&pmus_lock)

 *** DEADLOCK ***

CPU0: perf_pmu_register() -> pmu_dev_alloc() -> device_add()
      -> bus_add_device() -> device_remove_groups() -> kernfs_drain()
CPU1: kernfs_fop_write_iter() -> cpumask_store()

This hangs pmus_lock, blocking all PMU registrations, cpumask writes, and
perf CPU hotplug callbacks.

[Severity: Medium]
Does perf_pmu_register() publish the sysfs cpumask file before selecting
the initial CPU, exposing an uninitialized or failed PMU (introduced in
commit "perf/core: Add PERF_PMU_SCOPE_DEVICE" and commit "perf/core: Allow
userspace to select a device PMU's CPU")?

perf_pmu_register() initializes pmu->cpu to -1 and calls pmu_dev_alloc()
before perf_pmu_set_cpu().  Because cpumask_show() does not acquire
pmus_lock, a userspace reader such as a udev handler triggered by
device_add() can observe pmu->cpu =3D=3D -1 and read an empty cpumask file.

In addition, because the __free(pmu_unregister) cleanup is declared before
guard(mutex)(&pmus_lock), a failure in perf_pmu_set_cpu() or idr_cmpxchg()
releases pmus_lock before perf_pmu_free() -> device_del() tears down sysfs,
letting a waiting cpumask_store() invoke arm_cmn_filter_allowed_cpus() and
arm_cmn_migrate_cpu() on a PMU whose registration failed.  Calling
perf_pmu_set_cpu() before pmu_dev_alloc() would avoid exposing an
uninitialized or failed device-scope PMU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195206.1641=
865-1-harisokn@amazon.com?part=3D3
