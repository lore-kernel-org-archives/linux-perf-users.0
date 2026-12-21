Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869847;
	b=FgAVXemCuB811JYu6Qhk1Xqtrll+sE8oV3eFqV7TWvmC6X6T5sFxeop1ifgYmhVUAp2M
	 6L2jUOQodHUM/NHTRg6FXqY0fftzyBpPk7g48wWPTS5ek4Or9FXZ606vvcQdsM4Hmv3bl
	 Ez4oCgJQL3F36l1y9j7w4E9gnoDWiPD2E9VudhJFNeitLA0wwA+FCjs4m6Txgb1bgSngZ
	 dYqpSk/N9aP8hSPmLhRBDa8uqMkRgYgkdQhfA4NvlfkawFlc0oTK9mcs3MkfodhrBKD9/
	 56IMksBLCGAKO6mkJNJUe+DPmcevsLQMlVQkRzoatf8Bkj8TrVmHSrJ1+lw78WdbX2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869847;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lokzuDH29vEGPsWQb03oEOJfk1gQ6TdF6n9+9TV7rMU=;
	b=cRbtOEPAVuDQCAl7SWrRjhBu80talDVZI+ma0kfInwx2WqJM72nSoFjWP5ilT1snPI8V
	 zJDxfUapkpDryrFeMQ12YvF+azg5dVBQj0QZwy1+jh6wGlPzlpIU17K16SBiKQXQTGC0O
	 PE3AmFQwKJ2Esb2vuHF0QSeL3TifB9p90Ngr1DQ7OElC5QkOm/aBshBfCF/fvCXI89CiG
	 GLEFXZSOr8LYyn8wTy3g7/R9P1cR5RWUSP+h91kqmnuPcxIAxG3g0QaThy2tdSIJWxzOp
	 MHmG3fTAVY8vPqHXTyf/bNh1OBFt2dCV+1U5Gw4/NrnFTfiqlMv+0tNNrm72fa6w0AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PfaPLCE1;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468A7606A338;
	Mon, 21 Dec 2026 16:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 468A7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PfaPLCE1
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797869842; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=lokzuDH29vEGPsWQb03oEOJfk1gQ6TdF6n9+9TV7rMU=;
	b=PfaPLCE1Jbjd6VUhomNpIfkaEYksyQm+VmOX/BI3t8DJveG2ch9XyykgzP8oU1R5WEIA4KyASfaYRO1sQOgDfCbpfLXFLJGHF4c17Lb6GwROMOvD2ebWgYHbeVKDE3qiNtlFPIIRT4Rl92m6wkHPiHd3tMelUVQ6B2dURJ7h26Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R941e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XHwxjnu_1797869820;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHwxjnu_1797869820 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 00:17:22 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: bwicaksono@nvidia.com,
	ilkka@os.amperecomputing.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] perf/arm_cspmu: nvidia: Preserve legacy PMU matching
Date: Tue, 22 Dec 2026 00:16:58 +0800
Message-ID: <20261221161658.4036085-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

Restore product-only matching for products that have no version-specific
entries. Do not use this fallback for products with exact entries: an
unknown version must use the generic implementation rather than the
events and operations of another implementation sharing the product ID.
Add the observed SCF variant/revision as an exact entry.

Match exact entries first, use the generic implementation when a product
has exact entries but none matches, then try product-only legacy entries,
and finally fall back to the generic implementation.

Fixes: 82dfd72bfb03 ("perf/arm_cspmu: nvidia: Add revision id matching")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/perf/arm_cspmu/nvidia_cspmu.c | 76 ++++++++++++++++++++++-----
 1 file changed, 63 insertions(+), 13 deletions(-)

diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_cspmu/nvidia_cspmu.c
index af256f662731..44ab9edf737f 100644
--- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
+++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
@@ -63,6 +63,7 @@
 #define NV_GENERIC_FILTER_ID_MASK    GENMASK_ULL(31, 0)
 
 #define NV_PRODID_MASK	(PMIIDR_PRODUCTID | PMIIDR_VARIANT | PMIIDR_REVISION)
+#define NV_PRODID_LEGACY_MASK	PMIIDR_PRODUCTID
 
 #define NV_FORMAT_NAME_GENERIC	0
 
@@ -810,7 +811,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10400000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_nvlink_c2c1_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -828,7 +829,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10500000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_nvlink_c2c0_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -846,7 +847,7 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
 	},
 	{
 	  .prodid = 0x10600000,
-	  .prodid_mask = NV_PRODID_MASK,
+	  .prodid_mask = NV_PRODID_LEGACY_MASK,
 	  .name_pattern = "nvidia_cnvlink_pmu_%u",
 	  .name_fmt = NAME_FMT_SOCKET,
 	  .template_ctx = {
@@ -880,6 +881,24 @@ static const struct nv_cspmu_match nv_cspmu_match[] = {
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
@@ -1001,26 +1020,57 @@ static char *nv_cspmu_format_name(const struct arm_cspmu *cspmu,
 			impl->name = default_op; \
 	} while (false)
 
+static bool nv_cspmu_product_has_exact_entry(u32 pmiidr)
+{
+	const struct nv_cspmu_match *match;
+
+	for (match = nv_cspmu_match; match->prodid; match++) {
+		if (match->prodid_mask == NV_PRODID_MASK &&
+		    FIELD_GET(PMIIDR_PRODUCTID, match->prodid) ==
+		    FIELD_GET(PMIIDR_PRODUCTID, pmiidr))
+			return true;
+	}
+
+	return false;
+}
+
+static const struct nv_cspmu_match *nv_cspmu_match_get(u32 pmiidr)
+{
+	const struct nv_cspmu_match *match;
+
+	for (match = nv_cspmu_match; match->prodid; match++) {
+		if (match->prodid_mask == NV_PRODID_MASK &&
+		    (match->prodid & NV_PRODID_MASK) ==
+		    (pmiidr & NV_PRODID_MASK))
+			return match;
+	}
+
+	/* Products with exact entries use generic for unknown versions. */
+	if (nv_cspmu_product_has_exact_entry(pmiidr))
+		return match;
+
+	for (match = nv_cspmu_match; match->prodid; match++) {
+		if (match->prodid_mask == NV_PRODID_LEGACY_MASK &&
+		    (match->prodid & NV_PRODID_LEGACY_MASK) ==
+		    (pmiidr & NV_PRODID_LEGACY_MASK))
+			return match;
+	}
+
+	/* The terminating entry is the generic implementation. */
+	return match;
+}
+
 static int nv_cspmu_init_ops(struct arm_cspmu *cspmu)
 {
 	struct nv_cspmu_ctx *ctx;
 	struct device *dev = cspmu->dev;
 	struct arm_cspmu_impl_ops *impl_ops = &cspmu->impl.ops;
-	const struct nv_cspmu_match *match = nv_cspmu_match;
+	const struct nv_cspmu_match *match = nv_cspmu_match_get(cspmu->impl.pmiidr);
 
 	ctx = devm_kzalloc_obj(dev, struct nv_cspmu_ctx);
 	if (!ctx)
 		return -ENOMEM;
 
-	/* Find matching PMU. */
-	for (; match->prodid; match++) {
-		const u32 prodid_mask = match->prodid_mask;
-
-		if ((match->prodid & prodid_mask) ==
-		    (cspmu->impl.pmiidr & prodid_mask))
-			break;
-	}
-
 	/* Initialize the context with the matched template. */
 	memcpy(ctx, &match->template_ctx, sizeof(struct nv_cspmu_ctx));
 	ctx->name = nv_cspmu_format_name(cspmu, match);
