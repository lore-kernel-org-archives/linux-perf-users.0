Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167304;
	b=4ZjbW5//eGFEvVliStrGZc39cT7XOHAP3RdCDKnJCAdUuwvxOi5y1m2dlpnXg9QDfpcv
	 dTQxVpG3QucnFtr3ouOF+AKjDTtD/VqSx4qLQjs5D7c2kIdLdpyn8pqcTKEPJCVlN+w+Y
	 FiYPtpBFTcKnf9FDY9pmEGhoozNxzZD96JEiq43DacKfN8eoyL+Kl+OZaLcKSIcQWkA3T
	 Alw1MoDy+f8LA96DZ+/KsXtBCqCztfW35Aed7zS6Xex/FshxVGWmnQcBezXTkX42IV7Xu
	 nwoCZSFxbwmHO9pIf8AL2thWnFYLcPpfHrPG120Gl/aBiowzRaUPccoP7ZH+4/QvlWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=nuO/6i4yKwSRAr6Lr/3Ig9p9A8/HbkfIm+sWSKS/dAQ=;
	b=EJ5lV34oIZlEIMRAV7++r7sZ0PbdDZDZ7p7e/29RHLbkEyo9kVDHJNzU80ajrrAXNlBT
	 XFxuD3O+YIrHDRASyf8FrdTqmzaKbDmh5HrHASRdLcyq/rO8UbKkgHP2Kmy69hVIL46EV
	 YR+EjtZ1oxWof5zzSykNYzgiuiy9B68EL8/pTZ0ICtN93+oNAPVQx/KuAw6HfddBJh2A/
	 kq7aHVKAx9uJo53Z43GAVGx+YOLqsubfkuBCDMQ9PQk3lxA0LQKvPNmgCc5svlRwHMcR8
	 c2bOZMZV6ITEHzgjrz8gVWHLcSBRWP8sAFKoj9K0rNA8ZCBAHcyw21Ux5wy4IaYOXKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mZGuZXFs;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF2E60A381C
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 23:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF2E60A381C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mZGuZXFs
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3846d5f54c1so13433864eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 15:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796167303; x=1796772103; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nuO/6i4yKwSRAr6Lr/3Ig9p9A8/HbkfIm+sWSKS/dAQ=;
        b=mZGuZXFsnLlzK+i3HZkJwVZgdi06vTcjb4/XlswdoGXTHtLalycw4sws1FmP5OMt60
         9bV7Inp4LPPlqM/gD+quvAbz23JvH2yf9fcnPvY+psf+erWfpsYG5a0jTXHxguM2MP/c
         2wB6mmmfyuYUjC+aO7XzOYUb7qEXSPg4hXaXxCgIZ3p5m23TnxU6COfIviPXot348vIK
         i3DRElyRcM6pr43PObF+EWKlhkNAWNeNU5eGmdZv1xC3dtPob/PJ1psx9rPDPioJpcbF
         ixhc3pIMiXRwlotC5SZAoQAHU/bWUCfuhIsF3xRJbnZhQIINXADR5x8EbOPkgqOVbwFK
         SElQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796167303; x=1796772103;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nuO/6i4yKwSRAr6Lr/3Ig9p9A8/HbkfIm+sWSKS/dAQ=;
        b=0HecirVWuV/M4SYUsPgWBq97ZIahOrAquydUTLg64R1ylaiB42E8ru36+tQFb2Xy3+
         V3HQkVRQoOefzGG9nOUlt5o1+kVMaPYp2TMoSeU8rRqzDjCHJpOmulS7Engl6Nxm674X
         uBGnvemXp8YRS6I5K6kaUYJO5/8t3BAw8nWuuuUNpp8bRrnJwJ+xlBBGLLu9vvbbH1P8
         3Li/SODZc/BQHCH0hHs3NQ6r1Nh2ZFmsvr84FzEjAiyrQuD6AkW+1IrnQfEhOQJMMBIL
         zGH2pXOiZMNlkSe7j+sEt5K/uhbVL1sv+ZV3gynOEZxW38cyrgOQn+eeX18cAl5aqCba
         NdkA==
