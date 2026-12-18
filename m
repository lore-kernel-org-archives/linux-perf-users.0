Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626608;
	b=gQrBFaVVWC7ylM+JKNkCIK115sxxMLgFppyiVGVWzQCHNY4f8G43/IR7GsKEd6BEH8N7
	 cO/SOtg4zW8Si/E7X+QClpA8UvUX8wzcqxqDB0oL77iZ5XROH+s+6gJGAzsyCVXXWw09U
	 IRsM7CsCHq8sc3Ot0jY+Mxsowq2i5AJ6QXV/LG7C2LXiR+r63kF/9p7lOOficsuBPck55
	 ae580bQwyb6PtM47/eH9EvBx2SoTbiFpyB1F9Fqitt7md/44fZjBthqjb6rgSYmf9oXt7
	 HC+q4Itr84BEoYjS19S1ZJ/Jd+Vz3l3n+20qgqWbp4w16hD83OAZXFR/QNI6KMyJGKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626608;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=sS/LzthjkeksU8ByeAd9APgOw4E6B2hooIKMjEv0KBc=;
	b=1tzekgbx8VrfAQsR0twXdrfGfKPWbg6dHi4NSr5HvO3fLURhmRKpncn8IcY1us3r5u4Z
	 5yiqJc1iTl72G4sYzyWo5cmIvkfTdiJYmD7MPk7dCZfGdei5VfBDxPYTNf6iTDPbyfETh
	 w7TkTvIhFOQ8axacK5iy0huGaImvpaTy9T5cnQB/FZoM+1ME5MyZIPh7mtvmdNNRIvU/Q
	 301zqgKl2tOL/ze7irhJN/gw97wBAI0c3nRADm4Pf2lxLwlCGbPmxNY7yhQclc5gqHiQI
	 uufEHOne643bekg0PJA8r+JaF4d1nIAro3IOKsbTDVX+OZ55rbl0GFe53uRZPWTXJ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TGDff+dy;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2070606A32E;
	Fri, 18 Dec 2026 20:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2070606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TGDff+dy
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6EFFD4E41A2F;
	Fri, 18 Dec 2026 20:43:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1D7A76044E;
	Fri, 18 Dec 2026 20:43:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3D58C103C195C;
	Fri, 18 Dec 2026 21:42:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797626597; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=sS/LzthjkeksU8ByeAd9APgOw4E6B2hooIKMjEv0KBc=;
	b=TGDff+dyYIS6Dx+jLUt5fZYXFyzifE84dIzw+nWlpexmmxFInVzcQKjJf+ZUCSKkLxKkuf
	sMiumjr/C3tgrBo5QUkbjkpeGe2t3GGA4JQmSZtFdcaJgDZ9aV45fgIeIOGuGvb6n5MSdQ
	XgePFPzJPoVeMQIg9BB9hmk6CIHBsKR3Ra+B51mxLXgrdzuCEYD41ZJRQW6nTmELFasEb8
	ywq8F2QxuIw3UMWvxpm5u/jaoCfeBUogL0/m7Q3/ncQTSjOm+cvtW5KU1E4IwcIwQLmmqB
	YtjAzHe6LL2Gjj84+XlrbavOz5o8N49lkTWVvUcS1TH2bCVgcKvp09pV6XNRNQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: [PATCH 00/21] MIPS: add PREEMPT_RT support
Date: Fri, 18 Dec 2026 21:42:52 +0100
Message-Id: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAMyaJWsC/yXM3QpAQBCG4VvRHNsyiy1uRQ78DEZh21lScu8Wh
 09f33uBkGMSKKMLHB0svK0BGEfQTc06kuI+GHSiDWo0ynm1sBVlHdFi/WvdYJabIiXMegjHMA1
 8ftGq/i17O1Pn3xLc9wOhx6PWdgAAAA==
X-Change-ID: 20261216-rt-mips-preempt-rt-2a145693e14d
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Paul Burton <paulburton@kernel.org>, James Hogan <jhogan@kernel.org>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Dengcheng Zhu <dzhu@wavecomp.com>, 
 "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Kevin Cernekee <cernekee@gmail.com>, Jonas Gorski <jonas.gorski@gmail.com>, 
 John Crispin <john@phrozen.org>, Petr Cvek <petrcvekcz@gmail.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Wu Zhangjin <wuzhangjin@gmail.com>, 
 David Daney <ddaney@caviumnetworks.com>, 
 Atsushi Nemoto <anemo@mba.ocn.ne.jp>, Huacai Chen <chenhuacai@kernel.org>, 
 Paolo Bonzini <pbonzini@redhat.com>, Sanjay Lal <sanjayl@kymasys.com>, 
 Kevin Brodsky <kevin.brodsky@arm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
 kvm@vger.kernel.org, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 stable+noautosel@kernel.org, Paul Burton <paulburton@kernel.org>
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
   mips: {cm,cpc}: Make cm_core_lock, cpc_core_lock raw spinlocks    *
   MIPS: module: make dbe_lock a raw spinlock                        *
   MIPS: sysrq: make show_lock a raw spinlock                        *
   MIPS: perf: convert pmuint_rwlock to a raw spinlock
   MIPS: BMIPS: make ipi_lock a raw spinlock
   MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
   MIPS: lantiq: irq: fix irq_set_handler API misuse
   MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock
   MIPS: Loongson2EF: lemote-2f: make the EC locks raw spinlocks

   # Atomic context fixes
   MIPS: traps: enable interrupts before sending SIGBUS on bus error  *
   MIPS: mm: tlb-r4k: do not allocate memory for TLB uniquification
   MIPS: SGI-IP28: drop the uninitialised spinlock in prom_cleanup()

   # IRQ threading fixes
   MIPS: Octeon: mark the PCI MSI demultiplexing interrupts IRQF_NO_THREAD
   MIPS: SNI: fix the ISA cascade interrupts with forced threading
   MIPS: TXx9: fix the i8259 cascade interrupt with forced threading
   MIPS: SGI-IP22: mark the EISA cascade interrupt IRQF_NO_THREAD

   # KVM
   MIPS: KVM: free GPA page tables with free_page()
   MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
   MIPS: KVM: handle pending work before entering the guest

   # Config
   MIPS: select HAVE_POSIX_CPU_TIMERS_TASK_WORK                       *
   MIPS: Allow to enable PREEMPT_RT                                   *

