Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772275;
	b=Tz7ZANATvupw+9JIucANkTX8upgOwj11Bge+VPw+1epZYri7Pfk6IPEEcXT8Pvlmr9uw
	 wbEqq44aRhp2zYfZZ+C5pwC3i8xUo8sGaEY35z6/WPGKJBoP8K0ooSkRu1QltUP8Xtt8t
	 pzi72ZuZV2Il656TA0zyuEMDbNv/p8eLr0y4QCH92TxGiL2uHgQktUkxJJaoLMwzWsXau
	 AgGPne7nUFwnDTalofm/Fvg9kP2WZGu5e4/CGdaVEnArzjSbkGv6EpUuOpUi06DjqMoKz
	 pFkkbdZqXrMKEvFXki5sZMGxM4ZerQDw+0t6HOkIY/V1xD7Zx/x6UZlFOKc+nF6GgRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jT7/Iv7WSPzv4GZYc3+JQ64PmEEsrKSkaAWoP1tecOE=;
	b=AvChFw0+KQo5GAImJOK5uSq8dViWwsBjEn5sIpR74J6lkEJHuolGwd0lJDvASHabYCoX
	 yoAhiZF6hl/PjN8Pk2Lvo5I5nZnbSlMbAs/PN0SeNOR3fDJhHLbehinNXSGcLgQkbU7MZ
	 CqAtweJzW711f3vehc9Rvm8tVxoOliB2SkMJFOKr/qqeo0iVmHsgvERmC4UZAppQcFVHK
	 gq7saUA5JN+CPvTGvJeEN7TgE4q8vxaJRmkOQKPNXN1sajsVj7XYxpXac/5yaAJqq6n7L
	 22vQ217UqFDMRX0zqo9XMzeWpUkeRTwwrNszqY9/9gobiUKdAWb68g74gV4Ha8n8QsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmwZLgwB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551EB606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 23:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmwZLgwB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDE4E1F0092B;
	Tue,  8 Dec 2026 23:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796772274;
	bh=jT7/Iv7WSPzv4GZYc3+JQ64PmEEsrKSkaAWoP1tecOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bmwZLgwB67wSowvpGjFonKNCaBUeY7YUF6UZyz/vEr6+HnqW4XMOR3/Dwkp4n9CXh
	 JvU9O6zlyR92JgtSGF6Cu4JjF1+LGaVGhZF5vfGma3sC5YFJMOYPlcjavawfNJ6dkd
	 nODBJ7lwzcEi79dDTXEgFMk6UZnoFMYUqXAKwcbrg7WsMTgUyXaT26JS9dRF2v1/Bh
	 0hP7piIUW05dyrTPhLgS1sRK4/PkbChG3CfbKiNXsCmfmQpdnSwea/pq7jNf8Fburt
	 5NYV3XyS/FfI/58x5LRaW2URaUCLhqO64a/ow1OmTYR8KBUnNU4eVeT1gXZVkyBIhk
	 jJ4J95veEkl/Q==
Message-ID: <sashiko-outbox-257657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] perf/core: Allow userspace to select a device
 PMU's CPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haris Okanovic" <harisokn@amazon.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208230615.2475762-3-harisokn@amazon.com>
References: <20261208230615.2475762-1-harisokn@amazon.com>
 <20261208230615.2475762-3-harisokn@amazon.com>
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
Date: Tue, 08 Dec 2026 23:24:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf/core: cpumask_store() causes spurious -EAGAIN and
  pmus_lock stalls
- [Medium] perf/core: cpumask_store() can re-place unplaced PMU with
  active events
--

commit 940911f484189dd581fec5987d54aae29a6f03c1
Author: Haris Okanovic <harisokn@amazon.com>

perf/core: Allow userspace to select a device PMU's CPU

This commit makes the sysfs cpumask attribute writable for
PERF_PMU_SCOPE_DEVICE PMUs so userspace can migrate a device PMU to a
chosen set of online CPUs outside of CPU hotplug.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 872833dde6374..ac45cc22bb350 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -12982,7 +12982,57 @@ static ssize_t cpumask_show(struct device *dev, =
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

[ ... ]

> +	/*
> +	 * Try to acquire pmus_lock to avoid deadlock. This write holds
> +	 * the attribute's kernfs active reference while perf_pmu_register()
> +	 * holds pmus_lock across pmu_dev_alloc().
> +	 */
> +	if (!mutex_trylock(&pmus_lock)) {
> +		ret =3D -EAGAIN;
> +		goto out;
> +	}

[Severity: Medium]
Can returning -EAGAIN here cause blocking sysfs writes to fail spuriously?

perf_pmu_register() holds pmus_lock across pmu_dev_alloc() -> device_add(),
which emits the KOBJ_ADD uevent while pmus_lock is still held.  A udev rule
reacting to KOBJ_ADD to write cpumask races with perf_pmu_register() and
fails with -EAGAIN, which standard sysfs writers do not retry.

cpumask_store() also holds global pmus_lock across perf_pmu_set_cpu() ->
perf_pmu_migrate_context() -> synchronize_rcu() when the PMU has active
events.  This widens the -EAGAIN contention window for parallel cpumask
writes and stalls unrelated pmus_lock callers such as swevent_hlist_get()
during software perf_event_open().

Following the lock_device_hotplug_sysfs() pattern (a short sleep and
restart_syscall()) would let kernfs drop its active reference and retry
transparently, or moving pmu_dev_alloc() outside pmus_lock would remove the
lock-ordering inversion.

> +
> +	/*
> +	 * The PMU may have been unregistered, or have failed to register,
> +	 * since this attribute was opened.
> +	 */
> +	if (idr_find(&pmu_idr, pmu->type) !=3D pmu)
> +		ret =3D -ENODEV;
> +	else
> +		ret =3D perf_pmu_set_cpu(pmu, requested);

[Severity: Medium]
Should cpumask_store() check perf_shutting_down before calling
perf_pmu_set_cpu()?

perf_reboot() sets perf_shutting_down and iterates online CPUs without
holding pmus_lock or cpus_read_lock() across the loop, before
migrate_to_reboot_cpu() disables CPU hotplug.  If a device PMU has active
events on CPU1 while another CPU comes online during shutdown,
perf_pmu_rebind() unplaces the PMU without removing CPU1's events, and a
concurrent cpumask_store() can re-place it:

CPU0                      CPU2                      CPU3
perf_reboot()
  perf_shutting_down =3D true
  perf_event_exit_cpu(0)
                          perf_event_init_cpu(2)
                            perf_pmu_rebind_all()
                              perf_pmu_rebind(pmu)
                                perf_pmu_unplace()
                                  pmu->cpu =3D -1
                                                    cpumask_store()
                                                      perf_pmu_set_cpu()
                                                        pmu->migrate_cpu()
                                                        pmu->cpu =3D 2
                                                      <-- events still
                                                          active on CPU1

Because pmu->cpu is -1, perf_pmu_set_cpu() assumes no events are installed,
skips perf_pmu_migrate_context(), and calls pmu->migrate_cpu() while old
events remain active on CPU1.  New events can then be opened on CPU2
concurrently with old events and teardown on CPU1, breaking single-CPU
serialization for device PMUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208230615.2475=
762-1-harisokn@amazon.com?part=3D2
