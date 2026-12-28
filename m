Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490087;
	b=pdVf9Hlq8sKbuPhJWZ/LNxwZgVjSBo0ASm7E6Ozvn2SfxWOAoa7TcdrRzZx83b0HlgFZ
	 2ce6hidom+xhg/nhHZ+e+y1XGlzl/jSIv5KWS2H0vSYS4f/y8/CXKNU4/HAsi+ICvE7GU
	 xErbGv6TkOnabYXc1a7q21Q1e+jSIzNSo3slZLPpZOgi6yIzk7eHNw0IHiEkF34ngyV3e
	 Y5LzYmL5eEy1evm6YBnqAHRTDOS6y6gyDgktxkhy6BpkPn+SAPsTRtvjgfhrTMhlxhY8F
	 A8Kkcd/wKG66O9Dk5whUHY+VYseBYo7bmRPmMAtg1k75meXQ1Qi1+UV27Ppz1SJzP1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490087;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=j49P05vGOrES6WaUSdpsi4gb6mqMyHtlCZaObdGG74U=;
	b=03XvIQ01SkT9P7DHygcUqHs5mFjftFV1DFj/EJwPMWwxHCtW1xADRVE2joAGRxQkNNSq
	 /Hz/TCayOrBJeLlEP2rfZCnUeIIkN+Qgp7QOpq6mMtKyGdTqn5sj6I1eoq2C/Eft+w5nu
	 7xm5Zm1Qpi5tjqe+qQS/R2M7PTWJ2c+fc4Q+z748Bob6bfq4e9W/iTC+T0fdohDko/2Ka
	 s9jWXns0KKoDAdqvFL70pE/86RUrVARx5rUn8iwwb8AmX9NhzeovdYA2LS2qzdy4IgzQB
	 wIeYi3uFHorejOttliLF/W0mwfwZz2PcDSJu52c7UbEBXND5UpsSunt2IqMqJC+v/lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A9qIWmtk;
	arc=none smtp.remote-ip=91.218.175.96
Received: from out-96.mta0.migadu.com (out-96.mta0.migadu.com [91.218.175.96])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A818606A684
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 20:34:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A818606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A9qIWmtk
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iKiEaiHbshdUhYTHUm7rUpWMERWrSiwtzPOad9Nnz2s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798490084; v=1; x=1799094884;
 b=A9qIWmtkNhITq8YOX1kbZMXNELbjmcHkXW0Im7QtXQxdjzqom11QuhhHyCd5BmQXp+bRg7OP
 dV1XiFuYurOXmIGfEHneY6789yKNNAtq9TvSkufkq3+OEHou6HWLJ2S4a3WdzLGFiJR+eZj/knh
 i8xm3PO+dXw6/Dw4nwH6B+ag=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 4994cfdac0097e6e;
	Mon, 28 Dec 2026 20:34:44 +0000
X-Mizu-Trace-ID: 4994cfdac0097e6e
X-Migadu-Flow: FLOW_OUT
From: Atish Patra <atish.patra@linux.dev>
Date: Mon, 28 Dec 2026 12:34:22 -0800
Subject: [PATCH v2 7/8] drivers/perf: riscv: Handle missing or pre-v3.0 SBI
 PMU with delegation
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
Message-Id: <20261228-riscv-pmu-cdeleg-fixes-v2-7-b89216655b07@meta.com>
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

Counter delegation always runs with SBI PMU extension as long as the
firmware is OpenSBI as SBI PMU is always enabled by default. However,
a newer firmware may opt out which will break some assumptions in
counter delegation.

Handle all the scenarios with counter delegation when SBI may or may not be
present.

Counter delegation runs without SBI firmware counters when the SBI PMU
is missing or provides none. Firmware events (config bit 63) then pass
event_map and format/firmware stays visible, failing only at scheduling
time. Reject them in rvpmu_event_map() and hide format/firmware in that
case.

With a pre-v3.0 SBI PMU and delegation, rvpmu_check_std_events() runs
asynchronously on a kworker while perf_event_open() can start delegated
counters without flushing it:

  CPU 1 (kworker)                  CPU 1 (perf_event_open / IPI)
  rvpmu_check_std_events()
                                   rvpmu_deleg_ctr_get_idx() -> ctr N
    pmu_sbi_ctr_cfg_match()
    SBI_EXT_PMU_COUNTER_STOP(RST)  <-- resets delegated ctr N on CPU 1

Skip rvpmu_check_std_events() when delegation is active, since hardware
events never use the SBI maps.

Because those SBI maps are unpruned under delegation and
sbi_v3_available is false without SBI v3.0, riscv_pmu_get_event_info()
causes KVM's EVENT_GET_INFO to misreport unsupported standard events as
supported and 56-bit raw events as unsupported. Route non-firmware
queries through rvpmu_cdeleg_event_map(), leaving firmware events on the
SBI path since KVM emulates them.

