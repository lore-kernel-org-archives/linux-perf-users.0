Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138149;
	b=mEKQ+WaCT5sQ95Acr7HFk+9X0wvHH2x/6jW1F24cd8kosCZ5/mtBlWn0alRrlLAOPUXK
	 z1Uu4ObzzO305Nh3PE0/Z3UDzquxG4EbNb6NpB8U/kpcl1b2Ud3o8c7/tmPCfjHCKzonJ
	 vzRnevtigayTm5nxRKbtKGIE2dYVuDIQRvcjjObxf4zMiDsFA8FADVoSj9w4FQIolJweI
	 76OTcVnCjxFhI0STLVn2sf2uTWufBxEacqUPzaZRpLP0iYX+/aLGWDu+0KvbW2ziceDZC
	 hLixJuQLL1rP2DOdZKJB5wwhvJKZjBcGxL9b3/3GhN9Q3I6JR9ZP0HX2fw/fVxLdJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138149;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=eOQdzj9fyx7E7PtDRbOpcx9gFelQ6TeNb2QT4VtYyzc=;
	b=OttXwpjyoH9rjlA11tX014VaYIuWKGKGJt3mYhIWLNoUcj3Nfwg0SfgdOPDWGDrewv5B
	 HYm8rKzX+2w0nqJf7f8xk7G2IvARTzVRUf8BNX5FrDW3fFZaLWv+0tbsFu2acknHkw9OI
	 CNcrQfGUJ6NT/LkfcOEKlEpBjGHhLb6f9lDZSEiBMYLxIa3K9y3UgkDaj3VWAvb0RUeqa
	 U5pYzFT1HrL3NK4EKG/uh8foNKVVblUFDstKzh6llj54bvTT51QJI8CJAGdL8O2Vaf+bL
	 fukoF6otLdm7BeKWkuhlg/4FA0LOoyL8xXlK/wBPRfd19H8FPm71pP0LdYL0xZsvgaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="2WcKhC/O";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD056606A33C;
	Thu, 24 Dec 2026 18:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD056606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=2WcKhC/O
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 91C444E41A97;
	Thu, 24 Dec 2026 18:49:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5EAA9608A0;
	Thu, 24 Dec 2026 18:49:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EE4C61155015C;
	Thu, 24 Dec 2026 19:48:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798138142; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=eOQdzj9fyx7E7PtDRbOpcx9gFelQ6TeNb2QT4VtYyzc=;
	b=2WcKhC/OWvhrVXBREi/RQOtsOzsp6qOlZ1i+V9G83L+zzE3j8yLCuNAGEy0LNPSX1AReGT
	D6pmy7x5beR4JOxzSeplxJ8Os6YONLm+1HqUTJ9z8INoO61ti1+qj9Lrvh02D4wreODvR4
	6fsN5M2atquUgX0VDCT1XkPGDD2QTh1mKkgmJN/NUAZrPYYalLRvLRAmntk3sPSMmu8hK+
	KPgd0V+JfVuqxEv7j+21YPuuRBgxmzRBQ7C2pGgwrqXnbGnlW4tWM16umUfPlWC37k2Zb3
	vPMUeR/mhKuGSPF7ZeBrvEHvGTp3fVr5/UmTtxdt7tGH9G+MCAFG/5ZtBBb12w==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Thu, 24 Dec 2026 19:46:01 +0100
Subject: [PATCH v2 31/33] MIPS: KVM: allocate the wired guest TLB array at
 vCPU creation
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
Message-Id: <20261224-rt-mips-preempt-rt-v2-31-be8ce9341ef3@bootlin.com>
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
 stable+noautosel@kernel.org, James Hogan <jhogan@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

kvm_vz_vcpu_save_wired() grows vcpu->arch.wired_tlb using
krealloc(GFP_ATOMIC) with irqs disabled which is wrong because
the slab allocator takes sleeping locks on PREEMPT_RT.

Pre-allocate the buffer in vcpu_init(), sized for the whole guest VTLB
as other entries cannot be wired, and free it in vcpu_uninit().

Octeon III forgot setting kvm_vz_guest_vtlb_size so we do it here.

Notice how this buffer leaked before.

Fixes: c992a4f6a9b0 ("KVM: MIPS: Implement VZ support")
Cc: <stable+noautosel@kernel.org> # small leak, no one noticed
Cc: James Hogan <jhogan@kernel.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-281700@kernel.org/
Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 arch/mips/include/asm/kvm_host.h |  1 -
 arch/mips/kvm/vz.c               | 46 ++++++++++++++++++----------------------
 2 files changed, 21 insertions(+), 26 deletions(-)

