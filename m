Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013367;
	b=U9yCrCONVOwMtVHbZAG5PzFBCmLz7tzBMpuzOafPwEj7bWt6JKsfLWJkB3f3eM1hUl4I
	 fsqRglZVXkkf38qtS+p+dBD5cArTGBXK5OEJTwkagPGP1Ca7zvJaXbnssQmo1pISiJ+j6
	 58lR44DgyJf7I3huJLDi9Owp8a0XWAO1eDMLC1UZ37T1ahVM8lid9rT1v2rXrSOrCP+zs
	 YLgUhtPor41KeLIl+L2FS4EqeUF8IcYV+xQwYa31KqgIXSeog8s1KvlXvBOxqOWWIowMD
	 IVsaUok7z4LRlvNTA1nwRvbgE4VlA/FrgHU9/fBncjJRtSAA+mWiBt6qWQX0/M1fNEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=mduSd/iac4PA4u1EdXq6aDOmsqxWnfZLoVKvOa5Hs34=;
	b=uLaWoEMdGdLKRjNABfgnOWRv24rWs6Kwn0yU0WxC2jaFRfBjrHeFovve/h7/pYOJXMdX
	 ivPt912C9oMETYuCssLr+ZQM0QOQsAYPaBrux9RiBICNc+9La8N1NzqX6M7j8cRrLd+PP
	 IFM0IYME6NN3OGOkPimxTrSbEj6A0h+s4q1rFZAvb44BOInegxsXXuoHOVMzpWEunIuAG
	 Hv4OMNrhsunpgeFQCUqmclP4LRQEzKbygei9kw2nqhLBU/mwUlfAulSQm/lwRHEgtGw5V
	 yp1v+nBn5+KUx8Bv1sGZR1czjeOmZ1NwNUhbcwXXZcGFPmEl5SO1UYxsglDmEt0pRMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y+JXx4ia;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA2960A2637
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 18:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA2960A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y+JXx4ia
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8255327a28fso1121922a34.0
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 10:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013365; x=1797618165; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mduSd/iac4PA4u1EdXq6aDOmsqxWnfZLoVKvOa5Hs34=;
        b=Y+JXx4iapaGaZ3Oj1iaLfgtvVTwe+Gc1QTFmIs9ed0j/UMe7hOjObve5oRH0hzJqWu
         /ALn0xhj9tZnEhLMl3u85dqFyyQ3RHclQFHkBEPdZoldhV7QspjZF7fBC2CrclDtJHHj
         RV0EyUJ5+um3LMfZN8AZyZ8IK48ntSehSUxDPifEZ32dLyIj27IT+DjB2dG5QfOt8wPn
         VVBVcKVkNh2+PFb/d22cdwlFu0vdleIpY3bOfe6d/pPauRSUESR299nHqwbZEt8Cgwe4
         gpe5kOkiJEOcc/PJPxNzt0gc7QtGZSVL/1u+o0CfHT5hhxI1aobG2aGQ3gtBGs5FzWIc
         BXtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013365; x=1797618165;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mduSd/iac4PA4u1EdXq6aDOmsqxWnfZLoVKvOa5Hs34=;
        b=HQxqM+mls+/pBCmx36YBdAxa0+T5Ni3tNdpst9ZowDsrXyFT8l/x3Q0oFTQM1Hl34H
         4Wf00ZH8Ah+4XmnBcVE0WTTlLoPxaY0oY4hGnLd7tmKYm5GDaKNPJjaQcM/gkZgEHSxn
         6fPcL9VdS6CL6jcx9NItFkUPazqZhLnKlavpn1/ZRZH1O5vqggXmQX/ogsnhHvVypW7J
         gpGK0GubdyJ+8zgJcHdKp6FyHcQGNGy1FstWC54wNKGa8DCWYujNZqayQ2mh0EhXr3+0
         p7loavUjzCqKQ68OlACjfpp5i8LsBfwAOImKZiH1A+us8swwhY9Hd7cdx4bsvoPOfnkG
         2tZw==
X-Forwarded-Encrypted: i=1; AL+hErFuyern3BIEswUyAiU2SJ9ZN9DLRjPjfw7/AckBYamw9rhNkAjRjhuuOuh9j9bCvfWjgk71LRyd0JkTbyZV0vlO@vger.kernel.org
X-Gm-Message-State: APuU4Z/tKpSj79GeoESzJSbgQMSRF2TGO0wuHSTLvFEssbpGbZAaQIdJ
	gg/AUiGeOrq86C4DFNa0OrdKQFxz3nG1rlbfYe/+68AaOzKbKpZKHBATEoPFNWF32BdmxFUurCW
	WmKkaj8wsLR9idr6982qhXu52Hg==
