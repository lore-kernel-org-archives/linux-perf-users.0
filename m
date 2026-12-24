Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138065;
	b=Wi0MGEaFMVF7NyYG/5hYhLuAIah1DNepAFzVnt6qr4LNcmsnKr5UbizSAodiZzgtaGJO
	 xDQNl0QV6PEYTC2Nlic6+YpzR3swJorHg3UV9CJuY3Tu044S3/18R74dma8+PhgZPeMry
	 tm2nfY5nCRlCzwi+B+NVII1VLAph/xaz3rCXk5eQXKRvhU/yw/3IVasMYbdpDPFhhpZqS
	 /+YfoBEiTEHI99OdEzRWq6wtkFwavCi4xiY0pLRXjriRyH1AJiv0kD9YXAOeUYEmc7qrW
	 Q0Z+1OBsbXD+aNUy+0eZL5yVXKgbU2aXybI/26vhUn5UflbG7WHNZioMOKiYqa/yemw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138065;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=CNuYoOacz8tS0PqvVKv3mT8mZLIhaj+PPFfXrJFxUsU=;
	b=Khx5YqjQl677JRzDTTRBghOsbPHvH+M5JVfh8RB8oZprn12DYGKYEgwTJmV1iatoIBlj
	 G22nG4j0Co7Y9vUOjBsdEC2LbBxcUbWSZktJ9C+cDEj0CggSgnGy1tCsrBRWzZCbbQ8Qa
	 /8bHCbTVdwrnKf23vowDgkTlA20fFN3y3aFuVLKP9DOZN1QEpuOlZIXQESeGIUw/IBaaa
	 PqalnmDui56M9+5npVebDYJ12VbW4lGUhAb/Ons66ZraQY6SZD3zUUONKxnxdtUfc0oY5
	 8KIjUutwXKf3gnjIhqcExYeGE/rPB0M9vJO/wqdmPsT+K6td24yrnfzgEexmuwQxSbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hb8dlctM;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD56606A324;
	Thu, 24 Dec 2026 18:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD56606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Hb8dlctM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 566E11A1BEF;
	Thu, 24 Dec 2026 18:47:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2A4CE608A0;
	Thu, 24 Dec 2026 18:47:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4A68611550168;
	Thu, 24 Dec 2026 19:47:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138061; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CNuYoOacz8tS0PqvVKv3mT8mZLIhaj+PPFfXrJFxUsU=;
	b=Hb8dlctMNvsH4XdDdH2YWS8gERDtwYJijGvV1QEM0rQsT3wkutxU2Xjk968/VSA1qkREg0
	R6i3j0AlSbDmLZ4dxjB91xtxgFI6ygo1+kDaIfl4/CnNBoFHor807mrR4unPX0hMjipvNk
	tezHKbGrYxFpiL+wYggBk9VsTzyWNEcdFazd3Xwim1OwC3ccBWGqX6tvcj2ETwUQ7vzzIv
	cioNQ1Hv2rOmzonXm4/4SEG1ZHes1Zy2MosMELxfFHyYnzEL6N6PHASaf6Y+qewFBQG9wA
	Kk402QN15jWOft/DRNnZtQxHAYkWWEAwQ3Iv0ZxVlchGkgtRvIjswM7Pon5hAg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:48 +0100
Subject: [PATCH v2 18/33] MIPS: mm: Read the CPU number with interrupts off
 in R4K TLB flushes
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-18-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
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
 Florian Fainelli <f.fainelli@gmail.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

From: Florian Fainelli <f.fainelli@gmail.com>

On UP the flush_tlb_range() and flush_tlb_page() macros call the
local helpers directly. Unlike the SMP wrappers, they do not disable
preemption first. With DEBUG_PREEMPT, local_flush_tlb_range() calls
smp_processor_id() in preemptible context on the MTX-1 during exec
and mprotect. local_flush_tlb_page() has the same ordering.

Move the CPU lookup and the context check into the existing IRQ-off
section. Use an irqsave guard so that interrupts are restored on the
empty-context path too.

OpenAI Codex traced the warnings on the MTX-1, prepared the change
and tested it with DEBUG_PREEMPT.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/mm/tlb-r4k.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
index dd8d002aed78..608c72c17fc3 100644
--- a/arch/mips/mm/tlb-r4k.c
+++ b/arch/mips/mm/tlb-r4k.c
@@ -111,12 +111,13 @@ void local_flush_tlb_range(struct vm_area_struct *vma, unsigned long start,
 	unsigned long end)
 {
 	struct mm_struct *mm = vma->vm_mm;
-	int cpu = smp_processor_id();
+	int cpu;
 
+	guard(irqsave)();
+	cpu = smp_processor_id();
 	if (cpu_context(cpu, mm) != 0) {
-		unsigned long size, flags;
+		unsigned long size;
 
-		local_irq_save(flags);
 		start = round_down(start, PAGE_SIZE << 1);
 		end = round_up(end, PAGE_SIZE << 1);
 		size = (end - start) >> (PAGE_SHIFT + 1);
@@ -163,7 +164,6 @@ void local_flush_tlb_range(struct vm_area_struct *vma, unsigned long start,
 			drop_mmu_context(mm);
 		}
 		flush_micro_tlb();
-		local_irq_restore(flags);
 	}
 }
 
@@ -214,15 +214,15 @@ void local_flush_tlb_kernel_range(unsigned long start, unsigned long end)
 
 void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page)
 {
-	int cpu = smp_processor_id();
+	int cpu;
 
+	guard(irqsave)();
+	cpu = smp_processor_id();
 	if (cpu_context(cpu, vma->vm_mm) != 0) {
-		unsigned long old_mmid;
-		unsigned long flags, old_entryhi;
+		unsigned long old_mmid, old_entryhi;
 		int idx;
 
 		page &= (PAGE_MASK << 1);
-		local_irq_save(flags);
 		old_entryhi = read_c0_entryhi();
 		htw_stop();
 		if (cpu_has_mmid) {
@@ -252,7 +252,6 @@ void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page)
 			write_c0_memorymapid(old_mmid);
 		htw_start();
 		flush_micro_tlb_vm(vma);
-		local_irq_restore(flags);
 	}
 }
 

-- 
2.56.1

