Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138014;
	b=xuvIxBXq24Q2+wu2KiaZa2UvFCFyxfYg/6CUsdxQpDcLoajfsceS74yPZaCa8IqflFfN
	 RgRk9Un8B34VHCWgjqGUFZmeROpWM9Ev7eWvb8oeAg9MfZsNj2qnmMAlFEeXXOLINN7qx
	 SkOd4PXb4aYd3BDzSYJpT/vdRg5sk6fEBVhEMU+F8ZMImBU+t1043XCqBkf7ncD7j0ma6
	 ZRYYSPIigGFMklT6DVIIAcugYWOqVvcDMTCZ+95EoW9nn8IXWX/Q7vLUETkkw9+Z3lSAS
	 a4oT1G7qrH1hHPEptPMoIeDaO05uvPj1872kcYq0Nd0ojQbX//qnkRYgrkTv//egEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138014;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=8h9cV643GYbrCAWaPq08pSu/DrC1nKaliKUg5qBzWUk=;
	b=nTPNrR6ucDw4fH8ayZrzDfFblorbWf/Ww0AD+o3WanjjmdI+zMQkml5ZM+sQKD159Fdn
	 uwowljen/3ArxEBgrYFrHeLJaOUrcJnve3XrjkKDSRcUJzG3NMqmzf/IJ9RzzM1aP2ccl
	 be7rQtnRi+6Us6jlY4kdDWCxEWWR4BEhla17V+2FCql7WbmExEzIJ5Lq/ryKFS4TmWEiC
	 t+D3kwNhs3W7U1C/S6qoZS8EROtY9IjFDuDUjJBZ309EwFVTFKLOslKFqZ01evvF1w/Fk
	 x+O5/55qOyRM6lWKJqRYzQsgyWNM5LdcLEiDalBXi+lL+JenjTDM8wi3rpsbBzuxg6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GKPrDBsT;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294E6606A31F;
	Thu, 24 Dec 2026 18:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GKPrDBsT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E3153C0D61E;
	Thu, 24 Dec 2026 18:46:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BFD9F608A0;
	Thu, 24 Dec 2026 18:46:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1DE701155016A;
	Thu, 24 Dec 2026 19:46:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138007; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8h9cV643GYbrCAWaPq08pSu/DrC1nKaliKUg5qBzWUk=;
	b=GKPrDBsTIn/I2RvIi45a4FwdF3Ndyt0T2WesMId2NZLoeKUhijqDHJ1TuaxWLAhUaV/eq6
	Ol8bNm+VDPHWJUrF14OROqXUqXnzcyNr1kfYFoZ06grJZLoxaT7dRuLi5UMosN6kRvrXVQ
	yoKkDpeHsvffsu3ODnX/TYi85FxUJszWDuL0hUABQLoBT/9wQdhcBR2xwWMC4F2uR9ds0a
	gf/11NOhbvK6TRyRSLs5zikjk94qqYL9tOFqXF5W9taI/vMNqANTRMLx9eeVn7TdBLg95Y
	EZyLNgzthNflbmL6VLBi/+gsOmKq+c57eDx1C+RwgNb47mczxc4jWwhW8wWGYQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:37 +0100
Subject: [PATCH v2 07/33] MIPS: lantiq: irq: fix irq_set_handler API misuse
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-7-be8ce9341ef3@bootlin.com>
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

Fix two bugs (with one stone):

 - irq_desc is held but calling irq_set_handler() grabs it again, so we
   risk a deadlock if both numbers are the same.

   Fix by replacing irq_set_handler() by irq_set_handler_locked().

 - ltq_eiu_settype() calls irq_set_handler() with a hw irq number, while
   it expects a Linux irq number. If they differ, the handler of
   another irq is changed.

   Again using irq_set_handler_locked() helps us here because it takes
   the struct irq_data pointer.

This bug has *not* been reproduced. Being a good citizen here and fixing
it while we touch IRQ and locking code in arch/mips/.

Fixes: 26365625947f ("MIPS: lantiq: rework external irq code")
Cc: <stable+noautosel@kernel.org> # no one ever noticed
Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/lantiq/irq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/lantiq/irq.c b/arch/mips/lantiq/irq.c
index 961c55933a6d..f54735653c6f 100644
--- a/arch/mips/lantiq/irq.c
+++ b/arch/mips/lantiq/irq.c
@@ -190,7 +190,7 @@ static int ltq_eiu_settype(struct irq_data *d, unsigned int type)
 			}
 
 			if (edge)
-				irq_set_handler(d->hwirq, handle_edge_irq);
+				irq_set_handler_locked(d, handle_edge_irq);
 
 			spin_lock_irqsave(&ltq_eiu_lock, flags);
 			ltq_eiu_w32((ltq_eiu_r32(LTQ_EIU_EXIN_C) &

-- 
2.56.1

