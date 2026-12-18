Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626699;
	b=LJAb54FfGQ3WoY4syifovp+yTDr7rKpsshNDVR6RAx+AbswSgPERCdnWcUT3blNKuu7Q
	 niwybP8uCSWKlNM5Ca+c2acZkWd3AVatWiGtdw+W8vB58n7M3IVhHwXaFsr3VSm0eCN86
	 4prsyoGs+pYIucRJ36g+MotG97E8s5uz2a9gum8Z/EyooI4I02b9A0+XoZt/HvKgOoU5M
	 JgN09WJz4BwvK8xgzWzS7wNOXTHnDlsDgWI04uOhwOM6Ql2aKktUsYQs1h9OPlOpCyszs
	 vKddc1FO1xOQnMuU6RFFKtejWy1jpz2K7EFHsMXnUQsPZeZ43//VTW+F4ZYi5mVXOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626699;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Vqd/Yy4TDKEmP7xDOw+fSA0h424l0gI/bGwOVrMMsl0=;
	b=QSD5abTlOTjzQeZi21sC9qfpJYchXdl3kqgqtYg3XjmVtKRzaGIhqPubojdT38BKaD2/
	 rG/vvyrUQ4ErcBIX7jm+XWiNYHw8AMx6/3Kiv7mdcrkgz03QkcEniY5DJ5VDtTSGy92Q+
	 HZKLqcaCGVQVlN47OJHsbcQSZKDZ2q7hRat9sEVUQU+YGSI6IeA+/5sOvMgYUePLPSt/o
	 YQXde3cTX1YYseN2IZQprkgUbeoT2HY9E5IL5OraIu1pBNSCIITJQrefU/fvmbEjyEyvV
	 uvjKTZJD3gbCvvhzgEJsHjUynlY7NChc3wwsm9VNbpePrGxNQY7sg2ywUKopum1IX8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yvELEefW;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2357606A339
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 20:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2357606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=yvELEefW
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9F1EEC10AC1;
	Fri, 18 Dec 2026 20:45:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7F58E6044E;
	Fri, 18 Dec 2026 20:44:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D354D103C1AF3;
	Fri, 18 Dec 2026 21:44:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797626693; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Vqd/Yy4TDKEmP7xDOw+fSA0h424l0gI/bGwOVrMMsl0=;
	b=yvELEefWW8vLYh6wfc1jggnIK9+n0z/W2gX4gbUEMPgwIdfq6j0lqUJteHDdFLytA7UdWj
	xt3fajwuXGi2NMHoUWGnq9y5wRCijnQDABD8rkdjGTa5Hf4r27Hp4+XX2eOnmvL5i6LeXP
	8dz/btZ8sMBmisKrDg/ItcdWHYKqoMlIh1d+nwEjCIfDVa9gmYtCh2kdFcbpYcCGUGJVta
	LsKGpy07aHRxn8sIyJrDscahu62NIOrAGwdLmJlnn7QgkmQLZVx6L42scM3b0MDknv9O8I
	Osr9T5Qjkx1jHuAj9iCw3WuHbQa023DxaVPBPEIeo8ahrWqFyy7Ph9+KWVFQ7Q==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 21:43:01 +0100
Subject: [PATCH 09/21] MIPS: Loongson2EF: lemote-2f: make the EC locks raw
 spinlocks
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
Message-Id: <20261218-rt-mips-preempt-rt-v1-9-860f28dc63e9@bootlin.com>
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

index_access_lock and port_access_lock serialise accesses to the
KB3310B embedded controller, acquired from ec_{read,write}() and
ec_query_seq(). They get called from wakeup_loongson() which runs
with irqs off while system is off.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using raw spinlocks.

Note one critical section is not negligible: ec_query_seq() can spin for
up to 2048 ms on timeout. This is fine: it can only occur during
system-wide suspend or at restart, on a single-CPU platform.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c b/arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c
index d138220e96a2..f0a20ea75e5b 100644
--- a/arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c
+++ b/arch/mips/loongson2ef/lemote-2f/ec_kb3310b.c
@@ -13,19 +13,19 @@
 
 #include "ec_kb3310b.h"
 
-static DEFINE_SPINLOCK(index_access_lock);
-static DEFINE_SPINLOCK(port_access_lock);
+static DEFINE_RAW_SPINLOCK(index_access_lock);
+static DEFINE_RAW_SPINLOCK(port_access_lock);
 
 unsigned char ec_read(unsigned short addr)
 {
 	unsigned char value;
 	unsigned long flags;
 
-	spin_lock_irqsave(&index_access_lock, flags);
+	raw_spin_lock_irqsave(&index_access_lock, flags);
 	outb((addr & 0xff00) >> 8, EC_IO_PORT_HIGH);
 	outb((addr & 0x00ff), EC_IO_PORT_LOW);
 	value = inb(EC_IO_PORT_DATA);
-	spin_unlock_irqrestore(&index_access_lock, flags);
+	raw_spin_unlock_irqrestore(&index_access_lock, flags);
 
 	return value;
 }
@@ -35,13 +35,13 @@ void ec_write(unsigned short addr, unsigned char val)
 {
 	unsigned long flags;
 
-	spin_lock_irqsave(&index_access_lock, flags);
+	raw_spin_lock_irqsave(&index_access_lock, flags);
 	outb((addr & 0xff00) >> 8, EC_IO_PORT_HIGH);
 	outb((addr & 0x00ff), EC_IO_PORT_LOW);
 	outb(val, EC_IO_PORT_DATA);
 	/*  flush the write action */
 	inb(EC_IO_PORT_DATA);
-	spin_unlock_irqrestore(&index_access_lock, flags);
+	raw_spin_unlock_irqrestore(&index_access_lock, flags);
 }
 EXPORT_SYMBOL_GPL(ec_write);
 
@@ -55,7 +55,7 @@ int ec_query_seq(unsigned char cmd)
 	unsigned long flags;
 	int ret = 0;
 
-	spin_lock_irqsave(&port_access_lock, flags);
+	raw_spin_lock_irqsave(&port_access_lock, flags);
 
 	/* make chip goto reset mode */
 	udelay(EC_REG_DELAY);
@@ -70,7 +70,7 @@ int ec_query_seq(unsigned char cmd)
 		udelay(EC_REG_DELAY);
 	}
 
-	spin_unlock_irqrestore(&port_access_lock, flags);
+	raw_spin_unlock_irqrestore(&port_access_lock, flags);
 
 	if (timeout <= 0) {
 		printk(KERN_ERR "%s: deadable error : timeout...\n", __func__);

-- 
2.56.1

