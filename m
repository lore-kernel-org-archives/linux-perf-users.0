Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140235;
	b=H/Bw8Ztfp1wLldEMbXf0r2TtT0m50KzJtF8v96Hz6vuzUH5K9mvyX2TPcTx+ddcjT0OF
	 mNcSnT2TPTHglrRTHimfqvOBZZUVa0nzUkd/j4SvDy22YLq04vfqnFonGMqqO0S9XGRpM
	 PyLJ4FFPA+K2tu7IYR8OffG2243Iazw7xS9S7S2iTfKFiKt6k24mSJFGOYgaepR4BPFdY
	 KXU2yLbLxD/PLOLqOKWNAIwOhRAU5eSPu8M8KqYYe8oMsnnREouOHR2BY05Wd/dR8xaTa
	 33XiP4siXRtVetb9oZfs1g6FSFT3davCgxjPrXZIJ09ftPEo7aqMecLB8FPBLAkNNWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cLDK730+B4MuO0tKPiRaYYUHQH6vqlUx05VNsv0tO+s=;
	b=qynGEd7SKhuuDmfvXH4KXT5sskxX4fHuqmFmWq2V3JCTWS/QzjECP96AyjAiK/0jfd1F
	 9fCyipPW/1yEZCnm2Y5dlGta2z033ZlxPEN5vjJm1+AfF1k2C75Ga5Oakol5biXi9Idb8
	 JucQlurnrqtdUeVObvpGt8mC1BXxZstefvNlR0ByiWefylPCBt5QAKEqgyq3K6lHFLNRK
	 uFRMgvzxyeo3zlOPeyYO7iKsHdpzryhH8CfwiRSLrPkRptPaLH2Qd3Ohqu4WDwnrvRtN7
	 vLYbxx1ewCIqM2dw/LpPO0vWSLXuB+8uFK/ELYBnJ+wwjHrE+TKlKl5DaGmYxAn6wiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8nEZear;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 564CD606A33F;
	Thu, 24 Dec 2026 19:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8nEZear
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B23911F000D9;
	Thu, 24 Dec 2026 19:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798140235;
	bh=cLDK730+B4MuO0tKPiRaYYUHQH6vqlUx05VNsv0tO+s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l8nEZearM+OubQf/3ZJcdh78886uHjUNlfMomDTgMHgYKK/kQpFhGkdyGoN2DOUAh
	 XjSU5zSzNRm1k2FHv57OJUf6WMC2G2HsDYwYauFKoPj/bZe8YMaA3q5Sli/c7a3Zeg
	 f+8VCvzQgLNfXh+8/FG6S/7ywNnXJCTM/9geWHeSbS6EVJabzd3HA6prU9a5mNdpiT
	 CHzTv9h14ywQQaE1JVhTegeGOuXjpAIrfGup8jtJgFGAHu7a2Yy03Us5cM7EPK57N4
	 udxPG3bUOkgBP5kd+DqRY/CxaiqhTdp+UsRk6/Nu73Xoxz6/wi0zPwTyfvCzP8onEV
	 k9k5T/PvxTh9Q==
Message-ID: <sashiko-outbox-287653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 22/33] MIPS: SNI: fix the ISA cascade interrupts with
 forced threading
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, linux-gpio@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-22-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-22-be8ce9341ef3@bootlin.com>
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
Date: Thu, 24 Dec 2026 19:23:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mips/sni: freeing or disabling A20R IRQ 19 permanently masks
  ISA interrupts
- [Medium] mips/sni: A20R IE_IRQ1 hardware/genirq mask mismatch causes
  hard-IRQ storm
- [Medium] MIPS: SNI: irq_shutdown() on A20R SCSI IRQ masks shared
  IE_IRQ1 for i8259
--

commit 9e16a61d3d096427ab26c3760cb826b878d926b1
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: SNI: fix the ISA cascade interrupts with forced threading

This commit adds IRQF_NO_THREAD to the SNI PCIT and RM200 ISA cascade
interrupt handlers, and moves A20R i8259 demultiplexing into a20r_hwint()
while manually unmasking IE_IRQ1 in sni_a20r_irq_init().

