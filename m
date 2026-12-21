Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858282;
	b=5XRmlYrfuonzaYQ0LE5Gbxun9pUwmk98QsH/a+aj+IWr/WcjSAhO8rA8UXCLvwv0Eros
	 Ic/GUOPcpLSGQRcmgrq++UevWDqpcVlyOjitjp4kPmBOrTAigNB3HShEwbDto/8gnAyMd
	 dCjooAkjj5KQfkbqw5Fv0A2TDmOoa3q9mjhnSGWrMTuVbeCPwgmJokMFnNtVmrVnhuPKS
	 PzdaLmBm6EuCK7BUyLrSUjh+2AyEyQRTUQtQnPaY4d6bHh6gZTHf8vnhIm30qLbJHvt6d
	 UHtQWFXjjHD8qgb6U4gWM0xhgrWQ5HXAW0R8YzQO/gKEeOCFgEaqOCVFw3Gv7yWzx/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858282;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=EQwnePtSBMqczHMsUGWXCrfyjJfY+e04kPPyLqjybc0=;
	b=YnvrbrrF1Gni9jXVfzb1xF+JiBcb88om4CsnXMQmrGkX36Jrgnzhxkbt3CIGgraUuCds
	 zSEd7QRivOWpilMmBUVzxNZ4+HGMbhklfJw7tivkG+bC3csiWGDRmGLqOqSG/06OP9trs
	 aosLqJs/s2+Hb7BkI3/z9AoVrraTQHLhDbllKua25VfTu5QCLHwaSF2aucu01Q/3usz32
	 CQ7pycTjrxKuDLpdQonsf3P13QMupN686eQ/dW6nWgIZj9qsxpgjaljEmBNz7v1j5fPoy
	 E9zSaZ4h8LgRpmeYKuyzhUC2BZS9sT1P9MLshqqb1oDAXEzWbTaEPPfbUeryNPGyOIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="km/FkNXN";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48AE606A335
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 13:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D48AE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=km/FkNXN
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8A8B34E41A75;
	Mon, 21 Dec 2026 13:04:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5E36F60360;
	Mon, 21 Dec 2026 13:04:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F2A59103C17F7;
	Mon, 21 Dec 2026 14:04:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858277; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=EQwnePtSBMqczHMsUGWXCrfyjJfY+e04kPPyLqjybc0=;
	b=km/FkNXNHq7A2srwm/wOAc8Eyoh7No5S/Z8wJ/xq/lWAovU1GMmlmOOy9j7trE4m6ph5TN
	FnE6VpyFUnU/HQvCwHAUgd9t+WFF3vufHpYiioqZtp2vU0kfnW9Lrjjj6yXek+zQw8Z+Z+
	Bb5M6S2dYRDjli5zxHJOjRBnRdIsBs1+m42Wsy8kptmR+j65zlLRZo96uzFN8zEI4tvsyx
	7reTY5oBBbf2dfzhmLMxL3zK/LDhs0S3M56PhV5u4fXUSNDttzpBGkw6qR2sJuFoE853bl
	PvdlzDXj8qlZ2DwV+df4WC+ogHvyoDmDjHPopBpRnbE84kXPgPLOYh1hWODCWg==
From: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	James Hogan <jhogan@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dengcheng Zhu <dzhu@wavecomp.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kevin Cernekee <cernekee@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	John Crispin <john@phrozen.org>,
	Petr Cvek <petrcvekcz@gmail.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Wu Zhangjin <wuzhangjin@gmail.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Huacai Chen <chenhuacai@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sanjay Lal <sanjayl@kymasys.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	kvm@vger.kernel.org,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
	stable+noautosel@kernel.org
Subject: [PATCH 14/21] MIPS: SNI: fix the ISA cascade interrupts with forced threading
Date: Mon, 21 Dec 2026 14:03:39 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-14-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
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
X-Mailer: b4 0.16.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

sni_isa_irq_handler() and sni_rm200_i8259A_irq_handler() demultiplex the
i8259 interrupts and call generic_handle_irq() or do_IRQ() on the
pending ISA interrupt.

That type of irq demultiplexing was designed to be done in hard irq
context, which needs to be explicitly requested using IRQF_NO_THREAD
for PREEMPT_RT systems.

A20R is the exception: its ISA cascade shares a line with the 53c710
SCSI controller, whose handler gets force-threaded and therefore
IRQF_ONESHOT. Handlers of a shared line must agree on IRQF_ONESHOT so
we must fall in line. There, keep the cascade threaded and use
generic_handle_irq_safe().

Fixes: c066a32a890c ("[MIPS] Support for several more SNI RM models.")
Fixes: 231a35d37293 ("[MIPS] RM: Collected changes")
Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/sni/a20r.c  | 4 ++++
 arch/mips/sni/irq.c   | 3 ++-
 arch/mips/sni/pcit.c  | 8 ++++----
 arch/mips/sni/rm200.c | 6 +++---
 4 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/arch/mips/sni/a20r.c b/arch/mips/sni/a20r.c
index eeeec18c420a..fa1de0cac66b 100644
--- a/arch/mips/sni/a20r.c
+++ b/arch/mips/sni/a20r.c
@@ -227,6 +227,10 @@ void __init sni_a20r_irq_init(void)
 		irq_set_chip_and_handler(i, &a20r_irq_type, handle_level_irq);
 	sni_hwint = a20r_hwint;
 	change_c0_status(ST0_IM, IE_IRQ0);
+	/*
+	 * This line is shared with the 53c710 SCSI controller. IRQF_NO_THREAD
+	 * would prevent sharing it with a handler that is force-threaded.
+	 */
 	if (request_irq(SNI_A20R_IRQ_BASE + 3, sni_isa_irq_handler,
 			IRQF_SHARED, "ISA", sni_isa_irq_handler))
 		pr_err("Failed to register ISA interrupt\n");
diff --git a/arch/mips/sni/irq.c b/arch/mips/sni/irq.c
index dec89afc9886..8f4385ccfdc9 100644
--- a/arch/mips/sni/irq.c
+++ b/arch/mips/sni/irq.c
@@ -35,7 +35,8 @@ irqreturn_t sni_isa_irq_handler(int dummy, void *p)
 	if (unlikely(irq < 0))
 		return IRQ_NONE;
 
-	generic_handle_irq(irq);
+	/* Force-threaded on A20R, see sni_a20r_irq_init() */
+	generic_handle_irq_safe(irq);
 	return IRQ_HANDLED;
 }
 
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

