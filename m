Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013380;
	b=yAahzFvhUhc8sBjgZlQ9kM6raSGpEpVNdSy0mK9t/2yvO4K3Mo/kqJ7lJ8nzvRwUqToD
	 lLLPpUAPPi+lOYGezhlcl9iJEg4o39z4pkHcSQQVF3vUZCEqU3ZfIYPzUVIGOI5Y1QnXs
	 hF/YiLvEA48h76/hOYpHk+8uqcMdUjygYBawJDeQP/kCPObpH52G3c8f3R8XERrMrkwiZ
	 uEEO853Mw3xCWquvyX69mNG+bJOlgIqxnd3MphMA6gG7tgd+H7R0jdiUUQN9Q7aGyx/Je
	 0iWfqxC5RyPaS/Oj83Sj00mWjF0wxV8mjN0WDSNweR/a5t0ND4DXVS0xD1ZqNP4EWcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PF7OOpjClVeY6mYsnRFgSVl1N13HFeVXJh+6pI3QTL8=;
	b=Wa20S4A1qQrGS2DrwuSosbuCehkO2I3buUFe8x2uzmtKnO/pNhZz4DP3dPqe8otoezSA
	 OUka2OeXrBCb5MK8iDh8d6S8ncki96cFOqz/82wSkvQs5R+mwvQhYjMRUGDZddO1T9gTS
	 RqP6CbpHgWcGqaz0JHlbje3V76IQOMThu23NtkXW91mqeg5peWrOfACPStDlveecfaDPY
	 wHPfy6UpAnWnIC8eeHNcvPWdMu/2jHsWxsVAe9s8CpoJEwOq7dOW2/F393z5bD8oLgRoV
	 2UyMQ745e+OaEsM6KRxlAB5L5twu3GydonvbGP3qXSMdH+UWirfk3JlVSvgasQMoSuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lZnQnA6B;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB667606C79A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 18:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB667606C79A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lZnQnA6B
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4ab4f652f9bso1093930b6e.0
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 10:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013379; x=1797618179; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PF7OOpjClVeY6mYsnRFgSVl1N13HFeVXJh+6pI3QTL8=;
        b=lZnQnA6BuiGqnjZCosP/zhvU7vpKT+xmIYtxN9HMnuI4KI3IfYoRwwhCPQNpfU0SKs
         aEWI8LmiU5YcuBhGOrRI6dbsjRJPwTKl4EMj0Fc1frt91NFHqUG0aGGcpWrKHj2er2zC
         YMo+IBftMaKEoUppds66JZXac0cI8atiFZL/o186BgEIa/IIDKBA0XaQFDCrgT925laI
         T/H1ObNoOd3Leo7RYApn86B6FLMl1OIXn7izyDj72gSLr8WP47dDZA/eFpRwN62P5sSz
         tFa7EMN1xvZJ3q7ZDr+w7CB19SU1pFfV65A7RdofTO/frSFWALeVUB/HwZj3RJuJ3/3z
         Ku8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013379; x=1797618179;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PF7OOpjClVeY6mYsnRFgSVl1N13HFeVXJh+6pI3QTL8=;
        b=sKhyj2Aq4NMooRn7qpKvFbqxnIp5AGlDj7M87SraSDI2YLSkPNZH584n/UC2eFX+vI
         5QRuriTKugrw93RMHaNeKrQIBrJv59dHGhh/x93qMxjoGXa3qBbXDqAXObZNjoQnfjU6
         hiICy9Ojs2ol3mj5UB5wR8BdfYQ9VrsAvlhiiQchu/rFDfaHlitLG5fPm4sODPqihxtG
         oSAiQ0tOou17C9t4+VXfrEA2LyCQstNhOEm/chP6HKGqkOrR+iCfvWK/L4DAhoOCDsyl
         DuBZF8RfShcTE/uNpt/pgGN7QcUdzGkihzhK6J1uzbHYX9O4mb/6IG2JL6Q5MUwngSah
         6KCw==
