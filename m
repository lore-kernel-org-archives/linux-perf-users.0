Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618096;
	b=Dp5o1zOqZXwxHrGIEvcLzjSUpfhHl1bdFw0Zn+tu/xBdmvv0u8hncMB6qis5rk6Cy4dk
	 HkX4sJvq0IKLqKY/KMmaMudIbfVAephmRUnnrR+4zTEO86USjBkUVMthjbQtR5Afahykx
	 DhbHa2Rm2mbNiAzM935vk6hbKklfTmUREyd0dSYsjLFtJFhaBZ8gUL5E/keyrXGDT9acT
	 EJy/DslGTu2Uu3SGdFdCAqsOXfO6YYSlK4x1IETJCeKUABh2+DDjU5VLl7D7cuxaHNZM6
	 U2P7EWun7JPTcBm+cU05XgumgAiPspyCOMMv0p0QnoEclSZ95Yp1/Ti2Dd+VWeuqokQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=zrHnd3lhrUKp1L+EPjLZmULLaoBrKNzEBz2rCGWSHkg=;
	b=x9h393gY9xLyodu3IEIT4lbEvPQ0baXRRYrqthK/nrF6h8Tnjuuo0Y4HN6t17LBgWeSh
	 oHZxWvszInkCCjlbrlRngJRpcucN2KKJNOKyKe43E0QXq6Wc7soxKPSwBORjbi8b96QEV
	 ZyICDGsnHm90cEXXI5ohAUCqHOsu+4qp0z8FMXoyq4xrAYS8ssz5ofc172mOGpX8g754d
	 /LvMcQlcd1NzQFCyf1ysJwGtQr8L9Etvo9vafKzcT2ENEVfTw81UprfJTrDqBX9FkGxyL
	 E+Oa8PwPoAixD9A4DeBOC+L2Ky5l4Zatt2OgRNtbEjxdX89r9Du+EBvwuEO6vzFXO1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iaqeLFvz;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDB5606A334
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDB5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iaqeLFvz
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57ce46ad0c1so4025433b6e.2
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618095; x=1797222895; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrHnd3lhrUKp1L+EPjLZmULLaoBrKNzEBz2rCGWSHkg=;
        b=iaqeLFvzEFiAy6DRBZ9WNaZU4YOX9S58lPJXmxKzb8QC7nlu/E/brdFaBNJ2doo6re
         lQ3MgbWz6xYaLHCCApJ/ABewbG+ctLB4b6fBxsdb68u4wBAIP9kqfO7un2JaLp3pHI2p
         iTPvdYogwlUwqh/1lSEOWmpJwMbSn8WJNqtad8/cU6E+OJTlIUZ/Cpz4FZy9GFuHXLbG
         dGAZ9EQiw3Kkem2rKjfkxCqG3/VMSuJBiBGNNv6LJK5tI++sv4Zpq2Usm2U/3FpcuBxi
         SfiGA5uyiipzqgNQIWnAOVricAh2v4mzcL76VPgAIub4vpjrVGfIRuurfNQTTOhA8AZi
         6Z5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618095; x=1797222895;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrHnd3lhrUKp1L+EPjLZmULLaoBrKNzEBz2rCGWSHkg=;
        b=y8LLmeNH6wFKW4e/U7ys+TzEkEgFNxKzBdwrDhIxnliwu+Y9FJwCfgLlrRScad7j4J
         cEPzbQGX5dM9Gkh/z+rPADQezHMG11nin7OtDdeeBxZORnKSyxA5RYOfQ3i6CG42sgSH
         VnLOyzWv8H1fRH9V62qMFHhQp1JRW1wUlN89sMCf324jZ8Ib5YiGURJcTeZeFpsnTCYi
         gbMQhuwq67pdTX07WwqHtfAiOpxbJ7sF1UIpIoFCMEAJmr2denzuw/hzHpRmhz9mZ0dH
         6Baw+V6QybG/Nebjtdcz4adygIAI5k7n1ttPnuslcuqkYU3zJzyoUphIu3UG2fCivx/V
         bDQQ==
