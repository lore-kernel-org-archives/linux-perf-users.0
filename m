Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626671;
	b=eKKoDynIcz9QfG8QfZymMbDDtfj6W9GY1hoQjYh1C0tSMNoIHQyqMoObizEyKanOkCm+
	 cnNeGhUl5f4HXs1Ff9ygoQ03EQTZzR3Yf3M+2PrgsdPXrP6XynuH8BhlJi2jgkaSm6ZSY
	 QaAtLN89/vcxi+6C3Xz/786lz0SOEc3qGdEb09IbNR9M3gRpoptyIu3V5ZwigwSiJVaHr
	 FzEviZylFJcdSyjguQzlmI9mKkI2+vL6rdGQUxbKhV5GwsE7VffXrlmndY1psJ9n5K44p
	 DLfolfZPdfzg/zrtvefZ6H01ymIdbKcVMLS2pf/35XjBGN4wfJbNgdCeWC3MujYv6iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626671;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=qj7gRvYc8n7rpSDSlbD+Gr2J7ilzEv5NpOovuaYPKvc=;
	b=yPXrYm1FaZczG540GqMhiDDLOROF100Prw8Ne9au3HNrti+YDLOSrCawrtMG5ta6Fa+j
	 uL17CF1ZYcFjEd10BPlZfHjUV8xjl5yUfEFX1OPGNnLHhz76lIpnEQSTVulkQOgmEk/bR
	 8E2Tid2xRPyTfMk/Pvb4Wkt0nZJ61IZoXvomZuxKBDMmwZPrdlSvOKnMkln3Gy+UZd+c8
	 fU9JuBmy/ImAyl9DM5IbuPY55qtdvMlnCtoE/BWrf6yARdbCbOtImp8sKlNO7PGRGmtnf
	 M5azmb3XR33nhwQ/whKerpTJP3n77s/pk+N3dsI+kUpzPunbTvaVSsif2ervIhL9IBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=W9J3xIpR;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445AF606A32D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 20:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=W9J3xIpR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id DD93B1A1B18;
	Fri, 18 Dec 2026 20:44:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE4CF6044E;
	Fri, 18 Dec 2026 20:44:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A30AC103C1AF3;
	Fri, 18 Dec 2026 21:44:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797626662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qj7gRvYc8n7rpSDSlbD+Gr2J7ilzEv5NpOovuaYPKvc=;
	b=W9J3xIpR7N2WFCGax3Y9B+g574WMPj3wJ9Cb1YObhSbsZKHzYapVGGiF/KRtYmQfNH/l7W
	o7RxosUc5OARf8KTDmVCg1+yCQkUIFuAfyhgifvy3e8QJy++QPwHrkgR7CMYZVGpUmbsP1
	NSWGZFTEJwj9g1Ar0vfV1oTNLgBjKVEz3n4TP6jC6k7ZW8mAton9Db3JWGrFeYockCcdxt
	lSKdgqTeszreN1onqIIDmwQ/hditLA8AYQvsaL69BlOfctpsj2OHid+UvfxQGSafXDUUxn
	/W4Ytp95dfxht3sztNGcX1zVkC5vTCgEAben5fofBtxTnMEAq/ViMSqoDSFmCQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 21:42:58 +0100
Subject: [PATCH 06/21] MIPS: BCM63XX: make the interrupt controller locks
 raw spinlocks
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
Message-Id: <20261218-rt-mips-preempt-rt-v1-6-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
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
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

ipic_lock and epic_lock protect the internal and external interrupt
controller registers, shared between the low-level interrupt dispatch
code, in hard interrupt context, and the irq_chip callbacks, called
with irqs off.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using raw spinlocks. Critical sections are tiny: they access
a few registers.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/bcm63xx/irq.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/arch/mips/bcm63xx/irq.c b/arch/mips/bcm63xx/irq.c
index 6240a8f88ea3..5fd20974dda7 100644
--- a/arch/mips/bcm63xx/irq.c
+++ b/arch/mips/bcm63xx/irq.c
@@ -20,8 +20,8 @@
 #include <bcm63xx_irq.h>
 
 
-static DEFINE_SPINLOCK(ipic_lock);
-static DEFINE_SPINLOCK(epic_lock);
+static DEFINE_RAW_SPINLOCK(ipic_lock);
+static DEFINE_RAW_SPINLOCK(epic_lock);
 
 static u32 irq_stat_addr[2];
 static u32 irq_mask_addr[2];
@@ -82,7 +82,7 @@ static void __dispatch_internal_##width(int cpu)			\
 	unsigned long flags;						\
 									\
 	/* read registers in reverse order */				\
-	spin_lock_irqsave(&ipic_lock, flags);				\
+	raw_spin_lock_irqsave(&ipic_lock, flags);			\
 	for (src = 0, tgt = (width / 32); src < (width / 32); src++) {	\
 		u32 val;						\
 									\
@@ -93,7 +93,7 @@ static void __dispatch_internal_##width(int cpu)			\
 		if (val)						\
 			irqs_pending = true;				\
 	}								\
-	spin_unlock_irqrestore(&ipic_lock, flags);			\
+	raw_spin_unlock_irqrestore(&ipic_lock, flags);			\
 									\
 	if (!irqs_pending)						\
 		return;							\
@@ -118,7 +118,7 @@ static void __internal_irq_mask_##width(struct irq_data *d)		\
 	unsigned long flags;						\
 	int cpu;							\
 									\
