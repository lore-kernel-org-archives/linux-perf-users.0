Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138133;
	b=G/09tL+qeQ4/s4mNXffIb2WFLEOLUHBTuJCk0wE7l5P+JEKxH+RrJNtZiJBfStZBllbz
	 MfxyfJ5p+XpTBsa4bOHrTit8UsKPjCPOjNzh6iK5GQGi4si6cmEzdeki7AgbKVVdQOyP0
	 OHt6ash2OkXjjAC47J9gU5Aod678BTumov5FNeyXZo+sHEiJszn6e6XJNhC2QstF1huBV
	 sd104mEl0DlB27PqSqYqidhAjBvUhEblBlKKFigfN1CuTyBuwO8QY3iN8U8QvjnOov8Jd
	 jvrO6PVE9ZkoqMWt1vsl5R5T3LQ0J2QBCkG+047ujDRWMJubbMpL/Gyf2b9N1+XP2qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138133;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=SOQUE66fbr/AeacZhwZHF+0nnnLO7YqeSTHJeEDQpaQ=;
	b=O3ZCQd/uJ70TyCt2l5J0qLKX0n4iPvEJmBkz8QdYZ5mm2bxGdUAiQ0PCBVpkznOachas
	 U9LDwb0USnwMfueTNyWsrc55PuR7t5OAOG4LlAWd3jAqv3FGZK9Ah74ddW0tFyhRNnypu
	 f9cu3C3JPyvqFW743JeMXrJlAcArzLiQv81x767IIVWwJ+djnwisV8eGnBYI6mMMUUCbq
	 mYvg2/T7nBURitoaxQgSHeRTnvJAdYo+aklzp8EkfHC539wGt749KV4O/c9mOYut/APit
	 tgGczfaowdJzmIugU95YDzCA48OemnC4chU/3K2lL1yZNS5QKF4UeiPCIGtNHyrtfQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="WHs0B/8i";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D790606A698
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 18:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D790606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WHs0B/8i
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 01F5F1A1BEF;
	Thu, 24 Dec 2026 18:48:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C1BCA608A0;
	Thu, 24 Dec 2026 18:48:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 076C011550169;
	Thu, 24 Dec 2026 19:48:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138128; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=SOQUE66fbr/AeacZhwZHF+0nnnLO7YqeSTHJeEDQpaQ=;
	b=WHs0B/8ikA4G2K+3au5WSiNzmQMTmjLuaoPACr6M3FueUOcFVoCwpj912CZ2ZqpntT+Jcn
	ucl/KkWoHcD/s7/1zGpLhRjmSBFoeWhddjVs5z5xpiLcHlrBQxhhQxkmkehIO8Rqtj4t0b
	bj2wplh757JZaDXqGo2NakmNaIajZq3nLPYbhh1O2TRQv1L5H+SThWOspN/ffMW/rLZYOP
	RqSyt1T89vkfIYrq/yw9J91apE+kDfnxO/+i9gzBg6Ahi5tcw3E3Sv4owQ+uQso1AIK/gR
	2mHRewnjxOZQfEFdv95afsoEnFE/OSprgJN/buKJlmQcc7plwAFkHEFwSWTU9g==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:45:58 +0100
Subject: [PATCH v2 28/33] MIPS: KVM: free GPA page tables with free_page()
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-28-be8ce9341ef3@bootlin.com>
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
 stable+noautosel@kernel.org, Matthew Wilcox <willy@infradead.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Kevin Brodsky <kevin.brodsky@arm.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

KVM GPA page tables are allocated as plain pages with __get_free_page(s)
but freed with the generic pte_free_kernel(), pmd_free(), pud_free() and
pgd_free() helpers. Those call pagetable_dtor() and therefore decrement
NR_PAGETABLE and call ptlock_free().

Free them in symmetry with how they were allocated, using the expected
free_page() and free_pages() functions.

Fixes: b2b29d6d0119 ("mm: account PMD tables like PTE tables") # pmd_free()
Fixes: 55d2a0bd5ead ("mm: add statistics for PUD level pagetable") # pud_free()
Fixes: d95936a2267c ("mm: introduce ctor/dtor at PGD level") # pgd_free()
Fixes: 49f599666420 ("mm: call ctor/dtor for kernel PTEs") # pte_free_kernel()
Cc: <stable+noautosel@kernel.org> # no one noticed (?)
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Kevin Brodsky <kevin.brodsky@arm.com>
Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/include/asm/kvm_host.h |  1 +
 arch/mips/kvm/mips.c             |  2 +-
 arch/mips/kvm/mmu.c              | 34 +++++++++++++++++++++++++++++++---
 3 files changed, 33 insertions(+), 4 deletions(-)

