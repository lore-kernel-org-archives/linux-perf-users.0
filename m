Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678131;
	b=fFE9rj0j9zPVAm0Ilm1m5uvu85ZSf3DXakqocWDwDD6mavsYHpDtMc7rIlmuRK0V9ZBU
	 Zwy2FoJeZMWXaB4mJMNfZd5rPs9FoKToRzqnLZjW4I4Ukm/X7H4TM3AIgFBBaeiSwfr4Z
	 Ja06pdSLEiK5R42Kc5WRJFPmZpYOipu9CrYq1osZTur/zUCN8/rbw0wwv/EWXemZahW9C
	 reY4x5Rgn+cOfhZjMmMa1Jzu0N7Nri2VdekA02OfueMilhqgDJR8aGDqxGo+aIEXDvNiE
	 J9mgKgivCJwTk6TY3DTiNe0x8x0oZtvtJZf5YwaBHMI/RAB0uLJ/8IHyVvSbys4E6Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=dNzfLXfOgGJUdSNqvB5Tmd52C5/jcz1nwqSM6hzxuf4=;
	b=QFe7L3gcxHVGGmTIsfMQeVt9NR9SX3bcBhYDAn3ZIwczthlrOzvbFgfbGaXxFP9zMwPK
	 IKydILuCXNPEzO1RFYWbKfosSCZ0l/FEyQSnQkljxWoOUPi2x+b/R5NrhtG+oybqYyAQB
	 sEIMIksQo1ZMQOBrlAstXCbcK2IHfqKL0Xt1rX3XLrRfKAP15DZ6t/7R2NjUVfzuOkg/6
	 pOfj+fkXx5GsPTqjBPnLGcH80Ev6gnOfSJpMbf2sWoI4XpnlzkCshHSFjXlYiS+zGPAyB
	 MLn4SmURzsKxd2liQefruqg3XGPfVEKslW57kl0K6XafbOvIu5iYF6WnmvZbaSFLv3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaCgC6Yv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42207606A31C
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 21:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaCgC6Yv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6BC31F00936;
	Mon,  7 Dec 2026 21:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678130;
	bh=dNzfLXfOgGJUdSNqvB5Tmd52C5/jcz1nwqSM6hzxuf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iaCgC6YvTPorIp3dkBH6zf2f9wfbvOYogenoLRqy2z/lWyz+NJGOytMJJbhjLbY3I
	 DluTUJlmpTlkylTlrqzgPneaGpInT7ZoG1h1uDBVyN+yJhBpjusxy8sj73IhIWQcOg
	 SLeC1sdJV5cn8OSfWodIwYm6A7k2GEyzf3aXkwa3rm2TwkLg1CDxPTulzvJdZjNEvw
	 y44698DBNPhhzmXxmxLmGhOrRlpNGoUZ2MiVUUHGhFHHJt0qaFZFWz8BVonkG4mdCJ
	 uFiEyF4F0oj+rc0u9ZcVTMHRFyosmpU9QtKeb2kwaVjwxak4IjzS1RvaubNhtkE0kg
	 9UjRbwDTg9clQ==
Message-ID: <sashiko-outbox-255132@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] perf/core: Allow userspace to select a device
 PMU's CPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haris Okanovic" <harisokn@amazon.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207195206.1641865-3-harisokn@amazon.com>
References: <20261207195206.1641865-1-harisokn@amazon.com>
 <20261207195206.1641865-3-harisokn@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:15:30 +0000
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
- [High] perf/core: AB-BA deadlock between cpumask_store() and
  pmu_dev_alloc()
- [Medium] perf/core: cpumask_store() races with PMU registration and
  teardown
- [Medium] perf/core: pmus_lock vs kernfs_active AB-BA deadlock in
  cpumask_store()
- [Low] perf/core: unmarked concurrent accesses to pmu->cpu
- [Low] perf: unmarked pmu->cpu accesses in perf_pmu_set_cpu() and
  lockless readers
--

commit de0513768b2143cfda592ee8d8e324c75b60e392
Author: Haris Okanovic <harisokn@amazon.com>

perf/core: Allow userspace to select a device PMU's CPU

