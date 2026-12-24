Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138005;
	b=Uwuwc8MLfOvp0a/LjLBBt7qGij8PrQpMdC+d3AMDReWPBpLCpSfmbtfCwXv/IQPHpCT5
	 aqKF7F2eujWW0iaFHSON144QeHe5joA8t2A9wIqImXR6iAVIdqPRHHIbB71NflYuV1IuY
	 cIc0HFi5RNAaL+UzZKZFTPN7xN+TAwt9kMGyZU7o5xJpACLMzoHqYQ7uanJQhgaqKZYpq
	 ptKKyE/SIhVz2ESkyyZNgHHgBAMFjxNJRC8+6iCnjcpcY842owoEzSCdBtpaTiUwoEoXp
	 dClV/p2uPg6yM2cLoorhj+a4Ef8RKd7c0kGibF9t7dhsETnJwaBYz793ZouYXY+uwvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138005;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ToSzjBULqHn7zeVWenh1bpPgOL7LuxPRrH1zMWftkhQ=;
	b=xQJ2Q4flTYA98GEbd+fbFAjuZ6f3RdD+f4SugxMi/aGx7GUoevdvdC5zLiW0nYZB82o/
	 UbsHR7oUNBONI9QCTB69/KwTemJkZm+JfNZyTbYv9nDQadS5TGXBiuqjNhnDx8NwhJU/Y
	 e7W2CEzw4gVIUZskjLeSoPjaYVh4h0AueG6sikwiIZHbVlogmQTiNmsAfjF01ng8M68Sc
	 4eKroJYdtKg6mSCnwT4UlpMxakmZviuhDwwL0lUNsIqbY4kqIz7LdLSpujSpkJ4lwhOo/
	 4aIA3BJLXJGLI71Lkb2Z+1kX5pNEdN6f9PmRiwrj8ZW3XiJgJap+OeE1FTFFDeONXzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=REchrjTw;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2628606A324;
	Thu, 24 Dec 2026 18:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2628606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=REchrjTw
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 93D3DC0D61E;
	Thu, 24 Dec 2026 18:46:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7298A608A0;
	Thu, 24 Dec 2026 18:46:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F0ADC1155015C;
	Thu, 24 Dec 2026 19:46:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798137997; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ToSzjBULqHn7zeVWenh1bpPgOL7LuxPRrH1zMWftkhQ=;
	b=REchrjTwjM51Wl6lbO0bQzpsnURqGQItB7vkZ1Cx6Jzu5f8Ig+jLkfvo77xvpatzZ6bED+
	7A1+HL2plnB9tM6VsFhm11FBRSAVEh4tonecP4sZNB7bLhTua1AFvVXJOBeY9iINQAvhxw
	DmEDuboPAr9cqsEzL1nDiw56UP9PDgQ1iEu4aQzIuXYlkSNgTY3vmcTo/qRWOdBk5/arg+
	Y2+OIbXb2/4dk1tIHOtjYnelhfAMHBPHzYoeTdwtGNYdeD0e6OdUktDiycfZ7nw/xga5Z5
	QCA0Oz0/SrGSshgjGveRhRQKj0803HomGmsXes9nUB0bMFA04dlAO/Mwcu1Wsw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:36 +0100
Subject: [PATCH v2 06/33] MIPS: BCM63XX: make the interrupt controller
 locks raw spinlocks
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-6-be8ce9341ef3@bootlin.com>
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
 Jonas Gorski <jonas.gorski@gmail.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

ipic_lock and epic_lock protect the internal and external interrupt
controller registers, shared between the low-level interrupt dispatch
code, in hard interrupt context, and the irq_chip callbacks, called
with irqs off.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using raw spinlocks. Critical sections are tiny: they access
a few registers.

Cc: Jonas Gorski <jonas.gorski@gmail.com>
Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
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

