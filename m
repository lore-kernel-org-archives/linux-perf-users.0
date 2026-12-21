Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880177;
	b=prfXuQrO1Mn7P27sDxflW47DB8NLUapRlFsuzm2RyK6ZMtQ6pGLIHY2GJyrrm07vnZ96
	 fA0bf1HzLZ8RpOo3CJUX3nNBdw5ovzEZVJn1QwsaijTCZVh2uhAEfmN3k688AUqYYVvb5
	 rvktODdXoMM7wBrc0PpErB9PxMVNRNW/pu1XW6+HoQQNM5z+dNNrwYOtyt+P2bL8A4/At
	 eF/3OU0yUUe78r8CPMsgslaYnjZgtcdkub7GgwF3ZQzKfAoEhxLazxGdG0SRiMOy1Rvdv
	 9L2NKfPb1Hf80VdRaLWtaVSvja0d5e0TNLqVYuRCWbNkRDpdjz3v/R6LCEtIA2Mc2hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880177;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=N9AinOj6tRze7uif1tiyxbxuWbohBvqPe5HPxCiyzLc=;
	b=AHdlR4Yy6PldhtAZxd9Z7Anw24r/kyLOCHdajATcwTLlIQphCPlsQ2+EHiBhTRMy9Jjc
	 qMQ4QkeqQrKuVxSIvEQfAI8pmQVh4SQqhFceGKJalJoFzvfBq8uqO8KxBZbOVbTiTkCrg
	 B22guxO6eEDmNyfTQC+pLlHKHAgelUppVnsIugdOH9bLrhQ04wao3zIFoC0qAzyMJ8mMm
	 ReovH1uafLyMHZTu1SaXgVUSTJw9W7SggNflxyt0jV4nvPRuxrENaWFFiqxXbF1de6bUu
	 fO0hh4YHOTBgi1KHeN4tTlMoO8F2sHN1cVyj4NMhHKW13VcXceSkC/r9rjpSzLq1Y9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mAsEB6nq;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB70606A641
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 19:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CB70606A641
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mAsEB6nq
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id D7DC31A1B7F
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 19:09:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9D8F660360;
	Mon, 21 Dec 2026 19:09:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5F74E103C1B78;
	Mon, 21 Dec 2026 20:09:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797880169; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=N9AinOj6tRze7uif1tiyxbxuWbohBvqPe5HPxCiyzLc=;
	b=mAsEB6nqAalyBmODXUVzOu+XkxMuJQ414La52yfFsZydvnYPAeo2swtjybh6VB/InJeTzX
	c6etX6XacgCJWde0L6CUFMQ9cX3AwVNWI3DpY1zLBcQcP2aNr18DPNe9rtn09+7BoXmp4s
	M3bHlzvHpoAWrQQCJ8+qPkIyDZxWml/nL7Yfy6NxK49JtzNq7HxBvHj3o8MJtXgBJ/Am/r
	y+c7o6bLkc5jmY5zgRsIc7QCTDBPzOFPoJFRirWg7Z3zqJxy1LabRPbLZgT4Rc3sPHZ+UX
	eeKcHaPTxBGxlbmb3nGNB2UOcdShlMqg3b9Px+hfccWX7GR1xse64sNkwmByMg==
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
Date: Mon, 21 Dec 2026 20:09:26 +0100
Message-Id: <DNQNBUCBOJ1Q.36SXRGNSKIQQC@bootlin.com>
To: <sashiko-reviews@lists.linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: Re: [PATCH 21/21] MIPS: Allow to enable PREEMPT_RT
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Paul Cercueil"
 <paul.cercueil@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281700@kernel.org>
