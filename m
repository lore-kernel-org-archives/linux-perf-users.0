Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013365;
	b=zQob6OrVJSf5Pxqr8NPmkRA4Uk7yJ+fkhDDnW1WL0JcG2aYJIy6NOAANcy2VV0r/POG4
	 rlWIXq1wQeigrtQTuHJ+YA0aArmuCtRQtP9NYYQFdWdsmsma2yubt1/HF31KLzRFwQ2Yn
	 0XT11gwNtntHzgnmU17CGGKR9jUJG/R4drn2rVUvKhAzKPHkaeH4K/mLpSHEpXAYcaGHS
	 2Q6Qa5jQvK6icKuUiJzCJnJbc1FDKT4xhqwdhiOoQWT/JFbTioUIJs3lkF9NycTm0tolM
	 iqke7+PKvwutFFj9xUsfBe0AUl4EMXO4/c7XFv8MJf/RyT5C9F/PaFx/090IMSDd2jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GAK3I4Z7FeqNDsBaVoSeOzMjngrH/xZOVT20jAWXyp8=;
	b=CoadHTV3UqlRPGlrqTwRYWTCSJm2bZOb4ksLsJ23WBqkFxDl/W6oz6BMqqavki34w6RE
	 zrr0RrJaXLVmuAzIAJKfJyXeS0kx08avSMNKrZrUqiAYmn4fBrDcgKx6tU8xBWS773k22
	 FSblb/niqZuI3DY/F4CLaEPT5rbXOFb45QSvXEDwh4nuFonPA/I/RdbK4hdjA/oA3rw84
	 uaEmlrfa14vnZnbZP7ityhonMiaMwCTenC+v7opBJKl8ekupXjnExMB8ZLGTcPuXrYE4q
	 AaGodJounQtQ1zNeMaQ1vw4hmxyTpxJTCEDl+iuDrZcocbodYBgKL66Yn1Vq6QAgkmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="dOPf/cYh";
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD0860A260E
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 18:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD0860A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dOPf/cYh
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8628955a085so1648919a34.3
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 10:22:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013363; x=1797618163; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAK3I4Z7FeqNDsBaVoSeOzMjngrH/xZOVT20jAWXyp8=;
        b=dOPf/cYh9fCsGylvVi6TR29mm+eSzVHZdFhrNnTScNwnh7pw37MvTuqCJD37KEGlPg
         HTo4ffTOvoeOdxoaxrW1plu4xf5Cai5rsGv113DJNyz7NFJWWNiwcoTZU+ummdgPGMa+
         qiOOXgIwKLzMIhuA01wfX+vsaiJ74tJLV8Z3Sri4Y+Z9U0vGpmDf5KDz+p0ZWu3JhnGI
         oabYzgYqzqSXBg3yjr1wbMg3n8FTfi6lK2fdxyLZoRA105JtrgYH2TfHsmtOjnG0cvsX
         rmDA2VHgYemlM/BxwtTW5T9QTIMAoCOQUnAXQiPQri9j89z6yA8rUIp8N0N8jCIgCaW6
         4+fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013363; x=1797618163;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GAK3I4Z7FeqNDsBaVoSeOzMjngrH/xZOVT20jAWXyp8=;
        b=RFmAqr8RPtQbIX7Qk3K+46/kvRem6O5zxRgCnDrRlWtnHer8KAM6Qk/Anzn/GOGzhR
         MRe7aQYdJ07cFOt8mUccRvnB2thVTabL2aJ6sLYdoE3zVZyqaRtrqBsdaKcKVnqxsjIM
         weoUvW0rFS4+gW0xU8P65psSaBtYT0eS9Ca+bhHl5hAeoBaQVu8FnO/HvpaHpUkrn2oq
         kUovnc30bdQcVrJlec3JKInUceWD6qCG3BtO5sLJCbEOas1YJGmHn/9zQDTu2fQDsXE5
         yzw+mftwJEC0l0ibV2POyeaCW4GxGJcaMaC+w3LE020bnREmR8k6S/8glnHOopUb0nnw
         trYA==
X-Forwarded-Encrypted: i=1; AL+hErEC9Vg4wDfuk6i/j86N7xHmP8pTNT8q/ENUcqVxsKuwAgjDcNrI86tSoGdCO/7BOu30nTp7debU/8yi5z9Slhto@vger.kernel.org
X-Gm-Message-State: APuU4Z+lBSyUSN5/yB3YhQpCTSqYEHrLtjLkzJHOdZ4ghzgQM2cyg3QS
	LNPyGTaP0IfHzfKHoAsw/KR2r5uHsI37c1y1v1yvmkAZiFeasd+G8jkw05lQ0/RyeUvg2v9S/zs
	mHvPb3v5/VHwFsPBw7ua/WmAyDA==
X-Received: from jabfl29.prod.google.com ([2002:a05:6638:63dd:b0:622:e8c5:cc68])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2381:b0:4d6:9283:1df2 with SMTP id 5614622812f47-57fc63ab9b7mr3813668b6e.61.1797013363220;
 Fri, 11 Dec 2026 10:22:43 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:11 +0000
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
Message-ID: <20261211182238.2460233-5-coltonlewis@google.com>
Subject: [PATCH v11 04/31] KVM: arm64: Use nr_pmu_counters in kvm_pmu_implemented_counter_mask()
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