X-Forwarded-Encrypted: i=1; AL+hErEETPnu8sHwNyYF7+5/IY3+MxmvEAvXTo+DcJQKLH3yYKb0UWKV2O32INHGrUHzMm5ou4D3VGKmEvn7HT5y9DJW@vger.kernel.org
X-Gm-Message-State: APuU4Z/Hd1T7pTDExnP+73ZQK75H87TPDy/dMF7Fu0Xt9ZDrJBL7rhJd
	YW2XSQ4GSKGpLLaH3jQV+6G4s3j1zUEiIVLdKoByK0mbPGviEIpJk+F5KfbQmKHeUukriu9VV4E
	hzJWrpWkQBw==
X-Received: from dycmv2.prod.google.com ([2002:a05:693c:2802:b0:386:b5d2:c426])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:a986:b0:386:c6e4:5732
 with SMTP id 5a478bee46e88-386c6e458eamr31183268eec.3.1796167302918; Tue, 01
 Dec 2026 15:21:42 -0800 (PST)
Date: Tue,  1 Dec 2026 15:21:07 -0800
In-Reply-To: <20261201232116.1988791-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201232116.1988791-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261201232116.1988791-8-irogers@google.com>
Subject: [RFC PATCH 07/16] KVM: loongarch: Implement kvm_arch_vcpu_get_ip_gpa()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>
Cc: Marc Zyngier <maz@kernel.org>, Alexei Starovoitov <ast@kernel.org>, linux-perf-users@vger.kernel.org, 
	kvm@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Implement kvm_arch_vcpu_get_ip_gpa() on LoongArch so PERF_SAMPLE_HOST_IP
translates the guest PC to a guest physical address using non-faulting
guest memory reads.

Handle direct-addressing mode, DMWIN0/DMWIN1 instruction fetch windows,
and PWCTL0/PWCTL1 multi-level page-table walks (up to 4 levels plus huge
pages) with execute and PLV/RPLV permission checks using
kvm_vcpu_read_guest_nofault().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 arch/loongarch/kvm/vcpu.c | 104 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/arch/loongarch/kvm/vcpu.c b/arch/loongarch/kvm/vcpu.c
index 76afd386abd2..32985380a636 100644
--- a/arch/loongarch/kvm/vcpu.c
+++ b/arch/loongarch/kvm/vcpu.c
@@ -4,9 +4,12 @@
  */
 
 #include <linux/kvm_host.h>
+#include <asm/addrspace.h>
 #include <asm/fpu.h>
+#include <asm/kvm_csr.h>
 #include <asm/lbt.h>
 #include <asm/loongarch.h>
+#include <asm/pgtable-bits.h>
 #include <asm/setup.h>
 #include <asm/time.h>
 #include <asm/timex.h>
@@ -396,6 +399,107 @@ unsigned long kvm_arch_vcpu_get_ip(struct kvm_vcpu *vcpu)
 	return vcpu->arch.pc;
 }
 
