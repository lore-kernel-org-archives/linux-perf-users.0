Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626648;
	b=QKDEvSzuwOqwYDUl6xKOxKU+sIvjFc+Y8xtSz98hCLxpbUidGlAljdX84p9qN3N9mJU5
	 y82RPL7jglH50AyU44LRedR9w1rp3HuHUCtEnxRbWBykptufT6ckMOnVBZDRvVaMch3Mo
	 gq+np8paOQoQLDF8P2aTzTGUI9bGsnSHjmxqW54erkbfBzCz1gEZnAvmVoajKavhG7OnY
	 RpLPoLXlayTbL44L6bq0hc4fVv07bejY2K9v1J7pyqLOlp9tMbZ1fvHVjwMjkR9Ohhtc7
	 S55bnFWhB7eZS4wU7kf5eN7Nnpiea/J1Sv9wP5TKQH/rpUiQ3U4W61oBLcqsLAWT7Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626648;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=HQXnHIU6KllQFIsP6z+LY3V8OOzRE7y6zQYOp9KU9UU=;
	b=TtkPbdqZ8ozdWxt9lpnDUmpGw5K56g0VjsVYSoTjOC3T8uCMzY3I74b12guKptxbe5u+
	 awgHzZczWMdSkaDseGKQMj4R80yIXX0qwPrsMMpK5GbsphBbr5xMSqZZdxQV2lkv8m/Np
	 4ASKJnODhqwUELrB0n/XTIqAtJozNUmJDIoRWoWQ17yg8LZYIyt6GZ7KO0y2OTLaCKk3e
	 9OLLAPDjBtBSaactkl8IFPdoqCfizEVOxIl1zyZbI5VT7ejiQI6s/wx/j1WRZYRu6jxph
	 iM7PfPrcKFbLL8qgx9dQogzAEu7YcxV3aZtN+AExdLqggX4BPkfoktYCaTUG28OwdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hAdIE6MI;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5BE60A260E;
	Fri, 18 Dec 2026 20:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5BE60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hAdIE6MI
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 884BB4E41A34;
	Fri, 18 Dec 2026 20:44:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 517F76044E;
	Fri, 18 Dec 2026 20:44:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5FCF3103C1B92;
	Fri, 18 Dec 2026 21:43:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797626639; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HQXnHIU6KllQFIsP6z+LY3V8OOzRE7y6zQYOp9KU9UU=;
	b=hAdIE6MIOs7LY77t9lYbFmVQv8JE7HwpK42/DvjbFCvqURU7KmyM8oMr7AQA79r2JAe8Be
	rc4Phl+uAw6dP/7hetEPkRldisj+7HihBeBeY2gqWiA2086EyNXrXr61H9JzhKcIunmy1V
	V9r96N0w7UcaQdrwwgayiHSzIFx2lYusQBKImnpeyZYNJGKmReGstJ0V1hzLWhXBeREmot
	1M1n+UyWKOhtPeDwwB9VgRl9b8v8Xs9xXCn6xU7Pzgm8DJIauwg/WwS6rg8iZ1+xBG8pBe
	B1UeKEvUmGanFLLfi0C1zdX2fAcaSkMFStFPik23iR5276spF65DWjEugWGb4A==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 21:42:56 +0100
Subject: [PATCH 04/21] MIPS: perf: convert pmuint_rwlock to a raw spinlock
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
Message-Id: <20261218-rt-mips-preempt-rt-v1-4-860f28dc63e9@bootlin.com>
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

pmuint_rwlock is shared between the PMU interrupt handler, a reader in
hard interrupt context (IRQF_NO_THREAD, or the timer interrupt through
perf_irq), and the pmu_disable() callback, a writer called by the perf
core with interrupts disabled.

On PREEMPT_RT kernels, a sleeping rwlock_t is not the right lock and
there is no raw rwlock: switch to using a raw spinlock, renamed to
pmuint_lock.

With that change, readers now fight with one another.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/perf_event_mipsxx.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/mips/kernel/perf_event_mipsxx.c b/arch/mips/kernel/perf_event_mipsxx.c
index 196a070349b0..d4d96487cc3e 100644
--- a/arch/mips/kernel/perf_event_mipsxx.c
+++ b/arch/mips/kernel/perf_event_mipsxx.c
@@ -122,7 +122,7 @@ static struct mips_pmu mipspmu;
 #define CNTR_BIT_MASK(n)	(((n) == 64) ? ~0ULL : ((1ULL<<(n))-1))
 
 #ifdef CONFIG_MIPS_PERF_SHARED_TC_COUNTERS
-static DEFINE_RWLOCK(pmuint_rwlock);
+static DEFINE_RAW_SPINLOCK(pmuint_lock);
 
 #if defined(CONFIG_CPU_BMIPS5000)
 #define vpe_id()	(cpu_has_mipsmt_pertccounters ? \
@@ -561,7 +561,7 @@ static void mipspmu_read(struct perf_event *event)
 static void mipspmu_enable(struct pmu *pmu)
 {
 #ifdef CONFIG_MIPS_PERF_SHARED_TC_COUNTERS
-	write_unlock(&pmuint_rwlock);
+	raw_spin_unlock(&pmuint_lock);
 #endif
 	resume_local_counters();
 }
@@ -571,9 +571,9 @@ static void mipspmu_enable(struct pmu *pmu)
  * not be directly accessed across CPUs. Hence if we want to do global
  * control, we need cross CPU calls. on_each_cpu() can help us, but we
  * can not make sure this function is called with interrupts enabled. So
- * here we pause local counters and then grab a rwlock and leave the
+ * here we pause local counters and then grab a lock and leave the
  * counters on other CPUs alone. If any counter interrupt raises while
- * we own the write lock, simply pause local counters on that CPU and
+ * we own the lock, simply pause local counters on that CPU and
  * spin in the handler. Also we know we won't be switched to another
  * CPU after pausing local counters and before grabbing the lock.
  */
@@ -581,7 +581,7 @@ static void mipspmu_disable(struct pmu *pmu)
 {
 	pause_local_counters();
 #ifdef CONFIG_MIPS_PERF_SHARED_TC_COUNTERS
-	write_lock(&pmuint_rwlock);
+	raw_spin_lock(&pmuint_lock);
 #endif
 }
 
@@ -1589,7 +1589,7 @@ static int mipsxx_pmu_handle_shared_irq(void)
 	 */
 	pause_local_counters();
 #ifdef CONFIG_MIPS_PERF_SHARED_TC_COUNTERS
-	read_lock(&pmuint_rwlock);
+	raw_spin_lock(&pmuint_lock);
 #endif
 
 	regs = get_irq_regs();
@@ -1609,7 +1609,7 @@ static int mipsxx_pmu_handle_shared_irq(void)
 	}
 
 #ifdef CONFIG_MIPS_PERF_SHARED_TC_COUNTERS
-	read_unlock(&pmuint_rwlock);
+	raw_spin_unlock(&pmuint_lock);
 #endif
 	resume_local_counters();
 

-- 
2.56.1

