Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878058;
	b=xv3NwUlWCxcToN9he/DwbTFP0cZNHsR0aH31U7Pd2iIm7a5hQO29PciHfoFb4H1ZZwL9
	 BAxJwE6Y0YGZL4khMzuPVcvSAISKYA6+jmhGa69ISfwsKev5rfZGdb4Evdxs39KReWh7Z
	 YnXPqCy4llA7H+Zq5+BL1CEMJ5krjNbrhQOmtX4LI5wfQmwTDW3n1UorTa7xMsY3UPfz2
	 OKdaIckDJgRl/VeI3xMZiLhiMeVo8GaCo4tnTfX1fXutGCO+1Qsn7vHk6pEue3rZbt/3e
	 SRHV4P/l2fnrzl5kkocDc/nKYZG571qod71ViivAhLpqspv4dTZK80CjA0wOeRMNNVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878058;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=F4jVTc3GVWO+vph9nyk9lC9kxiwanHHAbiNXEwpIAjM=;
	b=eZyfyHLHu+hdwPbAjFgRfEtjwtWw8TcjJj+M04xdGs9Zwyvtr5563DSK347rF3pWE7du
	 JUsDSvDgN6nY5ZMWSPj6G/g0zBUzSQWbwkpwoE3L2Qho3NUoMIKywSG2qvGQap47IeOf6
	 GaMmnlfsknaZRIKl+depyEaYM7ZQsIdeiCv8KzaKzJAltw9vWt8IMyXojkcQds+EDOEyp
	 9yp+m6h+V2NjIAluKXyJ/UKTnOH2sr57ZVsSjjWpGTZDQvO8w0bINORjvd5jumYulVE5c
	 i798egIP3iXxr96dG90sBRSZq3rT0gHf3q5uEqFVGqTbKv8qbVufd8hEGYSAjv95Jaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=std2JQpK;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040D56072075
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 18:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 040D56072075
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=std2JQpK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7091C4E41A76;
	Mon, 21 Dec 2026 18:34:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2DACC60360;
	Mon, 21 Dec 2026 18:34:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6CD9B103C1963;
	Mon, 21 Dec 2026 19:34:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797878050; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=F4jVTc3GVWO+vph9nyk9lC9kxiwanHHAbiNXEwpIAjM=;
	b=std2JQpK70uwvPuCnn/yBnoTC+ki9pZYOkGk9YYLOpwTqQyg2WW0YthxqGKvYmo59hv8tk
	94rGg2iSY9xWOax/hPd4pVMKdngBm9jajLtscvkyHhKGi7JWfes/YMPQ3Mt03hEAdXT0DV
	QOnXDIGYr24hDE8F2UHQlOivBVHkjHujzevrV8qx0WZOcusuBTSNpYHb2XzB/A205SmSFQ
	bkcjaJu6c7IrQGeyEAqVCI5c/ozdpCVlr/ugicucUe6od/JItMbBCYtY+ALyouDJwANJx8
	DRWlr+faq+/lqZxX2UpvvLn/49CH1IYxQFMjBdbgxwsYqr3D7jzdm2+MMbs38g==
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 19:34:08 +0100
Message-Id: <DNQMKTCBB9AW.3C7QM2F5XJZ3D@bootlin.com>
Subject: Re: [PATCH 14/21] MIPS: SNI: fix the ISA cascade interrupts with
 forced threading
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: <sashiko-reviews@lists.linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-14-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281680@kernel.org>
In-Reply-To: <sashiko-outbox-281680@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:20 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] mips/sni: i8259A_lock taken with IRQs enabled in
>   sni_isa_irq_handler()
> - [Medium] mips/sni: threaded ISA cascade breaks i8259 IRQF_TIMER and
>   get_irq_regs()
> --
>
> commit 68a8ead0eb285595f8c5ec1353deda509178eb5c
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> MIPS: SNI: fix the ISA cascade interrupts with forced threading
>
> This commit marks the SNI PCIT and RM200 ISA cascade interrupt handlers
> IRQF_NO_THREAD, while keeping the shared A20R ISA cascade handler
> force-threaded and switching sni_isa_irq_handler() to
> generic_handle_irq_safe().
>
>> diff --git a/arch/mips/sni/a20r.c b/arch/mips/sni/a20r.c
>> index eeeec18c420a6..fa1de0cac66b5 100644
>> --- a/arch/mips/sni/a20r.c
>> +++ b/arch/mips/sni/a20r.c
>> @@ -227,6 +227,10 @@ void __init sni_a20r_irq_init(void)
>>  		irq_set_chip_and_handler(i, &a20r_irq_type, handle_level_irq);
>>  	sni_hwint =3D a20r_hwint;
>>  	change_c0_status(ST0_IM, IE_IRQ0);
>> +	/*
>> +	 * This line is shared with the 53c710 SCSI controller. IRQF_NO_THREAD
>> +	 * would prevent sharing it with a handler that is force-threaded.
>> +	 */
>>  	if (request_irq(SNI_A20R_IRQ_BASE + 3, sni_isa_irq_handler,
>>  			IRQF_SHARED, "ISA", sni_isa_irq_handler))
>>  		pr_err("Failed to register ISA interrupt\n");
>
> [Severity: Medium]
> Can keeping the A20R ISA cascade force-threaded cause a NULL pointer
> dereference when the i8253 PIT timer fires?
>
> plat_time_init() registers timer_interrupt() on i8259 IRQ 0 with
> IRQF_TIMER via setup_pit_timer().  generic_handle_irq_safe() only disable=
s
> local IRQs without calling irq_enter() or populating irq_regs, so child
> handlers run in the IRQ thread with get_irq_regs() returning NULL.
>
> When the PIT clockevent runs in periodic mode, timer_interrupt() ->
> tick_handle_periodic() -> tick_periodic() passes get_irq_regs() to
> user_mode(), which on MIPS dereferences regs->cp0_status.  In oneshot
> mode, tick_nohz_handler() sees NULL regs and skips tick_sched_handle().
>
> Demultiplexing the i8259 cascade in hardirq context, as in pcimt_hwint1()=
,
> would preserve hardirq context and get_irq_regs() for child interrupts.