X-Gm-Message-State: APuU4Z+ZzvL66j2wgsOx0mPQLBNpGvvIc0q7FxtBebNvFNwMyZ4d/nxx
	AAyoVriW2lWSG8SBiGDoWMKVsV+ZDj83QsjR7q1gHsCA4kA3aoyBRMvZpZ8RqsqajHxSzu4KpMd
	RK84+MdZWkA==
X-Received: from jagk20.prod.google.com ([2002:a05:6638:af54:b0:622:c8fe:5dad])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:f13:b0:57b:4eec:7e78
 with SMTP id 5614622812f47-57f2077cde2mr7476290b6e.40.1796618094436; Sun, 06
 Dec 2026 20:34:54 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:08 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-26-irogers@google.com>
Subject: [PATCH v4 25/32] perf header: Add HEADER_PMU_FORMATS feature
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When analyzing a perf.data file on a different machine or architecture
(for example, running `perf stat report` on x86 against an arm64
perf.data file now that JEVENTS_ARCH defaults to all), reconstructing
PMUs from the header requires knowing each PMU's sysfs format bitfield
definitions (e.g. `event=config:0-15` on arm64 vs `event=config:0-7`,
`umask=config:8-15` on x86) so that JSON event descriptions can be
encoded into `perf_event_attr` config fields and matched against
recorded events.

Add a new `HEADER_PMU_FORMATS` (37) feature that records the format
definitions of `PERF_PMU_KIND_PE` PMUs (deduplicating non-core PMU
instances with matching name prefixes via
`perf_pmus__scan_skip_duplicates()`), stores them in
`struct perf_env::pmu_formats`, prints them with `perf report
--header-only -I`, and preserves them in `perf inject`.

Also add `perf_pmu__add_format()` to parse a format specification string
into a PMU's format list, and harden `perf_pmu__set_format()` in
`util/pmu.y` to reject out-of-range bit positions or config indices when
parsing format strings from untrusted `perf.data` files.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../Documentation/perf.data-file-format.txt   |  16 ++
 tools/perf/builtin-inject.c                   |   1 +
 tools/perf/util/env.c                         |   9 +
 tools/perf/util/env.h                         |   8 +
 tools/perf/util/header.c                      | 214 ++++++++++++++++++
 tools/perf/util/header.h                      |   1 +
 tools/perf/util/pmu.c                         |  43 +++-
 tools/perf/util/pmu.h                         |   1 +
 tools/perf/util/pmu.y                         |  17 +-
 tools/perf/util/pmus.c                        |   2 +-
 tools/perf/util/pmus.h                        |  10 +
 11 files changed, 314 insertions(+), 8 deletions(-)

diff --git a/tools/perf/Documentation/perf.data-file-format.txt b/tools/perf/Documentation/perf.data-file-format.txt
index 359d6ef0c80a..a30805e70042 100644
--- a/tools/perf/Documentation/perf.data-file-format.txt
+++ b/tools/perf/Documentation/perf.data-file-format.txt
@@ -496,6 +496,22 @@ struct memory_range {
 	A perf_header_string with the kernel boot ID read from
 	/proc/sys/kernel/random/boot_id.
 
+	HEADER_PMU_FORMATS = 37,
+
+	List of PMU format definitions (name=config[N]:bits), matching
+	/sys/bus/event_source/devices/<pmu>/format/*. Duplicate non-core PMU
+	instances sharing a prefix (e.g. uncore_cha_0..N) may be represented
+	by a single entry.
+
+struct {
+	u32 nr_pmu;
+	struct {
+		struct perf_header_string pmu_name;
+		u32 nr_formats;
+		struct perf_header_string formats[nr_formats];
+	} [nr_pmu];
+};
+
 	other bits are reserved and should be ignored for now
 	HEADER_FEAT_BITS	= 256,
 
diff --git a/tools/perf/builtin-inject.c b/tools/perf/builtin-inject.c
index 138360712355..4db625cf0fdd 100644
--- a/tools/perf/builtin-inject.c
+++ b/tools/perf/builtin-inject.c
@@ -2310,6 +2310,7 @@ static bool keep_feat(struct perf_inject *inject, int feat)
 	case HEADER_CLN_SIZE:
 	case HEADER_MEMORY_RANGES:
 	case HEADER_BOOT_ID:
+	case HEADER_PMU_FORMATS:
 		return true;
 	/* Information that can be updated */
 	case HEADER_BUILD_ID:
diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
index e19514dace4e..a79acc384663 100644
--- a/tools/perf/util/env.c
+++ b/tools/perf/util/env.c
@@ -317,6 +317,15 @@ void perf_env__exit(struct perf_env *env)
 		zfree(&env->pmu_caps[i].pmu_name);
 	}
 	zfree(&env->pmu_caps);
