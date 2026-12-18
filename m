Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626659;
	b=GYj08tbk4i2GXpS7rmIbqJzsw4mn/WWNBuX35EjMCcNY74y+rkoQK7dBMRzpaNM/0DLU
	 kzKVnsNOoCrYDF8GANPEfOiRueSSz6/rzzVTBAz8bK9AbbtI1aFRRecon5Tp+IBWSIznE
	 S8Bp641N4BAi/n1ERztdMGME/ekdJmm4x9+OvNVDQnGKFGRZW+TSbE5xpMUdga4ursty3
	 eRcbOFRxozPZYxqwE8uvnBK22Ve+JrnwI/Br0VQX62PTtU92OBIY1aMsqQHq8X6xw8zUU
	 tk9y8IrIRgVj1VPFKHFn8lKS095tM/Pb+jvd5M+kD5zByZp8/viYl6xBcsjHz+dv3PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626659;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=b2G/etSbl0VCIptgG53ngeJLmL2EO7NFFuypJpLYrFA=;
	b=jtla3sahLZWcisEFYhIvrlqNXpLSAo9yDVBIcduvyCGCwqWqIO0uZnmfF7EDEZbN7k+/
	 355jw43/xEge6xJvHyL84ESR+NIVMaaALTswDzPtHn2LP9CBzL9DkOYsf4z83nzqUhCFU
	 nSsU1QT6e1qGOX6kxxbns9LiAZkMzzOfWuZ6OfMM3x6yYeon2NeI5Tr/UuRdiKSM0k5MQ
	 9eG/J86vFV0LrD/BZyh9ffwyfjxwqW9H1g3nm9WsC7ZzvvuyJqihR+teOvVTZm7uN1Jz+
	 yqDzMgbqtUJMYIsh9u4SHRzJ2k6skhZ+v0D+qmcJH/bp++LTfTG+zEzFw4Bx2VPqrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ywvwh+Yl;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11000606A33D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 20:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11000606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ywvwh+Yl
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C30AF4E41A35;
	Fri, 18 Dec 2026 20:44:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 92CC46044E;
	Fri, 18 Dec 2026 20:44:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4FA80103C172F;
	Fri, 18 Dec 2026 21:44:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797626650; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=b2G/etSbl0VCIptgG53ngeJLmL2EO7NFFuypJpLYrFA=;
	b=Ywvwh+YlxIcqj1/xfkoI3c/VraSW/xpjyWXMVrh6so2m0Qq/rxLQCp0gBjYEmFO3FT6rjU
	sdBGazPeD0aRyga/BniJaeSfiF60sGM56EB622KgAxLXK5xui9Ti69jwr1PZRvQR7qxaDB
	Yc2V9CWMMuY257YIpAfYNE68z29l0I0bwBauG2yQ2lLC2JO9uf9cGWDdFVTH9MpXnuNWaH
	EDYWP/TfyxfpWFyDOd6WE5v6kYL3oxzDXcZ4eWZCn2Ej0qqseZ+YsS/mujK5ESnXsSR0Nt
	Lblhh4f2hpYHv5vVwAhtkQ/s+ZMdcyjq4ZLVn/b8jRmf45TcdtOomWJ/w/x8YQ==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 21:42:57 +0100
Subject: [PATCH 05/21] MIPS: BMIPS: make ipi_lock a raw spinlock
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
Message-Id: <20261218-rt-mips-preempt-rt-v1-5-860f28dc63e9@bootlin.com>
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

ipi_lock serialises IPI sending and acknowledgment on BMIPS43xx, shared
between:
 - bmips43xx_send_ipi_single(), potentially called with irqs off,
 - bmips43xx_ipi_interrupt(), in hard interrupt context.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using a raw spinlock. Critical sections are tiny, they touch
a CP0 register and a per-CPU mask.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/smp-bmips.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/mips/kernel/smp-bmips.c b/arch/mips/kernel/smp-bmips.c
index 35b8d810833c..ce247b14b5a1 100644
--- a/arch/mips/kernel/smp-bmips.c
+++ b/arch/mips/kernel/smp-bmips.c
@@ -324,18 +324,18 @@ static void bmips5000_send_ipi_mask(const struct cpumask *mask,
  * same spinlock is used to protect the action masks.
  */
 
-static DEFINE_SPINLOCK(ipi_lock);
+static DEFINE_RAW_SPINLOCK(ipi_lock);
 static DEFINE_PER_CPU(int, ipi_action_mask);
 
 static void bmips43xx_send_ipi_single(int cpu, unsigned int action)
 {
 	unsigned long flags;
 
-	spin_lock_irqsave(&ipi_lock, flags);
+	raw_spin_lock_irqsave(&ipi_lock, flags);
 	set_c0_cause(cpu ? C_SW1 : C_SW0);
 	per_cpu(ipi_action_mask, cpu) |= action;
 	irq_enable_hazard();
-	spin_unlock_irqrestore(&ipi_lock, flags);
+	raw_spin_unlock_irqrestore(&ipi_lock, flags);
 }
 
 static irqreturn_t bmips43xx_ipi_interrupt(int irq, void *dev_id)
@@ -343,11 +343,11 @@ static irqreturn_t bmips43xx_ipi_interrupt(int irq, void *dev_id)
 	unsigned long flags;
 	int action, cpu = irq - IPI0_IRQ;
 
-	spin_lock_irqsave(&ipi_lock, flags);
+	raw_spin_lock_irqsave(&ipi_lock, flags);
 	action = __this_cpu_read(ipi_action_mask);
 	per_cpu(ipi_action_mask, cpu) = 0;
 	clear_c0_cause(cpu ? C_SW1 : C_SW0);
-	spin_unlock_irqrestore(&ipi_lock, flags);
+	raw_spin_unlock_irqrestore(&ipi_lock, flags);
 
 	if (action & SMP_RESCHEDULE_YOURSELF)
 		scheduler_ipi();

-- 
2.56.1