Fixes: 5d0ace07b6ab ("RISC-V: perf: Implement supervisor counter delegation support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
Signed-off-by: Atish Patra <atish.patra@linux.dev>
---
 drivers/perf/riscv_pmu_sbi.c | 60 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 47 insertions(+), 13 deletions(-)

diff --git a/drivers/perf/riscv_pmu_sbi.c b/drivers/perf/riscv_pmu_sbi.c
index f3c3ea73e0c03..d68835a47fb65 100644
--- a/drivers/perf/riscv_pmu_sbi.c
+++ b/drivers/perf/riscv_pmu_sbi.c
@@ -93,6 +93,11 @@ static DEFINE_STATIC_KEY_FALSE(riscv_pmu_cdeleg_available);
 #define riscv_pmu_sbi_available() \
 		static_branch_likely(&riscv_pmu_sbi_available)
 
+/* Cache the available counters in a bitmask */
+static DECLARE_BITMAP(cmask, RISCV_MAX_COUNTERS);
+/* Cache the available firmware counters in another bitmask */
+static DECLARE_BITMAP(firmware_cmask, RISCV_MAX_COUNTERS);
+
 static struct attribute *riscv_sbi_pmu_formats_attr[] = {
 	&format_attr_event.attr,
 	&format_attr_firmware.attr,
@@ -116,9 +121,21 @@ static struct attribute *riscv_cdeleg_pmu_formats_attr[] = {
 	NULL,
 };
 
+/* Firmware events require SBI firmware counters, which delegation doesn't need */
+static umode_t rvpmu_cdeleg_format_is_visible(struct kobject *kobj,
+					      struct attribute *attr, int unused)
+{
+	if (attr == &format_attr_firmware.attr &&
+	    bitmap_empty(firmware_cmask, RISCV_MAX_COUNTERS))
+		return 0;
+
+	return attr->mode;
+}
+
 static struct attribute_group riscv_cdeleg_pmu_format_group = {
 	.name = "format",
 	.attrs = riscv_cdeleg_pmu_formats_attr,
+	.is_visible = rvpmu_cdeleg_format_is_visible,
 };
 
 #define RVPMU_EVENT_CMASK_ATTR(_name, _var, config, mask) \
@@ -154,12 +171,8 @@ static unsigned int riscv_pmu_irq_num;
 static unsigned int riscv_pmu_irq_mask;
 static unsigned int riscv_pmu_irq;
 
-/* Cache the available counters in a bitmask */
-static DECLARE_BITMAP(cmask, RISCV_MAX_COUNTERS);
-/* Cache the available firmware counters in another bitmask */
-static DECLARE_BITMAP(firmware_cmask, RISCV_MAX_COUNTERS);
-
 static int sbi_pmu_event_find_cache(u64 config);
+static int rvpmu_cdeleg_event_map(u32 type, u64 config, u64 config2, u64 *econfig);
 struct sbi_pmu_event_data {
 	union {
 		union {
@@ -567,7 +580,11 @@ static void rvpmu_check_std_events(struct work_struct *work)
 {
 	int ret;
 
-	if (riscv_pmu_sbi_available()) {
+	/*
+	 * The standard event check is only for hardware events, which always
+	 * go through delegation when it is present.
+	 */
+	if (!riscv_pmu_cdeleg_available()) {
 		if (sbi_v3_available) {
 			ret = pmu_sbi_check_event_info();
 			if (ret)
@@ -609,6 +626,20 @@ static bool rvpmu_ctr_is_fw(int cidx)
 int riscv_pmu_get_event_info(u32 type, u64 config, u64 *econfig)
 {
 	int ret = -ENOENT;
+	u64 hpmevent;
+
+	/*
+	 * With counter delegation, hardware events never use the SBI event
+	 * maps, so report what the delegation path can count.
+	 */
+	if (riscv_pmu_cdeleg_available() && !(type == PERF_TYPE_RAW && (config >> 63))) {
+		ret = rvpmu_cdeleg_event_map(type, config, 0, &hpmevent);
+		if (ret)
+			return ret;
+		if (econfig)
+			*econfig = hpmevent;
+		return RISCV_PMU_RAW_EVENT_V2_IDX;
+	}
 
 	switch (type) {
 	case PERF_TYPE_HARDWARE:
@@ -915,10 +946,8 @@ static int cdeleg_pmu_event_find_cache(u64 config, u64 *eventid, uint32_t *count
 	return 0;
 }
 
-static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
+static int rvpmu_cdeleg_event_map(u32 type, u64 config, u64 config2, u64 *econfig)
 {
-	u32 type = event->attr.type;
-	u64 config = event->attr.config;
 	u64 raw_mask;
 	int ret = 0;
 
@@ -960,7 +989,7 @@ static int rvpmu_cdeleg_event_map(struct perf_event *event, u64 *econfig)
 		 * counterid_mask is config2:0-31; higher bits would silently
 		 * truncate to 0 and read as "no constraint".
 		 */
-		if (event->attr.config2 & ~GENMASK_ULL(31, 0))
+		if (config2 & ~GENMASK_ULL(31, 0))
 			return -EINVAL;
 		raw_mask = RISCV_PMU_DELEG_RAW_EVENT_MASK;
 		/* RV32 has no hpmeventh without Sscofpmf */
@@ -1894,9 +1923,14 @@ static int rvpmu_find_ctrs(void)
 static int rvpmu_event_map(struct perf_event *event, u64 *econfig)
 {
 	if (rvpmu_is_deleg_event(event))
-		return rvpmu_cdeleg_event_map(event, econfig);
-	else
-		return rvpmu_sbi_event_map(event, econfig);
+		return rvpmu_cdeleg_event_map(event->attr.type, event->attr.config,
+					      event->attr.config2, econfig);
+	/* Only firmware events get here with delegation, and they need SBI firmware counters */
+	if (riscv_pmu_cdeleg_available() &&
+	    bitmap_empty(firmware_cmask, RISCV_MAX_COUNTERS))
+		return -ENOENT;
+
+	return rvpmu_sbi_event_map(event, econfig);
 }
 
 static int rvpmu_ctr_get_idx(struct perf_event *event)

-- 
2.53.1-Meta

