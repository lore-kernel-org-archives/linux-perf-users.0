Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490068;
	b=CPuoGQ9iuR2HUUJ1DoDiXDToDLH5MPUZu374CgAVdaPadwoSj44xb4bICgAcdQyh7tb5
	 75ORM2+10S/lr3bvkR8UrHavpisC78NLPt/V4j1SG3VdHyVxBS/egkc3FKpkM62nsc0wl
	 yf8V0tp+QcjOoJxHwcteathD6hgW00RY8XvgXVykCfw8LH3OZaXMQDSLZ4bHsW4VyZTYc
	 dxxxK5975QsfWa8Ct1m/FVtvhLX+XIFP1V9hBMpN86f3nYhHOh3g5F/FZgG0KhP26k/Qh
	 e0psMLhSeLRh7F99xqLkPZXCSgoxgjjiTnHeQ5Ucbkafbud4JL1bm1BxGD1KjzDXI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490068;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=1Hbdy5SgoK0DjRVOf3bMI1cQxje5/yaz9CbWXiuOGJw=;
	b=rMPUhM32Qn8qyeO2WPidw5YbeKXxwBnv6IBmmFadDh4yRCqHDnfd3tbfztqQ5s5B4GgO
	 kvtnDoVqvOx9w5qgKFdzkHK5Iq13EevJ+xU4Ig8sC8r23sRvSl7OdQ3203THRT5igQvaW
	 MvnTf/R7GQVj9xAZ2ljnynqJbAl9rbFdVMYvxXpY89ccSCHFlVlIgQMNRQ2GxwFMBPZMm
	 WEuu7eLGaFqtyiWWxbCyJnvY1f74ZPTqYQWLrRpJyfUs6GU8EDQH011qL4U6xwoY2acEy
	 s1druLXP8/VmO07Qy+rZEuYdNhdPeroANXfGRmyzlyKEBA10GorHU1B0Is0Ol065L9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YO1lpr2G;
	arc=none smtp.remote-ip=95.215.58.116
Received: from out-116.mta1.migadu.com (out-116.mta1.migadu.com [95.215.58.116])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13108606A689
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 20:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13108606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YO1lpr2G
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+aPCe69oZsK6K0IEaTvynx5l/tzDzsLSLp4z/Zv/l9s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490066; v=1; x=1799094866;
 b=YO1lpr2GL87bWqbqNxqelntTbkvCHciudkRZ9rFZsBE5r+AR59zwKRcYs8ulxvKzRD6ErWlg
 MlPPznGXj/PkuDV6jqaIQvBwVV4v+pN6VCtJB3gumipVEzcGjEUku1dICxViNE0/Vr4TSGcjinA
 P+Zlg3OygZgSwtgYnbPRAH2I=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id c7c6a9662cc862f7;
	Mon, 28 Dec 2026 20:34:26 +0000
X-Mizu-Trace-ID: c7c6a9662cc862f7
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:16 -0800
Subject: [PATCH v2 1/8] drivers/perf: riscv: Restore SBI PMU fixes lost in
 a rebase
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
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-1-b89216655b07@meta.com>
References: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
In-Reply-To: <20261228-riscv-pmu-cdeleg-fixes-v2-0-b89216655b07@meta.com>
To: Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.13.0

Restore three SBI PMU fixes that were lost during the counter delegation
rebase:

1. Restore the widened event config format from config:0-47 to
   config:0-55 across SBI and counter delegation modes.
