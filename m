Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998051;
	b=U9Ba5Dx2YwUTPw9zlieDRxSorEugXspbWqWEegyd4Iz9lWGlJxKzpY31IOxTQHk5UTFc
	 5+ssCnLSchlcg2AiaTYUlFszGWFTIytOmAr3gw0YW7I7e+owKbvi8/Nq1vMb5/TOWbDNN
	 JUlmpytOfDSkbqNpPlG35GFs7e0JqX+8Lco7PflaS9ZGUd+3Nk0mqE56Ci6YCVz2a28aI
	 UtQoJn7GLYTDHXLsv1s18BZ1RYxULslAaTcpuXm2NAz90Zsx/J43H4gz64TRLXD8TLagg
	 WOXvpbQnp4/bz5vgFPTX0J44oyrFfnM4pWpV6PmwRpQiaewZLH0vFjOAnGbaTo/u3+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=L8nmgmF8v99b3wv2LWWrCVJJroy/ZF1LLYfdFwm8CkY=;
	b=NwTEWIyUhb/Migk0Mp6qVWiRKEcMpzTNl2Ns617IKEqoz9xwIbfKHDUSE8FJy0fsNwqz
	 mzAiV6NN6BF9tZPQD3T9T+6pOE0LX/A+Xq7JBamJqEen5JP2PQRv9SKtVANAOTBiLxbgj
	 g/YSKx1/Lby/AQ0vdXzmtaUg4K/DwdlJF8+tBrNzXOvSw5ljiCLodybN9nejNe+CFTuXN
	 dH7XPHoly8Lk13TnFpgTaGCGpax4ur74fygmIdK/4rI2O9J+pTOEHxpbAI4z9D45EoT0F
	 yT4jXjjs0z7Xt0E0bQ7s5TDFpcFgG7n0OSfC6hvNT+UZq1e2jO1fkl17Ud04hHZXQTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRxDRroT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C2B606A688;
	Mon, 30 Nov 2026 00:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRxDRroT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7781F008A0;
	Mon, 30 Nov 2026 00:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795998050;
	bh=L8nmgmF8v99b3wv2LWWrCVJJroy/ZF1LLYfdFwm8CkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FRxDRroTsulqKRFz5FMUbPn0TglmYsy547T4j0PI4tk7lqNwwN0a6A2Zw4+qRZVly
	 O7amWJL8/WAPk2CHJt1q3cwL9/CgNK7CQ2OhCas7YntkZVmxmp9fcK3R7EizpITn5p
	 RFoDQuqa2qmK+/FhGmdOv9vIh2xKoIMGstuV6rukuhBzrZOZ85hp44UGEzZhWUSLqf
	 VVHGu+2UkifmBZwLrF/YHZ2431gxisaMfDIihRW4bp2A5/pDGEPFy/zRe2HnRs9TjQ
	 DfPbHI6V6nbNi4Wy2VWrA/h2ghSWVYiJZ+tEekQ7GrRFV/MV71Y6KB97p7qKrc3npk
	 190/6Xqkt2PNw==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Athira Rajeev <atrajeev@linux.ibm.com>
Subject: [PATCH v5 02/11] perf tools: Add perf_env__is_same_boot()
Date: Sun, 29 Nov 2026 16:20:36 -0800
Message-ID: <20261130002045.1964237-3-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130002045.1964237-1-namhyung@kernel.org>
References: <20261130002045.1964237-1-namhyung@kernel.org>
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

Add perf_env__is_same_boot() to compare the recorded boot_id in struct
perf_env against the running host's /proc/sys/kernel/random/boot_id.
For live sessions where no offline header was populated, it falls back
to reading the host boot_id and returns true.

Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/util/env.c | 25 +++++++++++++++++++++++++
 tools/perf/util/env.h |  1 +
 2 files changed, 26 insertions(+)

diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
index f624ba98e23c6a77..ce1f9ab2c40a9599 100644
--- a/tools/perf/util/env.c
+++ b/tools/perf/util/env.c
@@ -445,6 +445,31 @@ const char *perf_env__boot_id(struct perf_env *env)
 	return boot_id;
 }
 
+static char *host_boot_id;
+
+static void init_host_boot_id(void)
+{
+	host_boot_id = read_host_boot_id();
+}
+
+bool perf_env__is_same_boot(struct perf_env *env)
+{
+	const char *env_boot_id;
+
+	DO_ONCE(init_host_boot_id);
+	if (!host_boot_id)
+		return false;
+
+	if (!env)
+		return true;
+
+	env_boot_id = perf_env__boot_id(env);
+	if (!env_boot_id)
+		return false;
+
+	return !strcmp(env_boot_id, host_boot_id);
+}
+
 int perf_env__set_cmdline(struct perf_env *env, int argc, const char *argv[])
 {
 	int i;
diff --git a/tools/perf/util/env.h b/tools/perf/util/env.h
index 4180380f4533790a..2d0a67ae306fb362 100644
--- a/tools/perf/util/env.h
+++ b/tools/perf/util/env.h
@@ -190,6 +190,7 @@ int perf_env__kernel_is_64_bit(struct perf_env *env);
 bool perf_arch_is_big_endian(const char *arch);
 const char *perf_env__os_release(struct perf_env *env);
 const char *perf_env__boot_id(struct perf_env *env);
+bool perf_env__is_same_boot(struct perf_env *env);
 
 int perf_env__set_cmdline(struct perf_env *env, int argc, const char *argv[]);
 
-- 
2.56.1.839.g22a8290db9-goog