In-Reply-To: <sashiko-outbox-281700@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:33 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [High] mips: early-boot request_irq() without IRQF_NO_THREAD crashes
>   under PREEMPT_RT
> - [High] mips: sgi-ip22: ip22_be_interrupt() calls force_sig() in
>   hardirq under RT
> - [High] mips: kvm: krealloc() with IRQs disabled in
>   kvm_vz_vcpu_save_wired() under RT
> - [High] mips: ingenic: sleeping syscon regmap lock in TCU irqchip and
>   timer under RT
> - [High] irqchip: irq-ingenic: missing IRQF_NO_THREAD on INTC cascade
>   under PREEMPT_RT
> - [Medium] mips: alchemy: sleeping bcsr_regs lock in db1x_reset() and
>   db1x_pm_enter()
> --
>
> commit 9f3f4c9d8b5a13b77576144afed546a2763baabb
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> MIPS: Allow to enable PREEMPT_RT
>
> This commit selects ARCH_SUPPORTS_RT for MIPS configurations except
> MACH_DECSTATION and PCI_LANTIQ, allowing CONFIG_PREEMPT_RT to be enabled.
>
>> diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
>> index 789ecf1521bf1..b2c3c0ad23fd8 100644
>> --- a/arch/mips/Kconfig
>> +++ b/arch/mips/Kconfig
>> @@ -26,6 +26,7 @@ config MIPS
>>  	select ARCH_USE_QUEUED_RWLOCKS
>>  	select ARCH_USE_QUEUED_SPINLOCKS
>>  	select ARCH_SUPPORTS_HUGETLBFS if CPU_SUPPORTS_HUGEPAGES
>> +	select ARCH_SUPPORTS_RT if !MACH_DECSTATION && !PCI_LANTIQ
>>  	select ARCH_WANT_DEFAULT_TOPDOWN_MMAP_LAYOUT if MMU
>>  	select ARCH_WANT_IPC_PARSE_VERSION
>>  	select ARCH_WANT_LD_ORPHAN_WARN
>
> [Severity: High]
> Does enabling ARCH_SUPPORTS_RT crash early boot on SNI_RM, SGI_IP32,
> CPU_LOONGSON2E, and ATH25 due to request_irq() calls in arch_init_irq()?
>
> Under PREEMPT_RT, force_irqthreads() is always true, so request_irq()
> without IRQF_NO_THREAD during init_IRQ() calls setup_irq_thread() ->
> kthread_create() -> wake_up_process(kthreadd_task) before kthreadd
> exists, causing a NULL pointer dereference.
>
> This hits sni_a20r_irq_init(), SGI IP32's arch_init_irq(),
> bonito_irq_init(), and ar2315_arch_init_irq() / ar5312_arch_init_irq().
> These need IRQF_NO_THREAD, deferral past kthreadd startup (for SNI A20R),
> or exclusion from ARCH_SUPPORTS_RT.

Agreed.

 - SNI A20R is going to be fixed by removing the only threaded IRQ
   handler. See my Sashiko reply on [PATCH 14/21]:
   https://lore.kernel.org/all/DNQMKTCBB9AW.3C7QM2F5XJZ3D@bootlin.com/

 - The rest (SGI IP32, Loongson 2E, ATH25) will need IRQF_NO_THREAD,
   deferral or Kconfig exclusion. I like the first option the best, as
   it keeps the code in the context it was expecting.

> [Severity: High]
> Can a userspace bus error on SGI_IP22 or SGI_IP28 sleep in hardirq
> context under PREEMPT_RT?
>
> plat_irq_dispatch() handles CAUSEF_IP6 via indy_buserror_irq() ->
> ip22_be_interrupt() inside irq_enter()/irq_exit(), where both
> ip22-berr.c and ip28-berr.c call force_sig(SIGBUS).
>
> Under PREEMPT_RT, force_sig() acquires the sleeping sighand->siglock,
> triggering a sleeping-in-atomic bug or deadlocking if the interrupted
> task already holds siglock.

This report looks correct. As the fix is non trivial, I prefer avoiding
guesswork and instead refuse ARCH_SUPPORTS_RT for those.

