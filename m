Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137963;
	b=yAgSDitGant62cK/NR6tsk5Lb9oYbbsgWL6t+Pszo3sZV3yvAhd41CeSx6JIyKGXU5RN
	 I6nmYYj3OdWWxs8j6yNYybYUdVVdbbZkoSGhDT2YXEpQOIRHk4F8E6+SsJLkUt5OGBpxT
	 K6nZAQwiWkecHlcxVvvsKPBy+XSWMCsIx3iLzQq80rlrrtTFQvegL8Bkfv81VKi4c5Eg7
	 t9HcwmqaFeCldgBD+VHa5fZBBu6Gd/vMZaO3CPRa+1+bKoNqPbZVDROYhCXX/PGXU03e8
	 zXxMFU9XeSuqj5R3oRjJ8R8ixTxUVyZMNODUmyKnwVP+pnYbEgDEkWsH4NQBtfzEu7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137963;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=YyNOS+KkojJLP99sCsLAQdaV19RIrUWIWRWeVEDF2dE=;
	b=gqYvg3HluJNBHIyvd9Zj5ezJjcTfdq++x1+xHdoKs31MUSJzFkgEaXb0R3vF1UtjUlk4
	 yiy+DXU+oBLayjX3PndK6OLan1siGB6E9Ea0KCNiI+ViOZRn2fA5TIs39Wn2pFNEHjift
	 lKWyKgWeAxSTgHrl9M0fegv7e2brqlLHws8H4d57NcMJhtxVRF+yP4twq6Gl4bMlvtbiN
	 6dxtw8RuUnaNJSpJMQs2fsVkla9suWUXaRAERdoJrmx9CfAFdlP37QWL9nAIcQHRfkw9p
	 XuKFuaFtKpaDET1yPxZ8103E4Ga8mSXKIY7MvjKn/ZMaf6wnDFej5dVyxh/xZJ3TdUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OMSiW1x4;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363A6606A31A;
	Thu, 24 Dec 2026 18:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 363A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OMSiW1x4
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 10A261A1BEF;
	Thu, 24 Dec 2026 18:45:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C10B1608A0;
	Thu, 24 Dec 2026 18:45:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 710AB1155015C;
	Thu, 24 Dec 2026 19:45:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798137952; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=YyNOS+KkojJLP99sCsLAQdaV19RIrUWIWRWeVEDF2dE=;
	b=OMSiW1x4em+L9rMbP3UzIvJlN76Ghfmy8Nz9rQuNXhKHfDGZx6qBH7mKOzamNdnpqEETRh
	lMe3wYavID+mb1Sl0+oMOM4+paG/jnwBfgkyye43R5CDzqDGvvn4vP+7GHeUeZT+uz7qOm
	XhSVoYQOmPZt5yw4abyQ5NrARukrSrOiw/FnTUrxEmZYVV/FWCFu5xRbBKaRdxD1yGpJZE
	qkgXfpmP2F/ab0zVOZRvFd4UnDFD8waVJXF+wh0VmYgaPBdzag0L2WYosih1RemD0Fkguc
	0uY75lBjpjFG6mm6hQmPk+FOadjhdzMVtt28XQwdXOy4MokSEGPtdf5+IIRg3g==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: [PATCH v2 00/33] MIPS: add PREEMPT_RT support
Date: Thu, 24 Dec 2026 19:45:30 +0100
Message-Id: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAEpoLWsC/22NTQ6CMBBGr0JmbU1bsAFX3sOwgHaQMUKbthIN4
 e62GHcuX76ft0JATxjgXKzgcaFAdk4gDwXosZtvyMgkBsmlElIo5iObyAXmPOLkYmbZieqkmhJ
 FZSANUzTQaz+9tl8Oz/6OOuan3BgpROvfu3URufcT1P8Ei2Cc1YoPsjZaldhcemvjg+ajthO02
 7Z9ANYyyeTIAAAA
