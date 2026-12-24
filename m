Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138161;
	b=art//4NIlUlklbmMzvz7+TZiHuyipsFBqnw7tBYFn0CzmY5BziUEMiJPXK/2m6ZpgNWl
	 NiADPB6GNxaA0koL9XZ446QiMqKnhN/HiJA1AWhawrj8YBxfnHzsQnf/dTvX91w9Kn4b2
	 JIz2vmWld5yTdbQPi7jTC7aTaiRIiW+y6H6uHKPZZftfchIMev7uavU5rRJyY33TX9aDj
	 BBZverUlp6/MAnad20YnVDc5cy2KIlJr6JwiUSossivasA3jGyQskrV37rCQ3x9TEnPYv
	 j90CvZ5B7OlcUjgy0ZnTsN0jpZFjUQR837Olj2GcqPrAdkOS6y6+swTP/rsYwb2WfJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138161;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=YEXERnsu4nE1AkGpOcU6IfgAxVX71MgHuzGhTnm0Tb4=;
	b=452nwYoec2IJrqEG2bqIa/aOXkMp42THiIGFCiPeJef3dW7Vro41d9PYKSQAhWibrHfy
	 zdO78zXF5eEsrAT/rkaSYu9E0LACslMn8aGSH3Tz43O/WxJHKVc7trmCgWOmknuCIog/1
	 hbz8pH4e7gcv41cD7Nvl2jqbu8drj0TBaX34E4oHSzu0d8K4myackS9xp4zzBoKOkFwmA
	 suhJimCj4BNLzHiGCrQGa8I0PSlmfSQTmw3+qSslvhOVvFHBoccD3cUD85MujuGcx6TW8
	 wcVK/MB1ZWnCwYW1WsQuJgdSCr7YhkB3NzuOkunzPTyOyNfO7rfEPDlvIdkYIxpg+OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=s1lCFtcL;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFC6606A326
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 18:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFFC6606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=s1lCFtcL
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9C0FDC0D61E;
	Thu, 24 Dec 2026 18:49:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7491E608A0;
	Thu, 24 Dec 2026 18:49:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CB0171155015C;
	Thu, 24 Dec 2026 19:49:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138153; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YEXERnsu4nE1AkGpOcU6IfgAxVX71MgHuzGhTnm0Tb4=;
	b=s1lCFtcL0a3jiRmPG8n4QmVC6DTyiyz0WCdVT1Sq9ZzJATH7VZoRkbwgllhJuTpD4ijmQ9
	f56wO4wNFCvCSMGSKkdOsIKYzRgQb4FFOqUfYLadWj1KpnlKWRbwNF/cRvVH5GeCO+7plj
	HVDVdpdqyhwOjxeCF4UKT4rr4knYJmJrm39aj4DuZ9DIJuFV4qX0Oh7h6b7r3cMl/fFQoK
	kfIm6AuGtXPyhNFnfiqs0uUVUSXs+i93zJpL6tMlkibQ9L+8mvx2pBNGjX49qCPfWrZhS7
	ZeSJWCH4vR6DohmAar7BnftqgnoRzk4SQBcSumL9Xoqa/WieysOi4qCrJrijjw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:46:03 +0100
Subject: [PATCH v2 33/33] MIPS: Allow to enable PREEMPT_RT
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-33-be8ce9341ef3@bootlin.com>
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
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

MIPS meets all requirements in
Documentation/core-api/real-time/architecture-porting.rst:

 - IRQ_FORCED_THREADING, with clockevent, PMU and IPI interrupts kept in
   hard irq context.
 - Kernel preemption.
 - POSIX CPU timers expire in task context.
 - Soft interrupts do not run on a separate stack.
 - No FPU or MSA use by the kernel itself.
 - Exception handlers enable irqs before sending signals.
 - Locks taken in hard irq context are raw spinlocks.

Allow to enable PREEMPT_RT, except with:

 - MACH_DECSTATION: rtc_lock, a spinlock_t shared with other drivers, is
   taken in the DS1287 clockevent callbacks.
 - PCI_LANTIQ: ebu_lock, a spinlock_t shared with other drivers, is taken
   with irqs disabled in the PCI configuration space accessors.
 - SGI_IP22 and SGI_IP28: the bus error interrupt sends SIGBUS from hard
   irq context.

Lazy preemption is not supported yet, as MIPS does not use the generic
entry code.

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index b87def49930f..afddc38abeba 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -26,6 +26,7 @@ config MIPS
 	select ARCH_USE_QUEUED_RWLOCKS
 	select ARCH_USE_QUEUED_SPINLOCKS
 	select ARCH_SUPPORTS_HUGETLBFS if CPU_SUPPORTS_HUGEPAGES
+	select ARCH_SUPPORTS_RT if !MACH_DECSTATION && !PCI_LANTIQ && !SGI_IP22 && !SGI_IP28
 	select ARCH_WANT_DEFAULT_TOPDOWN_MMAP_LAYOUT if MMU
 	select ARCH_WANT_IPC_PARSE_VERSION
 	select ARCH_WANT_LD_ORPHAN_WARN

-- 
2.56.1