diff --git a/arch/mips/include/asm/kvm_host.h b/arch/mips/include/asm/kvm_host.h
index 34cb513f18d4..2a61b7307561 100644
--- a/arch/mips/include/asm/kvm_host.h
+++ b/arch/mips/include/asm/kvm_host.h
@@ -352,7 +352,6 @@ struct kvm_vcpu_arch {
 
 	/* wired guest TLB entries */
 	struct kvm_mips_tlb *wired_tlb;
-	unsigned int wired_tlb_limit;
 	unsigned int wired_tlb_used;
 
 	/* emulated guest MAAR registers */
diff --git a/arch/mips/kvm/vz.c b/arch/mips/kvm/vz.c
index ccab4d76b126..ba660bd8d787 100644
--- a/arch/mips/kvm/vz.c
+++ b/arch/mips/kvm/vz.c
@@ -2461,22 +2461,10 @@ static int kvm_vz_check_requests(struct kvm_vcpu *vcpu, int cpu)
 static void kvm_vz_vcpu_save_wired(struct kvm_vcpu *vcpu)
 {
 	unsigned int wired = read_gc0_wired();
-	struct kvm_mips_tlb *tlbs;
 	int i;
 
-	/* Expand the wired TLB array if necessary */
 	wired &= MIPSR6_WIRED_WIRED;
-	if (wired > vcpu->arch.wired_tlb_limit) {
-		tlbs = krealloc(vcpu->arch.wired_tlb, wired *
-				sizeof(*vcpu->arch.wired_tlb), GFP_ATOMIC);
-		if (WARN_ON(!tlbs)) {
-			/* Save whatever we can */
-			wired = vcpu->arch.wired_tlb_limit;
-		} else {
-			vcpu->arch.wired_tlb = tlbs;
-			vcpu->arch.wired_tlb_limit = wired;
-		}
-	}
+	wired = min(wired, kvm_vz_guest_vtlb_size);
 
 	if (wired)
 		/* Save wired entries from the guest TLB */
@@ -2494,7 +2482,7 @@ static void kvm_vz_vcpu_save_wired(struct kvm_vcpu *vcpu)
 static void kvm_vz_vcpu_load_wired(struct kvm_vcpu *vcpu)
 {
 	/* Load wired entries into the guest TLB */
-	if (vcpu->arch.wired_tlb)
+	if (vcpu->arch.wired_tlb_used)
 		kvm_vz_load_guesttlb(vcpu->arch.wired_tlb, 0,
 				     vcpu->arch.wired_tlb_used);
 }
@@ -2926,20 +2914,20 @@ static int kvm_vz_enable_virtualization_cpu(void)
 		guest_mmu_size = mmu_size - num_wired_entries() - 2;
 		guest_mmu_size = kvm_vz_resize_guest_vtlb(guest_mmu_size);
 		current_cpu_data.guest.tlbsize = guest_mmu_size + ftlb_size;
-
-		/*
-		 * Write the VTLB size, but if another CPU has already written,
-		 * check it matches or we won't provide a consistent view to the
-		 * guest. If this ever happens it suggests an asymmetric number
-		 * of wired entries.
-		 */
-		if (cmpxchg(&kvm_vz_guest_vtlb_size, 0, guest_mmu_size) &&
-		    WARN(guest_mmu_size != kvm_vz_guest_vtlb_size,
-			 "Available guest VTLB size mismatch"))
-			return -EINVAL;
 		break;
 	}
 
+	/*
+	 * Write the VTLB size, but if another CPU has already written,
+	 * check it matches or we won't provide a consistent view to the
+	 * guest. If this ever happens it suggests an asymmetric number
+	 * of wired entries.
+	 */
+	if (cmpxchg(&kvm_vz_guest_vtlb_size, 0, guest_mmu_size) &&
+	    WARN(guest_mmu_size != kvm_vz_guest_vtlb_size,
+		 "Available guest VTLB size mismatch"))
+		return -EINVAL;
+
 	/*
 	 * Enable virtualization features granting guest direct control of
 	 * certain features:
@@ -3051,6 +3039,12 @@ static int kvm_vz_vcpu_init(struct kvm_vcpu *vcpu)
 {
 	int i;
 
+	vcpu->arch.wired_tlb = kcalloc(kvm_vz_guest_vtlb_size,
+				       sizeof(*vcpu->arch.wired_tlb),
+				       GFP_KERNEL_ACCOUNT);
+	if (!vcpu->arch.wired_tlb)
+		return -ENOMEM;
+
 	for_each_possible_cpu(i)
 		vcpu->arch.vzguestid[i] = 0;
 
@@ -3072,6 +3066,8 @@ static void kvm_vz_vcpu_uninit(struct kvm_vcpu *vcpu)
 		if (last_exec_vcpu[cpu] == vcpu)
 			last_exec_vcpu[cpu] = NULL;
 	}
+
+	kfree(vcpu->arch.wired_tlb);
 }
 
 static int kvm_vz_vcpu_setup(struct kvm_vcpu *vcpu)

-- 
2.56.1

