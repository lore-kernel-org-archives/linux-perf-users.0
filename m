Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980247;
	b=jEhKgjVKOmWZGINAH46ebSYf1tMesiTvo+bAmPPxlWWXPISuxTyt7X87FgmzSwv9xxLj
	 Q6CtcjC2ih0lWp9mPI9EltBGT2gyGGOo99MoH2g8Br6zm9hP8V2tE1Zs4iIVWPGU2Hksg
	 HNXQ/oFyaqXrkSiC31u78iskKmuF/Ma/gttlWzkByXFnU2xomfPNSENfMLT6af5qiGKt0
	 umzwlQCFrYImbcA352SiK2TzhMxYqwNFb/iiYQ++4ZsPt116U/5IUm5XGjXc2R+tgFGc1
	 dyhax1Sv/Hq3Wpb25X1K889yEZElAMCAyPw3ZuBDT8IbEjxPPL8H1Fu7yG0RJET54xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980247;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=V4tTQkz3eun2u21a6iOPR8dNE9tNWaXuiMoTrx40Zsw=;
	b=3xwa10fETNFsFhbii7BzlB+kKJ3O1pVeD8A64vvA0cBJob72+56Jcelv6n9dwSLv4TXj
	 crEsxiNMxmsMCfTFn1pmjlNL1tidukZsl32E9b1DlfU86piLhS/4tIojs1K+UiuNT+YUQ
	 U77hKflGUVxXr41hYM2MlVK6vyTd/bGc+OW1L8Xqn0RVRsmxJrUB3iTnQB+J1aSET49+m
	 ER+NN29zPa9J7Try0r5EVynNV9mmeJsxQ0carK6Db0ZRWzGtOYu1kaSrIRUwbr2yUroNs
	 vgGQnVdf/ALnh3ytr3WFAoLBxlCjU+zi7mHxl45SgsMXIwZJo9tOLW/OMJ2rSU3v1mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="W2m1y/T9";
	arc=none smtp.remote-ip=95.215.58.69
