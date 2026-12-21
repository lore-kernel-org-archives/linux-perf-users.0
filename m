Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858307;
	b=5Y9fmbNwb9l8dXfB4Si0p84RjkwjpoSFJNjaZe8QJLmxNerv8n/BSYSnli1qTx6KZzLh
	 9TM7FeRierDVG+uGli6cQ38+cOBLQkinWAytu6DQm3rP2p0i0C4UY5nqFoRoqTTybyScV
	 ak02n3i2LEOmqWXkc+RWwh71rfWALB+4i/ar80KxCpED8YwUGuXc+y8fOkjVYhtmDOd7c
	 omUi7/ID9uZ0y+Dsuer++CIjUoYDAoHiNFEgTonVkahHULdegaG1VplEtJQIPxlvaA/MJ
	 PU0ZvMhoPYFnfBR5v8v9yOqA9HyZ4QT0PhWDXVmcMLye9Vh5iwwlJ40usHFh457PRhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858307;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=ZFYs5vDatEGTwqCublua1DgsRTK21n1LwEat9VkmcAw=;
	b=qpFB7Qjwd9yae6eyFrTDimUqhjqxLijrozBouc7lVEsa2iR3reGad98WK+aqMfOPaQei
	 kpY6pDv/C4dzvH1Dw5qWu9lxOvJHgTHXYSaL4sh2NcNFV+A4uZMZN8AJXT31aNRZRzc8q
	 Zd/Aqj+Zvim5ouoP5OL1k0zhpv/Gw7wPKXxh9uvfI10mIWuHFFNtR6u9WU3aFb5qJstn8
	 eLr7LpV8s79/Y9jsqvjBJQYZo6SqSWiunaButI6n40nlq60t4wgq2JH8KdtkAJnRvsQMZ
	 /ScDPdBynTSKm3JcxWRVd3cdi6n3T186JIBhPg//5LdsH5tCzOO55QCPdCUzAUk2mhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GXsvBPXu;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3183F606A333;
	Mon, 21 Dec 2026 13:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3183F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GXsvBPXu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id CBB1F4E41A74;
	Mon, 21 Dec 2026 13:05:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9B23560360;
	Mon, 21 Dec 2026 13:05:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B8132103C10BC;
	Mon, 21 Dec 2026 14:04:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797858301; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZFYs5vDatEGTwqCublua1DgsRTK21n1LwEat9VkmcAw=;
	b=GXsvBPXuKXXXKJcC4Sa0PIfqUoIFX04TFqLsZEYQwDM1qYqZUAYqHGq6ff4+YgI42vUP3b
	8mymn3dUmhilqWisgAua4esAA0j4oSIyvWZBISWCG0hvoqollo39+nZhCIXC2VoEse6eaQ
	Q+HdHsl8cR+lOImc3vysUSrxSQq1aRk17PksXH6FCN5ndzG0ylEeBGZCqz43N3yQou1UBk
	WAXKRDHkr6LjN18knrBRg2vgn/ZlOv0bGs+6w/6nBqKXaExXmHnFpn+0Mg1LMoKo1pPWGk
	UVENLDCBfh+ZWd/I0VkWLUmyZAJhVPec75mTBbBst5BnF3tInSJ760i3xPlUSA==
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
Subject: [PATCH 17/21] MIPS: KVM: free GPA page tables with free_page()
Date: Mon, 21 Dec 2026 14:03:42 +0100
Message-ID: <20261218-rt-mips-preempt-rt-v1-17-860f28dc63e9@bootlin.com>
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

KVM GPA page tables are allocated as plain pages with __get_free_page(s)
but freed with the generic pte_free_kernel(), pmd_free(), pud_free() and
pgd_free() helpers. Those call pagetable_dtor() and therefore decrement
NR_PAGETABLE and call ptlock_free().

Free them in symmetry with how they were allocated, using the expected
free_page() and free_pages() functions.

Fixes: db6b435d731a ("mm: pgtable: introduce pagetable_dtor()")
Fixes: 49f599666420 ("mm: call ctor/dtor for kernel PTEs")
Cc: <stable+noautosel@kernel.org> # no one noticed (?)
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