X-Change-ID: 20261216-rt-mips-preempt-rt-2a145693e14d
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 John Crispin <john@phrozen.org>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Huacai Chen <chenhuacai@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 Paul Cercueil <paul@crapouillou.net>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Paul Burton <paulburton@kernel.org>, Kevin Cernekee <cernekee@gmail.com>, 
 Jonas Gorski <jonas.gorski@gmail.com>, stable+noautosel@kernel.org, 
 Petr Cvek <petrcvekcz@gmail.com>, Sashiko <sashiko-bot@kernel.org>, 
 Florian Fainelli <f.fainelli@gmail.com>, 
 "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Justin Chen <justin.chen@broadcom.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, Matthew Wilcox <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Kevin Brodsky <kevin.brodsky@arm.com>, James Hogan <jhogan@kernel.org>, 
 Paul Burton <paulburton@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hello all,

Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
They have clocked a few hours~days each, running part time with runtime
checks (to detect bugs) and part time without (to measure latency).

Cyclictest worst latency numbers are good, going from 12ms to 115µs
worst case on EyeQ5. EyeQ6H goes from 35ms to 190µs. System workload
was a mix of idle / hackbench / mbw / iperf3 both ways.

   # cyclictest -m -S -p90 -i200 -h400 -q -D600

Please note that a good chunk of this series is not strictly required
for *my usecase*. The goal was to make a read-through arch/mips/ and
fix glaring issues. Hopefully others can test and report back; I can
give pointers to anyone unfamiliar if needed.

Below is a list of patches. A star means it is code I can run on my
targets. The rest is all theoretical (because platform-specific code).

   # Raw spinlocks
   mips: {cm,cpc}: Make cm_core_lock, cpc_core_lock raw spinlocks       *
   MIPS: module: make dbe_lock a raw spinlock                           *
   MIPS: sysrq: make show_lock a raw spinlock                           *
   MIPS: perf: convert pmuint_rwlock to a raw spinlock
   MIPS: BMIPS: make ipi_lock a raw spinlock
   MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
   MIPS: lantiq: irq: fix irq_set_handler API misuse
   MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock
   MIPS: lantiq: irq: fix trigger type handling of external interrupts
   MIPS: Loongson2EF: lemote-2f: make the EC locks raw spinlocks
   MIPS: Alchemy: make the BCSR locks raw spinlocks
   irqchip/ingenic-tcu: Use a raw spinlock for the shared TCU regmap
   pinctrl: ingenic: Use a raw spinlock for GPIO interrupt registers

   # Atomic context fixes
   MIPS: traps: enable interrupts before sending SIGBUS on bus error    *
   MIPS: send the ptrace FCSR SIGFPE on return to user mode             *
   MIPS: enable interrupts after TRACE_IRQS_ON in syscall_exit_work     *
   MIPS: mm: tlb-r4k: do not allocate memory for TLB uniquification
   MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes *
   MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks       *
   MIPS: SGI-IP28: drop the uninitialised spinlock in prom_cleanup()

   # IRQ threading fixes
   MIPS: Octeon: mark the PCI MSI demultiplexing interrupts IRQF_NO_THREAD
   MIPS: SNI: fix the ISA cascade interrupts with forced threading
   MIPS: TXx9: fix the i8259 cascade interrupt with forced threading
   MIPS: SGI-IP32: mark the CRIME error interrupts IRQF_NO_THREAD
   MIPS: Loongson2EF: mark the bonito dma_timeout interrupt IRQF_NO_THREAD
   MIPS: ath25: mark the AHB error interrupts IRQF_NO_THREAD
   irqchip/ingenic: mark the INTC cascade interrupt IRQF_NO_THREAD

   # KVM
   MIPS: KVM: free GPA page tables with free_page()
   MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
   MIPS: KVM: handle pending work before entering the guest
   MIPS: KVM: allocate the wired guest TLB array at vCPU creation

   # Config
   MIPS: select HAVE_POSIX_CPU_TIMERS_TASK_WORK                         *
   MIPS: Allow to enable PREEMPT_RT                                     *

Note about the first patch: it comes from Vladimir Kondratiev's
series [0]. It is here to make sure the series is standalone and we can
discuss patches needed for PREEMPT_RT easily, as this one is key.