-	spin_lock_irqsave(&ipic_lock, flags);				\
+	raw_spin_lock_irqsave(&ipic_lock, flags);			\
 	for_each_present_cpu(cpu) {					\
 		if (!irq_mask_addr[cpu])				\
 			break;						\
@@ -127,7 +127,7 @@ static void __internal_irq_mask_##width(struct irq_data *d)		\
 		val &= ~(1 << bit);					\
 		bcm_writel(val, irq_mask_addr[cpu] + reg * sizeof(u32));\
 	}								\
-	spin_unlock_irqrestore(&ipic_lock, flags);			\
+	raw_spin_unlock_irqrestore(&ipic_lock, flags);			\
 }									\
 									\
 static void __internal_irq_unmask_##width(struct irq_data *d,		\
@@ -140,7 +140,7 @@ static void __internal_irq_unmask_##width(struct irq_data *d,		\
 	unsigned long flags;						\
 	int cpu;							\
 									\
-	spin_lock_irqsave(&ipic_lock, flags);				\
+	raw_spin_lock_irqsave(&ipic_lock, flags);			\
 	for_each_present_cpu(cpu) {					\
 		if (!irq_mask_addr[cpu])				\
 			break;						\
@@ -152,7 +152,7 @@ static void __internal_irq_unmask_##width(struct irq_data *d,		\
 			val &= ~(1 << bit);				\
 		bcm_writel(val, irq_mask_addr[cpu] + reg * sizeof(u32));\
 	}								\
-	spin_unlock_irqrestore(&ipic_lock, flags);			\
+	raw_spin_unlock_irqrestore(&ipic_lock, flags);			\
 }
 
 BUILD_IPIC_INTERNAL(32);
@@ -217,7 +217,7 @@ static void bcm63xx_external_irq_mask(struct irq_data *d)
 	unsigned long flags;
 
 	regaddr = get_ext_irq_perf_reg(irq);
-	spin_lock_irqsave(&epic_lock, flags);
+	raw_spin_lock_irqsave(&epic_lock, flags);
 	reg = bcm_perf_readl(regaddr);
 
 	if (BCMCPU_IS_6348())
@@ -226,7 +226,7 @@ static void bcm63xx_external_irq_mask(struct irq_data *d)
 		reg &= ~EXTIRQ_CFG_MASK(irq % 4);
 
 	bcm_perf_writel(reg, regaddr);
-	spin_unlock_irqrestore(&epic_lock, flags);
+	raw_spin_unlock_irqrestore(&epic_lock, flags);
 
 	if (is_ext_irq_cascaded)
 		internal_irq_mask(irq_get_irq_data(irq + ext_irq_start));
@@ -239,7 +239,7 @@ static void bcm63xx_external_irq_unmask(struct irq_data *d)
 	unsigned long flags;
 
 	regaddr = get_ext_irq_perf_reg(irq);
-	spin_lock_irqsave(&epic_lock, flags);
+	raw_spin_lock_irqsave(&epic_lock, flags);
 	reg = bcm_perf_readl(regaddr);
 
 	if (BCMCPU_IS_6348())
@@ -248,7 +248,7 @@ static void bcm63xx_external_irq_unmask(struct irq_data *d)
 		reg |= EXTIRQ_CFG_MASK(irq % 4);
 
 	bcm_perf_writel(reg, regaddr);
-	spin_unlock_irqrestore(&epic_lock, flags);
+	raw_spin_unlock_irqrestore(&epic_lock, flags);
 
 	if (is_ext_irq_cascaded)
 		internal_irq_unmask(irq_get_irq_data(irq + ext_irq_start),
@@ -262,7 +262,7 @@ static void bcm63xx_external_irq_clear(struct irq_data *d)
 	unsigned long flags;
 
 	regaddr = get_ext_irq_perf_reg(irq);
-	spin_lock_irqsave(&epic_lock, flags);
+	raw_spin_lock_irqsave(&epic_lock, flags);
 	reg = bcm_perf_readl(regaddr);
 
 	if (BCMCPU_IS_6348())
@@ -271,7 +271,7 @@ static void bcm63xx_external_irq_clear(struct irq_data *d)
 		reg |= EXTIRQ_CFG_CLEAR(irq % 4);
 
 	bcm_perf_writel(reg, regaddr);
-	spin_unlock_irqrestore(&epic_lock, flags);
+	raw_spin_unlock_irqrestore(&epic_lock, flags);
 }
 
 static int bcm63xx_external_irq_set_type(struct irq_data *d,
@@ -315,7 +315,7 @@ static int bcm63xx_external_irq_set_type(struct irq_data *d,
 	}
 
 	regaddr = get_ext_irq_perf_reg(irq);
-	spin_lock_irqsave(&epic_lock, flags);
+	raw_spin_lock_irqsave(&epic_lock, flags);
 	reg = bcm_perf_readl(regaddr);
 	irq %= 4;
 
@@ -360,7 +360,7 @@ static int bcm63xx_external_irq_set_type(struct irq_data *d,
 	}
 
 	bcm_perf_writel(reg, regaddr);
-	spin_unlock_irqrestore(&epic_lock, flags);
+	raw_spin_unlock_irqrestore(&epic_lock, flags);
 
 	irqd_set_trigger_type(d, flow_type);
 	if (flow_type & (IRQ_TYPE_LEVEL_LOW | IRQ_TYPE_LEVEL_HIGH))

-- 
2.56.1

