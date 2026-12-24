Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138122;
	b=TXLvS6QWOIma2qU54OyUx5+n/iK4/hiHmvATYxQpUDvW06tkg3z86n79ony4+q8DUFho
	 3dNi4wOLnNokdssFbqJvhVpoxqIWLhKBzcuROqQxIvJ9a9XaHFmBHbaINkszn10XrFkie
	 6/+eq7EH+5rlvD8ywEiht1A4JcWcOPoPPrZipqhfROaRNEwt5IlS9bkSVGlNxXb+EONKe
	 mL5odAnGXbI+YXIGcA/xzXs8UjPQfWLHA42oweesiy1fD00sV+BWAJBsOdrYdFfUxQRC1
	 A5Lh0nWb2tDoW3F49VZXIR7kYTiBFNT550PdkRnauUucqvfATCmH3Ezvvaq42OzhBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138122;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=LIdEWb9odtAytzXALLRJo5CyuO/h0E4G2J6BASzJTDY=;
	b=wjoPBZiimkKIJn/6s0IXJ9q6d3ALgFJs3MBSv70vquQsI5FgSDKeITNcHpaXbBDbk9R/
	 ViHomZrgIO5IQhOgGeVjLJqg+rf5XKWGgeE2U94B7VLiMF0JN89KeXcu1hmxySDm6RMa8
	 Nsvwut8a3uw1U/EUKFA2ZOUIrZJ+ZbbsuiPj0J2S99Q8qjZOspwmEeXGO8DpG4a2C8fF+
	 RTpkCHDZolONGfILd4yAL6pv0KpZlgXPU6vvuprcqaka8GOonFc8pM2911Wa4jjbTKhIc
	 siXsjURFhXHKKQKy/hAQidlv2o32VCGgJ1+x+rf4n4U+T80dD6mn59/DtiS6NjGrrqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WoCfD81i;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AAE606A327
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 18:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29AAE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WoCfD81i
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id DBE8D1A1BEF;
	Thu, 24 Dec 2026 18:48:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A559B608A0;
	Thu, 24 Dec 2026 18:48:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6081A1155016D;
	Thu, 24 Dec 2026 19:48:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138117; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=LIdEWb9odtAytzXALLRJo5CyuO/h0E4G2J6BASzJTDY=;
	b=WoCfD81ih2QunPKxnbzOYNjgfqoxmroUorlkDrrTot7Xz5X1sDes1uUhgi/Lo8ybiYlWua
	O1+vsZxARnCBv1KgM28vkk5DUmdfJen+j2FMnAGWRug2PsAc1FST9M4dGd3H1Of8SsCll7
	aXudKLElrFtewoHILwXFcUPRu3QZJJBUq9ePY+xpbJX2flZC9A/9sYSNeC/IyqTOzTGDVD
	TAu5orjXl9t5z0Hj2vrno9N0238NFqVrJqLowrnOWFhFCfp9Ik2pIxYliBbtFWTggjgIZr
	dOgprIuG4PnqNwoFe5AoOdKIQMOzuJFXitj0e0gzXxoMe7XKtGRdfaqZNaL1kA==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:56 +0100
Subject: [PATCH v2 26/33] MIPS: ath25: mark the AHB error interrupts
 IRQF_NO_THREAD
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-26-be8ce9341ef3@bootlin.com>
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
 stable+noautosel@kernel.org, Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The AR2315 and AR5312 AHB error interrupts are requested from
arch_init_irq(), before kthreadd exists. With forced irq threading,
creating their irq threads dereferences a NULL kthreadd_task.

Request them with IRQF_NO_THREAD. Handlers only access registers, print
and restart the machine.

Fixes: 1753e74ed8fa ("MIPS: ath25: add interrupts handling routines")
Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/ath25/ar2315.c | 4 ++--
 arch/mips/ath25/ar5312.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/mips/ath25/ar2315.c b/arch/mips/ath25/ar2315.c
index e8c38aaf46a2..d3c35f375533 100644
--- a/arch/mips/ath25/ar2315.c
+++ b/arch/mips/ath25/ar2315.c
@@ -155,8 +155,8 @@ void __init ar2315_arch_init_irq(void)
 		panic("Failed to add IRQ domain");
 
 	irq = irq_create_mapping(domain, AR2315_MISC_IRQ_AHB);
-	if (request_irq(irq, ar2315_ahb_err_handler, 0, "ar2315-ahb-error",
-			NULL))
+	if (request_irq(irq, ar2315_ahb_err_handler, IRQF_NO_THREAD,
+			"ar2315-ahb-error", NULL))
 		pr_err("Failed to register ar2315-ahb-error interrupt\n");
 
 	irq_set_chained_handler_and_data(AR2315_IRQ_MISC,
diff --git a/arch/mips/ath25/ar5312.c b/arch/mips/ath25/ar5312.c
index 4a1d874be766..0bb286df9d99 100644
--- a/arch/mips/ath25/ar5312.c
+++ b/arch/mips/ath25/ar5312.c
@@ -149,8 +149,8 @@ void __init ar5312_arch_init_irq(void)
 		panic("Failed to add IRQ domain");
 
 	irq = irq_create_mapping(domain, AR5312_MISC_IRQ_AHB_PROC);
-	if (request_irq(irq, ar5312_ahb_err_handler, 0, "ar5312-ahb-error",
-			NULL))
+	if (request_irq(irq, ar5312_ahb_err_handler, IRQF_NO_THREAD,
+			"ar5312-ahb-error", NULL))
 		pr_err("Failed to register ar5312-ahb-error interrupt\n");
 
 	irq_set_chained_handler_and_data(AR5312_IRQ_MISC,

-- 
2.56.1

