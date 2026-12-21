Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860020;
	b=h9YiGIryIAm0qZ5lO7qdqlcaq9/C8qmsuoA2FbP/VoD+XrN5Hhn6po1kxpUsm1qg+owD
	 fcaU+wbf3ijzU/RpGDzo9xbRi9I4LyRWnN/5eNaFOkHze6xX9U5THvEo0qGGC1TpKxG0/
	 xIBZLRwD2+PZ6bdOboXbfkguUJ4pgJ/hSN/8tXkfYUh69ZK/ap7lVSXsmEoceW0Hs0CKe
	 Si80AKySr1qxn5ISeA6QfuY8d9P8fJ6DbhwiIqsU9o/gZGDHtZSh00ZVxSXOxjQxI2jnY
	 n15R87NzZdFEV7rv2ruUfKr+DGaYqglUWp86V+nzuk0WEGUZH2M6A9jG46GP+UHaN/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GoMP9Ks9eDg7TwY5wSv5GNKPF0scm30Y4pZiqV6nhQ0=;
	b=Y/Qd7tY14e1z1LJQ/uZn+h6tveOVYInJp7yeNNHYdBQCLvwqg/eGo/D3hSM3TNnidcwr
	 NPWu+JZ3Wj3/TXO6IkqE0nkKQwDvT89Y06WmGQ4IYPf690oGiHTMo6677OEQ30iQvri/k
	 7FW/WS6Y9X3DWFqbxCePlEGfPwH3qAL0XQPsMnSeFqoCl9hbnZcD1MYnii6pKj24/dIs0
	 TK8TzURSBdrNIbgsso7EFSOdrvOq5F8jE72rwDz+kQsbq0AO+h25ddLRvRyZPlbpA8/PQ
	 48+AGQtRL0FUkOxJ4cqWxjxsrJKvsiiLQAnqb8xawszQsbA+LT50xuze2Z7H+3256Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMtWL0Q4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1343F606A31A;
	Mon, 21 Dec 2026 13:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMtWL0Q4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F711F000D9;
	Mon, 21 Dec 2026 13:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860019;
	bh=GoMP9Ks9eDg7TwY5wSv5GNKPF0scm30Y4pZiqV6nhQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VMtWL0Q4/R6zIyjvE7wwO0ejEfPn88SHn6unO4LlLrgorexwTHyCjx46Ct5w3CwoC
	 juvclYkxkRfJ8qganbCo0+Wjfr3TCl8R1nKfU/tc6Urp7RrpVAobh7EDUkFoI2z2Bh
	 B2WAvvbGxRrTFxIftEKJcuwnJWleJnoiQU55eKfOHHMdvVFG5LTt3ql7etWkSIYUBZ
	 B312zDTSf9f3MFIJ/fK8iAsufi+bDDryTi795WqyTJOO2Ipnen2GWWS6of41rjGXj6
	 NXMXyZIQo/gF+EeyaaW3WoZR8yt247vzxdUv5xYwDCpH319U6oIOe8evzOpgFZdh9z
	 Ew917bHCLtamA==
Message-ID: <sashiko-outbox-281700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 21/21] MIPS: Allow to enable PREEMPT_RT
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-21-860f28dc63e9@bootlin.com>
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
Date: Mon, 21 Dec 2026 13:33:39 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] mips: early-boot request_irq() without IRQF_NO_THREAD crashes
  under PREEMPT_RT
- [High] mips: sgi-ip22: ip22_be_interrupt() calls force_sig() in
  hardirq under RT
- [High] mips: kvm: krealloc() with IRQs disabled in
  kvm_vz_vcpu_save_wired() under RT
- [High] mips: ingenic: sleeping syscon regmap lock in TCU irqchip and
  timer under RT
- [High] irqchip: irq-ingenic: missing IRQF_NO_THREAD on INTC cascade
  under PREEMPT_RT
- [Medium] mips: alchemy: sleeping bcsr_regs lock in db1x_reset() and
  db1x_pm_enter()
--

commit 9f3f4c9d8b5a13b77576144afed546a2763baabb
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: Allow to enable PREEMPT_RT

This commit selects ARCH_SUPPORTS_RT for MIPS configurations except
MACH_DECSTATION and PCI_LANTIQ, allowing CONFIG_PREEMPT_RT to be enabled.

> diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
> index 789ecf1521bf1..b2c3c0ad23fd8 100644
> --- a/arch/mips/Kconfig
> +++ b/arch/mips/Kconfig
> @@ -26,6 +26,7 @@ config MIPS
>  	select ARCH_USE_QUEUED_RWLOCKS
>  	select ARCH_USE_QUEUED_SPINLOCKS
>  	select ARCH_SUPPORTS_HUGETLBFS if CPU_SUPPORTS_HUGEPAGES
> +	select ARCH_SUPPORTS_RT if !MACH_DECSTATION && !PCI_LANTIQ
>  	select ARCH_WANT_DEFAULT_TOPDOWN_MMAP_LAYOUT if MMU
>  	select ARCH_WANT_IPC_PARSE_VERSION
>  	select ARCH_WANT_LD_ORPHAN_WARN

