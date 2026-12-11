Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013399;
	b=p5ty7XXe/7Ib/3f37c3X5W6vfVVFKZ7Sd+4UXy2x2Y6rOatBlJwUcOQqN0cpEABgtxo8
	 2rzCmpr41wQ7DoAg6ZvZRO8t7pfQtdwv3OjSQu6gTHxx66xGPk6zqeehAgDDjJTKNOhZz
	 mneZq1ehZ234RStlYIeS6bXOqIdTljrl7Ub6lE9cGhtFJbINRSyr+WJVya18yvnbNpGSU
	 4Jcs9ibzIyVQQ2ElZ1sEyRZyQ9IeYRcIj3dgFLfHnqO25LObcSoErBA/eX+FcxsBpt3MU
	 JnMKI6ZrU2fKjKdEOzCp3H9tNHl19u5DK6lhBbb1Y0hS0Otn+hVRlvuxe1NB9YS5h1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P79hUDevOpi96/jEfoCHL2LbugOb0rHgdyYtZZf2C3A=;
	b=KG/pvI/c/e1yCSbyqxHTDIi3nPW45FNqvYR+QWwDJHJ8i7rpAqP+xUBUML+Xhw9ECLYt
	 SzcTyQUBHf1ZWvPZRlquUEUZ0lzL04BjdwlVOLxfYORVxK941xOlQMbD+pdLF1rdBHWwZ
	 6j0uQzq8IYh5yHMpqwr7O+M+bNsgaaL03TVMJ4DR7GhkfsYC/gC4jOuF0kYshXNGfr30m
	 +TQd8uM3lgj9AvbKFgIPNQQcgri+Kvi4gSkpz/T2aV7v1Zs8IKDx6OqEFf4El6ilK3ibE
	 iH9AfO80SesGI/Q2NNG/IpP19CimMEiDMYcqoyCRH9rcZUm2xGhqY5l85vxwFdF1gGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G87H6QN+;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B8D60A6F5E
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 18:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B8D60A6F5E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G87H6QN+
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4e937c5bd4fso956271b6e.2
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 10:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013398; x=1797618198; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P79hUDevOpi96/jEfoCHL2LbugOb0rHgdyYtZZf2C3A=;
        b=G87H6QN+DtVykivAuJjFSu3PGHSGYs0zn91MqZnTg/JPS83ly9WyHQDU7rk19y0BX9
         aeQO70rhgz9/4iGXG+BvzTW4qmMz/6cXDnJUntGa29jtW4IiUlLVt1gYaiYnQ35woDS2
         YTpFcGLYoEfCOyL7E9+Pbqzmprr7nV1Uup3n4lqK4/SidW3a7dh0FQ+mis82PtUbfAoz
         6uiupq3ZPKwRmIYpqljpqbuREkp9RUNULYK7UEORHs7jeZTnBCRydFPu4vz1y7lLse0F
         j1lKRt1pnVSI9aIEQzE3guESSQWo8JZqVKZ3GbEQHSmCPXQrXtIK71JYuMCJdTALbpa2
         ILYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013398; x=1797618198;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P79hUDevOpi96/jEfoCHL2LbugOb0rHgdyYtZZf2C3A=;
        b=om/Ua33Yn69ysdnQj44crjpp5P2m7UT0If6Ubv95dZpfVnHGWfrTzQZ4bPohMJf+lA
         2ShuVboYqQH5z8N1U8FgmQrz1oo2jx3U9O2kfDif1u7xKE/8ABFavPK1pwDiFAPy4btG
         c+MEsrgtd5FTmfAAAgKNmEucsLukqxor+7ey2hGIduz+dUCPvxjPc+ORp1IB3ko8Y3ao
         vkYCXV6wRSomnmgEwFaT46nPysvmgj2Gvm24yfxPwyWVeMGw7pLimIVX14AFZUdJg6s4
         8iYqH2bSFB4PKtP41NyQ0/5A7hGUkoxhWi4sr+h6nVenUx/g+n4m4PSWOAZNSZkJh0vC
         AuHg==
