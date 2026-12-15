Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327041;
	b=mJ1dLZKKpJSxQi8Z4g+UyRqkx40CMNO4CB0sqsnwXn+HEyWm07yBZ+QmP0elX7rWy+sG
	 XWKLSP9FIGxuDdipIyRVUIQzScGQRAunEQF0fpubj08oEouwWHgTvW1Q4h7OgkJJVyu2L
	 B7q+GUjhw77h4BrXConMu/zg1hjFttWyES1a2DGloHvxRx4MA/IyjGxOeDPytDk/S9NO5
	 U9qqaZWwPM1P3HwC9TmJFYMSgDk7urGof16KOy71MXM7KlNAT6+I5+ta0IvsBhAUK5fyh
	 dG0iOM8uV+8r4U59nA6sAYpqE3q26ZEmktBoSvFz+mclJx114NKJmZCRxfoxHMvgkhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327041;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=1D+zzBMqw39z3dJpXipTVJNUsKfv1hVGJwB9D0er+jU=;
	b=qeseQHA6hhHj5E1m6FeaNvJylb9yMcMTCalTyLGrsN9Rmtjq5V6uluuLSyjweGNJLZc7
	 XCJSeVePw7jTEzHOytFiHhKwY8uFTk2b0nRvSkOPCTtdraeXGf238yeo6VXCvcGsvBJ2U
	 KQOm1TD/iQJOZZs6XraTCa51u8D1FB6SHIrmmRjNLOO0Vw2WXioEDjehqoTa+QL9PrIas
	 OxXqwHHdn3drO1OX2xOGCBb0Th+fSBtAJfTRGJFiZ/96Yr8nuzHnusab1l1cBMk9uNHga
	 a6dpvviqGlplpurfHRzWqkGV6XdOv3E2UKV0sVwjoCy92PXAHl38sY9+PLq26bvbPNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KMWnRXS8;
	arc=none smtp.remote-ip=95.215.58.84
Received: from mta1.migadu.com (out-84.mta1.migadu.com [95.215.58.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D88606A324
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 09:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D88606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KMWnRXS8
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=j2kjwuySuN+Cr8az+5zJOUkt+k43woVY8JuAQSi++1k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797327038; v=1; x=1797931838;
 b=KMWnRXS81gNgFtxlPw0gpFHAwIC4OBcPEJqkHB2Uj1U3Ov2rp7lK2yidSdWgwlttgW3xnHEV
 KbFTuTIItIEJjPGZgdE2KXzNJAocB1N54XH8Q2ELmtjCkYEUD1yzCZCIBbpDhR/ha0lvg0lyzbw
 /2HanZtRm/qUpH1toGIVXsBY=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 174e90cdbd42ba86;
	Tue, 15 Dec 2026 09:30:35 +0000
X-Mizu-Trace-ID: 174e90cdbd42ba86
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Tue, 15 Dec 2026 01:30:33 -0800
Subject: [PATCH] drivers/perf: riscv: Restore SBI PMU fixes lost in a
 rebase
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
Message-Id: <20261215-riscv-pmu-restore-sbi-fixes-v1-1-c4fb790358e7@meta.com>
X-B4-Tracking: v=1; b=H4sIALgIIWsC/x3MSwqEQAxF0a1Ixh2wCi3UrUgP/Dw1Az8kKoK4d
 wuHhwv3JoMKjKrkJsUpJusS4X4JdVOzjGDpo8mnPjjvclax7uRtPlhh+6pga4UHuWDcBxRoQx6
 yMqN42BRfiIP6/zwvA7Jlzm0AAAA=
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, 
 Anup Patel <anup@brainfault.org>
Cc: linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Atish Patra <atish.patra@linux.dev>
X-Mailer: b4 0.13.0

This patch restores some of the behavior that was lost during SBI counter
delegation revisions from upstream. All of them belong to a single patch
specified in Fixes tag.

This patch is intended for a squash into the commit.

("RISC-V: perf: Implement supervisor counter delegation support")

Here is a quick summary of the 3 fixes.

1. Restore the widened event config space for 0-47 to 0-56
2. Skip the sbi counter start call if the counter mask is empty
3. Avoid a duplicate definition of riscv_pmu_sbi_available

All three were reported by Sashiko's AI review of the series on v10.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Link: https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
This fixes 5d0ace07b6ab in riscv/for-next, so it can also be folded into
that commit.

Paul,
Sorry for the oversight. If you prefer me to send a full series,
please let me know. The other Sashiko review comments are just corner case
functional fixes which can be reviewed/taken during rc releases as well.
But I would go with whatever you prefer.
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

---
base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
change-id: 20261215-riscv-pmu-restore-sbi-fixes-d6e8eb656494

Best regards,
-- 
Atish Patra <atishp@meta.com>

