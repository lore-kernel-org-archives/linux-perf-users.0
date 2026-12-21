Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859238;
	b=K4PSKFtZGycTyvU9gO6gUMnjzHFw7+nStvBIs5f/eqWIKJxNSK+mlSiwpPScjoXroMKy
	 ml2QmHh8p/Mit9E1/ZwuBWl57TEM07NHX7kPP6paE3qQThHXRH0IwhNyzQ3+AAW3eUlcE
	 Hm4RaYG0qryeaqhhJBaaSfQOjQ9wF2MWbCDEYXgFXRIzWHOg24Bax6oPkJp6ccfI1NdQj
	 KGayXhfAQdK7kC+lcMArGswtULFWVI3067FrSwvO9eMQVNYALFA3NQr5d8oJmoVr2h4+o
	 vBJdMeXnOQAqQG4lqiHcq6vS5M6wIb8ZAZqY1UWUVC8Nvt91BkI2CR5ZQoWyk5k9ddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1bUv8K8sE2QmU9Cl2XOBEFq4UYzvz5P84HH3szMHyHc=;
	b=bAKnC35J131a9r7TkViNcYc2gkLsGsPlinWhdCI+W4rvLr1VOOfepmvFVssljqE5REVC
	 SO34K4IykxYcx/bqedWCZvwiNxVCnDuC83aqweQ/Wi6ncJvpDNpP/JjoF7jcGBRlYHr9U
	 O+BbFEwnBKpTZBCc91dgneh1D6IcRMQ2TwhcJwHIIlCA/I1+9ICpLX/GnGw9l5PXzNBw6
	 bVbqdBS3g4rPJrVAwZA3DqfvBRVQkpst25zEs+I7Fps1pfVmlYyXwXNR2vmtTOVKr1KkN
	 cw6n93SQpCpdEdlhb1kihQJVssPxvBLuUqls3e+OmzzEAwI+UZ1e5TDo4yVq0GL/G+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avQ1dVy3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB9F606A333;
	Mon, 21 Dec 2026 13:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avQ1dVy3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D041F000D9;
	Mon, 21 Dec 2026 13:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859237;
	bh=1bUv8K8sE2QmU9Cl2XOBEFq4UYzvz5P84HH3szMHyHc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=avQ1dVy3UjbGHHJ3lwHIgfTTjCIBuLtgAQ3MeU5f/358dDPrDKHcHUisn0XpldtsD
	 4sZ5cSfsVnokHGEE5QeImCQxMf7fbiQ5PniZcOxnUOHgWpiDaW7ISBeoav87BJ+Yab
	 sbKAtRBkZuQPlm1Yh7JFHCCCzw/NG/V2Ntf4yeCIvi+ehAw3Bq85Akf4wodeMLKf2N
	 /QJVRH4//UjI+tzECaHSrDdYuBXnHOgr3DJAgKb0+UN7D01Eu+O33/g9u3hXxatXbl
	 7Sjq8nKY6r+na16B2S9mJv1H2t+0HY4N54Xof7SsP3phxr7I2geyqisAeQjABCjdq0
	 BVfe29FNbkFIA==
Message-ID: <sashiko-outbox-281680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/21] MIPS: SNI: fix the ISA cascade interrupts with
 forced threading
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-14-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-14-860f28dc63e9@bootlin.com>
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
Date: Mon, 21 Dec 2026 13:20:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mips/sni: i8259A_lock taken with IRQs enabled in
  sni_isa_irq_handler()
- [Medium] mips/sni: threaded ISA cascade breaks i8259 IRQF_TIMER and
  get_irq_regs()
--

commit 68a8ead0eb285595f8c5ec1353deda509178eb5c
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: SNI: fix the ISA cascade interrupts with forced threading

This commit marks the SNI PCIT and RM200 ISA cascade interrupt handlers
IRQF_NO_THREAD, while keeping the shared A20R ISA cascade handler
force-threaded and switching sni_isa_irq_handler() to
generic_handle_irq_safe().

