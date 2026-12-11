Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013371;
	b=tk86j1/5hPIWozfsalSOeTLMzTxVr8aLYVrhTD7Mei8ph1NO6jpL/lthwOoe/8SrHbjo
	 04fx1pFdohYbhFmrCOfBT6aCDJJDix/u8HekJXF15cqssL2ELwfdZQEWnYG9CmEh2hpk8
	 rwNJgXsuDWXj3ltAJAKIa5KfNajWLMLYMFbYJAYpSFUcCzWDNlHJndfkPeVdMgnGAMhAO
	 TOBlkL3clHUNkzcSN26RThNhCZ8xgLmAYoLrFGCDUoFjc9wo1Lcm1/LJOa5EKGUGvrzB/
	 j4JxIwqOS4pGCmDNsLQ7akXdD82BRBipLsDnRDf7iV6TbzECsrJ2aluivIkSZrnRWug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
	b=S2hA/pTbyBmwmSoJ0roxyATwHnsDklNYP42pIuO7xn7NW+BIwjaIdYVyvzk9cdcOqgeq
	 pcAZvcghMzVuElICr7Zbpdhwo9VTILmC5XRQp2pdQ6Rznwxmli7jDJxvPq6wo4oz03gW5
	 w2fPYirbP87qmQcOa/XIeu2t9rRFmSqfFiTcyF/aqOqAf9dtqCbCQinwJ8T5qogBSjD3q
	 dF6HKR0q0vbGwJAoLuWC3eysPMcKK4SKeZzmLGQpO3shuqkcte1SGUcAWxYY49xLbUrzo
	 dZB3wPHExNhPrSsk/stud1wOnmMFmEbw6IA5Nr34M5wbWz15DiqVt2zHVLzgJSQlxow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AzippkJF;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2BB606A329
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 18:22:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2BB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AzippkJF
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5727b04b81eso1040859b6e.3
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 10:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013370; x=1797618170; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
        b=AzippkJF8vUwgxsVqMsGqMFLXXZbEFVQ4StbhsKVpVrlaV67XPH/elLSvco6OjNkbK
         tL/gJfW1NR5YRhUoykKTs28d/rAFV/66+Qa1m9or1OYFi8Ubnt70Fps7sMW7ofIwcZYL
         0PRTVH8PpFz4UPIL4dt1rcSW5S5CLHHU0fUPzU3McV071ewfdIUtvZAiXGKNFyMZR1L0
         iM5r/12qRGe/I8XrtOEKf3MPIUkuAJMltvkB7nRXcS7A01ZBwATORv1EJO5G+YU8xZuS
         yI5F5ohJBTMDE+TnHdu2CEKK+ZKNDvi5ODzM8/5XNynoayYUdOJ0aqvN1B3hcGpQPjIK
         dofw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013370; x=1797618170;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBeFtw7uYBc31xd8vpdwgZ4Tr7dl75eIzq2kkl2l3Ck=;
        b=07r8560P4INuCnueZoAbE3Q0RXldqfJ060ZF6ct+dVfIqnJmbB5w0IaXbTopS7RzDN
         rEHOz0kVxnzkNhbnUfzwLnnblFtTw+9g5SK7Dx6KYVqbPRoUm2Ro9/VuGZsWEYboA0sz
         KMPSfvWN7xrjLN/0YpJ3DQb9OjdhzWUp00Y+R4e5GHMRQME2ocN3dvVIEiewe82cBEys
         8KdLnh0O35iA0Rz1vlHYtU1k0ayi5zyEUiPPfo56GtSPGcLT3V97/9yBC0Pd/3kX/zEj
         4RM4VRsKXTNNJVNgeV2jf/UZ7ab5FdowDt79nPwkCsVQeybfl1CfZrRvz77o+1I9ijDx
         ftaA==
X-Forwarded-Encrypted: i=1; AL+hErHtAwNiD06RBBiw7N8BIrC2+21Up4lk40MLSphE/4ZbhjL4c0G37GPuaPonJxk8my8NHo5WJCbxqWE1oZ9HRq8D@vger.kernel.org
X-Gm-Message-State: APuU4Z8dR926h7c+6BbWZYKvZGSEc2ToHKgbWcrcVL8VBNyPUtGO7NLw
	lq562tSeqHj6H1ws3gtb2fvkDiCFqj8EUQaY2iSecgKM/I7RipdGIGF+cMD0TtTl4QFIbP1w0gD
	4FqnbF8AlQHDNZlFjTO0IMiFJAA==
X-Received: from ilbej8-n2.prod.google.com ([2002:a05:6e02:4e08:20b0:53e:21cf:3e01])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c16c:b0:564:48f3:dfa8 with SMTP id 5614622812f47-57fc6272cb3mr3994386b6e.11.1797013370003;
 Fri, 11 Dec 2026 10:22:50 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:17 +0000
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
Message-ID: <20261211182238.2460233-11-coltonlewis@google.com>
Subject: [PATCH v11 10/31] perf: arm_pmuv3: Expose number of general-purpose
 counters in sysfs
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

Expose the number of general-purpose event counters implemented by each
ARMv8 PMUv3 instance at
/sys/bus/event_source/devices/<pmu>/caps/num_counters.

This allows userspace (such as VMMs configuring
KVM_ARM_VCPU_PMU_V3_SET_NR_COUNTERS for a Partitioned PMU on
heterogeneous systems) to query the maximum number of general-purpose
counters for a specific PMU without reading PMCR_EL0.N directly from
EL0.

Suggested-by: James Clark <james.clark@linaro.org>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 667ce27d2347c..1676f13cc7c38 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -457,12 +457,26 @@ static ssize_t branches_show(struct device *dev,
 
 static DEVICE_ATTR_RO(branches);
 
+static ssize_t num_counters_show(struct device *dev,
+				 struct device_attribute *attr, char *page)
+{
+	struct pmu *pmu = dev_get_drvdata(dev);
+	struct arm_pmu *cpu_pmu = container_of(pmu, struct arm_pmu, pmu);
+	int nr_cntrs = bitmap_weight(cpu_pmu->cntr_mask,
+				     ARMV8_PMU_MAX_GENERAL_COUNTERS);
+
+	return sysfs_emit(page, "%d\n", nr_cntrs);
+}
+
+static DEVICE_ATTR_RO(num_counters);
+
 static struct attribute *armv8_pmuv3_caps_attrs[] = {
 	&dev_attr_branches.attr,
 	&dev_attr_slots.attr,
 	&dev_attr_bus_slots.attr,
 	&dev_attr_bus_width.attr,
 	&dev_attr_threshold_max.attr,
+	&dev_attr_num_counters.attr,
 	NULL,
 };
 
-- 
2.56.1.987.g2ec0ab4260-goog

