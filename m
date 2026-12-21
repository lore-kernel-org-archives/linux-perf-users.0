Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858266;
	b=hbFVD906ES+1LsRFDz6Y0ELKIWEb4TigMGZIlJ4tx6Lbs45sKfuhrTCzBaJuXidSK7yY
	 3m6h7zvU47HSPfi9qsOBWKDyccgJjteaIZ1BDCzBDeK5/zjt9vlpFmJQ5cdMtubjNEHsM
	 +8Tmq8JjLrJthnN/+0wIFf2ZQq3zO0K1rnbhS3KaQgRIvjtRdkCYuwIX4MBSRdaTOiM3b
	 Z+bEotcFHNcy6izFRYVZcRUivDHhFfYOYulYf1HFOQ6m4GwQRk2UwWlcXwqANDfHrKJ0r
	 DQ+ejDYRZ4aEMK6ZYtTfeqpC8zH9KSP3AsFkjxKBGt+gtlAOZ0INd+dt2hsP6iujydQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858266;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Pn97RrjTxoawJ28LNlrfDUB7qqUMYKiM4rNfMbpy9h4=;
	b=u2ycF29FTJsf28KdBjcNA7PM83tx17bx5vXe5r/r3ZLPWL1Q7DHqn6aqhl8/PVspwCqa
	 NGqsn5vACKoHtct1SHPkx0DyBNFdL4lno4RyqfJZk/RivnvsRdJBnL1U8FyIaPqUQLZTx
	 v5B5G6XSWOhENFeGDvbmOX+kR3NVxSa6gVGxi5C8den719X/bCdrrugV9K/cGYq62z9WV
	 oT7ee2F7phow6MsPzQTnTVpKMfV4wIJju+umcmXLB0SqdTojR3K96Gikv7/IL3uyMzsME
	 Ihe1uQ1U7AtvP/cTk1jH7PLunlTCorOUk3RxEAecv8G9/YHhccMHnckee2SUoEOo+5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YlYn2cdC;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA578606A682;
	Mon, 21 Dec 2026 13:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA578606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YlYn2cdC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D5C0BC10B72;
	Mon, 21 Dec 2026 13:04:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8EF7C60360;
	Mon, 21 Dec 2026 13:04:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 36BF9103C1251;
	Mon, 21 Dec 2026 14:04:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858261; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Pn97RrjTxoawJ28LNlrfDUB7qqUMYKiM4rNfMbpy9h4=;
	b=YlYn2cdCTTEu/KYrEOrCPXjaQHIw95s/pmn3Qz7pYd7MQirJgakrsfFm6qwuMRSoPhTETV
	37CYLqnQ3c9XDSr4nIVeZrD3KG4eQDZUubNOCn31fPFWkq8u1aGXo8enwWq7T0qcOYicQP
	Dl7vmtSmadNXP1MQi/6qNp1F8wEcq/r0fNc8LRzGg8x6nN+sQs18WX0wqSmcthYvoLzNeM
	3kk6XNXzHwfFiukzpHBA8nOdPgZzWChiyDQDRN4tzj53xTrCk6zj5x2YVZ9r6BFmPgeQ6v
	3bGahE/Zsemns5nCofY8dvVmUt9IGcT8rOt74MJQHzUvLzSiz/LOjp4xzWDFrw==
From: =?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	James Hogan <jhogan@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dengcheng Zhu <dzhu@wavecomp.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kevin Cernekee <cernekee@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	John Crispin <john@phrozen.org>,
	Petr Cvek <petrcvekcz@gmail.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Wu Zhangjin <wuzhangjin@gmail.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Huacai Chen <chenhuacai@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sanjay Lal <sanjayl@kymasys.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	kvm@vger.kernel.org,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	=?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
	stable+noautosel@kernel.org
Subject: [PATCH 12/21] MIPS: SGI-IP28: drop the uninitialised spinlock in prom_cleanup()
Date: Mon, 21 Dec 2026 14:03:37 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-12-860f28dc63e9@bootlin.com>
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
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
X-Mailer: b4 0.16.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

prom_cleanup() uses an uninitialised spinlock from its stack to disable
irqs using spin_lock_irqsave(). We can do better.

Fixes: 7a2852e49fe2 ("[MIPS] IP28: switch to "normal" mode after PROM no longer needed")
Cc: <stable+noautosel@kernel.org> # did the code even work?
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/sgi-ip22/ip22-mc.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/arch/mips/sgi-ip22/ip22-mc.c b/arch/mips/sgi-ip22/ip22-mc.c
index 74e5b9e27d6c..a9a1638ecad8 100644
--- a/arch/mips/sgi-ip22/ip22-mc.c
+++ b/arch/mips/sgi-ip22/ip22-mc.c
@@ -12,7 +12,7 @@
 #include <linux/export.h>
 #include <linux/kernel.h>
 #include <linux/memblock.h>
-#include <linux/spinlock.h>
+#include <linux/irqflags.h>
 
 #include <asm/io.h>
 #include <asm/bootinfo.h>
@@ -177,14 +177,13 @@ void __init prom_cleanup(void)
 {
 	u32 mconfig1;
 	unsigned long flags;
-	spinlock_t lock;
 
 	/*
 	 * because ARCS accesses memory uncached we wait until ARCS
 	 * isn't needed any longer, before we switch from slow to
 	 * normal mode
 	 */
-	spin_lock_irqsave(&lock, flags);
+	local_irq_save(flags);
 	mconfig1 = sgimc->mconfig1;
 	/* map ECC register */
 	sgimc->mconfig1 = (mconfig1 & 0xffff0000) | 0x2060;
@@ -198,6 +197,6 @@ void __init prom_cleanup(void)
 	/* restore old config */
 	sgimc->mconfig1 = mconfig1;
 	iob();
-	spin_unlock_irqrestore(&lock, flags);
+	local_irq_restore(flags);
 }
 #endif

-- 
2.56.1

