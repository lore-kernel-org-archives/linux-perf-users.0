Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858258;
	b=RoGE2bUoKPp+AlADX7UX7603DBU57fkXWlRzlSDdbWz1xe8QrPSArzsQdUTwiBSOOsuy
	 j6UtvYi8fDQDWKcpymu5I49SDkvZxk8+aQK07N+jTjaXBujyoLqXdZgFRd+GmvgS2PIqX
	 3I3fdloabEGdSXdtYqijXSnomeBmWCZ2oTlU4wIPNRPOa9A0uPOKRKDHcV1aomHo22sU9
	 2wOJeA/8SZWOB18glDIHwEaaFizkcclx39njvVAVl6HrIILWw/KSOB0es7tw0s6Z4Mlhu
	 8EKEEOEJc0qmXAIxLZiGVUey48eY3gV/F9IRewEDGeYBPO/OP2XneyfHcG7sPSxOz4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858258;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=LGJBueT8u5bCcKFBfY+PmU9Vi2a0PJjyqEePBg0FbqM=;
	b=Y6SnTjWthfqgZ1y4UxMwfibhGDmaRV6zwj6qyK5hqMmrRvW4hOf3qbIVoVVIfioY9vjI
	 VkAXXYA5PibaJpw6QzX1u/fPvCXwQ5n0UHTuH02byhZQj8PejxI+ETHqhRviC96wpv0QR
	 N5RmOY2dhQtnfS2fQp5rL+mUeKeFtSf8oEIdJ9qcH3NfWPBp+KN2UP13f1ROgGBNByJlo
	 XuziqJqyYAExu6uZLn2k5F1WJknMamD5KJv4s8HeVaeaevtivHyLe31SFiQG2GXFmOhCR
	 JBLJMP/NDKhotp7gzY1xQPLiz5cJtFPCBsh0LTIFJ3x++feDvJPBJ02HztLXdeWNz4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IS1DyjWU;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCC3606A338
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 13:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DCC3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=IS1DyjWU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4F3B74E41A74;
	Mon, 21 Dec 2026 13:04:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 151B660360;
	Mon, 21 Dec 2026 13:04:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CE644103C10BC;
	Mon, 21 Dec 2026 14:03:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858252; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=LGJBueT8u5bCcKFBfY+PmU9Vi2a0PJjyqEePBg0FbqM=;
	b=IS1DyjWUMueT/PqqanMTJvSPEXzuFEsXaGxaahorFh5YlP953IDK05FioDNx7mSgFxLJK3
	tIY0aWlAwCko/8KbL32TJSKZcP5oN74DU/tePmkVHTKx5HVHfzUTFM639akf3M8RS1ti2i
	V7pI9ZAo1d2GpxS/dIt4qHvd+Fyn5xOzRY1NHgWwJGu/7dCP7ft9Td62DO2OI9lCykMLRS
	7P1LeX5mMPcqG5WuycUIKic07oARjd0M7URDhUZ0F+FJzVUSCiKOXTXz6KQ5+eTpyFAnGm
	yKsUpjL73rTT9pYZjkPeNsuoIajqUoUN08xJ8/PSWw+GcVZO1S26XWfCoHO4eQ==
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
	=?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Subject: [PATCH 11/21] MIPS: mm: tlb-r4k: do not allocate memory for TLB uniquification
Date: Mon, 21 Dec 2026 14:03:36 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-11-860f28dc63e9@bootlin.com>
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

On CPUs without EHINV, r4k_tlb_uniquify() allocates a buffer with
kmalloc(GFP_ATOMIC) once the slab allocator is up. It runs once for the
boot CPU then in two contexts with irqs off:
- on secondary CPUs, from start_secondary() -> per_cpu_trap_init() ->
  tlb_init();
- on CPU PM exit, from the cpu_pm notifier.

On PREEMPT_RT, the allocator uses sleeping locks meaning zero alloc is
acceptable in this context. As the alloc is only a temporary buffer, it
is pretty easy to fix: allocate with memblock_alloc_raw() on the first
call and never free.

Use memblock_alloc_raw() rather than standard kmalloc() because SLAB
isn't ready on the first call to r4k_tlb_uniquify().

Notice we introduce serialisation on secondary CPU boot or CPU PM exit.
A different tradeoff could be to alloc one buffer per CPU to avoid the
shared resource.

If a later CPU has more TLB entries than the boot CPU, skip the
uniquification with a warning. Can that occur?!

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/mm/tlb-r4k.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/arch/mips/mm/tlb-r4k.c b/arch/mips/mm/tlb-r4k.c
index 288fcfb8990a..dd8d002aed78 100644
--- a/arch/mips/mm/tlb-r4k.c
+++ b/arch/mips/mm/tlb-r4k.c
@@ -751,6 +751,11 @@ static void __ref r4k_tlb_uniquify_write(struct tlbent *tlb_vpns, int tlbsize)
 	}
 }
 
+/* Uniquification buffer, shared by all CPUs and protected by tlb_vpns_lock. */
+static struct tlbent *tlb_vpns_buf;
+static int tlb_vpns_buf_entries;
+static DEFINE_RAW_SPINLOCK(tlb_vpns_lock);
+
 /*
  * Initialise all TLB entries with unique values that do not clash with
  * what we have been handed over and what we'll be using ourselves.
@@ -758,17 +763,27 @@ static void __ref r4k_tlb_uniquify_write(struct tlbent *tlb_vpns, int tlbsize)
 static void __ref r4k_tlb_uniquify(void)
 {
 	int tlbsize = current_cpu_data.tlbsize;
-	bool use_slab = slab_is_available();
-	phys_addr_t tlb_vpn_size;
 	struct tlbent *tlb_vpns;
+	unsigned long flags;
 
-	tlb_vpn_size = tlbsize * sizeof(*tlb_vpns);
-	tlb_vpns = (use_slab ?
-		    kmalloc(tlb_vpn_size, GFP_ATOMIC) :
-		    memblock_alloc_raw(tlb_vpn_size, sizeof(*tlb_vpns)));
-	if (WARN_ON(!tlb_vpns))
+	/*
+	 * The boot CPU gets here before the slab allocator is up, so the
+	 * buffer comes from memblock. It is kept for the secondary CPUs and
+	 * for CPU PM exit, which get here with interrupts disabled, where
+	 * memory cannot be allocated on PREEMPT_RT.
+	 */
+	if (!tlb_vpns_buf && !slab_is_available()) {
+		tlb_vpns_buf = memblock_alloc_raw(tlbsize * sizeof(*tlb_vpns),
+						  sizeof(*tlb_vpns));
+		if (tlb_vpns_buf)
+			tlb_vpns_buf_entries = tlbsize;
+	}
+	if (WARN_ON(tlbsize > tlb_vpns_buf_entries))
 		return; /* Pray local_flush_tlb_all() is good enough. */
 
+	raw_spin_lock_irqsave(&tlb_vpns_lock, flags);
+	tlb_vpns = tlb_vpns_buf;
+
 	htw_stop();
 
 	r4k_tlb_uniquify_read(tlb_vpns, tlbsize);
@@ -782,10 +797,8 @@ static void __ref r4k_tlb_uniquify(void)
 	tlbw_use_hazard();
 	htw_start();
 	flush_micro_tlb();
-	if (use_slab)
-		kfree(tlb_vpns);
-	else
-		memblock_free(tlb_vpns, tlb_vpn_size);
+
+	raw_spin_unlock_irqrestore(&tlb_vpns_lock, flags);
 }
 
 /*

-- 
2.56.1