X-Forwarded-Encrypted: i=1; AL+hErHo6HqamONVJC0AoZ0g1VDW295zSvlEOYr1NvbfH6WD7qWohZzykcCHEkaBPXe7rkFWL4p6F1mLZwkwESr0T97k@vger.kernel.org
X-Gm-Message-State: APuU4Z82CeTAxhYumq59Rtu0BjdQrjMRK9CoFx+s8zyzmo929x0cIMwT
	tI1b0mY84iSf4DjUzcZEpKBh+ajLfzojls8Xu2uXi1cQwv5JtgZyFgJrgzCNG86XkbRCJVdseel
	hEEMdDZk2tc25enf+d/7Dg0vbcQ==
X-Received: from jahd23.prod.google.com ([2002:a05:6638:86d7:b0:624:4ecc:508d])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a16:b0:571:ceaa:3e29 with SMTP id 5614622812f47-57fc5c9993emr3261975b6e.0.1797013378719;
 Fri, 11 Dec 2026 10:22:58 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:23 +0000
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
Message-ID: <20261211182238.2460233-17-coltonlewis@google.com>
Subject: [PATCH v11 16/31] KVM: arm64: Enforce PMU event filter at vcpu_load()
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

The KVM PMU event filter uAPI requires disallowed events not to count.
Because userspace can install or update the event filter independently
of guest register writes, re-apply the filter on every vCPU load as well
as on trapped PMEVTYPER<n>_EL0 and PMCCFILTR_EL0 writes, excluding all
exception levels in hardware whenever the selected event is blocked.

Teach kvm_pmc_counts_at_el2() to honor MDCR_EL2.HCCD for PMCCNTR_EL0 in
addition to MDCR_EL2.HPMD for non-hypervisor event counters, and reuse
kvm_pmc_counts_at_el{0,1,2}() in kvm_pmu_apply_single_event_filter() to
compute the physical EL0 and EL1 exclusion bits (remapping guest EL2
counting onto physical EL1 when is_hyp_ctxt(vcpu) is true).

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/pmu-direct.c | 76 +++++++++++++++++++++++++++++++++++++
 arch/arm64/kvm/pmu.c        |  7 +++-
 2 files changed, 82 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index 30aa8c628b811..f941f1d377d6f 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -266,6 +266,65 @@ u64 kvm_pmu_direct_reg_read(struct kvm_vcpu *vcpu, unsigned int reg)
 	}
 }
 
