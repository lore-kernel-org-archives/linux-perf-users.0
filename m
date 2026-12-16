Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444569;
	b=edwPsmdkWDVvimHPbqHNjzHrsRwm2D9tsSE88eVrjgHdXTWx7lRORtM6DztHn87/Z4eF
	 XInKEBX+mJYbRdpPoCFbgdm2Bxr5gy9fIihrT27UtOhLaIY1KYNIu9uPDWA4J5XW1O9wq
	 J3PYOp/yCA0uz5zUfJhmYdwopRX7k1+hIBonz53p6LfcekU1r9nODGKXl+15136AXD2GY
	 LywaTMGTNwPWXCTmqo6MoN8OyXizHWPTatiqeYItUJGuiygcWZassBUnDM5uXJlvy6qKk
	 Hc88UNftxuNmeJkaVg0GrEHqR5bpY71/B89DGk2fi+GElonRUV/CtH9E3TL9dumy67w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ODr4iAie/beSG0zc3i8P+16PSU5iWBUfaKsu3Fs97UE=;
	b=wxWI04ayGNfnjvKSs9bprnrofh4roDDbmA2O8RNoeczoIf9DhiU05ChU7Yyj4XRmUq1l
	 N1Y8YYAhTiKAR0LhvKJbjrh4ftGrxt7L23YvErrAgmrVEtnu2MWTcFv24V6dJClbZYmjp
	 aGlZ+ztUCezmiZyES33xoZoomNacyEP9/pvjuCWCBo8CU9d3hGixN0uEPOxofkXROY5Ym
	 fiXpl4EPWqHthqrauBDC93uOrDOutEiSLqeXZ6b+Fob+h0aLUYCkaXLf/WzjNVtXW1+qu
	 QaUkQcZ5UQl3fYWjFKU5FQ2yf+iP2mFKxWRhLIESW5i+Wtvfgkc2ogFg3qUR7ae174Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DaFf646r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D27606A684
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 18:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DaFf646r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC1A1F00936;
	Wed, 16 Dec 2026 18:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444569;
	bh=ODr4iAie/beSG0zc3i8P+16PSU5iWBUfaKsu3Fs97UE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DaFf646rqB3MVLNR2w+ztiX0vT6Q/euhf8fJNwQgtjjtXzaiK1Hbx4S7tUnI+90QH
	 SodAqxkBLFUJpdWI8qCr0bH7oOT+X7fAVTfH6/bInhptFi8Oone8bxsAmDVk+6ihEs
	 ANRvhqahkb86kk/a2/nLKIxCXOIu7DAP253nAlLYannJ9CycJZBHiod39FIp9YVn27
	 fDBLZaDjicVL813B3+MMTavG0hIH5ijh8VP5zUizUG0useGJjfUvvUxrarosp6Bdpm
	 tVtyy8X+hb38x/jwWxDtmhdjBK9LwgY2tGErqH5tVtyyqmdeG5i+NzHhQEpAmaSiAE
	 vi4be9wCcpxyw==
Message-ID: <sashiko-outbox-273639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2 14/14] perf/core: Stop task events at reboot
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Hunter" <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216173958.102826-15-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-15-adrian.hunter@intel.com>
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
Date: Wed, 16 Dec 2026 18:09:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf/core: missing cpus_read_lock() or smp_mb() in
  perf_reboot()
--

commit b29eb758ebd87d9177552410f1bd749f422a906b
Author: Adrian Hunter <adrian.hunter@intel.com>

perf/core: Stop task events at reboot

This commit sets a perf_shutting_down flag in perf_reboot() so
ctx_sched_in() stops scheduling events onto the hardware, then sends an
IPI to each online CPU to reschedule its contexts and take active task
events off the hardware before exiting CPU contexts.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 3f66e3184d809..7af1f8ef92d0d 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -15582,11 +15589,32 @@ int perf_event_exit_cpu(unsigned int cpu)
>  	return 0;
>  }
> =20
> +/*
> + * Reschedule this CPU's CPU context and current task context, for all P=
MUs.
> + * With perf_shutting_down set, this takes all their events off the hard=
ware,
> + * but still leaves the contexts scheduled in, so their state stays as u=
sual:
> + * the contexts are active and the task context is cpuctx->task_ctx.
> + */
> +static void __perf_reboot_resched(void *info)
> +{
> +	perf_pmu_resched(NULL);
> +}
> +
>  static int
>  perf_reboot(struct notifier_block *notifier, unsigned long val, void *v)
>  {
>  	int cpu;
> =20
> +	/*
> +	 * Tasks keep running until the end, so removing CPU events is not
> +	 * enough. Stop all events from being scheduled in, then reschedule
> +	 * every CPU, which takes whatever is active off the hardware, including
> +	 * task events. A sched-in already in progress on a CPU completes before
> +	 * the IPI there, and any later one sees the flag.
> +	 */
> +	WRITE_ONCE(perf_shutting_down, true);
> +	on_each_cpu(__perf_reboot_resched, NULL, 1);
> +
>  	for_each_online_cpu(cpu)
>  		perf_event_exit_cpu(cpu);

[Severity: Medium]
Can a concurrently onlining CPU miss the __perf_reboot_resched IPI and
still see perf_shutting_down as false in ctx_sched_in()?

perf_reboot() runs from reboot_notifier_list before
migrate_to_reboot_cpu() calls cpu_hotplug_disable().  on_each_cpu() reads
cpu_online_mask in smp_call_function_many_cond() after only get_cpu(),
with no barrier ordering it after WRITE_ONCE(perf_shutting_down, true).

CPU0                               CPU1 (coming online)
perf_reboot()
  WRITE_ONCE(perf_shutting_down,
             true)
  on_each_cpu(...)
    reads cpu_online_mask (cpu1=3D0)
                                   set_cpu_online(cpu1, true)
                                   ctx_sched_in()
                                     READ_ONCE(perf_shutting_down) =3D=3D 0
                                     <-- programs PMU hardware

Without ordering, Store-Load reordering allows CPU0 to skip CPU1 in
on_each_cpu() while CPU1 still observes perf_shutting_down as false and
schedules hardware events onto its PMU, leaving them active across kexec.

Wrapping perf_reboot() in cpus_read_lock()/cpus_read_unlock() would
serialize both on_each_cpu() and for_each_online_cpu() against CPU
hotplug and order the perf_shutting_down store before any later bringup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216173958.1028=
26-1-adrian.hunter@intel.com?part=3D14