My testing was done with more patches than that:
 - some fixes on gpio-nomadik [1], the platform's GPIO controller.
 - MIPS hotplug fixes, to be sent soon.
 - MACB patches to improve IRQ management, to be sent soon.

[0]: https://lore.kernel.org/lkml/20261123-i6500-cm3-pmu-v4-1-5a9f5351688f@mobileye.com/
[1]: https://lore.kernel.org/all/20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com/

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
Changes in v2:
- New patches:
  - Alchemy: make the BCSR locks raw spinlocks. (Sashiko)
  - Send the ptrace FCSR SIGFPE on return to user mode. Found while
    auditing exceptions following Sebastian's comment on breakpoints.
  - Enable irqs after TRACE_IRQS_ON in syscall_exit_work. Found while
    testing the FCSR patch.
  - SGI-IP32, Loongson2EF, ath25, irqchip/ingenic: add IRQF_NO_THREAD to
    interrupts requested before kthreadd exists. (Sashiko)
  - KVM: allocate the wired guest TLB array at vCPU creation, rather than
    krealloc() with irqs disabled. (Sashiko)
  - Ingenic: protect the pinctrl regmap with a raw spinlock, from Florian.
  - Ingenic: protect the TCU regmap with a raw spinlock, from Florian.
    (Sashiko)
  - lantiq: fix trigger type handling of external interrupts. (Sashiko)
  - Two fixes from Florian for smp_processor_id() calls in preemptible
    context, in the R4K TLB flushes and in cacheinfo.
- traps: in do_be(), enable irqs after die_if_kernel(), not before.
  (Sashiko)
- SNI: on A20R, demultiplex the i8259 from a20r_hwint() rather than from
  a threaded handler. (Sashiko)
- TXx9: disable irqs around i8259_irq() as well, instead of using
  generic_handle_irq_safe(). (Sashiko)
- KVM: GPA page tables: fix Fixes trailers. (Sashiko)
- KVM: CP0_Count hrtimer: fix list of cancel sites in the commit message.
  (Sashiko)
- Refuse PREEMPT_RT on SGI_IP22/28 which would require some refactoring.
  Also drop the SGI-IP22 EISA cascade patch.
- Take Reviewed-by trailers from Jiaxun, except on the SNI and TXx9
  patches which changed too much.
- Don't respect b4 prep --auto-to-cc: instead move a bunch of To/Cc to
  the individual patches.
- Link to v1: https://patch.msgid.link/20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com

---
Florian Fainelli (4):
      irqchip/ingenic-tcu: Use a raw spinlock for the shared TCU regmap
      pinctrl: ingenic: Use a raw spinlock for GPIO interrupt registers
      MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes
      MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks

Paul Burton (1):
      mips: {cm,cpc}: Make cm_core_lock, cpc_core_lock raw spinlocks

