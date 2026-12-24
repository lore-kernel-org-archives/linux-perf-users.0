Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137972;
	b=TQBrMiRJbYSLu3i0E7aoipBa/4O/zUMGzrskQYHJuBxaGQ+nna5KnRmURWB/PzzTq8mX
	 7yMI5FSECwK7xRJYkp7FxwmCfQxj3aK6wCoVEoebTzgnpfw5VoFFd5Rh5fD6ZDxJ/7Idm
	 PZ6d5EvxPby+/AHCNuGWKzEMRlVJxCpNkj2Y9q1+gNW8nVajbjT+9xV8Ht/day5FomBc2
	 lwP/fzaJgehCVFCrzOpi2rhK4rUv6eezT/wSTLK6W96dW5V/2Zbuq/zVV1GW6MOljgwR6
	 zdpP5VwDA+WXcV2mBOAcAbiIQZmQjir073juvgdAC5Uc+4cMhZZ76OUCfvc/VLSWdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137972;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=rwMMkTTC/l1Wz9+TcKf/gjQNtntclWNZ4lvbeKRgMnA=;
	b=BMW7nE1Dtj/ACetJM2O2vCKj6YqYsyKdXyUxDL7qzZaDJjKv4SHp/zjBIA6m/d1PjEtC
	 ct+AEkmOg2WH4RDEd5DdjPnkIZwNxZodKUBQx3f1WjSYtt5nLkPh/ZCd1LiUYLDbXVdUk
	 bOTnQoUBKeNkDedNV2ICFyL96k423LskUe/XKb3L81HqjmGeeU2fEY8ZdR8co25WpPtwQ
	 hD+BGJUP+Ot0VsCDydBzP/Fj62FmFtIIaJC620IwK+lFxa9hs0ljuspHBB/MZVpsrMdKc
	 hx+bCZZ7gFIvHtTy1Z7rDLgrt9A3CXbqn0tbfsdYSxJLj6SYP42sEM6IQ9BFSUPGmXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="V/YKXh06";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCC7606A334;
	Thu, 24 Dec 2026 18:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCC7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V/YKXh06
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id EAEFC1A1BF0;
	Thu, 24 Dec 2026 18:46:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BDC73608A0;
	Thu, 24 Dec 2026 18:46:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E703411550169;
	Thu, 24 Dec 2026 19:46:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798137968; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=rwMMkTTC/l1Wz9+TcKf/gjQNtntclWNZ4lvbeKRgMnA=;
	b=V/YKXh06hAInVzkY8rC409mduBPK1y1v6VfjSwYqd2gMV+xf049cxW9uXthQ7DFgH/KM8G
	EU0wGoEOHfJgRVPqjUcxtoC2TD3umBuuDr/QalpV+NKY4oTNC+nc3YRllPRCoBUL80bsZz
	vnMEOSoQiQFkRmIDqfx4rPb+sJ3tLr3V1Dvhk/o6cG5F3Ju7S/adMOeBBFMdgGL3BkcNJ6
	qtHWcu6v7tLgseAN1rebX4MI0uw4lRVVWW37Bqlxp6Ol4VZOeg89ItwkX7Th2tnzZhiXlD
	r01Bs06FzhIZicWbck2cglu+v8g5D8Xi2n/iGcmjHoJoBrwL32iY/00jzTHy5A==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:32 +0100
Subject: [PATCH v2 02/33] MIPS: module: make dbe_lock a raw spinlock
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-2-be8ce9341ef3@bootlin.com>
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

dbe_lock protects dbe_list, shared between module_finalize(),
module_arch_cleanup() and do_be(), the bus error exception handler.

On PREEMPT_RT kernels, a sleeping spinlock_t is not the right lock:
switch to using a raw spinlock. Critical sections are short loops over
the dbe_list linked list.

Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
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

