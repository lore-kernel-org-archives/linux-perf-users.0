Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097703;
	b=3T4wVC0sLcTvegHhAsqUjgi2WVcclq0ZZh+YE4ejg8d4hm4EeGS4N4BhSicXtlbiPOII
	 K4mOuRkZWIBzYtG1Za2zxXhhJZYBvzug8xXQL9eRedCJPGwBlW4ntxbEEnODxyRuh1rvI
	 3PylhNnoBQhJN/IdMHry28QoQAmE3K9E4oRSOZZrNCNmF7fL7QWl0Ts+58185AxOhUxx5
	 FxJoP7RZNPiKHkKOJTlPITM78Ls0QhxvCvroz7o8QKWPO2xG1VVTPx/Fx8TR/WYT2T0EN
	 tXY3XYsmsJXfadyaAwAZTqcs2BNRkWUECzzfdGYGOHYpvZr3VBQ96an+/gl7U5Lghzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097703;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PdMnVmM8hg40Q6/+q/ko5js2DowAEcoe5LMroLQxOJc=;
	b=1fb1TarPcrFGOEO8y75Mtdgtw5UurXbTJU97wMoAHb6qIZSKZKCOcMy3GdwnDZ1WK3Fe
	 3kiNw62KfDc+inv7bFaUlubWArp0wfzBp5CfusLNhBwIzwisxTnIkGYukcKGCV+xI1jdN
	 yBAoAauF7PCsW6jKik2Zjk7k8hLI9IP+HPYkTzRsV/lWGT+NZZotQRqcFX8oT1kw1rv3r
	 15WDOIkbaUOMwIb9b5jnZsRy47p6D+TGRK48l6cYHfsGlsH2dMvGJiwUq3nlXNsQHGpAY
	 omVm2ayO9obep9btDVUBZz/aiVScVdwUlnUly6YGdXSdOq6XoLGc+hCBWDHzds5C61A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="E0geyj/Q";
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B40D606A31F;
	Thu, 24 Dec 2026 07:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B40D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=E0geyj/Q
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798097700; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PdMnVmM8hg40Q6/+q/ko5js2DowAEcoe5LMroLQxOJc=;
	b=E0geyj/Qd4OcC/UX9p0/Itc8WUN4ql4Sk0qAthhNacyo9KuVGQwy2sS6Mpyq6G0TuzNq36sywD8nd+qB+zRHUlvyA+W6Pw293vk8A8Ga5UHjWZyw96inkCYYIgt6qMhrYkB71BMuxoNCjFRxZldUPTsqNHYABplPM53FqiYdYP4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIPoVyF_1798097694;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIPoVyF_1798097694 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 15:34:59 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: bwicaksono@nvidia.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v2] perf/arm_cspmu: nvidia: Preserve legacy PMU matching
Date: Thu, 24 Dec 2026 15:34:54 +0800
Message-ID: <20261224073454.2881625-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221161658.4036085-1-jiangtianfeng@linux.alibaba.com>
References: <20261221161658.4036085-1-jiangtianfeng@linux.alibaba.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit 82dfd72bfb03 ("perf/arm_cspmu: nvidia: Add revision id
matching") included variant and revision bits in every match. This
dropped the existing product-only behavior for legacy PMUs when either
field is nonzero.

Restrict product-only matching to legacy products that have no exact
variant/revision entries: 0x104, 0x105 and 0x106. Keep exact matching for
0x103 and 0x2CF, which are shared by legacy and newer implementations,
so an unknown version of those products selects the generic
terminator entry rather than inheriting another implementation's events
or operations. Add the observed SCF variant/revision 0x2CF7B000 as an
exact entry.

Use the existing single-pass per-entry prodid_mask lookup without new
helpers or hardcoded mask checks. Document the table invariant that
products with exact entries do not also carry product-only entries.

Qoder, an AI coding assistant, helped analyze the matching policy, develop
the fix and draft this description.

Fixes: 82dfd72bfb03 ("perf/arm_cspmu: nvidia: Add revision id matching")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---

v2: Drop nv_cspmu_product_has_exact_entry() and nv_cspmu_match_get() in favor of
    the original single-pass per-entry prodid_mask loop, addressing Sashiko's
    review of hardcoded mask equality and overlapping-entry shadowing. Add the
    table invariant comment above nv_cspmu_match[] so exact-mask and legacy
    product-only mask products stay disjoint. Table masks and 0x2CF7B000 entry
    are unchanged from v1. Rebased onto current mainline 902b6b938e50 (v1 applied
    cleanly with no code change).
    Link: https://lore.kernel.org/all/sashiko-outbox-281935@kernel.org/
v1: https://lore.kernel.org/all/20261221161658.4036085-1-jiangtianfeng@linux.alibaba.com/

Validation (ARM64): W=1 nvidia_cspmu.o, full Image/modules and W=1
M=drivers/perf/arm_cspmu modules pass. Direct production nv_cspmu_init_ops()
KUnit in QEMU passes 10/10; identical test on pre-fix base fails exactly the
4 legacy recovery cases (6/10 pass). Separate exhaustive C check over all
2^32 pmiidr values shows 0 mismatches between this lookup and v1's policy.
Real hardware NOT_RUN.


 drivers/perf/arm_cspmu/nvidia_cspmu.c | 29 ++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index 1e9e52cbec09..7315d6bcfa36 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -63,6 +63,7 @@
 #define NV_GENERIC_FILTER_ID_MASK    GENMASK_ULL(31, 0)
 
 #define NV_PRODID_MASK	(PMIIDR_PRODUCTID | PMIIDR_VARIANT | PMIIDR_REVISION)
+#define NV_PRODID_LEGACY_MASK	PMIIDR_PRODUCTID
 
 #define NV_FORMAT_NAME_GENERIC	0
 
@@ -802,6 +803,10 @@ struct nv_cspmu_match {
 	struct arm_cspmu_impl_ops ops;
 };
 
+/*
+ * Products with NV_PRODID_MASK entries must not also use NV_PRODID_LEGACY_MASK,
+ * so an unknown version selects the generic terminator entry.
+ */
 static const struct nv_cspmu_match nv_cspmu_match[] = {
 	{
 	  .prodid = 0x10300000,
@@ -823,7 +828,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10400000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_nvlink_c2c1_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -841,7 +846,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10500000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_nvlink_c2c0_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -859,7 +864,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10600000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_cnvlink_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -893,6 +898,24 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 		.init_data = NULL
 	  },
 	},
+	{
+	  .prodid = 0x2CF7B000,
+	  .prodid_mask = NV_PRODID_MASK,
+	  .name_pattern = "nvidia_scf_pmu_%u",
+	  .name_fmt = NAME_FMT_SOCKET,
+	  .template_ctx = {
+		.event_attr = scf_pmu_event_attrs,
+		.format_attr = scf_pmu_format_attrs,
+		.filter_mask = 0x0,
+		.filter_default_val = 0x0,
+		.filter2_mask = 0x0,
+		.filter2_default_val = 0x0,
+		.get_filter = nv_cspmu_event_filter,
+		.get_filter2 = NULL,
+		.data = NULL,
+		.init_data = NULL
+	  },
+	},
 	{
 	  .prodid = 0x2CF20000,
 	  .prodid_mask = NV_PRODID_MASK,
-- 
2.47.3