Note about the first patch: it comes from Vladimir Kondratiev's
series [0]. It is here to make sure the series is standalone and we can
discuss patches needed for PREEMPT_RT easily, as it is key.

My testing was done with more patches than that:
 - some fixes on gpio-nomadik [1], the platform's GPIO controller.
 - MIPS hotplug fixes, to be sent soon.
 - MACB patches to improve IRQ management, to be sent soon.

[0]: https://lore.kernel.org/lkml/20261123-i6500-cm3-pmu-v4-1-5a9f5351688f@mobileye.com/
[1]: https://lore.kernel.org/all/20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com/

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
Paul Burton (1):
      mips: {cm,cpc}: Make cm_core_lock, cpc_core_lock raw spinlocks

Théo Lebrun (20):
      MIPS: module: make dbe_lock a raw spinlock
      MIPS: sysrq: make show_lock a raw spinlock
      MIPS: perf: convert pmuint_rwlock to a raw spinlock
      MIPS: BMIPS: make ipi_lock a raw spinlock
      MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
      MIPS: lantiq: irq: fix irq_set_handler API misuse
      MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock
      MIPS: Loongson2EF: lemote-2f: make the EC locks raw spinlocks
      MIPS: traps: enable interrupts before sending SIGBUS on bus error
      MIPS: mm: tlb-r4k: do not allocate memory for TLB uniquification
      MIPS: SGI-IP28: drop the uninitialised spinlock in prom_cleanup()
      MIPS: Octeon: mark the PCI MSI demultiplexing interrupts IRQF_NO_THREAD
      MIPS: SNI: fix the ISA cascade interrupts with forced threading
      MIPS: TXx9: fix the i8259 cascade interrupt with forced threading
      MIPS: SGI-IP22: mark the EISA cascade interrupt IRQF_NO_THREAD
      MIPS: KVM: free GPA page tables with free_page()
      MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
      MIPS: KVM: handle pending work before entering the guest
      MIPS: select HAVE_POSIX_CPU_TIMERS_TASK_WORK
      MIPS: Allow to enable PREEMPT_RT

 arch/mips/Kconfig                            |  2 +
 arch/mips/bcm63xx/irq.c                      | 32 +++++++--------
 arch/mips/include/asm/kvm_host.h             |  1 +
 arch/mips/kernel/mips-cm.c                   | 20 ++++-----
 arch/mips/kernel/mips-cpc.c                  | 12 +++---
 arch/mips/kernel/module.c                    | 14 +++----
 arch/mips/kernel/perf_event_mipsxx.c         | 14 +++----
 arch/mips/kernel/smp-bmips.c                 | 10 ++---
 arch/mips/kernel/sysrq.c                     |  6 +--
 arch/mips/kernel/traps.c                     |  1 +
 arch/mips/kvm/Kconfig                        |  1 +
 arch/mips/kvm/emulate.c                      |  5 ++-
 arch/mips/kvm/mips.c                         | 61 ++++++++++++++++++++++------
 arch/mips/kvm/mmu.c                          | 37 +++++++++++++++--
 arch/mips/lantiq/irq.c                       |  8 ++--
 arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c | 16 ++++----
 arch/mips/mm/tlb-r4k.c                       | 35 +++++++++++-----
 arch/mips/pci/msi-octeon.c                   | 24 +++++++----
 arch/mips/sgi-ip22/ip22-eisa.c               |  3 +-
 arch/mips/sgi-ip22/ip22-mc.c                 |  7 ++--
 arch/mips/sni/a20r.c                         |  4 ++
 arch/mips/sni/irq.c                          |  3 +-
 arch/mips/sni/pcit.c                         |  8 ++--
 arch/mips/sni/rm200.c                        |  6 +--
 arch/mips/txx9/generic/pci.c                 |  2 +-
 25 files changed, 215 insertions(+), 117 deletions(-)
---
base-commit: da5c1bea5c12208394c0c1ec005aa60618563de1
change-id: 20261216-rt-mips-preempt-rt-2a145693e14d

Best regards,
--  
Théo Lebrun <theo.lebrun@bootlin.com>

