Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138024;
	b=hmG617V6wpJ2i+vh+V9JhKU6hGxMrMIPF33u13idhyXkydtqbNmMD/V6J/9N3s8PwqKn
	 dE1EqqA0kAkgBy7Z0xp8MQXTwN7D/e2N0z17EII53vOISu0khqL0HhFztOt+0GSHQQRAj
	 0yNEbYR0Kc7qruTUIqfY0IfF2B8Ldz/4167Vw99z7H0x9Hl01S9OqNnzE4R25JXzsKUIZ
	 VCRt3p2DrTKgWQlu0PRQTng3PrvN0ba1YeXlSSP7qScbkrloDs6woYvIdDV002c2qZM4x
	 ScCOnAo87yzb8k9NefsMWg9EHl3ph4vaSxvrw9ZylM0qXIWpimf+iUnJZ7ZC7M55MqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138024;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=nrbBmZuqjpE+wOl0pNjdRU7Y/BTYd+jiJUMKuU8oqB0=;
	b=SW+5ToO0ZywKPGgoTQR9NHFzP0vBI/eDPhDn3NMQrDVsjuttwE74bS6tNGeYKQjomq7L
	 2v4afQGPLeXQZN0dkZi5bhWjAmsSMQS7o86d+mN0P/lamtFVKC6rtP5iYmWDYM68lKecY
	 MkiKlFa8zxmkwT1mhuJVdbHFItCCR8wCaEpxFknDlhi69eukmeP6WVR8Z+0CzGQt4CT5Q
	 z2z0YXBLwTByelqOuNU0yqDYJBxLzJTC1JfYJfuNYsNewKlbO3VYnRmNtuYp8iw0aAtu0
	 6P0SIloijTEmhobC3ixgda8YsNBGnzUEzUtpGXycw82RimL2F4HSMI40IMNRHzsmO4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mCXGuGtF;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1BE606A326
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 18:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1BE606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=mCXGuGtF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id CA8C5C0D61E;
	Thu, 24 Dec 2026 18:47:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 99B2C608A0;
	Thu, 24 Dec 2026 18:47:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B9C1611550169;
	Thu, 24 Dec 2026 19:46:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138019; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nrbBmZuqjpE+wOl0pNjdRU7Y/BTYd+jiJUMKuU8oqB0=;
	b=mCXGuGtFS9bdFu7QJCpwikGkLkEtTDPUCJgi0zI+f0jRhztOU90KVyC3ug68ssMIhn0Nl8
	HsmY0EN1+3m9ZTzV5vLSHWWWnttx6N+4mr0MNmsxJ0I2B8LgwqLLHbT7DmNTdGDdsjgZou
	4PehDKL2z3APeWXYtV23lhtcFbr2rGJYnlv5FsI5nhwf0jucRMYa5n/xNESetw9UEie4TN
	XaXTS14mjnWQmiwosCb0pDRadg12e3AdGYC8PHIKbOy6jUl5bmMMdFuBHwbGrxC02N0jwt
	7EmG9p5JMc2xf2dw7JDx7u3kgfjKFIQIc7iZscHPSqUPgdQqFn0c04IgXhGZWg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:39 +0100
Subject: [PATCH v2 09/33] MIPS: lantiq: irq: fix trigger type handling of
 external interrupts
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-9-be8ce9341ef3@bootlin.com>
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
 stable+noautosel@kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

If a an IRQ type is requested, then ltq_eiu_settype() gets called,
followed by ltq_startup_eiu_irq() which calls again ltq_eiu_settype()
but this time with an hardcoded value of IRQF_TRIGGER_LOW meaning the
initial type is lost.

Use the configured trigger type at startup, defaulting to low level,
and set the flow handler for level types as well.

Fixes: 26365625947f ("MIPS: lantiq: rework external irq code")
Cc: <stable+noautosel@kernel.org> # no one ever noticed
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-281667@kernel.org/
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/lantiq/irq.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/mips/lantiq/irq.c b/arch/mips/lantiq/irq.c
index 7a691397ac81..6d5a8aca8974 100644
--- a/arch/mips/lantiq/irq.c
+++ b/arch/mips/lantiq/irq.c
@@ -189,8 +189,8 @@ static int ltq_eiu_settype(struct irq_data *d, unsigned int type)
 				return -EINVAL;
 			}
 
-			if (edge)
-				irq_set_handler_locked(d, handle_edge_irq);
+			irq_set_handler_locked(d, edge ? handle_edge_irq :
+							 handle_level_irq);
 
 			raw_spin_lock_irqsave(&ltq_eiu_lock, flags);
 			ltq_eiu_w32((ltq_eiu_r32(LTQ_EIU_EXIN_C) &
@@ -205,13 +205,14 @@ static int ltq_eiu_settype(struct irq_data *d, unsigned int type)
 
 static unsigned int ltq_startup_eiu_irq(struct irq_data *d)
 {
+	unsigned int type = irqd_get_trigger_type(d);
 	int i;
 
 	ltq_enable_irq(d);
 	for (i = 0; i < exin_avail; i++) {
 		if (d->hwirq == ltq_eiu_irq[i]) {
 			/* by default we are low level triggered */
-			ltq_eiu_settype(d, IRQF_TRIGGER_LOW);
+			ltq_eiu_settype(d, type ?: IRQF_TRIGGER_LOW);
 			/* clear all pending */
 			ltq_eiu_w32(ltq_eiu_r32(LTQ_EIU_EXIN_INC) & ~BIT(i),
 				LTQ_EIU_EXIN_INC);

-- 
2.56.1

