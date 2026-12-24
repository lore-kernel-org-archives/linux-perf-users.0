Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140661;
	b=d+PHCb3Ff9WJkcwByZXEuVJxnaBJ7MgbIh1OoYBrAv5wvhv2ZDWuQxj+leQ13KaxK6Aa
	 cuKvvpxIRzQ74avVXndwHmgsiNztbSZVTIZT6664I9XxJLrz+uZbURJer8Pe0D+He4WLR
	 29Eg34ufubFTemYJwG2Z0nci0S6/a+0v4ywjM6AqeNaZiS+HieN4nnY2mjtILlHgQ1A3s
	 o7KBQiwVDc/0yGhq2pI2s5thd6Z0qhMRCRrdrO9Z0ddE2yjjxXItvGrFX6mJaUvVqJFZ/
	 09PAeLpqXRiIAgZqtS6kZd31x43EPy9Y19QLLX6Rc3H8bTdFABscyJb/HOCnzEQxelA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CCpK29BwTu4TSd/TnHhlIxhi0TT1kV2Ed81Iqsk7FDo=;
	b=1XDRTjeeAOAgr10hNlfRrNMr3/hVwJIvEOsrMcUhJjS9HcJcS5olR4D7DUw0oCYs4JdW
	 bVTKOm/nKHcpx8skpcwOVSAtcEnATL7xUA319wcTwCajLtDEPGZdltODCifzrb4O5K5Rw
	 wg8WaI9LWYo0Z0FqarhxT1xXL1kcK6SqJkkawqsOcmNqzzNF6Rq8TVABGRf0FK7zkIFgz
	 7XPOo7jWqO4coqJINi1tWwbibOM1MaODdWd/q/mDpbnK2EsE2Hq4Ol9hVJnJcqS0BnYV+
	 or5ZIgqxUyP8GRPymh0mrO3wRGL2FiwaPrkPCHIqouwxagm3cMk5o+HV/gWHwd1whew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgluKewc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE5A606A31A;
	Thu, 24 Dec 2026 19:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgluKewc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5FF51F000D9;
	Thu, 24 Dec 2026 19:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798140661;
	bh=CCpK29BwTu4TSd/TnHhlIxhi0TT1kV2Ed81Iqsk7FDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KgluKewcuxptsdTV/9jJAJyprj6EbuACC77gA+vCwuw/feBtbMdOaQciCv71KxukM
	 r0jNcb2Yqs6reZr3NurR/SK8xkOTKB92fp9U7pfhlg97ixZWw3EAORJLoprSsO2w1T
	 Qgzizj06WM1U7YacJeZ75/zBo7Ah3PGWGnMSJn6gLDP1xYWnKIBUASw707VuqqI3fj
	 sojtSgVCkjMxo1CMWfYq16F3ycwltawDLVwAmTrVwFYJKW4Pc+/zS2CNFhjOq7ttsn
	 t1gJVxlXdpey+yq2WxAlDRBCylVW4CkWh+JCU+3rrabua99/Acz6TR77EC0XCfWgEx
	 ZcVEz0kuoCt3g==
Message-ID: <sashiko-outbox-287656@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 33/33] MIPS: Allow to enable PREEMPT_RT
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, linux-gpio@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-33-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-33-be8ce9341ef3@bootlin.com>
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
Date: Thu, 24 Dec 2026 19:31:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mips: preemptible smp_processor_id() in switch_mm() under
  PREEMPT_RT
- [Medium] mips: vpe_module_init() calls sleeping alloc_vpe() with IRQs
  disabled
- [Medium] mips: NULL get_irq_regs() deref in tx4927_pcierr_interrupt()
  on RT
--

commit f1e88b6b20f7c89013f17177b0d1ba3263dc7a7d
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

MIPS: Allow to enable PREEMPT_RT

This commit selects ARCH_SUPPORTS_RT for MIPS, excluding MACH_DECSTATION,
PCI_LANTIQ, SGI_IP22, and SGI_IP28.

> diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
> index 92d6c4f090c2b..a62b4d4f0e9d2 100644
> --- a/arch/mips/Kconfig
> +++ b/arch/mips/Kconfig
> @@ -26,6 +26,7 @@ config MIPS
>  	select ARCH_USE_QUEUED_RWLOCKS
>  	select ARCH_USE_QUEUED_SPINLOCKS
>  	select ARCH_SUPPORTS_HUGETLBFS if CPU_SUPPORTS_HUGEPAGES
> +	select ARCH_SUPPORTS_RT if !MACH_DECSTATION && !PCI_LANTIQ && !SGI_IP22=
 && !SGI_IP28

[Severity: High]
Can switch_mm() run preemptibly on PREEMPT_RT and corrupt mm_cpumask?

In fs/exec.c:exec_mmap(), task_lock() is a sleeping lock on PREEMPT_RT
and does not disable preemption.  Because MIPS does not select
ARCH_WANT_IRQS_OFF_ACTIVATE_MM, exec_mmap() enables IRQs before calling
activate_mm() -> switch_mm(), which reads smp_processor_id() too early:

arch/mips/include/asm/mmu_context.h:switch_mm() {
	unsigned int cpu =3D smp_processor_id();
	unsigned long flags;
	local_irq_save(flags);
	...
	check_switch_mmu_context(next);
	...
	cpumask_clear_cpu(cpu, mm_cpumask(prev));
	cpumask_set_cpu(cpu, mm_cpumask(next));
}

With DEBUG_PREEMPT this triggers a preemptible smp_processor_id() bug on
every execve().  On SMP, migrating between smp_processor_id() and
local_irq_save() programs the new CPU's MMU context while updating
mm_cpumask for the old CPU, so later TLB shootdown IPIs miss this CPU.

Moving smp_processor_id() after local_irq_save(), as drop_mmu_context()
already does, or selecting ARCH_WANT_IRQS_OFF_ACTIVATE_MM would close
this race.

[Severity: Medium]
Does vpe_module_init() call sleeping locks in alloc_vpe() with IRQs
disabled when MIPS_VPE_LOADER is enabled on PREEMPT_RT?

In arch/mips/kernel/vpe-mt.c:vpe_module_init(), alloc_vpe() is called
after local_irq_save(), dmt(), and dvpe().  alloc_vpe() in
arch/mips/kernel/vpe.c calls kzalloc_obj(struct vpe) (GFP_KERNEL) and
takes spin_lock(&vpecontrol.vpe_list_lock), which sleeps on PREEMPT_RT.

This triggers sleeping-in-atomic-context warnings at boot/module load
and can hang the system if allocation or lock acquisition blocks while
other TCs and VPEs are halted.

[Severity: Medium]
Can tx4927_pcierr_interrupt() hit a NULL pointer dereference under
PREEMPT_RT forced IRQ threading?

Both tx4927_setup_pcierr_irq() (arch/mips/pci/pci-tx4927.c) and
tx4938_setup_pcierr_irq() (arch/mips/pci/pci-tx4938.c) request
tx4927_pcierr_interrupt without IRQF_NO_THREAD, so PREEMPT_RT forced
threading runs it in thread context where get_irq_regs() returns NULL.

In arch/mips/pci/ops-tx4927.c:tx4927_pcierr_interrupt(), regs->cp0_epc is
dereferenced unconditionally under the default TXX9_PCI_ERR_REPORT action,
crashing the kernel whenever a PCI error interrupt fires on TX4927 or
TX4938.  Checking regs for NULL or adding IRQF_NO_THREAD would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com?part=3D33