kvm_pmu_implemented_counter_mask() returns the bitmask of all counters
implemented by the VM (0..N-1 and PMCCNTR_EL0). Previously it extracted
N from kvm_vcpu_read_pmcr(vcpu), which commit 600f6fa5c90c ("KVM: arm64:
Let kvm_vcpu_read_pmcr() return an EL-dependent value for PMCR_EL0.N")
changed to substitute MDCR_EL2.HPMN for PMCR_EL0.N whenever
vcpu_has_nv(vcpu) && !vcpu_is_el2(vcpu).

As a result, when kvm_vcpu_reload_pmu() services KVM_REQ_RELOAD_PMU
while the vCPU is at EL1 or EL0 (for example, when entering a nested
guest after an L1 MDCR_EL2 update), kvm_pmu_implemented_counter_mask()
omits HPMN..N-1 and kvm_vcpu_reload_pmu() wipes L1's hypervisor counter
bits in PMOVSSET_EL0, PMINTENSET_EL1, and PMCNTENSET_EL0.

Fix this in three parts:
- Read vcpu->kvm->arch.nr_pmu_counters directly in
  kvm_pmu_implemented_counter_mask() so the VM-wide implemented mask is
  independent of the vCPU's current exception level.
- Use kvm_pmu_accessible_counter_mask(vcpu) & ~BIT(ARMV8_PMU_CYCLE_IDX)
  for PMCR_EL0.P event counter resets instead of open-coding the
  subtraction of kvm_pmu_hyp_counter_mask(vcpu) below EL2.
- Mask trapped reads in access_pmcnten(), access_pminten(), and
  access_pmovs() with kvm_pmu_accessible_counter_mask(vcpu) (matching
  existing write masking) so retained hypervisor counter bits in
  HPMN..N-1 read as zero at EL1 and EL0.

Fixes: 600f6fa5c90c ("KVM: arm64: Let kvm_vcpu_read_pmcr() return an EL-dependent value for PMCR_EL0.N")
Fixes: 9a1c58cfefb0 ("KVM: arm64: nv: Adjust range of accessible PMCs according to HPMN")
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu-emul.c | 5 +----
 arch/arm64/kvm/pmu.c      | 2 +-
 arch/arm64/kvm/sys_regs.c | 6 +++---
 3 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
index 22cc2e5cd2335..2dad35ec2917c 100644
--- a/arch/arm64/kvm/pmu-emul.c
+++ b/arch/arm64/kvm/pmu-emul.c
@@ -431,12 +431,9 @@ void kvm_pmu_handle_pmcr(struct kvm_vcpu *vcpu, u64 val)
 		kvm_pmu_set_counter_value(vcpu, ARMV8_PMU_CYCLE_IDX, 0);
 
 	if (val & ARMV8_PMU_PMCR_P) {
-		unsigned long mask = kvm_pmu_implemented_counter_mask(vcpu) &
+		unsigned long mask = kvm_pmu_accessible_counter_mask(vcpu) &
 				     ~BIT(ARMV8_PMU_CYCLE_IDX);
 
-		if (!vcpu_is_el2(vcpu))
-			mask &= ~kvm_pmu_hyp_counter_mask(vcpu);
-
 		for_each_set_bit(i, &mask, 32)
 			kvm_pmu_set_pmc_value(kvm_vcpu_idx_to_pmc(vcpu, i), 0, true);
 	}
diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index bcb7389733d73..29e65a314a8a5 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -852,7 +852,7 @@ u8 kvm_arm_pmu_get_pmuver_limit(void)
 
 u64 kvm_pmu_implemented_counter_mask(struct kvm_vcpu *vcpu)
 {
-	u64 val = FIELD_GET(ARMV8_PMU_PMCR_N, kvm_vcpu_read_pmcr(vcpu));
+	u64 val = vcpu->kvm->arch.nr_pmu_counters;
 
 	if (val == 0)
 		return BIT(ARMV8_PMU_CYCLE_IDX);
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index 1c67f0e2bc7a7..aeef98d97570a 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -1359,7 +1359,7 @@ static bool access_pmcnten(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 
 		kvm_pmu_reprogram_counter_mask(vcpu, val);
 	} else {
-		p->regval = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
+		p->regval = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0) & mask;
 	}
 
 	return true;
@@ -1383,7 +1383,7 @@ static bool access_pminten(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 			/* accessing PMINTENCLR_EL1 */
 			__vcpu_rmw_sys_reg(vcpu, PMINTENSET_EL1, &=, ~val);
 	} else {
-		p->regval = __vcpu_sys_reg(vcpu, PMINTENSET_EL1);
+		p->regval = __vcpu_sys_reg(vcpu, PMINTENSET_EL1) & mask;
 	}
 
 	return true;
@@ -1463,7 +1463,7 @@ static bool access_pmovs(struct kvm_vcpu *vcpu, struct sys_reg_params *p,
 			/* accessing PMOVSCLR_EL0 */
 			__vcpu_rmw_sys_reg(vcpu, PMOVSSET_EL0, &=, ~(p->regval & mask));
 	} else {
-		p->regval = __vcpu_sys_reg(vcpu, PMOVSSET_EL0);
+		p->regval = __vcpu_sys_reg(vcpu, PMOVSSET_EL0) & mask;
 	}
 
 	return true;
-- 
2.56.1.987.g2ec0ab4260-goog