Received: from mta1.migadu.com (out-69.mta1.migadu.com [95.215.58.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66F8606A325
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 09:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D66F8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W2m1y/T9
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=CACi4pZ7pWvFsL54rVkNoYnRIqH1NOadc/YeXD29nXc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796980244; v=1; x=1797585044;
 b=W2m1y/T9MKHnE2h1IRc1oogKj0T0hEc+3BZb2SOSpm3eQ9+dOMAYxd2znFo55v3KmN6Rl05V
 01uuFmVuHvNL2f3Na13WXYLXgjLFW1NJH0mv/hU3wZoxYc0jTOKggDUAnvKMEIdeGH7SWK9CaVD
 d6G5gtxCYMQpAbb8HRr7DRQI=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 1d8a7329b706f836;
	Fri, 11 Dec 2026 09:10:44 +0000
X-Mizu-Trace-ID: 1d8a7329b706f836
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Fri, 11 Dec 2026 01:10:23 -0800
Subject: [PATCH v10 03/10] RISC-V: perf: Add a mechanism to define legacy
 event encoding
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-counter_delegation-v10-3-f1cf3eba83ab@meta.com>
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
In-Reply-To: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
To: Paul Walmsley <pjw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Atish Patra <atish.patra@linux.dev>, 
 Anup Patel <anup@brainfault.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 Yunhui Cui <cuiyunhui@bytedance.com>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
X-Mailer: b4 0.13.0

RISC-V ISA doesn't define any standard event encodings or specify any
event to counter mapping. Thus, event encoding information and the
corresponding counter mapping for those events need to be provided in
the driver for each vendor.

Add a framework to support that. The individual platform events
will be added later.

Signed-off-by: Atish Patra <atishp@rivosinc.com>
Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 69 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 68 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 468ea1961c6a4..cbc1eedcd5324 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) "riscv-pmu-sbi: " fmt
 
+#include <linux/limits.h>
 #include <linux/perf/riscv_pmu.h>
 #include <linux/platform_device.h>
 #include <linux/irq.h>
@@ -393,6 +394,70 @@ static struct sbiret pmu_sbi_ctr_cfg_match(unsigned long cbase,
 #endif
 }
 
+/*
+ * Vendor specific PMU events.
+ */
+struct riscv_pmu_event {
+	u64 event_id;
+	u32 counterid_mask;
+};
+
+#define HW_OP_UNSUPPORTED		U64_MAX
+#define CACHE_OP_UNSUPPORTED		U64_MAX
+
+#define PERF_MAP_ALL_UNSUPPORTED					\
+	[0 ... PERF_COUNT_HW_MAX - 1] = {HW_OP_UNSUPPORTED, 0x0}
+
+#define PERF_CACHE_MAP_ALL_UNSUPPORTED					\
+[0 ... PERF_COUNT_HW_CACHE_MAX - 1] = {					\
+	[0 ... PERF_COUNT_HW_CACHE_OP_MAX - 1] = {			\
+		[0 ... PERF_COUNT_HW_CACHE_RESULT_MAX - 1] = {		\
+			CACHE_OP_UNSUPPORTED, 0x0			\
+		},							\
+	},								\
+}
+
+struct riscv_vendor_pmu_events {
+	unsigned long vendorid;
+	unsigned long archid;
+	unsigned long implid;
+	const struct riscv_pmu_event *hw_event_map;
+	const struct riscv_pmu_event (*cache_event_map)[PERF_COUNT_HW_CACHE_OP_MAX]
+						       [PERF_COUNT_HW_CACHE_RESULT_MAX];
+};
+
+#define RISCV_VENDOR_PMU_EVENTS(_vendorid, _archid, _implid, _hw_event_map, _cache_event_map) \
+	{ .vendorid = _vendorid, .archid = _archid, .implid = _implid, \
+	  .hw_event_map = _hw_event_map, .cache_event_map = _cache_event_map },
+
+static struct riscv_vendor_pmu_events pmu_vendor_events_table[] = {
+};
+
+static const struct riscv_pmu_event *current_pmu_hw_event_map;
+static const struct riscv_pmu_event (*current_pmu_cache_event_map)[PERF_COUNT_HW_CACHE_OP_MAX]
+							   [PERF_COUNT_HW_CACHE_RESULT_MAX];
+
+static void __init rvpmu_vendor_register_events(void)
+{
+	int cpu = raw_smp_processor_id();
+	unsigned long vendor_id = riscv_cached_mvendorid(cpu);
+	unsigned long impl_id = riscv_cached_mimpid(cpu);
+	unsigned long arch_id = riscv_cached_marchid(cpu);
+
+	for (int i = 0; i < ARRAY_SIZE(pmu_vendor_events_table); i++) {
+		if (pmu_vendor_events_table[i].vendorid == vendor_id &&
+		    pmu_vendor_events_table[i].implid == impl_id &&
+		    pmu_vendor_events_table[i].archid == arch_id) {
+			current_pmu_hw_event_map = pmu_vendor_events_table[i].hw_event_map;
+			current_pmu_cache_event_map = pmu_vendor_events_table[i].cache_event_map;
+			break;
+		}
+	}
+
+	if (!current_pmu_hw_event_map && !current_pmu_cache_event_map)
+		pr_info("No default PMU events found\n");
+}
+
 static void rvpmu_sbi_check_event(struct sbi_pmu_event_data *edata)
 {
 	struct sbiret ret = { .error = SBI_ERR_NOT_SUPPORTED };
@@ -1725,8 +1790,10 @@ static int __init rvpmu_devinit(void)
 	 */
 	if (riscv_isa_extension_available(NULL, SSCCFG) &&
 	    riscv_isa_extension_available(NULL, SMCDELEG) &&
-	    riscv_isa_extension_available(NULL, SSCSRIND))
+	    riscv_isa_extension_available(NULL, SSCSRIND)) {
 		static_branch_enable(&riscv_pmu_cdeleg_available);
+		rvpmu_vendor_register_events();
+	}
 
 	if (!(riscv_pmu_sbi_available_boot() || riscv_pmu_cdeleg_available_boot()))
 		return 0;

-- 
2.53.1-Meta