+
+	for (i = 0; i < env->nr_pmus_with_formats; i++) {
+		for (j = 0; j < env->pmu_formats[i].nr_formats; j++)
+			zfree(&env->pmu_formats[i].formats[j]);
+		zfree(&env->pmu_formats[i].formats);
+		zfree(&env->pmu_formats[i].pmu_name);
+	}
+	zfree(&env->pmu_formats);
+	env->nr_pmus_with_formats = 0;
 	zfree(&env->memory_ranges);
 	free_cpu_domain_info(env->cpu_domain, env->schedstat_version, env->nr_cpus_avail);
 	perf_pmus__exit(&env->pmus);
diff --git a/tools/perf/util/env.h b/tools/perf/util/env.h
index 0a1b06ef6392..5a6f33c34a4b 100644
--- a/tools/perf/util/env.h
+++ b/tools/perf/util/env.h
@@ -56,6 +56,12 @@ struct pmu_caps {
 	char            *pmu_name;
 };
 
+struct pmu_formats {
+	int		nr_formats;
+	char		**formats;
+	char		*pmu_name;
+};
+
 struct domain_info {
 	u32	domain;
 	char	*dname;
@@ -110,6 +116,7 @@ struct perf_env {
 	int			nr_cpu_pmu_caps;
 	int			nr_hybrid_nodes;
 	int			nr_pmus_with_caps;
+	int			nr_pmus_with_formats;
 	int			nr_memory_ranges;
 	char			*cmdline;
 	const char		**cmdline_argv;
@@ -133,6 +140,7 @@ struct perf_env {
 	unsigned long long	 memory_bsize;
 	struct hybrid_node	*hybrid_nodes;
 	struct pmu_caps		*pmu_caps;
+	struct pmu_formats	*pmu_formats;
 	struct memory_range	*memory_ranges;
 #ifdef HAVE_LIBBPF_SUPPORT
 	/*
diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
index 6ffa37f64e9f..f26ea4859541 100644
--- a/tools/perf/util/header.c
+++ b/tools/perf/util/header.c
@@ -97,6 +97,7 @@
 #define MAX_GROUP_DESC		32768
 #define MAX_NUMA_NODES		4096
 #define MAX_PMU_CAPS		512
+#define MAX_PMU_FORMATS		1024
 #define MAX_PMU_MAPPINGS	4096
 #define MAX_SCHED_DOMAINS	64
 #define MAX_MEMORY_RANGES	256
@@ -1936,6 +1937,109 @@ static int write_pmu_caps(struct feat_fd *ff,
 	return 0;
 }
 
+static const char *pmu_format_config_name(int config)
+{
+	switch (config) {
+	case PERF_PMU_FORMAT_VALUE_CONFIG:
+		return "config";
+	case PERF_PMU_FORMAT_VALUE_CONFIG1:
+		return "config1";
+	case PERF_PMU_FORMAT_VALUE_CONFIG2:
+		return "config2";
+	case PERF_PMU_FORMAT_VALUE_CONFIG3:
+		return "config3";
+	case PERF_PMU_FORMAT_VALUE_CONFIG4:
+		return "config4";
+	default:
+		return NULL;
+	}
+}
+
+static int count_pmu_formats_cb(void *state, const char *name __maybe_unused,
+				int config, const unsigned long *bits)
+{
+	u32 *count = state;
+
+	if (!bits || !pmu_format_config_name(config) ||
+	    bitmap_empty(bits, PERF_PMU_FORMAT_BITS))
+		return 0;
+
+	(*count)++;
+	return 0;
+}
+
+static int write_pmu_format_cb(void *state, const char *name,
+			       int config, const unsigned long *bits)
+{
+	struct feat_fd *ff = state;
+	const char *cfg_name = pmu_format_config_name(config);
+	char bits_buf[128] = "";
+	char *str;
+	int ret;
+
+	if (!bits || !cfg_name || bitmap_empty(bits, PERF_PMU_FORMAT_BITS))
+		return 0;
+
+	bitmap_scnprintf((unsigned long *)bits, PERF_PMU_FORMAT_BITS,
+			 bits_buf, sizeof(bits_buf));
+	if (asprintf(&str, "%s=%s:%s", name, cfg_name, bits_buf) < 0)
+		return -ENOMEM;
+
+	ret = do_write_string(ff, str);
+	free(str);
+	return ret < 0 ? ret : 0;
+}
+
+static int write_pmu_formats(struct feat_fd *ff,
+			     struct evlist *evlist __maybe_unused)
+{
+	struct perf_pmus *pmus = perf_env__pmus(host_env());
+	struct perf_pmu *pmu = NULL;
+	u32 nr_pmu = 0;
+	int ret;
+
+	while ((pmu = perf_pmus__scan_skip_duplicates(pmus, pmu))) {
+		u32 nr_formats = 0;
+
+		if (perf_pmu__kind(pmu) != PERF_PMU_KIND_PE)
+			continue;
+		perf_pmu__for_each_format(pmu, &nr_formats, count_pmu_formats_cb);
+		if (nr_formats > 0)
+			nr_pmu++;
+	}
+
+	ret = do_write(ff, &nr_pmu, sizeof(nr_pmu));
+	if (ret < 0)
+		return ret;
+
+	if (!nr_pmu)
+		return 0;
+
+	pmu = NULL;
+	while ((pmu = perf_pmus__scan_skip_duplicates(pmus, pmu))) {
+		u32 nr_formats = 0;
+
+		if (perf_pmu__kind(pmu) != PERF_PMU_KIND_PE)
+			continue;
+		perf_pmu__for_each_format(pmu, &nr_formats, count_pmu_formats_cb);
+		if (!nr_formats)
+			continue;
+
+		ret = do_write_string(ff, pmu->name);
+		if (ret < 0)
+			return ret;
+
+		ret = do_write(ff, &nr_formats, sizeof(nr_formats));
+		if (ret < 0)
+			return ret;
+
+		ret = perf_pmu__for_each_format(pmu, ff, write_pmu_format_cb);
+		if (ret < 0)
+			return ret;
+	}
+	return 0;
+}
+
 struct cpu_domain_map **build_cpu_domain_map(u32 *schedstat_version, u32 *max_sched_domains, u32 nr)
 {
 	char dname[DNAME_LEN], cpumask[MAX_NR_CPUS];
@@ -2817,6 +2921,20 @@ static void print_pmu_caps(struct feat_fd *ff, FILE *fp)
 	}
 }
 
+static void print_pmu_formats(struct feat_fd *ff, FILE *fp)
+{
+	struct perf_env *env = &ff->ph->env;
+
+	for (int i = 0; i < env->nr_pmus_with_formats; i++) {
+		struct pmu_formats *pf = &env->pmu_formats[i];
+
+		fprintf(fp, "# %s pmu formats: ", pf->pmu_name);
+		for (int j = 0; j < pf->nr_formats; j++)
+			fprintf(fp, "%s%s", j ? ", " : "", pf->formats[j]);
+		fputc('\n', fp);
+	}
+}
+
 static void print_pmu_mappings(struct feat_fd *ff, FILE *fp)
 {
 	struct perf_env *env = &ff->ph->env;
@@ -4416,6 +4534,101 @@ static int process_pmu_caps(struct feat_fd *ff, void *data __maybe_unused)
 	return ret;
 }
 
+static int process_pmu_formats(struct feat_fd *ff, void *data __maybe_unused)
+{
+	struct perf_env *env = &ff->ph->env;
+	struct pmu_formats *pmu_formats;
+	u32 nr_pmu, i;
+	int ret = -1;
+
+	if (do_read_u32(ff, &nr_pmu))
+		return -1;
+
+	if (!nr_pmu) {
+		pr_debug("pmu formats not available\n");
+		return 0;
+	}
+
+	if (nr_pmu > MAX_PMU_MAPPINGS) {
+		pr_err("Invalid HEADER_PMU_FORMATS: nr_pmu (%u) > %u\n",
+		       nr_pmu, MAX_PMU_MAPPINGS);
+		return -1;
+	}
+
+	if (ff->size < sizeof(u32) + (size_t)nr_pmu * 2 * sizeof(u32)) {
+		pr_err("Invalid HEADER_PMU_FORMATS: section too small (%zu) for %u PMUs\n",
+		       ff->size, nr_pmu);
+		return -1;
+	}
+
+	pmu_formats = calloc(nr_pmu, sizeof(*pmu_formats));
+	if (!pmu_formats)
+		return -ENOMEM;
+
+	for (i = 0; i < nr_pmu; i++) {
+		u32 nr_formats, j;
+
+		pmu_formats[i].pmu_name = do_read_string(ff);
+		if (!pmu_formats[i].pmu_name)
+			goto err;
+
+		if (do_read_u32(ff, &nr_formats))
+			goto err;
+
+		if (nr_formats > MAX_PMU_FORMATS) {
+			pr_err("Invalid HEADER_PMU_FORMATS: nr_formats (%u) > %u\n",
+			       nr_formats, MAX_PMU_FORMATS);
+			goto err;
+		}
+
+		if ((size_t)nr_formats * sizeof(u32) > ff->size) {
+			pr_err("Invalid HEADER_PMU_FORMATS: section too small (%zu) for %u formats\n",
+			       ff->size, nr_formats);
+			goto err;
+		}
+
+		if (!nr_formats)
+			continue;
+
+		pmu_formats[i].formats = calloc(nr_formats, sizeof(char *));
+		if (!pmu_formats[i].formats) {
+			ret = -ENOMEM;
+			goto err;
+		}
+
+		for (j = 0; j < nr_formats; j++) {
+			pmu_formats[i].formats[j] = do_read_string(ff);
+			if (!pmu_formats[i].formats[j]) {
+				pmu_formats[i].nr_formats = j;
+				goto err;
+			}
+		}
+		pmu_formats[i].nr_formats = nr_formats;
+	}
+
+	for (int k = 0; k < env->nr_pmus_with_formats; k++) {
+		for (int l = 0; l < env->pmu_formats[k].nr_formats; l++)
+			zfree(&env->pmu_formats[k].formats[l]);
+		zfree(&env->pmu_formats[k].formats);
+		zfree(&env->pmu_formats[k].pmu_name);
+	}
+	free(env->pmu_formats);
+
+	env->nr_pmus_with_formats = nr_pmu;
+	env->pmu_formats = pmu_formats;
+	return 0;
+
+err:
+	for (i = 0; i < nr_pmu; i++) {
+		for (int j = 0; j < pmu_formats[i].nr_formats; j++)
+			free(pmu_formats[i].formats[j]);
+		free(pmu_formats[i].formats);
+		free(pmu_formats[i].pmu_name);
+	}
+	free(pmu_formats);
+	return ret;
+}
+
 static int process_cpu_domain_info(struct feat_fd *ff, void *data __maybe_unused)
 {
 	u32 schedstat_version, max_sched_domains, cpu, domain, nr_domains;
@@ -4679,6 +4892,7 @@ const struct perf_header_feature_ops feat_ops[HEADER_LAST_FEATURE] = {
 	FEAT_OPR(CLN_SIZE,	cln_size,	false),
 	FEAT_OPR(MEMORY_RANGES,	memory_ranges,	false),
 	FEAT_OPR(BOOT_ID,	boot_id,	false),
+	FEAT_OPR(PMU_FORMATS,	pmu_formats,	true),
 };
 
 struct header_print_data {
diff --git a/tools/perf/util/header.h b/tools/perf/util/header.h
index 253e7eb7e3a4..c41da5b78819 100644
--- a/tools/perf/util/header.h
+++ b/tools/perf/util/header.h
@@ -58,6 +58,7 @@ enum {
 	HEADER_CLN_SIZE,
 	HEADER_MEMORY_RANGES,
 	HEADER_BOOT_ID,
+	HEADER_PMU_FORMATS,
 	HEADER_LAST_FEATURE,
 	HEADER_FEAT_BITS	= 256,
 };
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index a047a6a69c4b..abb54342b3c9 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -125,7 +125,7 @@ struct perf_pmu_alias {
 
 static int pmu_aliases_parse(struct perf_pmu *pmu);
 
-static struct perf_pmu_format *perf_pmu__new_format(struct list_head *list, char *name)
+static struct perf_pmu_format *perf_pmu__new_format(struct list_head *list, const char *name)
 {
 	struct perf_pmu_format *format;
 
@@ -151,6 +151,47 @@ void perf_pmu_format__set_value(void *vformat, int config, unsigned long *bits)
 	memcpy(format->bits, bits, sizeof(format->bits));
 }
 
+int perf_pmu__add_format(struct perf_pmu *pmu, const char *name, const char *str)
+{
+	struct perf_pmu_format *format;
+	YY_BUFFER_STATE buffer;
+	void *scanner;
+	int ret;
+
+	if (!pmu || !name || !name[0] || !str || !str[0])
+		return -EINVAL;
+
+	if (pmu_find_format(&pmu->format, name))
+		return 0;
+
+	format = perf_pmu__new_format(&pmu->format, name);
+	if (!format)
+		return -ENOMEM;
+
+	ret = perf_pmu_lex_init(&scanner);
+	if (ret) {
+		list_del(&format->list);
+		zfree(&format->name);
+		free(format);
+		return -ENOMEM;
+	}
+
+	buffer = perf_pmu__scan_string(str, scanner);
+	ret = perf_pmu_parse(format, scanner);
+	perf_pmu__delete_buffer(buffer, scanner);
+	perf_pmu_lex_destroy(scanner);
+
+	if (ret || format->value >= PERF_PMU_FORMAT_VALUE_CONFIG_END ||
+	    bitmap_empty(format->bits, PERF_PMU_FORMAT_BITS)) {
+		list_del(&format->list);
+		zfree(&format->name);
+		free(format);
+		return -EINVAL;
+	}
+	format->loaded = true;
+	return 0;
+}
+
 static void __perf_pmu_format__load(struct perf_pmu_format *format, FILE *file)
 {
 	void *scanner;
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index ab7123964423..59ae56f2f839 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -290,6 +290,7 @@ void perf_pmu__format_pack(unsigned long *format, __u64 value, __u64 *v,
 struct perf_pmu_format *pmu_find_format(const struct list_head *formats,
 					const char *name);
 void perf_pmu_format__set_value(void *format, int config, unsigned long *bits);
+int perf_pmu__add_format(struct perf_pmu *pmu, const char *name, const char *str);
 bool perf_pmu__has_format(const struct perf_pmu *pmu, const char *name);
 int perf_pmu__for_each_format(struct perf_pmu *pmu, void *state, pmu_format_callback cb);
 u64 perf_pmu__format_unpack(unsigned long *format, u64 config_val);
diff --git a/tools/perf/util/pmu.y b/tools/perf/util/pmu.y
index 198907a8a48a..119d7cf36242 100644
--- a/tools/perf/util/pmu.y
+++ b/tools/perf/util/pmu.y
@@ -9,6 +9,9 @@
 #define YYDEBUG 1
 #endif
 
+#include <errno.h>
+#include <limits.h>
+#include <stdint.h>
 #include <linux/compiler.h>
 #include <linux/list.h>
 #include <linux/bitmap.h>
@@ -26,16 +29,17 @@ do { \
 
 static void perf_pmu_error(void *format, void *scanner, const char *msg);
 
-static void perf_pmu__set_format(unsigned long *bits, long from, long to)
+static int perf_pmu__set_format(unsigned long *bits, unsigned long from, unsigned long to)
 {
-	long b;
+	unsigned long b;
 
-	if (!to)
-		to = from;
+	if (from >= PERF_PMU_FORMAT_BITS || to < from || to >= PERF_PMU_FORMAT_BITS)
+		return -EINVAL;
 
 	memset(bits, 0, BITS_TO_BYTES(PERF_PMU_FORMAT_BITS));
 	for (b = from; b <= to; b++)
 		__set_bit(b, bits);
+	return 0;
 }
 
 %}
@@ -67,6 +71,7 @@ PP_CONFIG ':' bits
 |
 PP_CONFIG PP_VALUE ':' bits
 {
+	ABORT_ON($2 > UINT16_MAX);
 	perf_pmu_format__set_value(format, $2, $4);
 }
 
@@ -84,12 +89,12 @@ bit_term
 bit_term:
 PP_VALUE '-' PP_VALUE
 {
-	perf_pmu__set_format($$, $1, $3);
+	ABORT_ON(perf_pmu__set_format($$, $1, $3));
 }
 |
 PP_VALUE
 {
-	perf_pmu__set_format($$, $1, 0);
+	ABORT_ON(perf_pmu__set_format($$, $1, $1));
 }
 
 %%
diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
index 39985dbdc2e6..ca770d380ac9 100644
--- a/tools/perf/util/pmus.c
+++ b/tools/perf/util/pmus.c
@@ -514,7 +514,7 @@ struct perf_pmu *perf_pmus__scan_matching_wildcard(struct perf_pmus *pmus,
 	return NULL;
 }
 
-static struct perf_pmu *
+struct perf_pmu *
 perf_pmus__scan_skip_duplicates(struct perf_pmus *pmus, struct perf_pmu *pmu)
 {
 	bool use_core_pmus = !pmu || pmu->is_core;
diff --git a/tools/perf/util/pmus.h b/tools/perf/util/pmus.h
index 8d29b9a40562..c3d603f0d0f2 100644
--- a/tools/perf/util/pmus.h
+++ b/tools/perf/util/pmus.h
@@ -118,6 +118,16 @@ struct perf_pmu *perf_pmus__find_by_attr(struct perf_pmus *pmus,
  */
 struct perf_pmu *perf_pmus__scan(struct perf_pmus *pmus, struct perf_pmu *pmu);
 
+/**
+ * perf_pmus__scan_skip_duplicates() - Iterate over PMUs, skipping duplicate
+ * non-core instances with matching name prefixes.
+ * @pmus: The PMU collection to scan.
+ * @pmu: Previous PMU returned, or NULL to start from the first PMU.
+ *
+ * Return: Next non-duplicate struct perf_pmu in @pmus, or NULL when done.
+ */
+struct perf_pmu *perf_pmus__scan_skip_duplicates(struct perf_pmus *pmus, struct perf_pmu *pmu);
+
 /**
  * perf_pmus__scan_core() - Iterate over core PMUs in @pmus.
  * @pmus: The PMU collection to scan.
-- 
2.56.1.915.g69d5ec7298-goog