X-Forwarded-Encrypted: i=1; AL+hErHKNJRLmrB8DiuVDIhUs/VswPif4Lo+YOV09XbePjauTi3M+rPwQhbFywlEGfBEFp1o0Y2WEx4hKMHbBHigWjxb@vger.kernel.org
X-Gm-Message-State: APuU4Z8gh7wHigUs8pVqqDRQbRTZwPBXWZXN0nqxfGBE/x8qsE/eMo7i
	gsQSGbCH5oCyakwtsvLOJVNDbPiiw0XwbiV3mwzZFeuaWywmOdi2rbtsTtNerzjKVYG2mYcEmLs
	kQeVBeewZ3mOfT2w4sNGCa7m2pw==
X-Received: from ilbek18-n1.prod.google.com ([2002:a05:6e02:4f12:10b0:54e:8b50:f9d4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1a29:b0:57f:8573:1db4 with SMTP id 5614622812f47-57fc6272cbemr3720879b6e.21.1797013398052;
 Fri, 11 Dec 2026 10:23:18 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:34 +0000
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
Message-ID: <20261211182238.2460233-28-coltonlewis@google.com>
Subject: [PATCH v11 27/31] KVM: arm64: Forward FGT traps for PMXEVTYPER_EL0
 and PMXEVCNTR_EL0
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

When an L1 hypervisor runs a nested L2 guest with a Partitioned PMU
(vMDCR_EL2.TPM == 0), L1 relies on fine-grained traps in HDFGRTR_EL2 and
HDFGWTR_EL2 (PMEVTYPERn_EL0, PMCCFILTR_EL0, and PMEVCNTRn_EL0) rather
than coarse-grained MDCR_EL2.TPM traps.

Add SYS_PMXEVTYPER_EL0 and SYS_PMXEVCNTR_EL0 to encoding_to_fgt[] in
arch/arm64/kvm/emulate-nested.c so L0 forwards fine-grained traps on
selector-indexed PMU accesses to L1, using PMSELR_SEL to check
HDFG{R,W}TR_EL2.PMCCFILTR_EL0 when PMSELR_EL0.SEL == 31 and
HDFG{R,W}TR_EL2.PMEVTYPERn_EL0 otherwise.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm64/kvm/emulate-nested.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index 5fa2570db639b..bd353aa2d0f18 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -1324,6 +1324,7 @@ static DEFINE_XARRAY(sr_forward_xa);
 enum fg_filter_id {
 	__NO_FGF__,
 	HCRX_FGTnXS,
+	PMSELR_SEL,
 
 	/* Must be last */
 	__NR_FG_FILTER_IDS__
@@ -1875,6 +1876,8 @@ static const struct encoding_to_trap_config encoding_to_fgt[] __initconst = {
 	SR_FGT(SYS_PMCNTENSET_EL0, 	HDFGRTR, PMCNTEN, 1),
 	SR_FGT(SYS_PMCCNTR_EL0, 	HDFGRTR, PMCCNTR_EL0, 1),
 	SR_FGT(SYS_PMCCFILTR_EL0, 	HDFGRTR, PMCCFILTR_EL0, 1),
+	SR_FGF(SYS_PMXEVTYPER_EL0,	HDFGRTR, PMEVTYPERn_EL0, 1, PMSELR_SEL),
+	SR_FGT(SYS_PMXEVCNTR_EL0,	HDFGRTR, PMEVCNTRn_EL0, 1),
 	SR_FGT_RANGE(SYS_PMEVTYPERn_EL0(0),
 		     SYS_PMEVTYPERn_EL0(30),
 		     HDFGRTR, PMEVTYPERn_EL0, 1),
@@ -2617,6 +2620,16 @@ bool triage_sysreg_trap(struct kvm_vcpu *vcpu, int *sr_index)
 
 	case HDFGRTR_GROUP:
 		fgtreg = is_read ? HDFGRTR_EL2 : HDFGWTR_EL2;
+		switch (tc.fgf) {
+		case __NO_FGF__:
+			break;
+
+		case PMSELR_SEL:
+			if (SYS_FIELD_GET(PMSELR_EL0, SEL,
+					  kvm_pmu_get_pmselr(vcpu)) == 31)
+				tc.bit = HDFGRTR_EL2_PMCCFILTR_EL0_SHIFT;
+			break;
+		}
 		break;
 
 	case HAFGRTR_GROUP:
-- 
2.56.1.987.g2ec0ab4260-goog

