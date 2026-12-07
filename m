Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618169;
	b=4JdAdrWy05ZxvBz18g5nPmeBLPZPWQZUUcgyiPUlaqhJ8sTeooo7WG9nBcYqrDU3DVRT
	 tzSXuu6OHI13C9NgyfMlYD+sQ6cbhtIki7uR+LQd+w8fTNRAGPF3S67znL9q30Phapxo/
	 zaV2hRu0DkxJ2pkQr7BSYrpEEA/DrYGAFTiroaIS10OLfOhNkl2VqULRBT3eCsvpDIq5p
	 z8Ei9TMfefUbLcIchxx8GlDFgmjg8BmtwZGSKxooDp3Ho09rwzal7UCpaHppPSPPoLUmZ
	 /v4kmS+nKMAZ74TpONcrdBTkqdq411JX2YB+jSooET0jnRF9HhPL3FSdLA5gqcOwFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9mTLJY6qMiePyIL2d9kr71ScVsTmltuIVaeSXUNSwv0=;
	b=OtpY49pLsEAKFTxBCpiMHzA4mZudnCM/4Pu7hkQcRv9063m5gNVz3fiBuF0G01UX07TA
	 x74KEyqWYYGeURkDLARiHaQZsIKiZKxiF0UTNJFpCE84lrrKhiAn9gVZnBmLYctJmuUmb
	 65yKmBYL3IS+Gf95u/Kf7eRDdUlLc7xO1s+nZkchRV9OYpy4Uo+HQJCSH8751IawwchP7
	 tQGdF3w67tTSJAZK4u+mOfQd1qVKudpYy3pxwtTQRwWP9areR3qb06eZpO4JxJGzkwGVl
	 THTvIlqpMocDGX9SYhUntCUcIaN5lokovuO4KNXn+GdZBtuW2RieHj1qmfTEZR+SmUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d1ilLLpG;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7C8606A69B
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7C8606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d1ilLLpG
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-45ecb9dd589so1318846fac.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:36:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618168; x=1797222968; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mTLJY6qMiePyIL2d9kr71ScVsTmltuIVaeSXUNSwv0=;
        b=d1ilLLpGIEfxxtGSZd4LtSLVdrX/qsEvUTHjlydfoFHI+cyfcFjZ9Wasd0706HXznu
         Frua/M8boQfYqEeph9f92faCzGkVuTfCvLcJ0+BudGTpoEKpTC20HOlluaaamK0NoFtA
         LO8I7vZfzIa6oVIg98vvxGUCODFMn0c5l6VmOt7Sfw6TBfRKOFKGhUF6VlJGaRDk8PhE
         RELUfJD43ePrbnVhlDwryjQhGsRVWUG3ZWGj4I2TfP7bYgnCzBs1+xo4NP69R+pny1lA
         g0dBBDdJEWrPhKynsFd4NekEmZT7aC1RwLb7lu/3HMz/rr2JdIn7sgLlAdfAtfyYH4J0
         tSiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618168; x=1797222968;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mTLJY6qMiePyIL2d9kr71ScVsTmltuIVaeSXUNSwv0=;
        b=alUmyv3HYkzmIaiV9HDS4YnyAmH1er2INUyBaoUP+BGza5dboYUq7n7pmGAXieEFvU
         Mo1jWqEnV1w+M8V6J5wzQGRA9iOYQph28YDXZFai6qY3PCIwxCGBRXKbsoNZqdXm5epl
         H+QodxGlPPMjCxsJxlwpbSoxf4iE5r+YNsc8Q85Lgqhc8jc6VyMR5GGOfmbphXF8WQip
         CemIZvPKVijAzp+pecK0iqTgF38hgldbycgT0NMTuwQpWfrRSpCjXqO2OGAWzvLEu6EY
         ba6TQANWpH2k2vu3+h+6Y3sH6c4Xl8/EYuAq25G0tHwM8aTrzvDTJ8ruvI9tZnkALA16
         fHoQ==