> diff --git a/arch/mips/sni/a20r.c b/arch/mips/sni/a20r.c
> index eeeec18c420a6..2225d4502c6b0 100644
> --- a/arch/mips/sni/a20r.c
> +++ b/arch/mips/sni/a20r.c

[ ... ]

> @@ -212,8 +216,18 @@ static void a20r_hwint(void)
>  	cause =3D read_c0_cause();
> =20
>  	irq =3D ffs(((cause & status) >> 8) & 0xf8);
> -	if (likely(irq > 0))
> -		do_IRQ(SNI_A20R_IRQ_BASE + irq - 1);
> +	if (likely(irq > 0)) {
> +		irq +=3D SNI_A20R_IRQ_BASE - 1;
> +
> +		if (irq =3D=3D SNI_A20R_IRQ_SCSI_ISA) {
> +			int isa_irq =3D i8259_irq();
> +
> +			if (isa_irq >=3D 0)
> +				irq =3D isa_irq;
> +		}
> +
> +		do_IRQ(irq);
> +	}
> =20
>  	a20r_update_cause_ip();
>  	set_c0_status(IE_IRQ0);
> @@ -226,10 +240,7 @@ void __init sni_a20r_irq_init(void)
>  	for (i =3D SNI_A20R_IRQ_BASE + 2 ; i < SNI_A20R_IRQ_BASE + 8; i++)
>  		irq_set_chip_and_handler(i, &a20r_irq_type, handle_level_irq);
>  	sni_hwint =3D a20r_hwint;
> -	change_c0_status(ST0_IM, IE_IRQ0);
> -	if (request_irq(SNI_A20R_IRQ_BASE + 3, sni_isa_irq_handler,
> -			IRQF_SHARED, "ISA", sni_isa_irq_handler))
> -		pr_err("Failed to register ISA interrupt\n");
> +	change_c0_status(ST0_IM, IE_IRQ0 | IE_IRQ1);
>  }

[Severity: High]
Can freeing or disabling SNI_A20R_IRQ_SCSI_ISA now permanently silence
all i8259 ISA interrupts?

With the permanent shared ISA irqaction removed, snirm_53c710 is the
only handler on IRQ 19.  Unloading or unbinding snirm_53c710 calls
free_irq(), which runs mask_a20r_irq() and clears IE_IRQ1 in CP0 Status
(disable_irq() or note_interrupt() does the same).

Because a20r_hwint() masks cause against status before checking
SNI_A20R_IRQ_SCSI_ISA, clearing IE_IRQ1 stops i8259_irq() from ever
running again, silencing the serial console and other ISA devices.
Unlike PCIMT, A20R has no separate mask bit for SCSI vs. ISA.

[Severity: Medium]
Can unmasking IE_IRQ1 directly in CP0 Status cause an infinite hard-IRQ
storm if a non-i8259 device asserts IRQ 19 while no driver is bound?

desc_set_defaults() leaves IRQ 19 with IRQD_IRQ_MASKED and
IRQD_IRQ_DISABLED set.  If the 53c710 controller asserts line 19 before
snirm_53c710 probes (or without CONFIG_SCSI_SNI_53C710 loaded),
i8259_irq() returns negative and a20r_hwint() calls handle_level_irq().

Because a20r_irq_type lacks .irq_mask_ack, mask_ack_irq() calls
mask_irq(), which returns early on IRQD_IRQ_MASKED without calling
mask_a20r_irq().  irq_can_handle_actions() then sees !desc->action and
skips note_interrupt(), leaving the level-triggered line storming.

[Severity: Medium]
Does a20r_irq_type need a custom irq_shutdown callback for
SNI_A20R_IRQ_SCSI_ISA so shutting down IRQ 19 does not clear IE_IRQ1?

Without the permanent ISA irqaction, snirm710_driver_remove() calling
free_irq() leaves desc->action NULL, so __free_irq() runs
irq_shutdown() -> __irq_disable() -> mask_irq() -> mask_a20r_irq().
That clears shared IE_IRQ1 and blocks all i8259 ISA interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com?part=3D22