[Severity: High]
Does enabling ARCH_SUPPORTS_RT crash early boot on SNI_RM, SGI_IP32,
CPU_LOONGSON2E, and ATH25 due to request_irq() calls in arch_init_irq()?

Under PREEMPT_RT, force_irqthreads() is always true, so request_irq()
without IRQF_NO_THREAD during init_IRQ() calls setup_irq_thread() ->
kthread_create() -> wake_up_process(kthreadd_task) before kthreadd
exists, causing a NULL pointer dereference.

This hits sni_a20r_irq_init(), SGI IP32's arch_init_irq(),
bonito_irq_init(), and ar2315_arch_init_irq() / ar5312_arch_init_irq().
These need IRQF_NO_THREAD, deferral past kthreadd startup (for SNI A20R),
or exclusion from ARCH_SUPPORTS_RT.

[Severity: High]
Can a userspace bus error on SGI_IP22 or SGI_IP28 sleep in hardirq
context under PREEMPT_RT?

plat_irq_dispatch() handles CAUSEF_IP6 via indy_buserror_irq() ->
ip22_be_interrupt() inside irq_enter()/irq_exit(), where both
ip22-berr.c and ip28-berr.c call force_sig(SIGBUS).

Under PREEMPT_RT, force_sig() acquires the sleeping sighand->siglock,
triggering a sleeping-in-atomic bug or deadlocking if the interrupted
task already holds siglock.

[Severity: High]
Is CONFIG_KVM safe under PREEMPT_RT when kvm_vz_vcpu_save_wired() calls
krealloc() with interrupts disabled?

When a VZ guest sets Guest.Wired above vcpu->arch.wired_tlb_limit,
kvm_arch_vcpu_ioctl_run() -> kvm_mips_vcpu_enter_exit() ->
kvm_vz_vcpu_run() -> kvm_vz_vcpu_save_wired() calls krealloc(...,
GFP_ATOMIC) with local IRQs disabled and inside guest_state_enter_irqoff().

Under PREEMPT_RT, the slab allocator acquires sleeping locks even for
GFP_ATOMIC, causing a sleeping-in-atomic bug or deadlock.  The wired_tlb
buffer would need to be preallocated or resized with interrupts enabled,
or KVM excluded from PREEMPT_RT.

[Severity: High]
Does the Ingenic TCU syscon regmap nest a sleeping lock inside raw
spinlocks and hardirq context on MACH_INGENIC under PREEMPT_RT?

Both drivers/irqchip/irq-ingenic-tcu.c and
drivers/clocksource/ingenic-timer.c obtain the TCU regmap via
device_node_to_regmap(), which uses syscon_regmap_config without
use_raw_spinlock and therefore protects accesses with a sleeping spinlock_t.

ingenic_tcu_gc_unmask_enable_reg() calls regmap_write() under raw_spinlock
gc->lock, and ingenic_tcu_timer_read() and ingenic_tcu_cevt_cb() use the
same regmap with IRQs disabled.  If a process-context caller such as
drivers/clk/ingenic/tcu.c is preempted holding it, this can deadlock.

[Severity: Medium]
Should bcsr_regs[].lock in arch/mips/alchemy/devboards/bcsr.c be a
raw_spinlock_t before enabling PREEMPT_RT on MIPS_ALCHEMY?

bcsr_read() and bcsr_write() acquire the sleeping spinlock_t
bcsr_regs[].lock, which db1x_pm_enter() calls during suspend with IRQs
disabled and db1x_reset() calls from emergency_restart() in hardirq
context.

On PREEMPT_RT this triggers sleeping-in-atomic splats during suspend or
emergency restart, and can deadlock instead of rebooting if a preempted
task holds bcsr_regs[BCSR_RESETS].lock.

[Severity: High]
Does ingenic_intc_of_init() in drivers/irqchip/irq-ingenic.c crash at
early boot and break INTC cascading on MACH_INGENIC under PREEMPT_RT?

During init_IRQ() -> irqchip_init(), ingenic_intc_of_init() calls
request_irq(parent_irq, intc_cascade, IRQF_NO_SUSPEND, ...) without
IRQF_NO_THREAD on a parent IRQ from mips_cpu_intc_map() that lacks
IRQ_NOTHREAD.

Under PREEMPT_RT, forced threading calls kthread_create() while
kthreadd_task is still NULL, crashing at boot.  Force-threading
intc_cascade() would also cause a level-triggered interrupt storm and
call generic_handle_domain_irq() outside hardirq context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rt-mips-pr=
eempt-rt-v1-0-860f28dc63e9@bootlin.com?part=3D21