Théo Lebrun (28):
      MIPS: module: make dbe_lock a raw spinlock
      MIPS: sysrq: make show_lock a raw spinlock
      MIPS: perf: convert pmuint_rwlock to a raw spinlock
      MIPS: BMIPS: make ipi_lock a raw spinlock
      MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
      MIPS: lantiq: irq: fix irq_set_handler API misuse
      MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock
      MIPS: lantiq: irq: fix trigger type handling of external interrupts
      MIPS: Loongson2EF: lemote-2f: make the EC locks raw spinlocks
      MIPS: Alchemy: make the BCSR locks raw spinlocks
      MIPS: traps: enable interrupts before sending SIGBUS on bus error
      MIPS: send the ptrace FCSR SIGFPE on return to user mode
      MIPS: enable interrupts after TRACE_IRQS_ON in syscall_exit_work
      MIPS: mm: tlb-r4k: do not allocate memory for TLB uniquification
      MIPS: SGI-IP28: drop the uninitialised spinlock in prom_cleanup()
      MIPS: Octeon: mark the PCI MSI demultiplexing interrupts IRQF_NO_THREAD
      MIPS: SNI: fix the ISA cascade interrupts with forced threading
      MIPS: TXx9: fix the i8259 cascade interrupt with forced threading
      MIPS: SGI-IP32: mark the CRIME error interrupts IRQF_NO_THREAD
      MIPS: Loongson2EF: mark the bonito dma_timeout interrupt IRQF_NO_THREAD
      MIPS: ath25: mark the AHB error interrupts IRQF_NO_THREAD
      irqchip/ingenic: mark the INTC cascade interrupt IRQF_NO_THREAD
      MIPS: KVM: free GPA page tables with free_page()
      MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
      MIPS: KVM: handle pending work before entering the guest
      MIPS: KVM: allocate the wired guest TLB array at vCPU creation
      MIPS: select HAVE_POSIX_CPU_TIMERS_TASK_WORK
      MIPS: Allow to enable PREEMPT_RT

 arch/mips/Kconfig                            |  2 +
 arch/mips/alchemy/devboards/bcsr.c           | 16 ++++----
 arch/mips/ath25/ar2315.c                     |  4 +-
 arch/mips/ath25/ar5312.c                     |  4 +-
 arch/mips/bcm63xx/irq.c                      | 32 +++++++--------
 arch/mips/include/asm/kvm_host.h             |  2 +-
 arch/mips/include/asm/ptrace.h               |  1 +
 arch/mips/include/asm/switch_to.h            | 22 ----------
 arch/mips/include/asm/thread_info.h          |  4 +-
 arch/mips/kernel/cacheinfo.c                 |  4 +-
 arch/mips/kernel/entry.S                     |  2 +-
 arch/mips/kernel/mips-cm.c                   | 20 ++++-----
 arch/mips/kernel/mips-cpc.c                  | 12 +++---
 arch/mips/kernel/module.c                    | 14 +++----
 arch/mips/kernel/perf_event_mipsxx.c         | 14 +++----
 arch/mips/kernel/process.c                   |  5 +++
 arch/mips/kernel/ptrace.c                    |  9 ++--
 arch/mips/kernel/ptrace32.c                  |  3 +-
 arch/mips/kernel/signal.c                    | 31 +++++++++++++-
 arch/mips/kernel/smp-bmips.c                 | 10 ++---
 arch/mips/kernel/sysrq.c                     |  6 +--
 arch/mips/kernel/traps.c                     |  1 +
 arch/mips/kvm/Kconfig                        |  1 +
 arch/mips/kvm/emulate.c                      |  5 ++-
 arch/mips/kvm/mips.c                         | 61 ++++++++++++++++++++++------
 arch/mips/kvm/mmu.c                          | 37 +++++++++++++++--
 arch/mips/kvm/vz.c                           | 46 ++++++++++-----------
 arch/mips/lantiq/irq.c                       | 13 +++---
 arch/mips/loongson2ef/common/bonito-irq.c    |  2 +-
 arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c | 16 ++++----
 arch/mips/mm/tlb-r4k.c                       | 52 +++++++++++++++---------
 arch/mips/pci/msi-octeon.c                   | 24 +++++++----
 arch/mips/sgi-ip22/ip22-mc.c                 |  7 ++--
 arch/mips/sgi-ip32/ip32-irq.c                |  4 +-
 arch/mips/sni/a20r.c                         | 23 ++++++++---
 arch/mips/sni/pcit.c                         |  8 ++--
 arch/mips/sni/rm200.c                        |  6 +--
 arch/mips/txx9/generic/pci.c                 |  2 +
 drivers/irqchip/irq-ingenic-tcu.c            | 41 ++++++++++++++++++-
 drivers/irqchip/irq-ingenic.c                |  3 +-
 drivers/pinctrl/pinctrl-ingenic.c            |  1 +
 41 files changed, 365 insertions(+), 205 deletions(-)
---
base-commit: e9a0ce6c7bd082f9181141620b3b84af9bc2e2d0
change-id: 20261216-rt-mips-preempt-rt-2a145693e14d

Best regards,
--  
Théo Lebrun <theo.lebrun@bootlin.com>