2. Skip the SBI_EXT_PMU_COUNTER_START ecall when ctr_start_mask is empty.
3. Remove the duplicate riscv_pmu_sbi_available() macro definition.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 32 +++++---------------------------
 1 file changed, 5 insertions(+), 27 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index 546f0912412af..d0973adfddf2c 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -68,20 +68,7 @@ asm volatile(ALTERNATIVE(						\
 #define PERF_EVENT_FLAG_USER_ACCESS	BIT(SYSCTL_USER_ACCESS)
 #define PERF_EVENT_FLAG_LEGACY		BIT(SYSCTL_LEGACY)
 
-#define RVPMU_SBI_PMU_FORMAT_ATTR	"config:0-47"
-#define RVPMU_CDELEG_PMU_FORMAT_ATTR	"config:0-55"
-
-static ssize_t __maybe_unused rvpmu_format_show(struct device *dev, struct device_attribute *attr,
-						char *buf);
-
-#define RVPMU_ATTR_ENTRY(_name, _func, _config)	(			\
-	&((struct dev_ext_attribute[]) {				\
-		{ __ATTR(_name, 0444, _func, NULL), (void *)_config }	\
-	})[0].attr.attr)
-
-#define RVPMU_FORMAT_ATTR_ENTRY(_name, _config) \
-	RVPMU_ATTR_ENTRY(_name, rvpmu_format_show, (char *)_config)
-
+PMU_FORMAT_ATTR(event, "config:0-55");
 PMU_FORMAT_ATTR(firmware, "config:62-63");
 PMU_FORMAT_ATTR(counterid_mask, "config2:0-31");
 
@@ -92,9 +79,6 @@ static DEFINE_STATIC_KEY_FALSE(sbi_pmu_snapshot_available);
 	static_branch_unlikely(&sbi_pmu_snapshot_available)
 
 static DEFINE_STATIC_KEY_FALSE(riscv_pmu_sbi_available);
-#define riscv_pmu_sbi_available() \
-		static_branch_likely(&riscv_pmu_sbi_available)
-
 static DEFINE_STATIC_KEY_FALSE(riscv_pmu_cdeleg_available);
 
 /* Avoid unnecessary code patching in the one time booting path*/
@@ -110,7 +94,7 @@ static DEFINE_STATIC_KEY_FALSE(riscv_pmu_cdeleg_available);
 		static_branch_likely(&riscv_pmu_sbi_available)
 
 static struct attribute *riscv_sbi_pmu_formats_attr[] = {
-	RVPMU_FORMAT_ATTR_ENTRY(event, RVPMU_SBI_PMU_FORMAT_ATTR),
+	&format_attr_event.attr,
 	&format_attr_firmware.attr,
 	NULL,
 };
@@ -126,7 +110,7 @@ static const struct attribute_group *riscv_sbi_pmu_attr_groups[] = {
 };
 
 static struct attribute *riscv_cdeleg_pmu_formats_attr[] = {
-	RVPMU_FORMAT_ATTR_ENTRY(event, RVPMU_CDELEG_PMU_FORMAT_ATTR),
+	&format_attr_event.attr,
 	&format_attr_firmware.attr,
 	&format_attr_counterid_mask.attr,
 	NULL,
@@ -606,14 +590,6 @@ static void rvpmu_check_std_events(struct work_struct *work)
 
 static DECLARE_WORK(check_std_events_work, rvpmu_check_std_events);
 
-static ssize_t rvpmu_format_show(struct device *dev,
-				 struct device_attribute *attr, char *buf)
-{
-	struct dev_ext_attribute *eattr = container_of(attr,
-				struct dev_ext_attribute, attr);
-	return sysfs_emit(buf, "%s\n", (char *)eattr->var);
-}
-
 static int rvpmu_ctr_get_width(int idx)
 {
 	return pmu_ctr_list[idx].width;
@@ -1427,6 +1403,8 @@ static void rvpmu_start_overflow_mask(struct riscv_pmu *pmu, u64 ctr_ovf_mask)
 	} else {
 		for (i = 0; i < BITS_TO_LONGS(RISCV_MAX_COUNTERS); i++) {
 			ctr_start_mask = cpu_hw_evt->used_hw_ctrs[i] & ~ctr_ovf_mask;
+			if (!ctr_start_mask)
+				continue;
 			/* Start all the counters that did not overflow in a single shot */
 			sbi_ecall(SBI_EXT_PMU, SBI_EXT_PMU_COUNTER_START, i * BITS_PER_LONG,
 				  ctr_start_mask, 0, 0, 0, 0);

-- 
2.53.1-Meta

