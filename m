Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138103;
	b=EtxWxQbySxAVx7Bzhek1eBOxkvrk2X8igKKagrJzrcSyRi6xq0g4cns8xTZoKw5VrZRo
	 hiBMEbhTZXTubKGnSzQ+yrr+raCQxk4ERslVfn0vNYilgDJQotbbYurSUhbyc8ymTsSuy
	 VArPytgNbMhwU58lIp2K8VY82OsKG4XdmCpXWXhX6bhBAabdNAuUUcIvGV3qLDWiJ1/dw
	 2mPFhAB+UTUKgaNODC8A7zUm9rGDbJTuvkA95mLlpyO1TZKmIBkheraCa30tGvsyuYFMG
	 cLpfeiaoBLMEQefxhxQQrfJ/fvfBmpGeWBiPFJpUBt5TLvzie5XwKikaNkVLi59Ug/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138103;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=4y4rmWHVgeXv5dmyuEq6kmw+61CLPa8H5XiIV4AtKzI=;
	b=sbcEmjn1U6suFGDvN9wqAe3nAT+kypQPbBtIxS67OBvg8Jtw+tGLgtwUuu7XIWN/ghlF
	 Cd6/2IXyULc2YeqaTXOoRvnEogCLVYz36gf07vGTmYNgB2yqnZTFqqy4WtvodRwFjzUKN
	 MUpmeubc60hXFEG7Q4M/SF4iic8RqNqm7URLdiP1b0WeTPlRGLaYtWct41Xo5vbYSnQ/N
	 tocUlybYGSyxrsflz3puvP5a0K9TgRn9pWNO4o/Z+EKWQXYZ4QpP6MH14D5vCyWmxDOlC
	 c2nlHND8mctMeBowR8/IY5wVk82e6ePawVERqBPOZuhgS4cv5l4PDc2mFWav5CkqY+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G0kUgTNE;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F99B606A339;
	Thu, 24 Dec 2026 18:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F99B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G0kUgTNE
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2843A4E41A97;
	Thu, 24 Dec 2026 18:48:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EDEBB608A0;
	Thu, 24 Dec 2026 18:48:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6CDF411550169;
	Thu, 24 Dec 2026 19:48:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138095; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=4y4rmWHVgeXv5dmyuEq6kmw+61CLPa8H5XiIV4AtKzI=;
	b=G0kUgTNE5D14PBUjsAmpklIPqH48jim3GOxUova0B37pLykcUfUzer9e1g41aMxcpBX/m6
	BZ7hwKvfbcrLstF6GpMQyLy/Alq6CG9JzkCvR1uVqRsWwNxEYmXszv2LtwjGcPMXnbdrvX
	F4GEqfUlAoqZIvcNBxLdQ9ai64rAnEoIJSDz+QKpGHbA4BEGps/pY/oZj6xE04uPDe2vdP
	WhQFit0vG/Dez2pPaZf6HaRM78ssB00Vy4SsUG5+drNUvmMcJUqal1LyhcXp6nhdr2+PMP
	CCWW8YTDexsjILzgsVc6sTVtOwRxun2sYwJJ8ULE63Ky86gqT5nv9ClYaln/Iw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:52 +0100
Subject: [PATCH v2 22/33] MIPS: SNI: fix the ISA cascade interrupts with
 forced threading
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-22-be8ce9341ef3@bootlin.com>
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
 stable+noautosel@kernel.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

sni_isa_irq_handler() and sni_rm200_i8259A_irq_handler() demultiplex the
i8259 interrupts and call generic_handle_irq() or do_IRQ() on the
pending ISA interrupt.

That type of irq demultiplexing was designed to be done in hard irq
context, which needs to be explicitly requested using IRQF_NO_THREAD
for PREEMPT_RT systems.

A20R is the exception: its ISA cascade shares a line with the 53c710
SCSI controller, whose handler gets force-threaded, and handlers of a
shared line must agree on IRQF_ONESHOT. There, drop the cascade action
and demultiplex the i8259 from a20r_hwint(), like pcimt_hwint1() does.
Unmask the line at init, as request_irq() no longer does it.

Fixes: c066a32a890c ("[MIPS] Support for several more SNI RM models.")
Fixes: 231a35d37293 ("[MIPS] RM: Collected changes")
Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/sni/a20r.c  | 23 +++++++++++++++++------
 arch/mips/sni/pcit.c  |  8 ++++----
 arch/mips/sni/rm200.c |  6 +++---
 3 files changed, 24 insertions(+), 13 deletions(-)

diff --git a/arch/mips/sni/a20r.c b/arch/mips/sni/a20r.c
index eeeec18c420a..2225d4502c6b 100644
--- a/arch/mips/sni/a20r.c
+++ b/arch/mips/sni/a20r.c
@@ -14,6 +14,7 @@
 #include <linux/platform_device.h>
 #include <linux/serial_8250.h>
 
