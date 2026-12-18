Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626704;
	b=4OHhr9eCvspGiEYfSt2o6D5mkRKInnco5yWcCS0mZNWSxnlnGYj5EvrKUCruBT1DWrBd
	 lXrX+zTingMmbEpq34kVt8z45gC1CG06rZjzG1DDWzO5YPNONLZHE2BAWdKVBFupjMty0
	 z8+TJR9mFbck8zFxOT2Mo+hPr6alXkQcI828NM0BNGlaCU+PaP4PWHDtmGkCBjMYr+nvF
	 kzjfANzCVH4jfAM7dWWz0LEDBYPh3iJnKHMSYqBWPMioNHSC1TZJe5R3Z+DPmvKaWKncU
	 PfEwfAu9l666b0uXxPLuAOEW/4iBGkDWAYyadBzzpHTlUI85wDQ6KJGSnwL0JuuHwvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626704;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=0UFMB7vg/psQFsaUqatu+p4JUydPFKSbhFHb54QwN7g=;
	b=h/RctvlrrN8iJrpgKCoV8zVnAFYC+5CWY8H3b2EtaspmZ5SOJG4hc3s6lqJoYCxjsdGv
	 nOQTLVIGqGcFbdtPCtS0T8VZkddydEqDqnnVXySElxSm05oX9u7f+ee84OM5mRpqxGpv2
	 O7r3iHXCzBsDEcsUcbXp4RTF8bN8CMrYxUIE9fHAoHpmchqTJTUQ2/BTqjYGHdqHawo3Z
	 GlmjSp5iQrH9alsgzlI2j4a1BZaVAUiH8SR5XKPAUZiLtrEBXnUCyUd8eU9Cysg1/59ZB
	 pB8AuHtk+oSAROddAxWJ+RtqxIJmcXE0OQQCGpqiWze51hPsoLY0srVvzMjXLUtVQEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="RDUn/KTm";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A1260A2609
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 20:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A1260A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RDUn/KTm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 153751A1B40;
	Fri, 18 Dec 2026 20:45:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2E50E6044E;
	Fri, 18 Dec 2026 20:45:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D9E43103C1167;
	Fri, 18 Dec 2026 21:44:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797626698; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0UFMB7vg/psQFsaUqatu+p4JUydPFKSbhFHb54QwN7g=;
	b=RDUn/KTmkg+KdxD0uSdMVvrlIewX/wrfxNL7HXotjQ8W/DV9M8q9mh2dcY4VOcuAhfndUL
	w3+FJzpOxTNrYfjNg5iyis8ZmfAA14B5V110ddRJ1y51Q3gUZBLHaypsj6uTjRabqF/Nji
	0dzG4ZIjWcR5qGR1T/EYMWCWE0IzZxLaXv1e5+zaiZ/kPUpUmpEU2O5Ha7t0BVqXhEmP62
	cA0IakbO9WTYp2NXBg1pMYJmt68YJ+2TEMBDZPp61Ai2edeNfVxNwxeDxnpYjo9BDBeUhp
	99boiYcojobS6GM7LzZBeYWHa3MtTHdxjdWS2QRJnCbUAS2TS9kl5pqTFtGQ3A==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 21:43:02 +0100
Subject: [PATCH 10/21] MIPS: traps: enable interrupts before sending SIGBUS
 on bus error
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
Message-Id: <20261218-rt-mips-preempt-rt-v1-10-860f28dc63e9@bootlin.com>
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

do_be() runs with interrupts disabled and ends by sending a SIGBUS
signal to userspace if the bus error came from User Mode.

Sending a signal on PREEMPT_RT systems must be done with interrupts
enabled because of sighand->siglock; re-enable them just before the
force_sig(SIGBUS) call. Notice this is already done by do_fpe() and
do_msa_fpe().

local_irq_enable() is put before die_if_kernel() to shrink the
irqs-off section a tiny bit.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/traps.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/kernel/traps.c b/arch/mips/kernel/traps.c
index 19a8946e14ae..868c51b20535 100644
--- a/arch/mips/kernel/traps.c
+++ b/arch/mips/kernel/traps.c
@@ -490,6 +490,7 @@ asmlinkage void do_be(struct pt_regs *regs)
 		       SIGBUS) == NOTIFY_STOP)
 		goto out;
 
+	local_irq_enable();
 	die_if_kernel("Oops", regs);
 	force_sig(SIGBUS);
 

-- 
2.56.1

