Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138113;
	b=ZJH8hq//K8+1C88vSZ/5aSKaU7IbDHgY2j6MMpX/sxInZK3q0+EarFdx3M2OljnyWoi7
	 Rzf3XXJyT8kHZQnbcLYolX7KSq2t3WZz2FeYTR+rAzHwZ1h/eCam5RdcyDgNGhMsab3Zi
	 yF/9q6QqpJkbdOAaBud9tOA+5YV396+TeX3Of5AHDqpNsIQUCMInq+rwqhBTMj99MOMxA
	 qQErftQe1L+kgzHSVhHEQie/dPY3rYntyy2EKd2bAYTUtcILfmnvePVmPFB5MucvmPuEf
	 A5QOjtTJobgw/a8UfIbYlhp/IAWP01Cj38y9OU60hhhSCQjISdpiW7qCUVyeGRV5KPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138113;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=5BsFRt/naZpe+HEF2XhQCLoQgBJDc1dvzENXCJ5L+qM=;
	b=4pXmfB6Kk5KlT7yx8IRNgZQmWYAwJJIO9BCVAkAvHzA4khFzT4kgbMmSq5zU2m64co+/
	 JpKS/SmX3xQ1sk4QNnaH1qmYRRLUWnbuOPzsx/872r8Vzc4lshCDzXiiZ1vzGgRqEYHB6
	 sJp1d9k/qR3p8w9XOomXRu7u6O6I98KDhsGBzxFs7cYDM/tpplt+WjNHezHPl1TtqR1Yg
	 +N+Fbus4cpqWs41CznnNSR6pH3RmEw61gc6VgxRdb1xkPsrRazUGA0krhsjqgc0Qy4bfy
	 +ytY+mDficf2fLAq5YNOQkYM+Bw/QQ/ac+Va0KaCQtFoyvphGCl9jlCmyg4nFGln+jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ijaGXQjA;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162E3606A68E;
	Thu, 24 Dec 2026 18:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162E3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ijaGXQjA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BA4EA4E41A97;
	Thu, 24 Dec 2026 18:48:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7C5CD608A0;
	Thu, 24 Dec 2026 18:48:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2906811550168;
	Thu, 24 Dec 2026 19:48:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138108; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=5BsFRt/naZpe+HEF2XhQCLoQgBJDc1dvzENXCJ5L+qM=;
	b=ijaGXQjAEgUTnnMg9DtaOfKdIjPRQOchoPhqyUtrsbcLenHGHx/0Vs6VbLhS0n7E638Soi
	5zunj7h/t731S3NYr56neQKYrPeeiByeAmEbMsHRGWqpCnlpNBYc/PanQFoxtvwcApLSlc
	9o+XfotTjBkfqsc25zxw6kd1sth3id0NqJePStC3yMcW4voMP190PfYAAVkaTjfL7LUebm
	6rhaaV1O45cv0RnbcmGmB5PJSfN1GMSj5KWMUMNM9V0fdMuPwZqFIzD+OF/OfoT+fV8Y7J
	TlmhKaZZ4ofsumwCYoJUGD1PSEJ99GGE/XgT8+t4usxpV4vriL4/eNBhAKa53A==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:54 +0100
Subject: [PATCH v2 24/33] MIPS: SGI-IP32: mark the CRIME error interrupts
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-24-be8ce9341ef3@bootlin.com>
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

The CRIME memory and CPU error interrupts are requested from
arch_init_irq(), before kthreadd exists. With forced irq threading,
creating their irq threads dereferences a NULL kthreadd_task.

Request them with IRQF_NO_THREAD. Handlers only access registers, print
and panic.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: <stable+noautosel@kernel.org> # MIPS doesn't support PREEMPT_RT yet
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/sgi-ip32/ip32-irq.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/mips/sgi-ip32/ip32-irq.c b/arch/mips/sgi-ip32/ip32-irq.c
index b9c72af481ed..6789b4434bc9 100644
--- a/arch/mips/sgi-ip32/ip32-irq.c
+++ b/arch/mips/sgi-ip32/ip32-irq.c
@@ -446,10 +446,10 @@ void __init arch_init_irq(void)
 			break;
 		}
 	}
-	if (request_irq(CRIME_MEMERR_IRQ, crime_memerr_intr, 0,
+	if (request_irq(CRIME_MEMERR_IRQ, crime_memerr_intr, IRQF_NO_THREAD,
 			"CRIME memory error", NULL))
 		pr_err("Failed to register CRIME memory error interrupt\n");
-	if (request_irq(CRIME_CPUERR_IRQ, crime_cpuerr_intr, 0,
+	if (request_irq(CRIME_CPUERR_IRQ, crime_cpuerr_intr, IRQF_NO_THREAD,
 			"CRIME CPU error", NULL))
 		pr_err("Failed to register CRIME CPU error interrupt\n");
 

-- 
2.56.1

