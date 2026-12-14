Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272083;
	b=od928ZLHAuFuxZe1JsiiL5744xiKuA5TYF/oXS491q8BHi5VUsuJAEryqTJtWZB1uv+m
	 YRZoLAMsMihZi7TJq4IpJSx5HS45nZIg31ijUthWAvZ364ZX5WCnqnkjyiLvBaeTFyfHu
	 IUafmxE4/MHuKJoicLMosMhJ/cgoDRAGlDn//ypowN7gp89y/wpcGHPv1kKPtAmqgWYxq
	 47BZxGviJDdCgc1RUxad92AOyCwYd7SVdhtsIcF03bQ/JCq17n95ipyhbY1DOSF1ntRu0
	 KkX5VG8iXds+8Qgo9rA3PyzJe5AMq5p6ma+beZne71P2SnecxLwwcGqhBc+7ClUDyvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272083;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1x9S0nwKpvkB/EI+WkFlTBzRj9Lp6Jsgpu9G9GP3+JY=;
	b=fK/RQB8uqjTZpxnElje0U2wv8ShmldgDkMTaOVhFLQEv8MhorTOc3d+u/AYtHOMIDePN
	 2uC2hcjwUjvPhQMu3fDbUuC7VK0vDYbLicAjF22q/JHKtbDqWDzTrVuT92Gb4S2cr3LM1
	 DbPiM2Zm2JqynrcgLdutiB/2N5GeLv6EUMP7ZxUP5UCY61HFN0uSQNBdQrhvRTrHk6o+p
	 i0wnGUrTRsRMu7dni52UEdTWVAmBj3x2Hvba0Q1WNIEp78iQi17c8cd7IHdIhpx3cqZY1
	 IWDji+PPqWso0ySJc5nWF58v2PsHiZL/WTJ2psuZsVLYdcLYQQJ6V7BuXEqG9omHWPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qmi4DeA6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB5E606A31D;
	Mon, 14 Dec 2026 18:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qmi4DeA6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1BC1F00936;
	Mon, 14 Dec 2026 18:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272082;
	bh=1x9S0nwKpvkB/EI+WkFlTBzRj9Lp6Jsgpu9G9GP3+JY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qmi4DeA6ABQthB/0GYweHFe6wYNklQ2EM2IWOe4T+jcoi3YYsO86D97qSX6IMg+26
	 6sfpesyr10o3eX1vyQ2fFLOKEKbwL5DA1Nv5zBbJSZegIrV1sCs5MbLC9S1wG7hTdG
	 uBHSon06ZEeKAyLQEIasxlJRojxRJq0aqu6n8IRSZo9VLAhyKyUHfeZWM592ADPEmb
	 HXhCO1DcQGiLYNbRk7ehT3Yr7pYo8mcjf+2iORIMJMWbq91DnRBS2jMdehfmKDjaJh
	 X4IKrrkO90k1L4sbarjHX20irtC/e9RXpXAdjQSfU+b1a12XG8HjIjSjxrPUHiNSdb
	 PFOBTr31Dp1Vw==
Date: Mon, 14 Dec 2026 18:14:37 +0000
From: Will Deacon <will@kernel.org>
To: Ayubjon Qosimov <ayubjon@amazon.de>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, nh-open-source@amazon.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: hw_breakpoint: Reset the debug registers on all
 CPUs at once
Message-ID: <ayAyDSul0dkNIYY9@willie-the-truck>
References: <20261204183014.79514-1-ayubjon@amazon.de>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204183014.79514-1-ayubjon@amazon.de>

On Fri, Dec 04, 2026 at 06:30:14PM +0000, Ayubjon Qosimov wrote:
> arch_hw_breakpoint_init() runs after SMP bringup, so cpuhp_setup_state()
> invokes hw_breakpoint_reset() on each online CPU in turn: it kicks that
> CPU's hotplug thread and waits for it to finish before moving on to the
> next one. The time grows linearly with the number of CPUs, and most of
> it is spent where accesses to the debug registers trap to a hypervisor:
> in a 96-vCPU KVM guest the initcall takes about 1.0 ms, around 10 us
> per CPU.
> 
> This is on the boot path of a kernel started by kexec with Kexec
> HandOver for a live update (Documentation/core-api/liveupdate.rst),
> where the preserved workloads stay paused until the new kernel is up.
> 
> Reset the online CPUs with a single on_each_cpu() call instead, so that
> they all run the reset at the same time, with interrupts disabled as in
> the STARTING callback, and register the callback for CPUs that come up
> later with cpuhp_setup_state_nocalls_cpuslocked(). With the hotplug
> lock held across both, no CPU can come up in between and every online
> CPU is past the STARTING states, so the same CPUs are reset as before.
> 
> In the 96-vCPU KVM guest on a Graviton4 host, arch_hw_breakpoint_init()
> goes from about 1.0 ms to 0.085 ms (13 boots each).
> 
> Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
> ---
> The same could be done for every STARTING state in the CPU hotplug core,
> since STARTING callbacks cannot fail. I kept the change local to this
> file, but can look at kernel/cpu.c instead if that is preferred.
> ---
>  arch/arm64/kernel/hw_breakpoint.c | 18 +++++++++++++++---
>  1 file changed, 15 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/kernel/hw_breakpoint.c b/arch/arm64/kernel/hw_breakpoint.c
> index 32b38967433e..7d54e2f35cf7 100644
> --- a/arch/arm64/kernel/hw_breakpoint.c
> +++ b/arch/arm64/kernel/hw_breakpoint.c
> @@ -1003,6 +1003,11 @@ static int hw_breakpoint_reset(unsigned int cpu)
>  	return 0;
>  }
>  
> +static void __init hw_breakpoint_reset_ipi(void *unused)
> +{
> +	hw_breakpoint_reset(smp_processor_id());
> +}
> +
>  /*
>   * One-time initialisation.
>   */
> @@ -1019,10 +1024,17 @@ static int __init arch_hw_breakpoint_init(void)
>  	/*
>  	 * Reset the breakpoint resources. We assume that a halting
>  	 * debugger will leave the world in a nice state for us.
> +	 *
> +	 * The online CPUs are reset here, the ones that come up later by the
> +	 * hotplug callback. Holding the hotplug lock keeps a CPU from coming
> +	 * up in between.
>  	 */
> -	ret = cpuhp_setup_state(CPUHP_AP_PERF_ARM_HW_BREAKPOINT_STARTING,
> -			  "perf/arm64/hw_breakpoint:starting",
> -			  hw_breakpoint_reset, NULL);
> +	cpus_read_lock();
> +	on_each_cpu(hw_breakpoint_reset_ipi, NULL, 1);
> +	ret = cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_PERF_ARM_HW_BREAKPOINT_STARTING,
> +						   "perf/arm64/hw_breakpoint:starting",
> +						   hw_breakpoint_reset, NULL);
> +	cpus_read_unlock();

I don't think drivers should be second-guessing the core hotplug logic
like this. Maybe you want something more like:

https://lore.kernel.org/r/20261212124607.1623011-9-ssengar@linux.microsoft.com

?

Will
