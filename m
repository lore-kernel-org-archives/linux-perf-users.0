Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940510;
	b=DIm5KJSoaswS5R1fuY1frkXlfaNFDpNOXLFIR6teAJkcqx/IPEi8/awBR0yQ4aKlUJaK
	 Po73ZWSGMjjOAEe+6Qs5iqvSj8ElatH51hXWres83bss5wNng8CJyUAqAa3iRI3WLOURm
	 2YUs7Q4jak+kYJO+YHWxlXwtMnw84Cs9vg2O9LUzxSydcOHHiB+i3l/bfuaJrJf7Jh9mV
	 KWZly8Tb1kggcmZcR67ZIgVmXT9r7LQvsIkD7jniwO4rjBIylHkKrKC0KGRwRaFtXPfZd
	 CUwZpXHOEpy0afn23dqfAayZ8SVhJ41Jyhwy+hvPeXMDEcT2dFf9vXp+uy+E6w/KgDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xyc5Q9Ji2zh6sIso2xGENLijr72KrQGzVJ7vp1z9rr4=;
	b=RD16yXSPE/yYv8i7H0PIszFWC2jnF24DKWdE76so1vP4p0vC2FLaZ3FjuRNJmmygdtZs
	 ZwecFc4JLc+Wmrd+gkO5stoQcDG/UmG4rj8PpyBThqJwUQH/5yFtmtE6uOlNSxQjqWE1r
	 QTIN5sdyn6Zsi9mXBzj9LbL5lT+VK6LQ2hwo/WgPAHFXK189gVvEBIK+R+CNTjHJH9j6U
	 xgAa5YfU0fDp91x9wuKwOswBuKR6RhB7rlA5bbdLIzS0/+yt4oYyavhgmruL1goRFJ4BN
	 bb4Lau7+ANJOszWR5r8nOHnran9TCvVWxmBNEyuWboQMcY+UmWE3wYSnJNbVWPVSeyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofP2bVV6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E16606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 22:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofP2bVV6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82001F0092B;
	Thu, 10 Dec 2026 22:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796940510;
	bh=Xyc5Q9Ji2zh6sIso2xGENLijr72KrQGzVJ7vp1z9rr4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ofP2bVV6CNsp5cYhwKpMnx6hmFy+z4s7SMuo4UER1+WrZszkz/C84AqzDk9qJVFf1
	 lTZjj84tRNoM9CQ+bEuWz96zWaKgxpoYlWAL1VkjZzGLD5+7rlIfYPmukzOo5SwZOj
	 ouqKvQlSU3bNAedPR904AGV9xArg4+nokaN5cXlRbJBL2YH3kFIxvlQrF4xBwpE7NX
	 1JdKdyF/nCpjY0oTP3oZjRKmdZhfsK9gtpTNIMdFsLaiva6sHxoIKiemv2SUY35eBV
	 uW8X1cD9xWROC54GSoAePhCCmgg5SvQRDJlXt5DhYlZWsvV6sNw4Wvc3vqxsQrhCaN
	 kA5YxaEIICwUw==
Message-ID: <sashiko-outbox-262140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] arm64: errata: Work around Cortex-A520 STALL_BACKEND
 PMU erratum 3006395
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will McVicker" <willmcvicker@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210214539.127240-1-willmcvicker@google.com>
References: <20261210214539.127240-1-willmcvicker@google.com>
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
Date: Thu, 10 Dec 2026 22:08:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf: arm_pmuv3: hot-path this_cpu_has_cap() and counter scan
  overhead
- [Medium] perf/arm_pmuv3: armv8pmu_a520_stall_has_headroom() skips
  validate_group()
- [Medium] perf: arm_pmuv3: a520 stall helper not restarted on sw
  sibling unthrottle
--

commit 0b4a7dd80f8660695bf81e8340a0a93de6b9082a
Author: Will McVicker <willmcvicker@google.com>

arm64: errata: Work around Cortex-A520 STALL_BACKEND PMU erratum 3006395

This commit adds a workaround for Cortex-A520 erratum 3006395 in arm_pmuv3
by programming a spare general-purpose counter to STALL_SLOT_BACKEND while
STALL_BACKEND is active without another reliable ungating event, and
reserving one spare counter when headroom is needed.

> diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
> index 03359e078301f..268eaed10ad72 100644
> --- a/drivers/perf/arm_pmuv3.c
> +++ b/drivers/perf/arm_pmuv3.c

[ ... ]

> @@ -838,7 +839,247 @@ static void armv8pmu_disable_event(struct perf_even=
t *event)

[ ... ]

> +static bool armv8pmu_needs_a520_stall_wa(void)
> +{
> +	return cpus_have_final_cap(ARM64_WORKAROUND_3006395) &&
> +	       this_cpu_has_cap(ARM64_WORKAROUND_3006395);
> +}

[Severity: Medium]
Can armv8pmu_needs_a520_stall_wa() avoid calling this_cpu_has_cap() on
every PMU start, add, and del?

On heterogeneous SoCs with Cortex-A520 cores, cpus_have_final_cap() is true
system-wide, so unaffected big/prime cores also execute this_cpu_has_cap()
-> is_affected_midr_range() and read MIDR_EL1 and REVIDR_EL1 on every perf
context switch, frequency tick, and idle exit.

On affected cores, armv8pmu_start_a520_stall_wa() also reads pmcntenset_el0
and scans all general-purpose counters on every armv8pmu_start() even when
no STALL_BACKEND event is active.  Caching a per-CPU affected flag at probe
time and tracking a per-CPU STALL_BACKEND mask would avoid both costs.

[ ... ]

> +		ev =3D cpuc->events[i];
> +		if (!ev || (ev->hw.state & PERF_HES_STOPPED))
> +			continue;
> +		if (!(cnten & BIT_ULL(i)) &&
> +		    !kvm_pmu_counter_deferred(&ev->attr))
> +			continue;

[Severity: Medium]
Does skipping stopped STALL_BACKEND events here leave STALL_BACKEND running
without the helper counter after unthrottling?

Consider a mixed group with hardware STALL_BACKEND and a software sampling
sibling (such as PERF_COUNT_SW_CPU_CLOCK) that gets throttled.  If an
unrelated armpmu_disable()/armpmu_enable() cycle runs while throttled, the
helper is torn down and not re-armed because PERF_HES_STOPPED is set.

If userspace then calls PERF_EVENT_IOC_PERIOD on the software sibling,
__perf_event_period() wraps perf_event_unthrottle_group() with
perf_pmu_disable/enable(event->pmu) (no-ops on the software PMU) and calls
armpmu_start() -> armv8pmu_enable_event() on STALL_BACKEND directly.

STALL_BACKEND then runs without the helper and reads as 0 until the next
tick or armpmu_enable().  Only filtering stopped events on the ungater_mask
branch would keep the helper armed, since headroom is already reserved and
the helper never increments.

[ ... ]

> +	/*
> +	 * Skip validate_group()'s stack-allocated fake_pmu: its events[]
> +	 * array is uninitialized, validate_group() may run in preemptible
> +	 * context, and task-bound groups on heterogeneous systems may
> +	 * schedule on unaffected CPUs.
> +	 */
> +	if (cpuc !=3D raw_cpu_ptr(cpu_pmu->hw_events) ||
> +	    !armv8pmu_needs_a520_stall_wa())
> +		return true;

[Severity: Medium]
Should validate_group() still reject unschedulable N-event STALL_BACKEND
groups when the target CPU or all supported_cpus are affected?

On platforms with a per-cluster arm,cortex-a520-pmu DT node or ACPI MIDR
grouping (arm_pmu_acpi_probe()), every CPU in cpu_pmu->supported_cpus is
affected, and CPU-bound events targeting an affected CPU can never run
elsewhere.

Admitting such an N-event group at perf_event_open() breaks weak-group
dissolution (which relies on -EINVAL).  At runtime, group_sched_in()
programs and rolls back N-1 counters on every slice, causing
merge_sched_in() to starve other flexible events and thrash the mux timer.

Recording affected CPUs in a per-PMU cpumask during armv8pmu_reset() would
allow validate_group() to check headroom safely without calling
this_cpu_has_cap() in preemptible context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210214539.1272=
40-1-willmcvicker@google.com?part=3D1
