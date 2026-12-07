Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618105;
	b=WQg8tkqHW8ydh53oZ3gpRTH0DQ0er9oavUf5/9ojSXkv4fqVUB6+vjBOxUQGaOfpTT9J
	 RX9TqW7y5QSZLeacwApDrZUAw6tfSJ/bDiBjgXWSdEVcK/Nk4IBt5fcAzZu86RzRuEj2x
	 gGz2jwa7FBxMIJDQ9ZmdBb8JjioW67Urgk/q0vd7EtZGHFqOGXL+Ufv/7USRZaJpBgjXm
	 HYtA4bamnNOB90nQb6Y92dI+sppI46WiPvkjx7bsqaBinZcz1W5fntukI8zJ6yl/Vc/S8
	 lI3OfMMWwcFMrqoUZXSurlNRbsays6CPQeyGlpfw905W75RN36aNfceHa1h/rjWpqaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=73GzQxA1VSI72zuL9ibqeMDa2tzVPVulVFaOYLOOa5I=;
	b=RBqs0aY0CL4RXTMqAth7UVvxDFTFf9fLAcsdIDICKGJx91rwBjk2WNBYGSBhVdU92OOT
	 xAWeA7zGw9tStlXVT70bVrJVWaBNHBv3I9j3cGW8EtZcw/ORSTOddK8lRBGi3aG61Q5Kp
	 IsNTJKw9Rb3uE9X+/fEbVkvKVkStmX1E1Tunsy4paPeoa5sEsWzoB7xrj2wTw6Tiyh/ua
	 1uoZkFGZbfz3dd3g04OsNh+UpfDUGNTAYln5R+uzAD1g77g2o8Gh00kDdBHCKcKEKgQCX
	 4xHEA3M3yNpB7V29iuWkqoKDW3J3ojcxGLLbXaATzK4pDmDUegvZEAUZ4kPiD8QAOrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iNluo9mb;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39293606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39293606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iNluo9mb
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so6107472eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618104; x=1797222904; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73GzQxA1VSI72zuL9ibqeMDa2tzVPVulVFaOYLOOa5I=;
        b=iNluo9mbvgEBqZaAi51DM2otRD5+FL0/XnDIP+ozRgEvMMC1Yfq7Hq5dxTnRvI7tZR
         2/hKBzkr4vW3aWI764qcRx9hAs3YEzccB4F4sTZHouL9RqAyHiDCVL2Iin6syR5i6f9o
         FrBNd++Wg+WalwrTLPTAufwID/d4D1KalEO9rINqb6xj2O2pgwvUBgf7FjSXTGCoMy2S
         NMi1e6uGe5BToWS4mvRS/9BLMH6ISNVVDtUVTsZEDMS/RtSgQAs+fPm95n+mX7WdziR7
         U+MHtycLYevEfp1NkgJeb+uUPqGKkI4kNZbTJHX6biVa3FJ9fox4Zr8LphP13dV0kwYc
         Ki7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618104; x=1797222904;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73GzQxA1VSI72zuL9ibqeMDa2tzVPVulVFaOYLOOa5I=;
        b=QBFiNIjqqXFB2jMVaGDQcdBXKq7XiwXvKMHI5MIIbV39Codi7j8C5swwgAosihgzh8
         CSEYrNJ+s9jIqZG6xQRtS5KoWWgm6QkDZ/qsaldaCNXvK5zZktZK7SGKrNTJjVwtPSpg
         uy2nn/GzBi/QI5NZAEEgsRTiva4SghCmTKIo8osHmtrwm1iO9WyhqFRtB3ATSqUDqAkI
         ARAGbCmkQKXJug34ahPGbcLEFc42VKEIJ5jvDoi5gTjEREDHH61fN2II72oNJLVX8YBl
         qmo/7HLyGusskATr572xqUoK8WSEHb5QpWYgbPtAUCnnsN1eKoiVdrLBiDptyzkc6bfB
         Zfcw==