+#include <asm/i8259.h>
 #include <asm/sni.h>
 #include <asm/time.h>
 
@@ -199,6 +200,9 @@ static struct irq_chip a20r_irq_type = {
 	.irq_unmask	= unmask_a20r_irq,
 };
 
+/* Line shared by the 53c710 SCSI controller and the i8259 ISA cascade */
+#define SNI_A20R_IRQ_SCSI_ISA	(SNI_A20R_IRQ_BASE + 3)
+
 /*
  * hwint 0 receive all interrupts
  */
@@ -212,8 +216,18 @@ static void a20r_hwint(void)
 	cause = read_c0_cause();
 
 	irq = ffs(((cause & status) >> 8) & 0xf8);
-	if (likely(irq > 0))
-		do_IRQ(SNI_A20R_IRQ_BASE + irq - 1);
+	if (likely(irq > 0)) {
+		irq += SNI_A20R_IRQ_BASE - 1;
+
+		if (irq == SNI_A20R_IRQ_SCSI_ISA) {
+			int isa_irq = i8259_irq();
+
+			if (isa_irq >= 0)
+				irq = isa_irq;
+		}
+
+		do_IRQ(irq);
+	}
 
 	a20r_update_cause_ip();
 	set_c0_status(IE_IRQ0);
@@ -226,10 +240,7 @@ void __init sni_a20r_irq_init(void)
 	for (i = SNI_A20R_IRQ_BASE + 2 ; i < SNI_A20R_IRQ_BASE + 8; i++)
 		irq_set_chip_and_handler(i, &a20r_irq_type, handle_level_irq);
 	sni_hwint = a20r_hwint;
-	change_c0_status(ST0_IM, IE_IRQ0);
-	if (request_irq(SNI_A20R_IRQ_BASE + 3, sni_isa_irq_handler,
-			IRQF_SHARED, "ISA", sni_isa_irq_handler))
-		pr_err("Failed to register ISA interrupt\n");
+	change_c0_status(ST0_IM, IE_IRQ0 | IE_IRQ1);
 }
 
 void sni_a20r_init(void)
diff --git a/arch/mips/sni/pcit.c b/arch/mips/sni/pcit.c
index b331fe22c529..f565999eb537 100644
--- a/arch/mips/sni/pcit.c
+++ b/arch/mips/sni/pcit.c
@@ -244,8 +244,8 @@ void __init sni_pcit_irq_init(void)
 	*(volatile u32 *)SNI_PCIT_INT_REG = 0;
 	sni_hwint = sni_pcit_hwint;
 	change_c0_status(ST0_IM, IE_IRQ1);
-	if (request_irq(SNI_PCIT_INT_START + 6, sni_isa_irq_handler, 0, "ISA",
-			NULL))
+	if (request_irq(SNI_PCIT_INT_START + 6, sni_isa_irq_handler,
+			IRQF_NO_THREAD, "ISA", NULL))
 		pr_err("Failed to register ISA interrupt\n");
 }
 
@@ -259,8 +259,8 @@ void __init sni_pcit_cplus_irq_init(void)
 	*(volatile u32 *)SNI_PCIT_INT_REG = 0x40000000;
 	sni_hwint = sni_pcit_hwint_cplus;
 	change_c0_status(ST0_IM, IE_IRQ0);
-	if (request_irq(MIPS_CPU_IRQ_BASE + 3, sni_isa_irq_handler, 0, "ISA",
-			NULL))
+	if (request_irq(MIPS_CPU_IRQ_BASE + 3, sni_isa_irq_handler,
+			IRQF_NO_THREAD, "ISA", NULL))
 		pr_err("Failed to register ISA interrupt\n");
 }
 
diff --git a/arch/mips/sni/rm200.c b/arch/mips/sni/rm200.c
index d84744ca871d..61eaac8c4c52 100644
--- a/arch/mips/sni/rm200.c
+++ b/arch/mips/sni/rm200.c
@@ -473,10 +473,10 @@ void __init sni_rm200_irq_init(void)
 	sni_hwint = sni_rm200_hwint;
 	change_c0_status(ST0_IM, IE_IRQ0);
 	if (request_irq(SNI_RM200_INT_START + 0, sni_rm200_i8259A_irq_handler,
-			0, "onboard ISA", NULL))
+			IRQF_NO_THREAD, "onboard ISA", NULL))
 		pr_err("Failed to register onboard ISA interrupt\n");
-	if (request_irq(SNI_RM200_INT_START + 1, sni_isa_irq_handler, 0, "ISA",
-			NULL))
+	if (request_irq(SNI_RM200_INT_START + 1, sni_isa_irq_handler,
+			IRQF_NO_THREAD, "ISA", NULL))
 		pr_err("Failed to register ISA interrupt\n");
 }
 

-- 
2.56.1