X-Gm-Message-State: AB4q+uFlAQAVHhnsUDPrjKX/Wu3/f4T/PZsbwqBgK9NfQCg6vSXedNAF
	3m1plqTe9feUSD/bixwdh5xlsuBlpc6vIY/duitk3rDXsFR3TS5b7btCJ1m+g2JZ7VdqPO2pK/t
	fgay99EorLg==
X-Received: from oatl20-n1.prod.google.com ([2002:a05:687c:43d4:10b0:493:7af2:196e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:318e:b0:475:e0a7:9f33
 with SMTP id 586e51a60fabf-4e3d6eeb334mr7233427fac.33.1796618167448; Sun, 06
 Dec 2026 20:36:07 -0800 (PST)
Date: Sun,  6 Dec 2026 20:35:27 -0800
In-Reply-To: <20261207043534.1163844-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043534.1163844-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043534.1163844-10-irogers@google.com>
Subject: [PATCH v4 09/16] perf pmu: Probe user and interrupt sample register masks
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Extend perf_pmu__probe() with probe_pmu_regs_one() to probe supported
register sampling masks for PERF_SAMPLE_REGS_USER and
PERF_SAMPLE_REGS_INTR when supported by the PMU.

Test the architecture's base general-purpose register mask as a batch
before falling back to per-register probing if needed, and on hardware
PMUs also probe extended GPRs (such as x86 APX R16-R31 and CET SSP) and
SIMD vector/predicate register classes via PERF_SAMPLE_REGS_ABI_SIMD.
Without the SIMD ABI, probe registers like the x86 XMM registers. Add
perf_reg_probe_candidates() so the architecture provides the candidate
extended registers for each ABI and sampling direction.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../perf/util/perf-regs-arch/perf_regs_x86.c  |  50 ++++
 tools/perf/util/perf_regs.c                   |  44 +++
 tools/perf/util/perf_regs.h                   |   9 +
 tools/perf/util/pmu.c                         | 266 ++++++++++++++++++
 tools/perf/util/pmu.h                         |  48 ++++
 5 files changed, 417 insertions(+)

diff --git a/tools/perf/util/perf-regs-arch/perf_regs_x86.c b/tools/perf/util/perf-regs-arch/perf_regs_x86.c
index 8cb9dfa6c7d3..b3dd10769919 100644
--- a/tools/perf/util/perf-regs-arch/perf_regs_x86.c
+++ b/tools/perf/util/perf-regs-arch/perf_regs_x86.c
@@ -318,6 +318,16 @@ uint64_t __perf_reg_mask_x86(bool intr, int *abi)
 	return mask;
 }
 
+uint64_t __perf_reg_probe_candidates_x86(bool intr __maybe_unused, bool simd)
+{
+	/* With the SIMD ABI, the APX eGPRs and CET SSP. */
+	if (simd)
+		return GENMASK_ULL(PERF_REG_X86_R31, PERF_REG_X86_R16) | BIT_ULL(PERF_REG_X86_SSP);
+
+	/* Otherwise the XMM registers, supported via XSAVES or PEBS. */
+	return PERF_REG_EXTENDED_MASK;
+}
+
 static const char *__arch_reg_gpr_name(int id)
 {
 	switch (id) {
@@ -765,6 +775,46 @@ uint64_t __perf_simd_reg_class_bitmap_qwords_x86(int reg_c, uint16_t *qwords,
 	return __arch__simd_reg_class_bitmap_qwords(intr, reg_c, qwords);
 }
 
+uint64_t __perf_simd_reg_class_probe_candidates_x86(bool pred)
+{
+	return pred ? PERF_REG_CLASS_X86_PRED_MASK : PERF_REG_CLASS_X86_SIMD_MASK;
+}
+
+uint64_t __perf_simd_reg_class_probe_bitmap_qwords_x86(int reg_c, uint16_t *qwords,
+						       bool pred, uint64_t *alt_bitmap)
+{
+	*qwords = 0;
+	if (alt_bitmap)
+		*alt_bitmap = 0;
+
+	switch (reg_c) {
+	case PERF_REG_CLASS_X86_OPMASK:
+		if (!pred)
+			return 0;
+		*qwords = PERF_X86_OPMASK_QWORDS;
+		return BIT_ULL(PERF_X86_SIMD_OPMASK_REGS) - 1;
+	case PERF_REG_CLASS_X86_XMM:
+		if (pred)
+			return 0;
+		*qwords = PERF_X86_XMM_QWORDS;
+		return BIT_ULL(PERF_X86_SIMD_XMM_REGS) - 1;
+	case PERF_REG_CLASS_X86_YMM:
+		if (pred)
+			return 0;
+		*qwords = PERF_X86_YMM_QWORDS;
+		return BIT_ULL(PERF_X86_SIMD_YMM_REGS) - 1;
+	case PERF_REG_CLASS_X86_ZMM:
+		if (pred)
+			return 0;
+		*qwords = PERF_X86_ZMM_QWORDS;
+		if (alt_bitmap)
+			*alt_bitmap = BIT_ULL(PERF_X86_SIMD_ZMM_LOW_REGS) - 1;
+		return BIT_ULL(PERF_X86_SIMD_ZMM_REGS) - 1;
+	default:
+		return 0;
+	}
+}
+
 const char *__perf_simd_reg_class_name_x86(int id, bool pred __maybe_unused)
 {
 	switch (id) {
diff --git a/tools/perf/util/perf_regs.c b/tools/perf/util/perf_regs.c
index c8242b7e1db5..d96a0761d1e8 100644
--- a/tools/perf/util/perf_regs.c
+++ b/tools/perf/util/perf_regs.c
@@ -275,6 +275,50 @@ uint64_t perf_user_simd_reg_class_mask(uint16_t e_machine, bool pred)
 	}
 }
 
+/*
+ * Registers, beyond the basic general purpose registers, that a PMU may
+ * support sampling and that should be probed for with perf_event_open(). The
+ * PERF_SAMPLE_REGS_ABI_SIMD ABI (@simd) may change the meaning of bits.
+ */
+uint64_t perf_reg_probe_candidates(uint16_t e_machine, bool intr, bool simd)
+{
+	switch (e_machine) {
+	case EM_386:
+	case EM_X86_64:
+		return __perf_reg_probe_candidates_x86(intr, simd);
+	default:
+		return 0;
+	}
+}
+
+uint64_t perf_simd_reg_class_probe_candidates(uint16_t e_machine, bool pred)
+{
+	switch (e_machine) {
+	case EM_386:
+	case EM_X86_64:
+		return __perf_simd_reg_class_probe_candidates_x86(pred);
+	default:
+		return 0;
+	}
+}
+
+uint64_t perf_simd_reg_class_probe_bitmap_qwords(uint16_t e_machine, int reg_c,
+						 uint16_t *qwords, bool pred,
+						 uint64_t *alt_bitmap)
+{
+	switch (e_machine) {
+	case EM_386:
+	case EM_X86_64:
+		return __perf_simd_reg_class_probe_bitmap_qwords_x86(reg_c, qwords,
+								     pred, alt_bitmap);
+	default:
+		*qwords = 0;
+		if (alt_bitmap)
+			*alt_bitmap = 0;
+		return 0;
+	}
+}
+
 uint64_t perf_intr_simd_reg_class_bitmap_qwords(uint16_t e_machine, int reg_c,
 						uint16_t *qwords, bool pred)
 {
diff --git a/tools/perf/util/perf_regs.h b/tools/perf/util/perf_regs.h
index c9f461b6f11f..69dd01029965 100644
--- a/tools/perf/util/perf_regs.h
+++ b/tools/perf/util/perf_regs.h
@@ -27,6 +27,11 @@ uint64_t perf_intr_simd_reg_class_bitmap_qwords(uint16_t e_machine, int reg_c,
 uint64_t perf_user_simd_reg_class_bitmap_qwords(uint16_t e_machine, int reg_c,
 						uint16_t *qwords, bool pred);
 const char *perf_simd_reg_class_name(uint16_t e_machine, int id, bool pred);
+uint64_t perf_reg_probe_candidates(uint16_t e_machine, bool intr, bool simd);
+uint64_t perf_simd_reg_class_probe_candidates(uint16_t e_machine, bool pred);
+uint64_t perf_simd_reg_class_probe_bitmap_qwords(uint16_t e_machine, int reg_c,
+						 uint16_t *qwords, bool pred,
+						 uint64_t *alt_bitmap);
 
 int __perf_sdt_arg_parse_op_arm64(char *old_op, char **new_op);
 uint64_t __perf_reg_mask_arm64(bool intr);
@@ -81,6 +86,10 @@ uint64_t __perf_simd_reg_class_mask_x86(bool intr, bool pred);
 uint64_t __perf_simd_reg_class_bitmap_qwords_x86(int reg_c, uint16_t *qwords,
 						 bool intr, bool pred);
 const char *__perf_simd_reg_class_name_x86(int id, bool pred);
+uint64_t __perf_reg_probe_candidates_x86(bool intr, bool simd);
+uint64_t __perf_simd_reg_class_probe_candidates_x86(bool pred);
+uint64_t __perf_simd_reg_class_probe_bitmap_qwords_x86(int reg_c, uint16_t *qwords,
+						       bool pred, uint64_t *alt_bitmap);
 
 static inline uint64_t DWARF_MINIMAL_REGS(uint16_t e_machine)
 {
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 872c44ebe211..afeb8e21f41d 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/list.h>
 #include <linux/bitmap.h>
+#include <linux/bitops.h>
 #include <linux/compiler.h>
 #include <linux/string.h>
 #include <linux/zalloc.h>
@@ -3680,6 +3681,249 @@ static void probe_sample_types(struct perf_pmu *pmu,
 	pmu->probed.can_weight = !!(pmu->probed.sample_types & PERF_SAMPLE_WEIGHT);
 }
 
+static void init_simd_reg_attr(struct perf_event_attr *attr,
+			       const struct perf_event_attr *base_attr,
+			       bool intr, bool pred, u64 bitmap, u16 qwords)
+{
+	*attr = *base_attr;
+	attr->size = sizeof(*attr);
+	attr->disabled = 1;
+	attr->sample_period = base_attr->sample_period ?: 10000;
+	attr->sample_type = intr ? PERF_SAMPLE_REGS_INTR : PERF_SAMPLE_REGS_USER;
+	attr->sample_simd_regs_enabled = 1;
+	if (pred) {
+		attr->sample_simd_pred_reg_qwords = qwords;
+		if (intr)
+			attr->sample_simd_pred_reg_intr = bitmap;
+		else
+			attr->sample_simd_pred_reg_user = bitmap;
+	} else {
+		attr->sample_simd_vec_reg_qwords = qwords;
+		if (intr)
+			attr->sample_simd_vec_reg_intr = bitmap;
+		else
+			attr->sample_simd_vec_reg_user = bitmap;
+	}
+}
+
+/*
+ * Probe supported general-purpose, extended GPR, and SIMD vector/predicate
+ * register sampling masks for either PERF_SAMPLE_REGS_USER (!@intr) or
+ * PERF_SAMPLE_REGS_INTR (@intr).
+ */
+static void probe_pmu_regs_one(const struct perf_pmu *pmu,
+			       const struct perf_event_attr *base_attr,
+			       pid_t pid, int cpu, unsigned long flags,
+			       int max_precise, bool intr,
+			       u64 *out_mask, int *out_abi,
+			       u64 *out_simd_mask, u64 *out_pred_mask,
+			       u8 out_simd_nr_regs[64], u8 out_pred_nr_regs[64])
+{
+	int dummy_abi = -1;
+	u64 gpr_mask = intr ? perf_intr_reg_mask(EM_HOST, &dummy_abi) :
+			      perf_user_reg_mask(EM_HOST, &dummy_abi);
+	u64 sample_type = intr ? PERF_SAMPLE_REGS_INTR : PERF_SAMPLE_REGS_USER;
+	u64 mask = 0;
+	int abi = 0;
+	struct perf_event_attr attr = *base_attr;
+	int fd;
+
+	attr.disabled = 1;
+	attr.sample_period = base_attr->sample_period ?: 10000;
+	attr.sample_type = sample_type;
+
+	if (gpr_mask) {
+		if (intr)
+			attr.sample_regs_intr = gpr_mask;
+		else
+			attr.sample_regs_user = gpr_mask;
+
+		fd = sys_perf_event_open(&attr, pid, cpu, -1, flags);
+		if (fd >= 0) {
+			close(fd);
+			mask |= gpr_mask;
+		} else {
+			for (int b = 0; b < 64; b++) {
+				if (!(gpr_mask & BIT_ULL(b)))
+					continue;
+				if (intr)
+					attr.sample_regs_intr = BIT_ULL(b);
+				else
+					attr.sample_regs_user = BIT_ULL(b);
+				fd = sys_perf_event_open(&attr, pid, cpu, -1, flags);
+				if (fd >= 0) {
+					close(fd);
+					mask |= BIT_ULL(b);
+				}
+			}
+		}
+	}
+
+	if (perf_pmu__is_software(pmu)) {
+		*out_mask = mask;
+		*out_abi = abi;
+		return;
+	}
+
+	/*
+	 * Probe extended GPRs outside the base GPR mask with the
+	 * PERF_SAMPLE_REGS_ABI_SIMD ABI (e.g. APX R16-R31 and CET SSP).
+	 * Note: perf_pmu__probe() actively probes the running host kernel via
+	 * perf_event_open(), so EM_HOST is used intentionally here.
+	 */
+	{
+		u64 ext_gpr_mask = perf_reg_probe_candidates(EM_HOST, intr, /*simd=*/true) &
+				   ~gpr_mask;
+
+		if (ext_gpr_mask) {
+			struct perf_event_attr e_attr = *base_attr;
+			bool ext_batch_ok = false;
+
+			e_attr.size = sizeof(e_attr);
+			e_attr.disabled = 1;
+			e_attr.sample_period = base_attr->sample_period ?: 10000;
+			e_attr.sample_type = sample_type;
+			e_attr.sample_simd_regs_enabled = 1;
+			if (intr)
+				e_attr.sample_regs_intr = ext_gpr_mask;
+			else
+				e_attr.sample_regs_user = ext_gpr_mask;
+
+			fd = sys_perf_event_open(&e_attr, pid, cpu, -1, flags);
+			if (fd < 0 && errno != E2BIG && intr && max_precise > 0) {
+				e_attr.size = sizeof(e_attr);
+				e_attr.precise_ip = 1;
+				fd = sys_perf_event_open(&e_attr, pid, cpu, -1, flags);
+			}
+			if (fd >= 0) {
+				close(fd);
+				mask |= ext_gpr_mask;
+				abi |= PERF_SAMPLE_REGS_ABI_SIMD;
+				ext_batch_ok = true;
+			}
+
+			if (!ext_batch_ok && errno != E2BIG) {
+				for (int b = 0; b < 64; b++) {
+					if (!(ext_gpr_mask & BIT_ULL(b)))
+						continue;
+					e_attr.size = sizeof(e_attr);
+					e_attr.precise_ip = base_attr->precise_ip;
+					if (intr)
+						e_attr.sample_regs_intr = BIT_ULL(b);
+					else
+						e_attr.sample_regs_user = BIT_ULL(b);
+					fd = sys_perf_event_open(&e_attr, pid, cpu, -1, flags);
+					if (fd < 0 && errno != E2BIG && intr && max_precise > 0) {
+						e_attr.size = sizeof(e_attr);
+						e_attr.precise_ip = 1;
+						fd = sys_perf_event_open(&e_attr, pid, cpu, -1,
+									 flags);
+					}
+					if (fd >= 0) {
+						close(fd);
+						mask |= BIT_ULL(b);
+						abi |= PERF_SAMPLE_REGS_ABI_SIMD;
+					}
+				}
+			}
+		}
+	}
+
+	for (int is_pred = 0; is_pred <= 1; is_pred++) {
+		bool pred = is_pred != 0;
+		u64 class_mask = perf_simd_reg_class_probe_candidates(EM_HOST, pred);
+		u64 supported_classes = 0;
+
+		for (int reg_c = 0; reg_c < 64; reg_c++) {
+			u16 qwords = 0;
+			u64 bitmaps[2];
+
+			if (!(class_mask & BIT_ULL(reg_c)))
+				continue;
+			bitmaps[0] = perf_simd_reg_class_probe_bitmap_qwords(
+				EM_HOST, reg_c, &qwords, pred, &bitmaps[1]);
+			if (!bitmaps[0] || !qwords)
+				continue;
+
+			for (size_t b_idx = 0;
+			     b_idx < ARRAY_SIZE(bitmaps) && bitmaps[b_idx]; b_idx++) {
+				struct perf_event_attr s_attr;
+
+				init_simd_reg_attr(&s_attr, base_attr, intr, pred,
+						   bitmaps[b_idx], qwords);
+				fd = sys_perf_event_open(&s_attr, pid, cpu, -1, flags);
+				if (fd < 0 && errno != E2BIG && intr && max_precise > 0) {
+					s_attr.size = sizeof(s_attr);
+					s_attr.precise_ip = 1;
+					fd = sys_perf_event_open(&s_attr, pid, cpu, -1, flags);
+				}
+				if (fd >= 0) {
+					close(fd);
+					supported_classes |= BIT_ULL(reg_c);
+					if (pred)
+						out_pred_nr_regs[reg_c] = fls64(bitmaps[b_idx]);
+					else
+						out_simd_nr_regs[reg_c] = fls64(bitmaps[b_idx]);
+					abi |= PERF_SAMPLE_REGS_ABI_SIMD;
+					break;
+				}
+			}
+		}
+
+		if (pred)
+			*out_pred_mask = supported_classes;
+		else
+			*out_simd_mask = supported_classes;
+	}
+
+	if (!(abi & PERF_SAMPLE_REGS_ABI_SIMD)) {
+		/* Registers like x86 XMM without the SIMD ABI. */
+		u64 ext_mask = perf_reg_probe_candidates(EM_HOST, intr, /*simd=*/false) &
+			       ~gpr_mask;
+		struct perf_event_attr x_attr = *base_attr;
+		bool batch_ok = false;
+
+		x_attr.disabled = 1;
+		x_attr.sample_period = base_attr->sample_period ?: 10000;
+		x_attr.sample_type = sample_type;
+		if (intr && max_precise > 0)
+			x_attr.precise_ip = 1;
+
+		if (ext_mask) {
+			if (intr)
+				x_attr.sample_regs_intr = ext_mask;
+			else
+				x_attr.sample_regs_user = ext_mask;
+
+			fd = sys_perf_event_open(&x_attr, pid, cpu, -1, flags);
+			if (fd >= 0) {
+				close(fd);
+				mask |= ext_mask;
+				batch_ok = true;
+			}
+		}
+
+		if (!batch_ok) {
+			for (int b = 0; b < 64; b++) {
+				if (!(ext_mask & BIT_ULL(b)))
+					continue;
+				if (intr)
+					x_attr.sample_regs_intr = BIT_ULL(b);
+				else
+					x_attr.sample_regs_user = BIT_ULL(b);
+				fd = sys_perf_event_open(&x_attr, pid, cpu, -1, flags);
+				if (fd >= 0) {
+					close(fd);
+					mask |= BIT_ULL(b);
+				}
+			}
+		}
+	}
+
+	*out_mask = mask;
+	*out_abi = abi;
+}
+
 /*
  * Pack @value into the perf_event_attr config field named by the sysfs format
  * @name of @pmu, e.g. "rdpmc" defined as "config1:1". Returns false if the
@@ -4092,6 +4336,28 @@ static void __perf_pmu__probe(struct perf_pmu *pmu, int pmu_cpu)
 		}
 	}
 
+	/* 3b. User and interrupt register sampling masks */
+	if (pmu->probed.sample_types & PERF_SAMPLE_REGS_USER) {
+		probe_pmu_regs_one(pmu, &base_attr, pid, cpu, flags,
+				   pmu->probed.max_precise, /*intr=*/false,
+				   &pmu->probed.user_regs_mask,
+				   &pmu->probed.user_regs_abi,
+				   &pmu->probed.user_simd_mask,
+				   &pmu->probed.user_pred_mask,
+				   pmu->probed.user_simd_nr_regs,
+				   pmu->probed.user_pred_nr_regs);
+	}
+	if (pmu->probed.sample_types & PERF_SAMPLE_REGS_INTR) {
+		probe_pmu_regs_one(pmu, &base_attr, pid, cpu, flags,
+				   pmu->probed.max_precise, /*intr=*/true,
+				   &pmu->probed.intr_regs_mask,
+				   &pmu->probed.intr_regs_abi,
+				   &pmu->probed.intr_simd_mask,
+				   &pmu->probed.intr_pred_mask,
+				   pmu->probed.intr_simd_nr_regs,
+				   pmu->probed.intr_pred_nr_regs);
+	}
+
 	/* 4. Privilege / exclusion modifiers */
 	pmu->probed.exclude_user =
 		test_exclude_flag(&base_attr, pid, cpu, flags, PROBE_EXCLUDE_USER);
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index bbeb21b168bc..8cd110375200 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -300,11 +300,59 @@ struct perf_pmu {
 		 * in a group counted simultaneously, without multiplexing.
 		 */
 		int max_gp_group_size;
+		/** @probed.user_regs_abi: ABI flags for user_regs_mask. */
+		int user_regs_abi;
+		/** @probed.intr_regs_abi: ABI flags for intr_regs_mask. */
+		int intr_regs_abi;
 		/**
 		 * @probed.sample_types: Bitmask of supported
 		 * enum perf_event_sample_format flags.
 		 */
 		u64 sample_types;
+		/** @probed.user_regs_mask: Bitmask of supported sample_regs_user registers. */
+		u64 user_regs_mask;
+		/** @probed.intr_regs_mask: Bitmask of supported sample_regs_intr registers. */
+		u64 intr_regs_mask;
+		/**
+		 * @probed.user_simd_mask: Bitmask of supported user SIMD vector
+		 * register classes.
+		 */
+		u64 user_simd_mask;
+		/**
+		 * @probed.user_pred_mask: Bitmask of supported user SIMD predicate
+		 * register classes.
+		 */
+		u64 user_pred_mask;
+		/**
+		 * @probed.intr_simd_mask: Bitmask of supported intr SIMD vector
+		 * register classes.
+		 */
+		u64 intr_simd_mask;
+		/**
+		 * @probed.intr_pred_mask: Bitmask of supported intr SIMD predicate
+		 * register classes.
+		 */
+		u64 intr_pred_mask;
+		/**
+		 * @probed.user_simd_nr_regs: Number of registers supported for
+		 * each class bit set in user_simd_mask.
+		 */
+		u8 user_simd_nr_regs[64];
+		/**
+		 * @probed.user_pred_nr_regs: Number of registers supported for
+		 * each class bit set in user_pred_mask.
+		 */
+		u8 user_pred_nr_regs[64];
+		/**
+		 * @probed.intr_simd_nr_regs: Number of registers supported for
+		 * each class bit set in intr_simd_mask.
+		 */
+		u8 intr_simd_nr_regs[64];
+		/**
+		 * @probed.intr_pred_nr_regs: Number of registers supported for
+		 * each class bit set in intr_pred_mask.
+		 */
+		u8 intr_pred_nr_regs[64];
 	} probed;
 };
 
-- 
2.56.1.915.g69d5ec7298-goog