Discussed with Sebastian in [PATCH 10/21]:
https://lore.kernel.org/all/DNQJC5565364.301J7IBQB0O4I@bootlin.com/

> [Severity: High]
> Is CONFIG_KVM safe under PREEMPT_RT when kvm_vz_vcpu_save_wired() calls
> krealloc() with interrupts disabled?
>
> When a VZ guest sets Guest.Wired above vcpu->arch.wired_tlb_limit,
> kvm_arch_vcpu_ioctl_run() -> kvm_mips_vcpu_enter_exit() ->
> kvm_vz_vcpu_run() -> kvm_vz_vcpu_save_wired() calls krealloc(...,
> GFP_ATOMIC) with local IRQs disabled and inside guest_state_enter_irqoff(=
).
>
> Under PREEMPT_RT, the slab allocator acquires sleeping locks even for
> GFP_ATOMIC, causing a sleeping-in-atomic bug or deadlock.  The wired_tlb
> buffer would need to be preallocated or resized with interrupts enabled,
> or KVM excluded from PREEMPT_RT.

Prealloc is doable because the worst case size is pretty small (~35KiB
per vCPU). I'll look into that direction for V2.

> [Severity: High]
> Does the Ingenic TCU syscon regmap nest a sleeping lock inside raw
> spinlocks and hardirq context on MACH_INGENIC under PREEMPT_RT?
>
> Both drivers/irqchip/irq-ingenic-tcu.c and
> drivers/clocksource/ingenic-timer.c obtain the TCU regmap via
> device_node_to_regmap(), which uses syscon_regmap_config without
> use_raw_spinlock and therefore protects accesses with a sleeping spinlock=
_t.
>
> ingenic_tcu_gc_unmask_enable_reg() calls regmap_write() under raw_spinloc=
k
> gc->lock, and ingenic_tcu_timer_read() and ingenic_tcu_cevt_cb() use the
> same regmap with IRQs disabled.  If a process-context caller such as
> drivers/clk/ingenic/tcu.c is preempted holding it, this can deadlock.

This looks correct and with no easy fix. The Ingenic platform maintainer
is a colleague, so we'll have a chat. :-)

Either we fix it together, or refuse PREEMPT_RT to Ingenic.

> [Severity: Medium]
> Should bcsr_regs[].lock in arch/mips/alchemy/devboards/bcsr.c be a
> raw_spinlock_t before enabling PREEMPT_RT on MIPS_ALCHEMY?
>
> bcsr_read() and bcsr_write() acquire the sleeping spinlock_t
> bcsr_regs[].lock, which db1x_pm_enter() calls during suspend with IRQs
> disabled and db1x_reset() calls from emergency_restart() in hardirq
> context.
>
> On PREEMPT_RT this triggers sleeping-in-atomic splats during suspend or
> emergency restart, and can deadlock instead of rebooting if a preempted
> task holds bcsr_regs[BCSR_RESETS].lock.

Yes. Easy fix: make spinlock raw.

> [Severity: High]
> Does ingenic_intc_of_init() in drivers/irqchip/irq-ingenic.c crash at
> early boot and break INTC cascading on MACH_INGENIC under PREEMPT_RT?
>
> During init_IRQ() -> irqchip_init(), ingenic_intc_of_init() calls
> request_irq(parent_irq, intc_cascade, IRQF_NO_SUSPEND, ...) without
> IRQF_NO_THREAD on a parent IRQ from mips_cpu_intc_map() that lacks
> IRQ_NOTHREAD.
>
> Under PREEMPT_RT, forced threading calls kthread_create() while
> kthreadd_task is still NULL, crashing at boot.  Force-threading
> intc_cascade() would also cause a level-triggered interrupt storm and
> call generic_handle_domain_irq() outside hardirq context.

IDK why Sashiko didn't group that with the first finding. Looks like the
fix is a IRQF_NO_THREAD.

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