OK this looks correct. This is all pretty old code and migrating to
threaded interrupts sounds complex.

Instead let's do as sashiko recommends: we route to SCSI or ISA from
a20r_hwint() using i8259_irq() to check for an ISA irq.

>> diff --git a/arch/mips/sni/irq.c b/arch/mips/sni/irq.c
>> index dec89afc98863..8f4385ccfdc91 100644
>> --- a/arch/mips/sni/irq.c
>> +++ b/arch/mips/sni/irq.c
>> @@ -35,7 +35,8 @@ irqreturn_t sni_isa_irq_handler(int dummy, void *p)
>>  	if (unlikely(irq < 0))
>>  		return IRQ_NONE;
>> =20
>> -	generic_handle_irq(irq);
>> +	/* Force-threaded on A20R, see sni_a20r_irq_init() */
>> +	generic_handle_irq_safe(irq);
>>  	return IRQ_HANDLED;
>>  }
>
> [Severity: High]
> Does i8259_irq() acquire i8259A_lock with local IRQs enabled on A20R unde=
r
> CONFIG_PREEMPT_RT?
>
> irq_forced_thread_fn() leaves local IRQs enabled on CONFIG_PREEMPT_RT, an=
d
> sni_isa_irq_handler() calls i8259_irq() before generic_handle_irq_safe()
> disables them.  i8259_irq() takes raw_spin_lock(&i8259A_lock) without
> disabling IRQs, whereas i8259A_chip callbacks take it in hardirq context:
>
> irq_forced_thread_fn()
>   sni_isa_irq_handler()
>     i8259_irq()
>       raw_spin_lock(&i8259A_lock)
>       <hardirq>
>         ...
>           disable_irq_nosync()
>             disable_8259A_irq()
>               raw_spin_lock_irqsave(&i8259A_lock, ...)  <-- spins forever
>
> This triggers a lockdep hardirq-safe to hardirq-unsafe warning on every
> A20R ISA interrupt and can deadlock the CPU.  Disabling local IRQs around
> both i8259_irq() and generic_handle_irq(), or using
> raw_spin_lock_irqsave() in i8259_irq(), would avoid this.

Yes that report is correct. By moving the i8259_irq() to a20r_hwint() we
also fix this part.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

