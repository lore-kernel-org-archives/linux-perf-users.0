Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443874;
	b=EJRuRITNlRpGg53zjNwe3S+vp6Al6PPYQ76a5TbT1g4NLifNwstNgBPCzDmjtXcYunFc
	 ZHrnufQ8+flQQoybzshbLqiyxUf5rry8wYfgwFAQmoV0EJ/L1oYUnjndmFOQlpXmZ86/F
	 poeFlnMKjc/4QMGLOjo82eXvOHzPZ48qp1nozyxVIKumrvM5qdryZ/rIJM/QS99h4fs1x
	 Lt5codY2im/PFq/Zi4St1K6j6jMmvO2rQWUN6fP7+nK7KP0xi2mS+5YiWOwSXJt4Xr04y
	 wpev4P6AL/baLDJpG9npleXdkyZaqrBDIMIC5pvA+Q1KGbWs/V5zz3mRIELjhdCYJuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=clUE9al9b/ZpEN+V7RB0bKHqF6u5FgDmqAbfXs9oqGs=;
	b=AwXCFtkyHJFcTu6XTCQz5Zxqub3ibBsXtuX0NEExdWxxAEmWJQYF9xqkUgEtDw3fAFXI
	 qOcC5xWOpx2AgFU/jZBXJne2RKkagX96VC3FvzeaOX/AC1XF6d4ihPn60C6EAl3oE4Z/N
	 3nEtoLwlCjRwyj7nqxj7ADJMiLTDXG9wOkIN1LKavdwJ0tUbPnwi/goqd0SkGg9GsZrTj
	 2f6rQBTj8XImvXKq1YQ1nEbUlLGYqIsC2NVnWE8BHbJJCTPaQ9YiTYT03w6SRWnrEXZS4
	 Vbd+ffrntnBmWPkFIQOtsMfjb8iWU+gs/ZnHTLPa+TuJtI8Gy6YfYmS9FuxGrpx3/qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VBS/np7i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49FA606A331
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 17:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBS/np7i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5458C1F01562;
	Wed, 16 Dec 2026 17:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443874;
	bh=clUE9al9b/ZpEN+V7RB0bKHqF6u5FgDmqAbfXs9oqGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VBS/np7iT28mXRqdMvR1PBMgIGMy4ih18qBzOeGZzKG+lpHYXKfburuS2aqVJsCQl
	 L8yhXxO5S0X6D3peZp76KRBGZo9Jydfhszv/IfL2Z0M4RY4ABFsbif2J8Mt43Rde8z
	 A9IPxVB9liC8/tqb1yUg2RPJycLaH2uabvIfL+Yjdb3PzEAM6qgpiwWvcNJMdE5I+G
	 7wgeO/e2uXMExkXVMnTkRvp4Ch3rZSStCJyCqqkFfBgYZ0WfV+LJL33YMKelt9GW5e
	 rPHnHfBB+MLnB2B4lKf0O550pP4SWoNK5U+ngyfPLou+WFjJ18fCJwvUhCyjBqgYea
	 5gGSX4dhQ76Gw==
Message-ID: <sashiko-outbox-273623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2 01/14] irq_work: Re-raise pending irq_work after
 system resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Hunter" <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216173958.102826-2-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-2-adrian.hunter@intel.com>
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
Date: Wed, 16 Dec 2026 17:57:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] irq_work: irq_work_resend() is a no-op on ipi-mux platforms
- [Medium] irq_work: irq_work_resend() is a no-op on LoongArch KVM
  guests
--

commit 6a6f1e6d4589ddfb5fec034ed7e39abb647e4dfc
Author: Adrian Hunter <adrian.hunter@intel.com>

irq_work: Re-raise pending irq_work after system resume

This commit adds irq_work_resend() to re-raise a pending irq_work
self-interrupt if raised_list is non-empty, and calls it from
syscore_resume() and the syscore_suspend() error path.

> diff --git a/kernel/irq_work.c b/kernel/irq_work.c
> index 0969f62d94c71..f25d9a5771cff 100644
> --- a/kernel/irq_work.c
> +++ b/kernel/irq_work.c
> @@ -274,6 +274,18 @@ void irq_work_run_cpu(unsigned int cpu)
>  	irq_work_run_list(per_cpu_ptr(&lazy_list, cpu));
>  }
> =20
> +/*
> + * Raise the self-interrupt again if irq_work is queued, because it may =
have
> + * been lost across system suspend.
> + */
> +void irq_work_resend(void)
> +{
> +	lockdep_assert_preemption_disabled();
> +
> +	if (!llist_empty(this_cpu_ptr(&raised_list)))
> +		arch_irq_work_raise();
> +}

[Severity: Medium]
Does calling arch_irq_work_raise() actually re-send the hardware IPI on
ipi-mux platforms?

On SMP RISC-V and ARM64 Apple Silicon, arch_irq_work_raise() routes
IPI_IRQ_WORK through ipi_mux_send_mask(), which suppresses the hardware
IPI when the software pending bit is already set in per-CPU RAM:

kernel/irq/ipi-mux.c:ipi_mux_send_mask() {
    ...
	pending =3D atomic_fetch_or_release(ibit, &icpu->bits);
    ...
	if (!(pending & ibit) && (atomic_read(&icpu->enable) & ibit))
		ipi_mux_send(cpu);
    ...
}

When irq_work_queue() raised the IPI before suspend with IRQs disabled,
ibit remained set in icpu->bits while the hardware pending IPI was lost.
On resume, !(pending & ibit) is false, so ipi_mux_send() is skipped and
callers in irq_work_sync() still spin forever.

[Severity: Medium]
Will arch_irq_work_raise() re-inject the self-IPI in LoongArch KVM
guests?

When KVM_FEATURE_IPI is enabled, arch_irq_work_raise() dispatches to
pv_send_ipi_single(), which skips the hypercall if info->message is
already non-zero:

arch/loongarch/kernel/paravirt.c:pv_send_ipi_single() {
    ...
	old =3D atomic_fetch_or(BIT(action), &info->message);
	if (old)
		return;

	min =3D cpu_logical_map(cpu);
	kvm_hypercall3(KVM_HCALL_FUNC_IPI, 1, 0, min);
}

Because info->message retains BIT(ACTION_IRQ_WORK) across suspend after
the pending INT_SWI0 interrupt is lost, irq_work_resend() returns early
without issuing kvm_hypercall3().  Since arch_irq_work_has_interrupt()
is true, irq_work_tick() skips raised_list and irq_work_sync() hangs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216173958.1028=
26-1-adrian.hunter@intel.com?part=3D1