X-Received: from ilb12-n1.prod.google.com ([2002:a05:6e02:530c:10b0:53c:4256:9ce1])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:229b:20b0:57e:b6f5:3ebb with SMTP id 5614622812f47-57fc5e86e24mr2562957b6e.6.1797013365330;
 Fri, 11 Dec 2026 10:22:45 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:12 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-6-coltonlewis@google.com>
Subject: [PATCH v11 05/31] KVM: arm64: Ignore HPMN for userspace PMU register access
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Userspace save and restore (KVM_GET_ONE_REG / KVM_SET_ONE_REG) must
observe and preserve all VM-implemented PMU counters
([0..nr_pmu_counters-1] plus PMCCNTR_EL0), independent of the vCPU's
current exception level or MDCR_EL2.HPMN.

Currently, two UAPI callbacks still depend on guest execution context
when a nested vCPU (KVM_ARM_VCPU_HAS_EL2) is paused below EL2
(!vcpu_is_el2(vcpu)) with MDCR_EL2.HPMN < nr_pmu_counters:

- set_pmreg() and get_pmreg() (backing PMINTEN{SET,CLR}_EL1,
  PMCNTEN{SET,CLR}_EL0, and PMOVS{SET,CLR}_EL0) mask register values
  with kvm_pmu_accessible_counter_mask(), which strips L1 hypervisor
  counter bits [HPMN..N-1]. Saving a vCPU paused in L2 hides those bits,
  and restoring them while paused in L2 permanently clears them.
- get_pmcr() calls kvm_vcpu_read_pmcr(), which substitutes
  MDCR_EL2.HPMN for PMCR_EL0.N below EL2, corrupting the saved
  PMCR_EL0.N value.

Switch set_pmreg() and get_pmreg() back to
kvm_pmu_implemented_counter_mask(), and have get_pmcr() populate
PMCR_EL0.N directly from vcpu->kvm->arch.nr_pmu_counters using
u64_replace_bits(). Keep kvm_vcpu_read_pmcr() and
kvm_pmu_accessible_counter_mask() for guest trap paths.

Fixes: 9a1c58cfefb0 ("KVM: arm64: nv: Adjust range of accessible PMCs according to HPMN")
Fixes: 600f6fa5c90c ("KVM: arm64: Let kvm_vcpu_read_pmcr() return an EL-dependent value for PMCR_EL0.N")
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/sys_regs.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index aeef98d97570a..6058641310715 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -1081,8 +1081,8 @@ static u64 reset_pmcr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r)
 		pmcr |= ARMV8_PMU_PMCR_LC;
 
 	/*
-	 * The value of PMCR.N field is included when the
-	 * vCPU register is read via kvm_vcpu_read_pmcr().
+	 * The value of PMCR.N field is included when the vCPU register
+	 * is read via kvm_vcpu_read_pmcr() or get_pmcr().
 	 */
 	__vcpu_assign_sys_reg(vcpu, r->reg, pmcr);
 
@@ -1323,7 +1323,7 @@ static bool access_pmu_evtyper(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 
 static int set_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 val)
 {
-	u64 mask = kvm_pmu_accessible_counter_mask(vcpu);
+	u64 mask = kvm_pmu_implemented_counter_mask(vcpu);
 
 	__vcpu_assign_sys_reg(vcpu, r->reg, val & mask);
 	kvm_make_request(KVM_REQ_RELOAD_PMU, vcpu);
@@ -1333,7 +1333,7 @@ static int set_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 va
 
 static int get_pmreg(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r, u64 *val)
 {
-	u64 mask = kvm_pmu_accessible_counter_mask(vcpu);
+	u64 mask = kvm_pmu_implemented_counter_mask(vcpu);
 
 	*val = __vcpu_sys_reg(vcpu, r->reg) & mask;
 	return 0;
@@ -1505,7 +1505,9 @@ static bool access_pmuserenr(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 static int get_pmcr(struct kvm_vcpu *vcpu, const struct sys_reg_desc *r,
 		    u64 *val)
 {
-	*val = kvm_vcpu_read_pmcr(vcpu);
+	*val = u64_replace_bits(__vcpu_sys_reg(vcpu, PMCR_EL0),
+				vcpu->kvm->arch.nr_pmu_counters,
+				ARMV8_PMU_PMCR_N);
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