+static bool kvm_loongarch_pte_exec_allowed(u64 entry, unsigned long plv)
+{
+	unsigned long entry_plv = (entry & _PAGE_PLV) >> _PAGE_PLV_SHIFT;
+
+	if (!(entry & _PAGE_VALID) || (entry & _PAGE_NO_EXEC))
+		return false;
+	if (plv > entry_plv)
+		return false;
+	if ((entry & _PAGE_RPLV) && plv != entry_plv)
+		return false;
+	return true;
+}
+
+gpa_t kvm_arch_vcpu_get_ip_gpa(struct kvm_vcpu *vcpu)
+{
+	unsigned long gva = vcpu->arch.pc;
+	unsigned long crmd, plv, dmw0, dmw1, pgd, pwctl0, pwctl1;
+	struct {
+		unsigned int base;
+		unsigned int width;
+	} dirs[4];
+	unsigned int ptbase, ptwidth;
+	u64 entry;
+	gpa_t table_gpa;
+	int i;
+
+	preempt_disable();
+	crmd = read_gcsr_crmd();
+	dmw0 = read_gcsr_directwin0();
+	dmw1 = read_gcsr_directwin1();
+	pgd = (gva & BIT_ULL(63)) ? read_gcsr_pgdh() : read_gcsr_pgdl();
+	pwctl0 = read_gcsr_pwctl0();
+	pwctl1 = read_gcsr_pwctl1();
+	preempt_enable();
+
+	if ((crmd & CSR_CRMD_DA) && !(crmd & CSR_CRMD_PG))
+		return gva & TO_PHYS_MASK;
+
+	if (!(crmd & CSR_CRMD_PG))
+		return INVALID_GPA;
+
+	plv = crmd & CSR_CRMD_PLV;
+	if (((dmw0 & BIT(plv)) && ((dmw0 ^ gva) >> 60) == 0) ||
+	    ((dmw1 & BIT(plv)) && ((dmw1 ^ gva) >> 60) == 0))
+		return gva & TO_PHYS_MASK;
+
+	dirs[0].base = (pwctl1 >> CSR_PWCTL1_DIR3BASE_SHIFT) & 0x3f;
+	dirs[0].width = (pwctl1 >> CSR_PWCTL1_DIR3WIDTH_SHIFT) & 0x1f;
+	dirs[1].base = (pwctl1 >> CSR_PWCTL1_DIR2BASE_SHIFT) & 0x3f;
+	dirs[1].width = (pwctl1 >> CSR_PWCTL1_DIR2WIDTH_SHIFT) & 0x1f;
+	dirs[2].base = (pwctl0 >> CSR_PWCTL0_DIR1BASE_SHIFT) & 0x1f;
+	dirs[2].width = (pwctl0 >> CSR_PWCTL0_DIR1WIDTH_SHIFT) & 0x1f;
+	dirs[3].base = (pwctl0 >> CSR_PWCTL0_DIR0BASE_SHIFT) & 0x1f;
+	dirs[3].width = (pwctl0 >> CSR_PWCTL0_DIR0WIDTH_SHIFT) & 0x1f;
+	ptbase = (pwctl0 >> CSR_PWCTL0_PTBASE_SHIFT) & 0x1f;
+	ptwidth = (pwctl0 >> CSR_PWCTL0_PTWIDTH_SHIFT) & 0x1f;
+
+	if (ptbase < 12 || ptbase > 16 || !ptwidth || ptbase + ptwidth > 48)
+		return INVALID_GPA;
+
+	table_gpa = pgd & GENMASK_ULL(47, 12);
+	for (i = 0; i < ARRAY_SIZE(dirs); i++) {
+		unsigned long idx;
+
+		if (!dirs[i].width)
+			continue;
+		if (dirs[i].base < ptbase + ptwidth ||
+		    dirs[i].base + dirs[i].width > 63)
+			return INVALID_GPA;
+
+		idx = (gva >> dirs[i].base) & ((1UL << dirs[i].width) - 1);
+		if (kvm_vcpu_read_guest_nofault(vcpu,
+						table_gpa + idx * sizeof(u64),
+						&entry, sizeof(entry)))
+			return INVALID_GPA;
+
+		if (entry & _PAGE_HUGE) {
+			if (dirs[i].base >= 48 ||
+			    !kvm_loongarch_pte_exec_allowed(entry, plv))
+				return INVALID_GPA;
+			return (entry & GENMASK_ULL(47, dirs[i].base)) |
+			       (gva & GENMASK_ULL(dirs[i].base - 1, 0));
+		}
+
+		table_gpa = entry & GENMASK_ULL(47, 12);
+	}
+
+	if (kvm_vcpu_read_guest_nofault(vcpu,
+					table_gpa +
+					(((gva >> ptbase) & ((1UL << ptwidth) - 1)) *
+					 sizeof(u64)),
+					&entry, sizeof(entry)))
+		return INVALID_GPA;
+
+	if (!kvm_loongarch_pte_exec_allowed(entry, plv))
+		return INVALID_GPA;
+
+	return (entry & GENMASK_ULL(47, ptbase)) |
+	       (gva & GENMASK_ULL(ptbase - 1, 0));
+}
+
 /*
  * Returns true if a Performance Monitoring Interrupt (PMI), a.k.a. perf event,
  * arrived in guest context.  For LoongArch64, if PMU is not passthrough to VM,
-- 
2.56.1.915.g69d5ec7298-goog