X-Gm-Message-State: APuU4Z9vc+JHieyXq6+Qkf2la+dVqtghPAKZQeZpVATq3vIulQC1p2y/
	PZnyuMBu1RyBx9jujc+vq/M4Spz8gzK2GJ8m8Yvk5FLGpEOzfe2zpOPbRC2QeuNoLbewndXI9VU
	AMdWOGga9jA==
X-Received: from dyay1.prod.google.com ([2002:a05:693c:62c1:b0:36a:e67:fbc2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:c009:b0:386:a8a1:9855
 with SMTP id 5a478bee46e88-38751fc4070mr8879045eec.1.1796618104047; Sun, 06
 Dec 2026 20:35:04 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:10 -0800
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
Message-ID: <20261207043316.1158103-28-irogers@google.com>
Subject: [PATCH v4 27/32] perf expr: Support perf_env for literals,
 has_event(), and strcmp_cpuid_str()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Metric evaluation and parsing previously queried the live host for
architecture-gated tool PMU events (`slots`, `system_tsc_freq`),
system/topology literals (`#num_cores`, `#num_cpus`, `#num_cpus_online`,
`#num_dies`, `#num_packages`, `#smt_on`, `#core_wide`, `#slots`,
`#has_pmem`, `#system_tsc_freq`), `has_event()`, and
`strcmp_cpuid_str()`. When analyzing a `perf.data` file recorded on a
different machine or architecture (such as arm64 `perf.data` analyzed on
x86), this caused `#slots` to be unrecognized, `strcmp_cpuid_str()` to
compare against the host CPUID, `has_event()` to parse against host PMUs,
and topology literals to reflect the host rather than the recorded system.

Add `evlist->env` and `evlist__set_env()` (updating `evlist__env()` and
`evsel__env()`) so temporary parsing evlists can carry a `struct perf_env`
without requiring a full `struct perf_session`.

Add `perf_env`-aware variants `tool_pmu__skip_event_for_env()`,
`tool_pmu__num_skip_events_for_env()`, `tool_pmu__event_to_str_for_env()`,
and `tool_pmu__str_to_event_for_env()` that inspect
`perf_env__e_machine()` instead of host `#ifdef`s, and extend
`tool_pmu__read_event()` to accept a `struct perf_env *` so literals read
topology, CPU counts, and the arm64 `slots` PMU capability from the
recorded environment when present.

Add `struct perf_env *env` to `struct expr_scanner_ctx`, wire it through
`expr__get_literal()`, `expr__has_event()`, `expr__strcmp_cpuid_str()`,
`util/pmu.c`, and `util/stat-shadow.c`.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/env.c         |   9 ++
 tools/perf/util/env.h         |  12 ++
 tools/perf/util/evlist.c      |  13 +-
 tools/perf/util/evlist.h      |   2 +
 tools/perf/util/evsel.c       |   4 +-
 tools/perf/util/expr.c        |  22 ++-
 tools/perf/util/expr.h        |   2 +
 tools/perf/util/pmu.c         |   8 +-
 tools/perf/util/stat-shadow.c |   5 +
 tools/perf/util/tool_pmu.c    | 253 +++++++++++++++++++++++++++++++---
 tools/perf/util/tool_pmu.h    |   6 +
 11 files changed, 303 insertions(+), 33 deletions(-)

diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
index 030601e71835..876352662f7c 100644
--- a/tools/perf/util/env.c
+++ b/tools/perf/util/env.c
@@ -359,6 +359,15 @@ static bool perf_env__has_pmu_metadata(const struct perf_env *env)
 	       env->nr_pmus_with_formats;
 }
 
+bool perf_env__is_offline(const struct perf_env *env)
+{
+	return env && env != host_env() &&
+	       (env->offline || env->hostname || env->arch || env->e_machine ||
+		env->cpuid || env->nr_cpus_avail || env->nr_cpus_online ||
+		env->nr_sibling_cores || env->nr_sibling_threads ||
+		env->nr_sibling_dies || perf_env__has_pmu_metadata(env));
+}
+
 struct perf_pmus *perf_env__pmus(struct perf_env *env)
 {
 	struct perf_env *host = host_env();
diff --git a/tools/perf/util/env.h b/tools/perf/util/env.h
index d72ec5533000..ed3d8a727101 100644
--- a/tools/perf/util/env.h
+++ b/tools/perf/util/env.h
@@ -247,6 +247,18 @@ void perf_env__init(struct perf_env *env);
  */
 struct perf_env *host_env(void);
 
+/**
+ * perf_env__is_offline() - Report whether @env represents an offline environment.
+ * @env: Environment to inspect.
+ *
+ * Returns true if @env is a non-host environment explicitly marked offline or
+ * populated with perf.data header metadata (architecture, hostname, CPUID,
+ * CPU/topology counts, or PMU metadata).
+ *
+ * Return: True if @env represents an offline/recorded environment, false otherwise.
+ */
+bool perf_env__is_offline(const struct perf_env *env);
+
 /**
  * perf_env__pmus() - Return the struct perf_pmus associated with @env.
  * @env: Environment whose PMU collection to retrieve.
diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
index b942cbf73736..ccd82ac7510d 100644
--- a/tools/perf/util/evlist.c
+++ b/tools/perf/util/evlist.c
@@ -3018,7 +3018,18 @@ bool evlist__needs_bpf_sb_event(struct evlist *evlist)
 
 struct perf_env *evlist__env(struct evlist *evlist)
 {
-	struct perf_session *session = evlist ? evlist__session(evlist) : NULL;
+	struct perf_session *session;
 
+	if (!evlist)
+		return NULL;
+	if (RC_CHK_ACCESS(evlist)->env)
+		return RC_CHK_ACCESS(evlist)->env;
+	session = evlist__session(evlist);
 	return session ? perf_session__env(session) : NULL;
 }
+
+void evlist__set_env(struct evlist *evlist, struct perf_env *env)
+{
+	if (evlist)
+		RC_CHK_ACCESS(evlist)->env = env;
+}
diff --git a/tools/perf/util/evlist.h b/tools/perf/util/evlist.h
index fc32979e08b8..ce6f1f0bbfb2 100644
--- a/tools/perf/util/evlist.h
+++ b/tools/perf/util/evlist.h
@@ -80,6 +80,7 @@ DECLARE_RC_STRUCT(evlist) {
 	struct evsel *selected;
 	struct events_stats stats;
 	struct perf_session *session;
+	struct perf_env *env;
 	void (*trace_event_sample_raw)(struct evlist *evlist,
 				       union perf_event *event,
 				       struct perf_sample *sample);
@@ -686,5 +687,6 @@ void evlist__uniquify_evsel_names(struct evlist *evlist, const struct perf_stat_
 bool evlist__has_bpf_output(struct evlist *evlist);
 bool evlist__needs_bpf_sb_event(struct evlist *evlist);
 struct perf_env *evlist__env(struct evlist *evlist);
+void evlist__set_env(struct evlist *evlist, struct perf_env *env);
 
 #endif /* __PERF_EVLIST_H */
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index f4c6eaf9760a..cd443f05c403 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -4864,9 +4864,7 @@ struct perf_session *evsel__session(struct evsel *evsel)
 
 struct perf_env *evsel__env(struct evsel *evsel)
 {
-	struct perf_session *session = evsel__session(evsel);
-
-	return session ? perf_session__env(session) : NULL;
+	return evsel && evsel->evlist ? evlist__env(evsel->evlist) : NULL;
 }
 
 static int store_evsel_ids(struct evsel *evsel, struct evlist *evlist)
diff --git a/tools/perf/util/expr.c b/tools/perf/util/expr.c
index 09dad66e3835..a96c7b3f12e7 100644
--- a/tools/perf/util/expr.c
+++ b/tools/perf/util/expr.c
@@ -6,6 +6,7 @@
 #include <string.h>
 #include "metricgroup.h"
 #include "debug.h"
+#include "env.h"
 #include "evlist.h"
 #include "expr.h"
 #include "smt.h"
@@ -401,12 +402,12 @@ double expr_id_data__aggr_nr(const struct expr_id_data *data)
 double expr__get_literal(const char *literal, const struct expr_scanner_ctx *ctx)
 {
 	double result = NAN;
-	enum tool_pmu_event ev = tool_pmu__str_to_event(literal + 1);
+	enum tool_pmu_event ev = tool_pmu__str_to_event_for_env(literal + 1, ctx->env);
 
 	if (ev != TOOL_PMU__EVENT_NONE) {
 		u64 count;
 
-		if (tool_pmu__read_event(ev, /*evsel=*/NULL,
+		if (tool_pmu__read_event(ev, /*evsel=*/NULL, ctx->env,
 					 ctx->system_wide, ctx->user_requested_cpu_list,
 					 &count))
 			result = count;
@@ -438,6 +439,8 @@ double expr__has_event(const struct expr_parse_ctx *ctx, bool compute_ids, const
 	tmp = evlist__new();
 	if (!tmp)
 		return NAN;
+	if (ctx->sctx.env)
+		evlist__set_env(tmp, ctx->sctx.env);
 
 	if (strchr(id, '@')) {
 		char *tmp_id, *p;
@@ -461,13 +464,22 @@ double expr__has_event(const struct expr_parse_ctx *ctx, bool compute_ids, const
 	return ret;
 }
 
-double expr__strcmp_cpuid_str(const struct expr_parse_ctx *ctx __maybe_unused,
-		       bool compute_ids __maybe_unused, const char *test_id)
+double expr__strcmp_cpuid_str(const struct expr_parse_ctx *ctx,
+			      bool compute_ids __maybe_unused, const char *test_id)
 {
+	struct perf_env *env = ctx ? ctx->sctx.env : NULL;
 	double ret;
 	struct perf_cpu cpu = {-1};
-	char *cpuid = get_cpuid_allow_env_override(cpu);
+	char *cpuid;
 
+	if (perf_env__is_offline(env)) {
+		if (!env->cpuid)
+			return NAN;
+		return !strcmp_cpuid_str(perf_env__e_machine(env, /*e_flags=*/NULL),
+					 test_id, env->cpuid);
+	}
+
+	cpuid = get_cpuid_allow_env_override(cpu);
 	if (!cpuid)
 		return NAN;
 
diff --git a/tools/perf/util/expr.h b/tools/perf/util/expr.h
index 7e22a1ea6ce1..38a163399f73 100644
--- a/tools/perf/util/expr.h
+++ b/tools/perf/util/expr.h
@@ -4,9 +4,11 @@
 
 struct hashmap;
 struct metric_ref;
+struct perf_env;
 
 struct expr_scanner_ctx {
 	char *user_requested_cpu_list;
+	struct perf_env *env;
 	int runtime;
 	bool system_wide;
 	bool is_test;
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index 61434aedfcba..7e958ef49822 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -2206,7 +2206,8 @@ bool perf_pmu__have_event(struct perf_pmu *pmu, const char *name)
 {
 	if (!name)
 		return false;
-	if (perf_pmu__is_tool(pmu) && tool_pmu__skip_event(name))
+	if (perf_pmu__is_tool(pmu) &&
+	    tool_pmu__skip_event_for_env(name, pmu->pmus ? pmu->pmus->env : NULL))
 		return false;
 	if (perf_pmu__is_tracepoint(pmu))
 		return pmu->from_env ? false : tp_pmu__have_event(pmu, name);
@@ -2253,7 +2254,7 @@ size_t perf_pmu__num_events(struct perf_pmu *pmu)
 	}
 
 	if (perf_pmu__is_tool(pmu))
-		nr -= tool_pmu__num_skip_events();
+		nr -= tool_pmu__num_skip_events_for_env(pmu->pmus ? pmu->pmus->env : NULL);
 
 	return pmu->selectable ? nr + 1 : nr;
 }
@@ -2378,7 +2379,8 @@ int perf_pmu__for_each_event(struct perf_pmu *pmu, bool skip_duplicate_pmus,
 		struct perf_pmu_alias *event = entry->pvalue;
 		size_t buf_used, pmu_name_len;
 
-		if (perf_pmu__is_tool(pmu) && tool_pmu__skip_event(event->name))
+		if (perf_pmu__is_tool(pmu) &&
+		    tool_pmu__skip_event_for_env(event->name, pmu->pmus ? pmu->pmus->env : NULL))
 			continue;
 
 		info.pmu_name = event->pmu_name ?: pmu->name;
diff --git a/tools/perf/util/stat-shadow.c b/tools/perf/util/stat-shadow.c
index 587db3e2a05b..99f8fb452f85 100644
--- a/tools/perf/util/stat-shadow.c
+++ b/tools/perf/util/stat-shadow.c
@@ -8,6 +8,7 @@
 #include "cgroup.h"
 #include "color.h"
 #include "debug.h"
+#include "env.h"
 #include "evlist.h"
 #include "evsel.h"
 #include "expr.h"
@@ -181,6 +182,7 @@ static void generic_metric(struct perf_stat_config *config,
 
 	if (config->user_requested_cpu_list)
 		pctx->sctx.user_requested_cpu_list = strdup(config->user_requested_cpu_list);
+	pctx->sctx.env = evsel__env(evsel) ?: host_env();
 	pctx->sctx.runtime = runtime;
 	pctx->sctx.system_wide = config->system_wide;
 	i = prepare_metric(config, mexp, evsel, pctx, aggr_idx);
@@ -244,6 +246,9 @@ double test_generic_metric(struct metric_expr *mexp, int aggr_idx)
 	if (!pctx)
 		return NAN;
 
+	if (mexp->metric_events && mexp->metric_events[0])
+		pctx->sctx.env = evsel__env(mexp->metric_events[0]) ?: host_env();
+
 	if (prepare_metric(/*config=*/NULL, mexp, /*evsel=*/NULL, pctx, aggr_idx) < 0)
 		goto out;
 
diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
index d09361999b82..991ba66a2097 100644
--- a/tools/perf/util/tool_pmu.c
+++ b/tools/perf/util/tool_pmu.c
@@ -2,8 +2,10 @@
 #include "cgroup.h"
 #include "counts.h"
 #include "cputopo.h"
+#include "env.h"
 #include "evsel.h"
 #include "pmu.h"
+#include "pmus.h"
 #include "print-events.h"
 #include "smt.h"
 #include "stat.h"
@@ -16,6 +18,8 @@
 #include <perf/threadmap.h>
 #include <elf.h>
 #include <fcntl.h>
+#include <stdlib.h>
+#include <string.h>
 #include <strings.h>
 
 #define INVALID_START_TIME ~0ULL
@@ -38,48 +42,61 @@ static const char *const tool_pmu__event_names[TOOL_PMU__EVENT_MAX] = {
 	"target_cpu",
 };
 
-bool tool_pmu__skip_event(const char *name __maybe_unused)
+bool tool_pmu__skip_event_for_env(const char *name, struct perf_env *env)
 {
-#if !defined(__aarch64__)
 	/* The slots event should only appear on arm64. */
 	if (strcasecmp(name, "slots") == 0)
-		return true;
-#endif
-#if !defined(__i386__) && !defined(__x86_64__)
+		return perf_env__e_machine(env ?: host_env(), /*e_flags=*/NULL) != EM_AARCH64;
 	/* The system_tsc_freq event should only appear on x86. */
-	if (strcasecmp(name, "system_tsc_freq") == 0)
-		return true;
-#endif
+	if (strcasecmp(name, "system_tsc_freq") == 0) {
+		uint16_t e_machine = perf_env__e_machine(env ?: host_env(), /*e_flags=*/NULL);
+
+		return e_machine != EM_386 && e_machine != EM_X86_64;
+	}
 	return false;
 }
 
-int tool_pmu__num_skip_events(void)
+bool tool_pmu__skip_event(const char *name)
+{
+	return tool_pmu__skip_event_for_env(name, /*env=*/NULL);
+}
+
+int tool_pmu__num_skip_events_for_env(struct perf_env *env)
 {
+	uint16_t e_machine = perf_env__e_machine(env ?: host_env(), /*e_flags=*/NULL);
 	int num = 0;
 
-#if !defined(__aarch64__)
-	num++;
-#endif
-#if !defined(__i386__) && !defined(__x86_64__)
-	num++;
-#endif
+	if (e_machine != EM_AARCH64)
+		num++;
+	if (e_machine != EM_386 && e_machine != EM_X86_64)
+		num++;
 	return num;
 }
 
-const char *tool_pmu__event_to_str(enum tool_pmu_event ev)
+int tool_pmu__num_skip_events(void)
+{
+	return tool_pmu__num_skip_events_for_env(/*env=*/NULL);
+}
+
+const char *tool_pmu__event_to_str_for_env(enum tool_pmu_event ev, struct perf_env *env)
 {
 	if ((ev > TOOL_PMU__EVENT_NONE && ev < TOOL_PMU__EVENT_MAX) &&
-	    !tool_pmu__skip_event(tool_pmu__event_names[ev]))
+	    !tool_pmu__skip_event_for_env(tool_pmu__event_names[ev], env))
 		return tool_pmu__event_names[ev];
 
 	return NULL;
 }
 
-enum tool_pmu_event tool_pmu__str_to_event(const char *str)
+const char *tool_pmu__event_to_str(enum tool_pmu_event ev)
+{
+	return tool_pmu__event_to_str_for_env(ev, /*env=*/NULL);
+}
+
+enum tool_pmu_event tool_pmu__str_to_event_for_env(const char *str, struct perf_env *env)
 {
 	int i;
 
-	if (tool_pmu__skip_event(str))
+	if (tool_pmu__skip_event_for_env(str, env))
 		return TOOL_PMU__EVENT_NONE;
 
 	tool_pmu__for_each_event(i) {
@@ -89,6 +106,11 @@ enum tool_pmu_event tool_pmu__str_to_event(const char *str)
 	return TOOL_PMU__EVENT_NONE;
 }
 
+enum tool_pmu_event tool_pmu__str_to_event(const char *str)
+{
+	return tool_pmu__str_to_event_for_env(str, /*env=*/NULL);
+}
+
 bool perf_pmu__is_tool(const struct perf_pmu *pmu)
 {
 	return pmu && pmu->type == PERF_PMU_TYPE_TOOL;
@@ -109,7 +131,8 @@ enum tool_pmu_event evsel__tool_event(const struct evsel *evsel)
 
 const char *evsel__tool_pmu_event_name(const struct evsel *evsel)
 {
-	return tool_pmu__event_to_str(evsel->core.attr.config);
+	return tool_pmu__event_to_str_for_env(evsel->core.attr.config,
+					      evsel__env((struct evsel *)evsel));
 }
 
 static bool read_until_char(struct io *io, char e)
@@ -383,14 +406,202 @@ static bool has_pmem(void)
 	return has_pmem;
 }
 
+static bool env_smt_on(const struct perf_env *env)
+{
+	const char *str = env->sibling_threads;
+
+	if (!str || env->nr_sibling_threads <= 0)
+		return false;
+
+	for (int i = 0; i < env->nr_sibling_threads; i++) {
+		if (strchr(str, ',') || strchr(str, '-'))
+			return true;
+		str += strlen(str) + 1;
+	}
+	return false;
+}
+
+static bool env_core_wide(const struct perf_env *env, bool system_wide,
+			  const char *user_requested_cpu_list)
+{
+	struct perf_cpu_map *user_requested_cpus;
+	const char *str;
+
+	if (!system_wide)
+		return false;
+	if (!env_smt_on(env))
+		return true;
+	if (!user_requested_cpu_list)
+		return true;
+
+	user_requested_cpus = perf_cpu_map__new(user_requested_cpu_list);
+	str = env->sibling_threads;
+	for (int i = 0; i < env->nr_sibling_threads; i++) {
+		struct perf_cpu_map *core_cpus = perf_cpu_map__new(str);
+		struct perf_cpu cpu;
+		unsigned int idx;
+		bool has_first = false, first = true;
+
+		perf_cpu_map__for_each_cpu(cpu, idx, core_cpus) {
+			if (first) {
+				has_first = perf_cpu_map__has(user_requested_cpus, cpu);
+				first = false;
+			} else if (perf_cpu_map__has(user_requested_cpus, cpu) != has_first) {
+				perf_cpu_map__put(core_cpus);
+				perf_cpu_map__put(user_requested_cpus);
+				return false;
+			}
+		}
+		perf_cpu_map__put(core_cpus);
+		str += strlen(str) + 1;
+	}
+	perf_cpu_map__put(user_requested_cpus);
+	return true;
+}
+
+static u64 env_cpu_slots_per_cycle(struct perf_env *env)
+{
+	struct perf_pmus *pmus = perf_env__pmus(env);
+	struct perf_pmu *pmu = NULL;
+
+	/* Do not fall back to live host PMUs when offline env lacks PMU metadata. */
+	if (pmus->env != env)
+		return 0;
+
+	while ((pmu = perf_pmus__scan_core(pmus, pmu)) != NULL) {
+		struct perf_pmu_caps *cap = perf_pmu__get_cap(pmu, "slots");
+
+		if (cap && cap->value && cap->value[0]) {
+			unsigned long long slots = strtoull(cap->value, NULL, 0);
+
+			if (slots > 0)
+				return slots;
+		}
+	}
+	return 0;
+}
+
+static bool tool_pmu__read_event_from_env(enum tool_pmu_event ev,
+					  struct evsel *evsel,
+					  struct perf_env *env,
+					  bool system_wide,
+					  const char *user_requested_cpu_list,
+					  u64 *result)
+{
+	switch (ev) {
+	case TOOL_PMU__EVENT_HAS_PMEM:
+		*result = 0;
+		return true;
+
+	case TOOL_PMU__EVENT_NUM_CORES:
+		if (env->nr_sibling_threads > 0) {
+			*result = env->nr_sibling_threads;
+			return true;
+		}
+		if (env->nr_cpus_online > 0 || env->nr_cpus_avail > 0) {
+			*result = env->nr_cpus_online ?: env->nr_cpus_avail;
+			return true;
+		}
+		return false;
+
+	case TOOL_PMU__EVENT_NUM_CPUS: {
+		int nr_cpus = env->nr_cpus_avail ?: env->nr_cpus_online;
+
+		if (!evsel || perf_cpu_map__is_empty(evsel->core.cpus)) {
+			if (nr_cpus <= 0)
+				return false;
+			*result = nr_cpus;
+		} else if (!perf_cpu_map__has_any_cpu(evsel->core.cpus)) {
+			*result = perf_cpu_map__nr(evsel->core.cpus);
+		} else if (!perf_cpu_map__is_empty(evsel->core.pmu_cpus)) {
+			*result = perf_cpu_map__nr(evsel->core.pmu_cpus);
+		} else {
+			if (nr_cpus <= 0)
+				return false;
+			*result = nr_cpus;
+		}
+		return true;
+	}
+
+	case TOOL_PMU__EVENT_NUM_CPUS_ONLINE: {
+		int nr_online = env->nr_cpus_online ?: env->nr_cpus_avail;
+
+		if (nr_online <= 0)
+			return false;
+		if (!evsel || perf_cpu_map__is_empty(evsel->core.cpus))
+			*result = nr_online;
+		else if (!perf_cpu_map__has_any_cpu(evsel->core.cpus))
+			*result = min_t(u64, perf_cpu_map__nr(evsel->core.cpus), nr_online);
+		else if (!perf_cpu_map__is_empty(evsel->core.pmu_cpus))
+			*result = min_t(u64, perf_cpu_map__nr(evsel->core.pmu_cpus), nr_online);
+		else
+			*result = nr_online;
+		return true;
+	}
+
+	case TOOL_PMU__EVENT_NUM_DIES:
+		if (env->nr_sibling_dies > 0) {
+			*result = env->nr_sibling_dies;
+			return true;
+		}
+		if (env->nr_sibling_cores > 0) {
+			*result = 0;
+			return true;
+		}
+		return false;
+
+	case TOOL_PMU__EVENT_NUM_PACKAGES:
+		if (env->nr_sibling_cores > 0) {
+			*result = env->nr_sibling_cores;
+			return true;
+		}
+		return false;
+
+	case TOOL_PMU__EVENT_SLOTS:
+		*result = env_cpu_slots_per_cycle(env);
+		return *result ? true : false;
+
+	case TOOL_PMU__EVENT_SMT_ON:
+		*result = env_smt_on(env) ? 1 : 0;
+		return true;
+
+	case TOOL_PMU__EVENT_SYSTEM_TSC_FREQ:
+		*result = 0;
+		return true;
+
+	case TOOL_PMU__EVENT_CORE_WIDE:
+		*result = env_core_wide(env, system_wide, user_requested_cpu_list) ? 1 : 0;
+		return true;
+
+	case TOOL_PMU__EVENT_TARGET_CPU:
+		*result = system_wide || (user_requested_cpu_list != NULL) ? 1 : 0;
+		return true;
+
+	case TOOL_PMU__EVENT_NONE:
+	case TOOL_PMU__EVENT_DURATION_TIME:
+	case TOOL_PMU__EVENT_USER_TIME:
+	case TOOL_PMU__EVENT_SYSTEM_TIME:
+	case TOOL_PMU__EVENT_MAX:
+	default:
+		return false;
+	}
+}
+
 bool tool_pmu__read_event(enum tool_pmu_event ev,
 			  struct evsel *evsel,
+			  struct perf_env *env,
 			  bool system_wide,
 			  const char *user_requested_cpu_list,
 			  u64 *result)
 {
 	const struct cpu_topology *topology;
 
+	if (!env && evsel)
+		env = evsel__env(evsel);
+	if (perf_env__is_offline(env))
+		return tool_pmu__read_event_from_env(ev, evsel, env, system_wide,
+						     user_requested_cpu_list, result);
+
 	switch (ev) {
 	case TOOL_PMU__EVENT_HAS_PMEM:
 		*result = has_pmem() ? 1 : 0;
@@ -647,7 +858,7 @@ int evsel__tool_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread)
 		u64 val = 0;
 
 		if (cpu_map_idx == 0 && thread == 0) {
-			if (!tool_pmu__read_event(ev, evsel,
+			if (!tool_pmu__read_event(ev, evsel, evsel__env(evsel),
 						  stat_config.system_wide,
 						  stat_config.user_requested_cpu_list,
 						  &val)) {
diff --git a/tools/perf/util/tool_pmu.h b/tools/perf/util/tool_pmu.h
index f66d24cf3502..75ceda55bec4 100644
--- a/tools/perf/util/tool_pmu.h
+++ b/tools/perf/util/tool_pmu.h
@@ -5,6 +5,7 @@
 #include "pmu.h"
 
 struct evsel;
+struct perf_env;
 struct perf_thread_map;
 struct print_callbacks;
 
@@ -32,12 +33,17 @@ enum tool_pmu_event {
 	for ((ev) = TOOL_PMU__EVENT_DURATION_TIME; (ev) < TOOL_PMU__EVENT_MAX; ev++)
 
 const char *tool_pmu__event_to_str(enum tool_pmu_event ev);
+const char *tool_pmu__event_to_str_for_env(enum tool_pmu_event ev, struct perf_env *env);
 enum tool_pmu_event tool_pmu__str_to_event(const char *str);
+enum tool_pmu_event tool_pmu__str_to_event_for_env(const char *str, struct perf_env *env);
 bool tool_pmu__skip_event(const char *name);
+bool tool_pmu__skip_event_for_env(const char *name, struct perf_env *env);
 int tool_pmu__num_skip_events(void);
+int tool_pmu__num_skip_events_for_env(struct perf_env *env);
 
 bool tool_pmu__read_event(enum tool_pmu_event ev,
 			  struct evsel *evsel,
+			  struct perf_env *env,
 			  bool system_wide,
 			  const char *user_requested_cpu_list,
 			  u64 *result);
-- 
2.56.1.915.g69d5ec7298-goog

