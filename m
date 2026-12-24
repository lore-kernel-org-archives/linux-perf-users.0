Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138108;
	b=WKQSbXr7rX7LbZTvZ5TJhjJ7M2WzwUqePN4SfSnUkkgfB9Ln7vLnglpY0KA0Ks08t2Vc
	 Ay+m1votw6X951Q+F6uj6WnSXU3fdgTz0B0iQMd8eeCUTKUpAVHsukql5QRf180ARBFZk
	 zQ215LGcm3G8gTcr7SSKuNVCCNbE3oFEiqwxW1b3LRwilALAL2QD0aXVJojVlmKI4kr5q
	 6AXBVNb5RFEeorAIbD2/PBQJ1IVh3QjQMJpBltlOJr/fUASTgLpUGOkblCWgD3gwLHMT+
	 CqAwfQydEV9XGJAwiRcnaz0dKleYQYPDRr/FZwdtt9Rc71iS3l7ps10fkBgZ44Hqk2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138108;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=JcM3/czAuFVIurkqTD49FtbOAFkyLuUMX2tNFcJsjBE=;
	b=5RafSVf1SlleMJtGGEAEjr304n8m7iPbq9pF4koM7rSlBDavhUT5uOLLNghhLAi8xTwF
	 xB55vSweJb6+M7ktn/4znpeDMD5/KNS4EhF/5EGOWZrkv0YuD4yfUlpjFDeJoQZu374AZ
	 GRlpK1uSJhGnW/2PQXTVHcnAa0x+fGA0yKstGMBdVZVGs4nwn6OJzWJ+dVHDdmbiVvv8x
	 xYyc0o0GdSUdYY7aOHkZ29/eGRnssqF/ulGGDJ7kHEQqyaNocVrt0/QnsNYH38y28SaSj
	 NHm9VCqU6OkpZefhXp5X/M6BOKZcu61gL+kl3vRL1IiNmYKJhWQBjyq10BKIsgQ9fkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RQC12Rw+;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A38606A695;
	Thu, 24 Dec 2026 18:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A38606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RQC12Rw+
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 00ED14E41A97;
	Thu, 24 Dec 2026 18:48:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C0C89608A0;
	Thu, 24 Dec 2026 18:48:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3C8621155015C;
	Thu, 24 Dec 2026 19:48:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138103; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=JcM3/czAuFVIurkqTD49FtbOAFkyLuUMX2tNFcJsjBE=;
	b=RQC12Rw+0Zyy7XJcv67G4fVNpBEELCReuqVDXTc3Kt3JiDlS3UMCeW3uMwmv1sfIYwlOkX
	qXUWkWyuAlPGu8EZaZB4nmfrMiamsnWj3N+n4vhSpntSpwfYqz7RIZW3o+lViJgPJqzJWp
	IoZMNrAUoUCMY5DupYKd+h7SnbBMLwOF4B8QWSvadQAquegDEwP1QLMNpdqRqC8PZ2bObi
	+/5/c9L4zkVHAD8rmb8Eye9Ehtbw+zOY9hD+g/d+vMF5+m1JU9y8OXmGNSs0z6/eo7CXdG
	gNn3n3p9WSw08i8yS5i2ymEpzibYTHR3EivdQzqVCjww60W2jW2+makbZWFtWg==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:53 +0100
Subject: [PATCH v2 23/33] MIPS: TXx9: fix the i8259 cascade interrupt with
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-23-be8ce9341ef3@bootlin.com>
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

i8259_interrupt() demultiplexes the PCI-ISA bridge i8259 interrupts and
calls generic_handle_irq() on the pending ISA interrupt. That type of
irq demultiplexing was designed to be done in hard irq context, which
needs to be explicitly requested using IRQF_NO_THREAD for PREEMPT_RT
systems.

But IRQF_NO_THREAD is not an option: the interrupt is a shared PCI INTA
line, and handlers of a shared line must agree on IRQF_ONESHOT, which
forced threading sets on the other handlers. Disable irqs around both
i8259_irq() and generic_handle_irq() instead: i8259_irq() takes
i8259A_lock, which is also taken from hard irq context, and the
interrupt it acknowledges must be handled before irqs get enabled again.

Fixes: 89d63fe17952 ("[MIPS] TXx9: Reorganize PCI code")
Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/txx9/generic/pci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/txx9/generic/pci.c b/arch/mips/txx9/generic/pci.c
index a52082878e8c..a6324ca8eddb 100644
--- a/arch/mips/txx9/generic/pci.c
+++ b/arch/mips/txx9/generic/pci.c
@@ -245,6 +245,8 @@ static irqreturn_t i8259_interrupt(int irq, void *dev_id)
 {
 	int isairq;
 
+	guard(irqsave)();
+
 	isairq = i8259_irq();
 	if (unlikely(isairq <= I8259A_IRQ_BASE))
 		return IRQ_NONE;

-- 
2.56.1