This commit makes the sysfs cpumask attribute writable for device-scope PMUs
(PERF_PMU_SCOPE_DEVICE) by adding cpumask_store() and enabling write
permissions in pmu_dev_is_visible().

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 11c50b686764c..62fe9510b7108 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -12967,7 +12967,40 @@ static ssize_t cpumask_show(struct device *dev, =
struct device_attribute *attr,
>  	return 0;
>  }
> =20
> -static DEVICE_ATTR_RO(cpumask);
> +/*
> + * Move a device PMU to one of the CPUs written here. The PMU gets the f=
inal
> + * say: the write fails if it cannot be counted on any of them.
> + */
> +static ssize_t cpumask_store(struct device *dev, struct device_attribute=
 *attr,
> +			     const char *buf, size_t count)
> +{
> +	struct pmu *pmu =3D dev_get_drvdata(dev);
> +	cpumask_var_t requested;
> +	ssize_t ret;
> +
> +	if (pmu->scope !=3D PERF_PMU_SCOPE_DEVICE)
> +		return -EOPNOTSUPP;
> +
> +	if (!zalloc_cpumask_var(&requested, GFP_KERNEL))
> +		return -ENOMEM;
> +
> +	ret =3D cpulist_parse(buf, requested);
> +	if (ret)
> +		goto out;
> +
> +	mutex_lock(&pmus_lock);
> +	ret =3D perf_pmu_set_cpu(pmu, requested);
> +	mutex_unlock(&pmus_lock);

[Severity: High]
Can acquiring pmus_lock inside cpumask_store() cause an ABBA deadlock with
pmu_dev_alloc()?

kernfs_fop_write_iter() holds the cpumask attribute's kernfs active
reference (kn->active) across cpumask_store(), establishing the lock order
kn->active -> pmus_lock.  Meanwhile, perf_pmu_register() and
perf_event_sysfs_init() hold pmus_lock across pmu_dev_alloc(), where
device_add() creates and activates cpumask via bus_add_device() ->
device_add_groups().  If a later step in device_add() or
sysfs_update_groups() fails, the error unwind calls device_remove_groups()
or device_del() -> kernfs_drain() while still holding pmus_lock:

CPU0                              CPU1
----                              ----
lock(&pmus_lock)
                                  lock(&kn->active)
lock(&kn->active)
                                  lock(&pmus_lock)

 *** DEADLOCK ***

CPU0: perf_pmu_register() -> pmu_dev_alloc() -> device_del() -> kernfs_drai=
n()
CPU1: kernfs_fop_write_iter() -> cpumask_store()

If userspace writes to cpumask during this window (for example from a udev
rule reacting to KOBJ_ADD), both threads hang permanently and wedge all
subsequent PMU registration, unregistration, and CPU hotplug perf callbacks.
Calling pmu_dev_alloc() outside pmus_lock after PMU initialization would
avoid holding pmus_lock across sysfs attribute creation and teardown.

[Severity: Medium]
Can cpumask_store() call perf_pmu_set_cpu() on a PMU that is being
unregistered or whose registration failed?

perf_pmu_unregister() removes the PMU from pmu_idr and pmus under pmus_lock,
drops pmus_lock, waits for SRCU/RCU grace periods, and calls
pmu_detach_events() before perf_pmu_free() deletes pmu->dev:

CPU0                              CPU1
perf_pmu_unregister()
  lock(&pmus_lock)
  idr_cmpxchg(&pmu_idr, ...)
  list_del_rcu(&pmu->entry)
  unlock(&pmus_lock)
  ...
  pmu_detach_events(pmu)
                                  cpumask_store()
                                    lock(&pmus_lock)
                                    perf_pmu_set_cpu()  <-- delisted PMU
  perf_pmu_free(pmu)
    device_del(pmu->dev)

During this window, cpumask_store() can invoke perf_pmu_migrate_context()
and driver callbacks (filter_allowed_cpus(), migrate_cpu()) on a delisted
PMU concurrently with pmu_detach_events() and after hotplug tracking has
stopped updating pmu->cpu.  A similar window exists on perf_pmu_register()
error paths because pmus_lock is unlocked before __free(pmu_unregister)
deletes pmu->dev.  Verifying under pmus_lock that pmu is still registered in
pmu_idr before calling perf_pmu_set_cpu() would close both windows.

[Severity: Low]
Does calling perf_pmu_set_cpu() on demand from cpumask_store() introduce
unmarked data races on pmu->cpu?

perf_pmu_set_cpu() updates pmu->cpu with a plain store under pmus_lock,
while lockless readers perform plain loads: cpumask_show() reads pmu->cpu
twice without a local snapshot (for the nr_cpu_ids bounds check and again in
cpumask_of(pmu->cpu)), and perf_try_init_event() reads event->cpu =3D pmu->=
cpu
inside its migrate_seq sequence check.  With userspace able to trigger
perf_pmu_set_cpu() at any time, this causes KCSAN data-race reports and
allows the compiler to reload or tear pmu->cpu in cpumask_show().  Using
WRITE_ONCE(pmu->cpu, new_cpu) in perf_pmu_set_cpu(), READ_ONCE(pmu->cpu) in
perf_try_init_event(), and reading into a single local variable with
READ_ONCE(pmu->cpu) in cpumask_show() would fix these accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195206.1641=
865-1-harisokn@amazon.com?part=3D2