+static void kvm_pmu_apply_single_event_filter(struct kvm_vcpu *vcpu, u8 idx)
+{
+	struct kvm_pmc *pmc;
+	u64 guest_counters;
+	bool count_el0, count_el1;
+	u64 val, evsel;
+
+	guard(preempt)();
+
+	if (!kvm_pmu_part_on_cpu(vcpu))
+		return;
+
+	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	if (KVM_BUG_ON(idx >= KVM_ARMV8_PMU_MAX_COUNTERS ||
+		       !(guest_counters & BIT_ULL(idx)), vcpu->kvm))
+		return;
+
+	pmc = kvm_vcpu_idx_to_pmc(vcpu, idx);
+
+	if (idx == ARMV8_PMU_CYCLE_IDX) {
+		val = __vcpu_sys_reg(vcpu, PMCCFILTR_EL0);
+		val &= kvm_pmu_evtyper_mask(vcpu->kvm) &
+		       ~kvm_pmu_event_mask(vcpu->kvm);
+		evsel = ARMV8_PMUV3_PERFCTR_CPU_CYCLES;
+	} else {
+		val = __vcpu_sys_reg(vcpu, PMEVTYPER0_EL0 + idx);
+		val &= kvm_pmu_evtyper_mask(vcpu->kvm);
+		evsel = val & kvm_pmu_event_mask(vcpu->kvm);
+	}
+
+	if (vcpu->kvm->arch.pmu_filter &&
+	    evsel != ARMV8_PMUV3_PERFCTR_SW_INCR &&
+	    evsel != ARMV8_PMUV3_PERFCTR_CHAIN &&
+	    !test_bit(evsel, vcpu->kvm->arch.pmu_filter)) {
+		count_el0 = false;
+		count_el1 = false;
+	} else {
+		count_el0 = kvm_pmc_counts_at_el0(pmc);
+		if (is_hyp_ctxt(vcpu))
+			count_el1 = kvm_pmc_counts_at_el2(pmc);
+		else
+			count_el1 = kvm_pmc_counts_at_el1(pmc);
+	}
+
+	val &= ~(ARMV8_PMU_INCLUDE_EL2 |
+		 ARMV8_PMU_EXCLUDE_EL0 | ARMV8_PMU_EXCLUDE_EL1 |
+		 ARMV8_PMU_EXCLUDE_NS_EL0 | ARMV8_PMU_EXCLUDE_NS_EL1 |
+		 ARMV8_PMU_EXCLUDE_EL3);
+	if (!count_el0)
+		val |= ARMV8_PMU_EXCLUDE_EL0;
+	if (!count_el1)
+		val |= ARMV8_PMU_EXCLUDE_EL1;
+
+	if (idx == ARMV8_PMU_CYCLE_IDX)
+		write_pmccfiltr(val);
+	else
+		write_pmevtypern(idx, val);
+}
+
 /**
  * kvm_pmu_direct_reg_write() - Write a guest PMU register for Partitioned PMU
  * @vcpu: Pointer to vcpu struct
@@ -304,6 +363,7 @@ void kvm_pmu_direct_reg_write(struct kvm_vcpu *vcpu, unsigned int reg,
 		if (reg == PMCCFILTR_EL0)
 			mask &= ~kvm_pmu_event_mask(vcpu->kvm);
 		__vcpu_assign_sys_reg(vcpu, reg, val & mask);
+		kvm_pmu_apply_single_event_filter(vcpu, reg - PMEVTYPER0_EL0);
 		break;
 	case PMCNTENSET_EL0:
 		val &= kvm_vcpu_pmu_guest_counter_mask(vcpu);
@@ -365,6 +425,21 @@ u64 kvm_pmu_guest_counter_mask(void)
 	return kvm_vcpu_pmu_guest_counter_mask(kvm_get_running_vcpu());
 }
 
+static void kvm_pmu_apply_event_filter(struct kvm_vcpu *vcpu)
+{
+	struct arm_pmu *pmu = vcpu->kvm->arch.arm_pmu;
+	unsigned long guest_counters;
+	u8 i;
+
+	if (!pmu)
+		return;
+
+	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+
+	for_each_set_bit(i, &guest_counters, ARMPMU_MAX_HWEVENTS)
+		kvm_pmu_apply_single_event_filter(vcpu, i);
+}
+
 /**
  * kvm_pmu_load() - Load untrapped PMU registers
  * @vcpu: Pointer to struct kvm_vcpu
@@ -396,6 +471,7 @@ void kvm_pmu_load(struct kvm_vcpu *vcpu)
 	}
 
 	guest_counters = kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	kvm_pmu_apply_event_filter(vcpu);
 
 	for_each_set_bit(i, &guest_counters, ARMPMU_MAX_HWEVENTS) {
 		val = __vcpu_sys_reg(vcpu, PMEVCNTR0_EL0 + i);
diff --git a/arch/arm64/kvm/pmu.c b/arch/arm64/kvm/pmu.c
index 29e65a314a8a5..8d8cfc71408db 100644
--- a/arch/arm64/kvm/pmu.c
+++ b/arch/arm64/kvm/pmu.c
@@ -970,8 +970,13 @@ bool kvm_pmc_counts_at_el2(struct kvm_pmc *pmc)
 	struct kvm_vcpu *vcpu = kvm_pmc_to_vcpu(pmc);
 	u64 mdcr = __vcpu_sys_reg(vcpu, MDCR_EL2);
 
-	if (!kvm_pmu_counter_is_hyp(vcpu, pmc->idx) && (mdcr & MDCR_EL2_HPMD))
+	if (pmc->idx == ARMV8_PMU_CYCLE_IDX) {
+		if (mdcr & MDCR_EL2_HCCD)
+			return false;
+	} else if (!kvm_pmu_counter_is_hyp(vcpu, pmc->idx) &&
+		   (mdcr & MDCR_EL2_HPMD)) {
 		return false;
+	}
 
 	return kvm_pmc_read_evtreg(pmc) & ARMV8_PMU_INCLUDE_EL2;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

