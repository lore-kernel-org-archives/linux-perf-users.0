Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626626;
	b=F9LTHFT0bRVERhzDdGILIuygBR/XlzaRztW7ql5PO6bvpeKcrLh2b3hzm+aGGqKZmnx1
	 2waLUUFRhnPnCjeqvuNc+5LdBhtRg5vmq4R/x4wwJVjrXlSAu9fixVd0ziJtfRz+deRK0
	 4idJU6/1Cni0b333SPIxLxD6d/2YTg9OVGS9xE4msa7u4BNBhIVovF18NvVqFJz9LBv6L
	 GF/wzc7bL2wPodGklUeFQVVrh6T6rbVmEnJxG/+V32RhTAx7lC3v5+bZTMtyH5EABRmpp
	 oprk1ITUALqxPydYq0dVlueMhXszQLpZS1wTMZ0TTClTEZXQiyzO+Z/lrxJhbPJeMrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626626;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=vZQMZIv396HHQL2AXv66Y/arfBH8ZfjIPaaubZ1x9i0=;
	b=PILA0iOHahJIhQaCZrkXLnhXlMTrfjwAwV0GESfgGSYE86+B/dkwgDvEsxx4fjFLMb6E
	 23uL1BXzfMXBUPBEh0PhN+B6bANO7Z3/HvfiBfM5JkXs33M4+w0W9G9I2KqnShM+j24yZ
	 DKvhK20sqGT2hGl8ZJPVmu9frC5W4uvOPcytE8SgVUyfeGcbgVQ/jXpwF8zN2c7FKVA1S
	 oUA1WK3jYTdnKXBJxxA8AQSrSpa92n2VBkxTbr+v9TgF3VMcnh8+LPYNoVZ2M//1Qu1dt
	 C/3tfWUMGxJPo6GiBHZWSKVSYoEVTyJtCqJIlVjK/e4y/SSeaY6zrQlEoxlEj3qtgYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FfFHuqXu;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF17606A334;
	Fri, 18 Dec 2026 20:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF17606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FfFHuqXu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9AE52C072BD;
	Fri, 18 Dec 2026 20:44:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7B69D6044E;
	Fri, 18 Dec 2026 20:43:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 665E2103C1AEC;
	Fri, 18 Dec 2026 21:43:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797626617; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vZQMZIv396HHQL2AXv66Y/arfBH8ZfjIPaaubZ1x9i0=;
	b=FfFHuqXucGFxkNxe2RQ4QoQh3ypBYCxHRZoo0GTBscaa1GzEwejDl0c0OAOQ/xrJ1pu6Bq
	a8zFhKPRvQPIZTLS5cWDP+x/U35NJrR3kdXJ4fpKcCEvx5vmJ6QoHtXPlDfdIH0YsVrrX1
	gRDIYr4ZsM/rlwEh0VreOoAuLbZ0UkXzUjRM7G50PgB6mact5hJTB1JQcoUJby9zStFSjI
	65rbh+VmHH9ghZIA9xtPlgO5gLbZjIq7gaiPbqdebSQIce4UWYHXXwVJMnmjNly3ZHp/Oa
	/0wauUULtXuhP5ElwBgeUaN6isRRpV6Kjy6AHVuJalSIlgWLVgSTiWMijW/gXw==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 18 Dec 2026 21:42:54 +0100
Subject: [PATCH 02/21] MIPS: module: make dbe_lock a raw spinlock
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
Message-Id: <20261218-rt-mips-preempt-rt-v1-2-860f28dc63e9@bootlin.com>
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

dbe_lock protects dbe_list, shared between module_finalize(),
module_arch_cleanup() and do_be(), the bus error exception handler.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using a raw spinlock. Critical sections are short loops over
the dbe_list linked list.

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/kernel/module.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/mips/kernel/module.c b/arch/mips/kernel/module.c
index e47d0d530790..df927043b3ff 100644
--- a/arch/mips/kernel/module.c
+++ b/arch/mips/kernel/module.c
@@ -29,7 +29,7 @@ struct mips_hi16 {
 };
 
 static LIST_HEAD(dbe_list);
-static DEFINE_SPINLOCK(dbe_lock);
+static DEFINE_RAW_SPINLOCK(dbe_lock);
 
 static void apply_r_mips_32(u32 *location, u32 base, Elf_Addr v)
 {
@@ -397,14 +397,14 @@ const struct exception_table_entry *search_module_dbetables(unsigned long addr)
 	const struct exception_table_entry *e = NULL;
 	struct mod_arch_specific *dbe;
 
-	spin_lock_irqsave(&dbe_lock, flags);
+	raw_spin_lock_irqsave(&dbe_lock, flags);
 	list_for_each_entry(dbe, &dbe_list, dbe_list) {
 		e = search_extable(dbe->dbe_start,
 				   dbe->dbe_end - dbe->dbe_start, addr);
 		if (e)
 			break;
 	}
-	spin_unlock_irqrestore(&dbe_lock, flags);
+	raw_spin_unlock_irqrestore(&dbe_lock, flags);
 
 	/* Now, if we found one, we are running inside it now, hence
 	   we cannot unload the module, hence no refcnt needed. */
@@ -432,16 +432,16 @@ int module_finalize(const Elf_Ehdr *hdr,
 			continue;
 		me->arch.dbe_start = (void *)s->sh_addr;
 		me->arch.dbe_end = (void *)s->sh_addr + s->sh_size;
-		spin_lock_irq(&dbe_lock);
+		raw_spin_lock_irq(&dbe_lock);
 		list_add(&me->arch.dbe_list, &dbe_list);
-		spin_unlock_irq(&dbe_lock);
+		raw_spin_unlock_irq(&dbe_lock);
 	}
 	return 0;
 }
 
 void module_arch_cleanup(struct module *mod)
 {
-	spin_lock_irq(&dbe_lock);
+	raw_spin_lock_irq(&dbe_lock);
 	list_del(&mod->arch.dbe_list);
-	spin_unlock_irq(&dbe_lock);
+	raw_spin_unlock_irq(&dbe_lock);
 }

-- 
2.56.1