diff --git a/arch/mips/include/asm/kvm_host.h b/arch/mips/include/asm/kvm_host.h
index d481275f38eb..34cb513f18d4 100644
--- a/arch/mips/include/asm/kvm_host.h
+++ b/arch/mips/include/asm/kvm_host.h
@@ -808,6 +808,7 @@ void kvm_loongson_clear_guest_ftlb(void);
 bool kvm_mips_flush_gpa_pt(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn);
 int kvm_mips_mkclean_gpa_pt(struct kvm *kvm, gfn_t start_gfn, gfn_t end_gfn);
 pgd_t *kvm_pgd_alloc(void);
+void kvm_pgd_free(pgd_t *pgd);
 void kvm_mmu_free_memory_caches(struct kvm_vcpu *vcpu);
 
 /* Emulation */
diff --git a/arch/mips/kvm/mips.c b/arch/mips/kvm/mips.c
index a53abbba43ea..7a183a51703f 100644
--- a/arch/mips/kvm/mips.c
+++ b/arch/mips/kvm/mips.c
@@ -163,7 +163,7 @@ static void kvm_mips_free_gpa_pt(struct kvm *kvm)
 {
 	/* It should always be safe to remove after flushing the whole range */
 	WARN_ON(!kvm_mips_flush_gpa_pt(kvm, 0, ~0));
-	pgd_free(NULL, kvm->arch.gpa_mm.pgd);
+	kvm_pgd_free(kvm->arch.gpa_mm.pgd);
 }
 
 void kvm_arch_destroy_vm(struct kvm *kvm)
diff --git a/arch/mips/kvm/mmu.c b/arch/mips/kvm/mmu.c
index d2c3b6b41f18..997b526b3452 100644
--- a/arch/mips/kvm/mmu.c
+++ b/arch/mips/kvm/mmu.c
@@ -87,6 +87,15 @@ pgd_t *kvm_pgd_alloc(void)
 	return ret;
 }
 
+/**
+ * kvm_pgd_free() - Free a KVM GPA page directory.
+ * @pgd:	Page directory allocated by kvm_pgd_alloc().
+ */
+void kvm_pgd_free(pgd_t *pgd)
+{
+	free_pages((unsigned long)pgd, PGD_TABLE_ORDER);
+}
+
 /**
  * kvm_mips_walk_pgd() - Walk page table with optional allocation.
  * @pgd:	Page directory pointer.
@@ -146,6 +155,25 @@ static pte_t *kvm_mips_pte_for_gpa(struct kvm *kvm,
 	return kvm_mips_walk_pgd(kvm->arch.gpa_mm.pgd, cache, addr);
 }
 
+/*
+ * GPA page tables are plain pages from the MMU memory cache, not constructed
+ * with pagetable_*_ctor(), so free them with free_page() rather than the
+ * generic {pte,pmd,pud}_free() helpers, which run pagetable_dtor().
+ */
+static void kvm_mips_free_pmd(pmd_t *pmd)
+{
+#ifndef __PAGETABLE_PMD_FOLDED
+	free_page((unsigned long)pmd);
+#endif
+}
+
+static void kvm_mips_free_pud(pud_t *pud)
+{
+#ifndef __PAGETABLE_PUD_FOLDED
+	free_page((unsigned long)pud);
+#endif
+}
+
 /*
  * kvm_mips_flush_gpa_{pte,pmd,pud,pgd,pt}.
  * Flush a range of guest physical address space from the VM's GPA page tables.
@@ -188,7 +216,7 @@ static bool kvm_mips_flush_gpa_pmd(pmd_t *pmd, unsigned long start_gpa,
 
 		if (kvm_mips_flush_gpa_pte(pte, start_gpa, end)) {
 			pmd_clear(pmd + i);
-			pte_free_kernel(NULL, pte);
+			free_page((unsigned long)pte);
 		} else {
 			safe_to_remove = false;
 		}
@@ -216,7 +244,7 @@ static bool kvm_mips_flush_gpa_pud(pud_t *pud, unsigned long start_gpa,
 
 		if (kvm_mips_flush_gpa_pmd(pmd, start_gpa, end)) {
 			pud_clear(pud + i);
-			pmd_free(NULL, pmd);
+			kvm_mips_free_pmd(pmd);
 		} else {
 			safe_to_remove = false;
 		}
@@ -246,7 +274,7 @@ static bool kvm_mips_flush_gpa_pgd(pgd_t *pgd, unsigned long start_gpa,
 
 		if (kvm_mips_flush_gpa_pud(pud, start_gpa, end)) {
 			pgd_clear(pgd + i);
-			pud_free(NULL, pud);
+			kvm_mips_free_pud(pud);
 		} else {
 			safe_to_remove = false;
 		}

-- 
2.56.1