> diff --git a/arch/mips/sni/a20r.c b/arch/mips/sni/a20r.c
> index eeeec18c420a6..fa1de0cac66b5 100644
> --- a/arch/mips/sni/a20r.c
> +++ b/arch/mips/sni/a20r.c
> @@ -227,6 +227,10 @@ void __init sni_a20r_irq_init(void)
>  		irq_set_chip_and_handler(i, &a20r_irq_type, handle_level_irq);
>  	sni_hwint =3D a20r_hwint;
>  	change_c0_status(ST0_IM, IE_IRQ0);
> +	/*
> +	 * This line is shared with the 53c710 SCSI controller. IRQF_NO_THREAD
> +	 * would prevent sharing it with a handler that is force-threaded.
> +	 */
>  	if (request_irq(SNI_A20R_IRQ_BASE + 3, sni_isa_irq_handler,
>  			IRQF_SHARED, "ISA", sni_isa_irq_handler))
>  		pr_err("Failed to register ISA interrupt\n");

[Severity: Medium]
Can keeping the A20R ISA cascade force-threaded cause a NULL pointer
dereference when the i8253 PIT timer fires?

plat_time_init() registers timer_interrupt() on i8259 IRQ 0 with
IRQF_TIMER via setup_pit_timer().  generic_handle_irq_safe() only disables
local IRQs without calling irq_enter() or populating irq_regs, so child
handlers run in the IRQ thread with get_irq_regs() returning NULL.

When the PIT clockevent runs in periodic mode, timer_interrupt() ->
tick_handle_periodic() -> tick_periodic() passes get_irq_regs() to
user_mode(), which on MIPS dereferences regs->cp0_status.  In oneshot
mode, tick_nohz_handler() sees NULL regs and skips tick_sched_handle().

Demultiplexing the i8259 cascade in hardirq context, as in pcimt_hwint1(),
would preserve hardirq context and get_irq_regs() for child interrupts.

> diff --git a/arch/mips/sni/irq.c b/arch/mips/sni/irq.c
> index dec89afc98863..8f4385ccfdc91 100644
> --- a/arch/mips/sni/irq.c
> +++ b/arch/mips/sni/irq.c
> @@ -35,7 +35,8 @@ irqreturn_t sni_isa_irq_handler(int dummy, void *p)
>  	if (unlikely(irq < 0))
>  		return IRQ_NONE;
> =20
> -	generic_handle_irq(irq);
> +	/* Force-threaded on A20R, see sni_a20r_irq_init() */
> +	generic_handle_irq_safe(irq);
>  	return IRQ_HANDLED;
>  }

[Severity: High]
Does i8259_irq() acquire i8259A_lock with local IRQs enabled on A20R under
CONFIG_PREEMPT_RT?

irq_forced_thread_fn() leaves local IRQs enabled on CONFIG_PREEMPT_RT, and
sni_isa_irq_handler() calls i8259_irq() before generic_handle_irq_safe()
disables them.  i8259_irq() takes raw_spin_lock(&i8259A_lock) without
disabling IRQs, whereas i8259A_chip callbacks take it in hardirq context:

irq_forced_thread_fn()
  sni_isa_irq_handler()
    i8259_irq()
      raw_spin_lock(&i8259A_lock)
      <hardirq>
        ...
          disable_irq_nosync()
            disable_8259A_irq()
              raw_spin_lock_irqsave(&i8259A_lock, ...)  <-- spins forever

This triggers a lockdep hardirq-safe to hardirq-unsafe warning on every
A20R ISA interrupt and can deadlock the CPU.  Disabling local IRQs around
both i8259_irq() and generic_handle_irq(), or using
raw_spin_lock_irqsave() in i8259_irq(), would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rt-mips-pr=
eempt-rt-v1-0-860f28dc63e9@bootlin.com?part=3D14
