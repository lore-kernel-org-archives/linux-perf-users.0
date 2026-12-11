Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013369;
	b=iD4EAh9mMuNbUTBwWBvb75LfPVyM+7Iw9bm4IyNSs0NT7M0pk8/lC6t8KMlRsYd6Vk/I
	 PnEmWevkYYKxcranCVfUxgU7qwxTJw/JcVNPPBNDG40j1IuMBNZJYNkjONX9DeixucPyE
	 hxYY40iJzuu5yog4lQgeMM9M42u48jg3aynOPpOwe/OQagHZ3gVr8IlOZltmSZeFcYRl6
	 u5unEgeUznmjogMYJkoPo17LbrYN9D/n3/i7RLab/CYJ31SbgrIGVRsrjmAHSy2B125oE
	 FUUqkaYdMpME8BmSqWa42ZYoE0cjsLqkaaJlK5XV62ErQXRxn+oN9WE+blVYe9oiquw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=;
	b=larmqgOFsDzYC3MztgUeoV6jeC3nv3y7Kg2B0BqxOQ9Txrj3A7zaNzoHrzKyKtCmwc4b
	 cr0Pu5nMBrSFutuiBpX2e5+ci8GBCMBgVMmI+rpe8R5aZ0Dhw/EEn+R/60ewyfdO3YUPo
	 EAdWSlvj1sr00cLGCMwYPA/Pv9Q8nR0CcVujviwZT7HLFyGfLZlQ0QycHymBJYeT0OwB+
	 HQPv9nQUUw0ElkM+XEOlqZxPF82sD1swy98dRTAVGvDhE3T95/l7R7ap1TOpGQc16rh8M
	 3pvD3Wl1CwsWW/0BmrIAYc6DnrMVTEg3Wig7odPH8mrNypZ2nvrCmTmhwOgPEVeWIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C0rl+8pN;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FD860A3830
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 18:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1FD860A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C0rl+8pN
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-571bc0b66d7so1604517b6e.3
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 10:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013368; x=1797618168; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=;
        b=C0rl+8pN/e3HNiAe1wpUPVfBCdP4Do8m7M0JLa5uKdwUq26GOdHwkBdTFESZ5/CEZ6
         1du9egEsgdK9Cyxlk5EcRV7KSQj9RXK3zyBZ/qeNuEO9NF3EPcim0w9YonM4HskzyUaU
         PnylOwZqaevBnjZmYxpsptY73d2PLPiYTEhUT3rJazYEGUUOwtFQatFwAz1QqxMFgdYh
         Jg3L/9SOJCTXZiyuxVwqasR6CzAWI21D88tXabBs5p8yu032333Stj9z25E3jPMiF2la
         pAJ0Rii5bIm9oTkh7Vi0M+Ym6SWCf5gcDsYkI5/qlxzobfUA/BGKcvGlMWx9N84hgAdQ
         dZxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013368; x=1797618168;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qjgj39iHtL8TrCfI/iHphUbjZ6++2PyqkGQ6z/2+vdE=;
        b=tFn5TuwX2+QOYDgh1nRI5EeUva5/cxPSgUpGfI0R2a6bDdBTcLAjo8dI/vmz4/d/pt
         Cf1wjZ0scwjcJ5UoIx6kE6Eupr/Rr0HldsUDnVbIYtTx2rNzkNxdmcKOpjw2ARvFntBU
         1Zn8rV2qZPBVp1Xn6eDxOkk52/WVXUIAsznMlSV25iQkXqcPyoxTqM2tO5JGrGw14q55
         XXbvrSylKudxUd3+dY5sGsrwqxI/ZR0XQhmwQboDKmDriBgGKEgHpB0jkzuCGpxofYyW
         f5KovV4m/Hwwu253nZvCRofzjtC0e8prkC/jqF6wDNjG0ceoUpgHOOQNqNuKGuSS+GPW
         ctVw==
X-Forwarded-Encrypted: i=1; AL+hErHyago/3kcb0MRycQRXZZwPeHYXnNjSwA2HrXAYW9R9yPgR0tNM2ooMGBjbP7Lh9QW5vcJL9Z70cqY+1SjoeYcQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/4Axw/xjziJOfNfdYfSZLIDTPxHrCFVGL7UOMHERVRjUF6lSk+
	VIkXwN7AJMAEne8MpytVeKdTn74xoiC9sme/AnG3sYZO730JrIy5dK270yMHNauuiKQdH2wPjHx
	PSGjwJB1NZ6eUZnwaf5pipGgcVA==
X-Received: from jafz12.prod.google.com ([2002:a05:6638:6ccc:b0:624:74eb:fc5e])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c3ea:b0:57e:dbc0:270b with SMTP id 5614622812f47-57fc638cf36mr3539141b6e.59.1797013367547;
 Fri, 11 Dec 2026 10:22:47 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:15 +0000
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
Message-ID: <20261211182238.2460233-9-coltonlewis@google.com>
Subject: [PATCH v11 08/31] perf: arm_pmuv3: Check cntr_mask before using pmccntr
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

When the PMU is partitioned, PMCCNTR_EL0 is reserved for the guest and
removed from cpuc->cntr_mask. Move the PMCCNTR_EL0 availability checks
(cpuc->cntr_mask and cpuc->used_mask) into armv8pmu_can_use_pmccntr()
and un-nest the 64-bit user-access fallback check in
armv8pmu_get_event_idx() so host CPU_CYCLES events fall back to
general-purpose event counters when PMCCNTR_EL0 is unavailable.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 973d4abcb3a6e..9ce915754b0a5 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1013,6 +1013,10 @@ static bool armv8pmu_can_use_pmccntr(struct pmu_hw_events *cpuc,
 	if (cpu_pmu->avoid_pmccntr)
 		return false;
 
+	if (!test_bit(ARMV8_PMU_CYCLE_IDX, cpuc->cntr_mask) ||
+	    test_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
+		return false;
+
 	return true;
 }
 
@@ -1025,14 +1029,15 @@ static int armv8pmu_get_event_idx(struct pmu_hw_events *cpuc,
 
 	/* Always prefer to place a cycle counter into the cycle counter. */
 	if (armv8pmu_can_use_pmccntr(cpuc, event)) {
-		if (!test_and_set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask))
-			return ARMV8_PMU_CYCLE_IDX;
-		else if (armv8pmu_event_is_64bit(event) &&
-			   armv8pmu_event_want_user_access(event) &&
-			   !armv8pmu_has_long_event(cpu_pmu))
-				return -EAGAIN;
+		set_bit(ARMV8_PMU_CYCLE_IDX, cpuc->used_mask);
+		return ARMV8_PMU_CYCLE_IDX;
 	}
 
+	if (armv8pmu_event_is_64bit(event) &&
+	    armv8pmu_event_want_user_access(event) &&
+	    !armv8pmu_has_long_event(cpu_pmu))
+		return -EAGAIN;
+
 	/*
 	 * Always prefer to place a instruction counter into the instruction counter,
 	 * but don't expose the instruction counter to userspace access as userspace
-- 
2.56.1.987.g2ec0ab4260-goog

