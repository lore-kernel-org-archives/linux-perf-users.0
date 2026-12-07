Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618101;
	b=bJBnhnlde1/D+vHqxcCH5+WP8spF9aeYyZWRsVEOcAAGyQv9jKEOgtvWcVv3uXnlQzkn
	 8Jx3su1aRZx0yATt3NNHOgJyEGmYGS+EuCkZR4vmE/y6rYKCvs7drkH5qu9DoblzqKV78
	 fmyxyPm5jpR+pwsh4Ur5LskeBYfl6km8I9R47DhfSb+ZBpx9lG9dbfiAPTr6NATcFZ0AK
	 9LFlx93Pjkba2zQJlOiUAd/GJJiEuxXfa7htcJrXuXnxLyTXb26C4ssnJQCYmiqzbULkf
	 vbP4hrihwkKlNTBzl8XFUojWtRJYyNrbE9d9QgAMevzZ351nq7MlxtViRHFqJJmOfuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FyjdDZgE/By/68PhgqU08JhghEjg0HX0llC+xzdZSmY=;
	b=OiYR4RSMwBqnCmgIz8GLRrblfEdEYoPjoD/4vwYcYWYcXBqQ3xn2an0FEXEuKQTDkkOy
	 yPrFLPcrYEmmhp8r9csdvMKX54Rdzh4kdLnWQgA0G7Bo6vDC+vwUlHQd2vVgegXN7KC1F
	 KvbFgFRur1AFA3Buo3cXAg7duRYDoVIeGIQQ9xwZpxefzE5ubOjS/rrAaXk8/yPJ8s8G9
	 DYHyXMxU0ULQW0crKCaqCWTa8P1wyUe/ZSJoHhWWR4lxxKR4d3sUr3PhBM6LddOs/tSe8
	 oO93uEccugiSpypgbboSXOG2E2Gat5i/jW5zpUi6/BMeqJTndh8woXkZri3rjS4TJ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W2JUEs24;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B312E606A333
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B312E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W2JUEs24
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38751f8cc15so8300815eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618099; x=1797222899; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FyjdDZgE/By/68PhgqU08JhghEjg0HX0llC+xzdZSmY=;
        b=W2JUEs24P+2Z1UW+phU08tM0x7Bmmx5V2YBq/6EHwsffLWpKuRqXh7KTEzMh2brHCH
         zaM9d6LI+BiAIqmL+1YWELwxLgNa4hfnchW8ZWimWAp55bqxQF+FYo6qgdX1ZaXXFPjC
         FgLReas4QMwAg9QclG2zmIbeeuor9HFaAe6/bzY55ZeBli1VoK7oNTo7FzD3+AOC/Jo6
         FcyXwchs8PPXOtwcQCsXgAPjGqSOayS6d/KxeHZtUXLzcE/BFBtVSgvlfT/tb/PD5YIs
         BQlSxWGZiuDOVTEIx0E07U7qj5Dye0+/gfzVau/z25byvAHVqgMul98oCZoKX982fH2U
         uXZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618099; x=1797222899;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FyjdDZgE/By/68PhgqU08JhghEjg0HX0llC+xzdZSmY=;
        b=f8hjXk+mANE3KTLdu7kzmz/rWev6jtyRIuIx0vaZYKa9mUC287BfquJoi+KMiK6IjL
         TeoqADzFjkeLpPaQG6ha5jYnfcWdDKY1lxA0h1TTo5IWAYlUhhRT6DVdWuuqd+a5i8/o
         2VipEpPj1O9uxh8/Ak6t8sUsGXpzUGuDJ4ejxSOFkGtLhr9qz+8V7hxhU5r9/kUrt20R
         s97cjslxfb/kXAk+XAsR6r2YvOqh3Z3jLn7cZJWIgNZoA+BHj6Lwz/Vu7SIzl43Prri9
         /5Yg94P/SXaG7CvmA37AQAk53BT9nQh6yL/sjbcc8qzWLAgQiQ6yM3hJMkc0QkiGRIIK
         wk+w==
X-Gm-Message-State: AB4q+uE5vcQYRY3AuseOtwCfrW0D+WE11DpHVF/wR88UKCfDDgIxfzV3
	YxbgPVO1Ai1XeuA1pUxHIoxZ5hDkbZZ3msVh61yq2FKwHdVphaye+q+yVVgU/tdzF+pDwgI2oqY
	pX5p8cyBNSg==
X-Received: from dycuf14.prod.google.com ([2002:a05:7300:10e:b0:37b:806f:5de2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:7183:b0:386:b6e2:9fa1
 with SMTP id 5a478bee46e88-387521ff696mr10447577eec.34.1796618098377; Sun, 06
 Dec 2026 20:34:58 -0800 (PST)
Date: Sun,  6 Dec 2026 20:33:09 -0800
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
Message-ID: <20261207043316.1158103-27-irogers@google.com>
Subject: [PATCH v4 26/32] perf pmus: Add perf_pmus__read_from_env()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add perf_pmus__read_from_env() and perf_pmu__add_cap() to reconstruct
core_pmus and other_pmus lists along with their capabilities and format
definitions in a struct perf_pmus from HEADER_PMU_MAPPINGS,
HEADER_HYBRID_TOPOLOGY, HEADER_PMU_CAPS, HEADER_CPU_PMU_CAPS, and
HEADER_PMU_FORMATS in a perf.data header environment, and lazily
populate env->pmus in perf_env__pmus(). An environment without any PMU
header metadata, such as one used while recording, falls back to the
live host's PMUs rather than re-reading sysfs into its own copy.

Record a back-pointer to the owning struct perf_env in struct perf_pmus
and add perf_env__metrics_table() so metric lookups can resolve the
metrics table for a recorded environment's e_machine and cpuid.

Ensure core_pmus is never left empty by creating a fallback "cpu" core
PMU when no core PMU was found in the headers, and ensure the built-in
"software" and "tool" PMUs are always present for event/metric parsing.
For older perf.data files without HEADER_PMU_FORMATS, only attach
core_table to PMUs with matching entries and teach
perf_pmu__for_each_name_from_config() to delegate to a matching live
host PMU or fall back to legacy hardware and cache event names.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/pmu.c   | 215 +++++++++++++++++++
 tools/perf/util/env.c    |  50 ++++-
 tools/perf/util/env.h    |  19 ++
 tools/perf/util/header.c |  24 +++
 tools/perf/util/pmu.c    |  84 +++++++-
 tools/perf/util/pmu.h    |  17 ++
 tools/perf/util/pmus.c   | 449 ++++++++++++++++++++++++++++++++++++++-
 tools/perf/util/pmus.h   |  24 ++-
 8 files changed, 876 insertions(+), 6 deletions(-)

diff --git a/tools/perf/tests/pmu.c b/tools/perf/tests/pmu.c
index fc731857ec71..c297eee61019 100644
--- a/tools/perf/tests/pmu.c
+++ b/tools/perf/tests/pmu.c
@@ -5,16 +5,19 @@
 #include "parse-events.h"
 #include "pmu.h"
 #include "pmus.h"
+#include "pmu-events/pmu-events.h"
 #include "tests.h"
 #include "debug.h"
 #include "fncache.h"
 #include <api/fs/fs.h>
 #include <ctype.h>
 #include <dirent.h>
+#include <elf.h>
 #include <errno.h>
 #include <fcntl.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 #include <unistd.h>
 #include <sys/stat.h>
 #include <sys/types.h>
@@ -629,6 +632,217 @@ static int test__pmu_match(struct test_suite *test __maybe_unused, int subtest _
 	return TEST_OK;
 }
 
+static int test__pmu_read_from_env(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	static const char s390_mappings[] = "1:software\0004:cpum_sf\0006:cpum_cf";
+	static const char hybrid_mappings[] = "1:software\0004:cpu_core\00010:cpu_atom";
+	static const char arm64_mappings[] =
+		"8:armv8_pmuv3_0\0009:uncore_cbox_0\00010:uncore_cbox_1";
+	struct perf_event_attr attr;
+	struct parse_events_terms terms;
+	struct perf_env env;
+	struct perf_pmus *pmus;
+	struct perf_pmu *pmu;
+	int ret = TEST_FAIL;
+
+	/*
+	 * On s390, cpum_cf is the core PMU (dynamic type) while cpum_sf is a
+	 * non-core sampling PMU registered with PERF_TYPE_RAW (4). Verify only
+	 * cpum_cf is classified as a core PMU so s390 is not treated as hybrid.
+	 */
+	perf_env__init(&env);
+	env.arch = strdup("s390x");
+	env.nr_cpus_avail = 4;
+	env.pmu_mappings = malloc(sizeof(s390_mappings));
+	if (!env.arch || !env.pmu_mappings)
+		goto out;
+	env.nr_pmu_mappings = 3;
+	memcpy(env.pmu_mappings, s390_mappings, sizeof(s390_mappings));
+
+	pmus = perf_env__pmus(&env);
+	if (perf_pmus__num_core_pmus(pmus) != 1 ||
+	    perf_pmus__supports_extended_type(pmus)) {
+		pr_err("Unexpected s390 core PMUs: count=%d extended_type=%d\n",
+		       perf_pmus__num_core_pmus(pmus),
+		       perf_pmus__supports_extended_type(pmus));
+		goto out;
+	}
+	pmu = perf_pmus__find(pmus, "cpum_cf");
+	if (!pmu || !pmu->is_core || pmu->type != 6) {
+		pr_err("Unexpected s390 cpum_cf classification\n");
+		goto out;
+	}
+	pmu = perf_pmus__find(pmus, "cpum_sf");
+	if (!pmu || pmu->is_core || pmu->type != PERF_TYPE_RAW) {
+		pr_err("Unexpected s390 cpum_sf classification\n");
+		goto out;
+	}
+	perf_env__exit(&env);
+
+	/* Verify hybrid x86 env reconstructs both core PMUs and extended type. */
+	perf_env__init(&env);
+	env.arch = strdup("x86_64");
+	env.pmu_mappings = malloc(sizeof(hybrid_mappings));
+	env.hybrid_nodes = calloc(2, sizeof(*env.hybrid_nodes));
+	if (!env.arch || !env.pmu_mappings || !env.hybrid_nodes)
+		goto out;
+	env.nr_pmu_mappings = 3;
+	memcpy(env.pmu_mappings, hybrid_mappings, sizeof(hybrid_mappings));
+	env.nr_hybrid_nodes = 2;
+	env.hybrid_nodes[0].pmu_name = strdup("cpu_core");
+	env.hybrid_nodes[0].cpus = strdup("0-3");
+	env.hybrid_nodes[1].pmu_name = strdup("cpu_atom");
+	env.hybrid_nodes[1].cpus = strdup("4-7");
+	if (!env.hybrid_nodes[0].pmu_name || !env.hybrid_nodes[0].cpus ||
+	    !env.hybrid_nodes[1].pmu_name || !env.hybrid_nodes[1].cpus)
+		goto out;
+
+	pmus = perf_env__pmus(&env);
+	if (perf_pmus__num_core_pmus(pmus) != 2 ||
+	    !perf_pmus__supports_extended_type(pmus)) {
+		pr_err("Unexpected hybrid core PMUs: count=%d extended_type=%d\n",
+		       perf_pmus__num_core_pmus(pmus),
+		       perf_pmus__supports_extended_type(pmus));
+		goto out;
+	}
+	perf_env__exit(&env);
+
+	/*
+	 * Verify cross-arch arm64 env populates formats (including deduplicated
+	 * non-core PMU sibling inheritance), sets pmus->env, and resolves the
+	 * target metrics table.
+	 */
+	perf_env__init(&env);
+	env.arch = strdup("aarch64");
+	env.cpuid = strdup("0x00000000410fd490");
+	env.nr_cpus_avail = 4;
+	env.pmu_mappings = malloc(sizeof(arm64_mappings));
+	env.pmu_formats = calloc(2, sizeof(*env.pmu_formats));
+	if (!env.arch || !env.cpuid || !env.pmu_mappings || !env.pmu_formats)
+		goto out;
+	env.nr_pmu_mappings = 3;
+	memcpy(env.pmu_mappings, arm64_mappings, sizeof(arm64_mappings));
+	env.nr_pmus_with_formats = 2;
+
+	env.pmu_formats[0].pmu_name = strdup("armv8_pmuv3_0");
+	env.pmu_formats[0].formats = calloc(2, sizeof(char *));
+	env.pmu_formats[1].pmu_name = strdup("uncore_cbox_0");
+	env.pmu_formats[1].formats = calloc(1, sizeof(char *));
+	if (!env.pmu_formats[0].pmu_name || !env.pmu_formats[0].formats ||
+	    !env.pmu_formats[1].pmu_name || !env.pmu_formats[1].formats)
+		goto out;
+	env.pmu_formats[0].nr_formats = 2;
+	env.pmu_formats[0].formats[0] = strdup("event=config:0-15");
+	env.pmu_formats[0].formats[1] = strdup("long=config1:0");
+	env.pmu_formats[1].nr_formats = 1;
+	env.pmu_formats[1].formats[0] = strdup("event=config:0-7");
+	if (!env.pmu_formats[0].formats[0] || !env.pmu_formats[0].formats[1] ||
+	    !env.pmu_formats[1].formats[0])
+		goto out;
+
+	pmus = perf_env__pmus(&env);
+	if (pmus->env != &env) {
+		pr_err("Unexpected pmus->env pointer\n");
+		goto out;
+	}
+	if (perf_env__metrics_table(&env) !=
+	    find_core_metrics_table(EM_AARCH64, "0x00000000410fd490")) {
+		pr_err("Unexpected perf_env__metrics_table() result for arm64\n");
+		goto out;
+	}
+	pmu = perf_pmus__find(pmus, "armv8_pmuv3_0");
+	if (!pmu || !pmu->is_core || !perf_pmu__has_format(pmu, "event") ||
+	    !perf_pmu__has_format(pmu, "long")) {
+		pr_err("Unexpected armv8_pmuv3_0 formats\n");
+		goto out;
+	}
+	memset(&attr, 0, sizeof(attr));
+	parse_events_terms__init(&terms);
+	if (parse_events_terms(&terms, "event=0x11,long=1") != 0 ||
+	    perf_pmu__config(pmu, &attr, &terms, /*apply_hardcoded=*/true, /*err=*/NULL) != 0 ||
+	    attr.config != 0x11 || attr.config1 != 1) {
+		parse_events_terms__exit(&terms);
+		pr_err("Failed to encode armv8_pmuv3_0 event using env formats\n");
+		goto out;
+	}
+	parse_events_terms__exit(&terms);
+
+	pmu = perf_pmus__find(pmus, "uncore_cbox_1");
+	if (!pmu || pmu->is_core || !perf_pmu__has_format(pmu, "event")) {
+		pr_err("Deduplicated uncore_cbox_1 missing inherited format\n");
+		goto out;
+	}
+	memset(&attr, 0, sizeof(attr));
+	parse_events_terms__init(&terms);
+	if (parse_events_terms(&terms, "event=0x42") != 0 ||
+	    perf_pmu__config(pmu, &attr, &terms, /*apply_hardcoded=*/true, /*err=*/NULL) != 0 ||
+	    attr.config != 0x42) {
+		parse_events_terms__exit(&terms);
+		pr_err("Failed to encode uncore_cbox_1 event using cloned format\n");
+		goto out;
+	}
+	parse_events_terms__exit(&terms);
+	perf_env__exit(&env);
+
+	/*
+	 * Verify HEADER_PMU_FORMATS is processed before HEADER_CPU_PMU_CAPS so
+	 * a non-"cpu" core PMU receives cpu_pmu_caps without synthesizing a
+	 * fallback "cpu" core PMU, and verify sibling PMUs created from
+	 * HEADER_PMU_CAPS without HEADER_PMU_MAPPINGS (PERF_PMU_TYPE_FAKE)
+	 * still inherit cloned formats from their prefix representative.
+	 */
+	perf_env__init(&env);
+	env.arch = strdup("aarch64");
+	env.pmu_formats = calloc(2, sizeof(*env.pmu_formats));
+	env.pmu_caps = calloc(1, sizeof(*env.pmu_caps));
+	env.cpu_pmu_caps = calloc(1, sizeof(char *));
+	if (!env.arch || !env.pmu_formats || !env.pmu_caps || !env.cpu_pmu_caps)
+		goto out;
+	env.nr_pmus_with_formats = 2;
+	env.pmu_formats[0].pmu_name = strdup("armv8_pmuv3_0");
+	env.pmu_formats[0].formats = calloc(1, sizeof(char *));
+	env.pmu_formats[1].pmu_name = strdup("uncore_cbox_0");
+	env.pmu_formats[1].formats = calloc(1, sizeof(char *));
+	env.nr_pmus_with_caps = 1;
+	env.pmu_caps[0].pmu_name = strdup("uncore_cbox_1");
+	env.pmu_caps[0].caps = calloc(1, sizeof(char *));
+	env.nr_cpu_pmu_caps = 1;
+	env.cpu_pmu_caps[0] = strdup("slots=4");
+	if (!env.pmu_formats[0].pmu_name || !env.pmu_formats[0].formats ||
+	    !env.pmu_formats[1].pmu_name || !env.pmu_formats[1].formats ||
+	    !env.pmu_caps[0].pmu_name || !env.pmu_caps[0].caps ||
+	    !env.cpu_pmu_caps[0])
+		goto out;
+	env.pmu_formats[0].nr_formats = 1;
+	env.pmu_formats[0].formats[0] = strdup("event=config:0-15");
+	env.pmu_formats[1].nr_formats = 1;
+	env.pmu_formats[1].formats[0] = strdup("event=config:0-7");
+	env.pmu_caps[0].nr_caps = 1;
+	env.pmu_caps[0].caps[0] = strdup("cap0=1");
+	if (!env.pmu_formats[0].formats[0] || !env.pmu_formats[1].formats[0] ||
+	    !env.pmu_caps[0].caps[0])
+		goto out;
+
+	pmus = perf_env__pmus(&env);
+	pmu = perf_pmus__find(pmus, "armv8_pmuv3_0");
+	if (perf_pmus__num_core_pmus(pmus) != 1 || !pmu || !pmu->is_core ||
+	    !perf_pmu__get_cap(pmu, "slots")) {
+		pr_err("Unexpected cpu_pmu_caps attachment with HEADER_PMU_FORMATS only\n");
+		goto out;
+	}
+	pmu = perf_pmus__find(pmus, "uncore_cbox_1");
+	if (!pmu || pmu->type != PERF_PMU_TYPE_FAKE || !perf_pmu__has_format(pmu, "event")) {
+		pr_err("PERF_PMU_TYPE_FAKE sibling uncore_cbox_1 missing cloned format\n");
+		goto out;
+	}
+
+	ret = TEST_OK;
+out:
+	perf_env__exit(&env);
+	return ret;
+}
+
 static struct test_case tests__pmu[] = {
 	TEST_CASE("Parsing with PMU format directory", pmu_format),
 	TEST_CASE("Parsing with PMU event", pmu_events),
@@ -637,6 +851,7 @@ static struct test_case tests__pmu[] = {
 	TEST_CASE("PMU name comparison", name_cmp),
 	TEST_CASE("PMU cmdline match", pmu_match),
 	TEST_CASE("PMU config helpers", pmu_config_helpers),
+	TEST_CASE("PMU read from env", pmu_read_from_env),
 	{	.name = NULL, }
 };
 
diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
index a79acc384663..030601e71835 100644
--- a/tools/perf/util/env.c
+++ b/tools/perf/util/env.c
@@ -20,6 +20,7 @@
 #include <string.h>
 #include "pmu.h"
 #include "pmus.h"
+#include "pmu-events/pmu-events.h"
 #include "strbuf.h"
 #include "trace/beauty/beauty.h"
 
@@ -262,7 +263,7 @@ static struct perf_env __host_env = {
 	},
 	.kernel_is_64_bit = -1,
 	.lock = { .lock = __PERF_MUTEX_INITIALIZER },
-	.pmus = PERF_PMUS_INIT(__host_env.pmus),
+	.pmus = PERF_PMUS_INIT(__host_env.pmus, &__host_env),
 };
 
 void perf_env__exit(struct perf_env *env)
@@ -343,6 +344,7 @@ void perf_env__init(struct perf_env *env)
 	env->kernel_is_64_bit = -1;
 	mutex_init(&env->lock);
 	perf_pmus__init(&env->pmus);
+	env->pmus.env = env;
 }
 
 struct perf_env *host_env(void)
@@ -350,11 +352,57 @@ struct perf_env *host_env(void)
 	return &__host_env;
 }
 
+static bool perf_env__has_pmu_metadata(const struct perf_env *env)
+{
+	return env->nr_pmu_mappings || env->nr_hybrid_nodes ||
+	       env->nr_cpu_pmu_caps || env->nr_pmus_with_caps ||
+	       env->nr_pmus_with_formats;
+}
+
 struct perf_pmus *perf_env__pmus(struct perf_env *env)
 {
+	struct perf_env *host = host_env();
+
+	if (env == host)
+		return &host->pmus;
+
+	if (__atomic_load_n(&env->pmus.read_pmu_types, __ATOMIC_ACQUIRE) != 0)
+		return &env->pmus;
+
+	if (!perf_env__has_pmu_metadata(env)) {
+		/* No PMU metadata of its own, use the live host's PMUs. */
+		return &host->pmus;
+	}
+
+	mutex_lock(&env->lock);
+	if (!env->pmus.core_pmus.next || !env->pmus.other_pmus.next) {
+		perf_pmus__init(&env->pmus);
+		env->pmus.env = env;
+	}
+	mutex_unlock(&env->lock);
+
+	mutex_lock(&env->pmus.lock);
+	if (env->pmus.read_pmu_types == 0)
+		perf_pmus__read_from_env(&env->pmus, env);
+	mutex_unlock(&env->pmus.lock);
 	return &env->pmus;
 }
 
+const struct pmu_metrics_table *perf_env__metrics_table(struct perf_env *env)
+{
+	if (!env || env == host_env())
+		return pmu_metrics_table__find();
+
+	if (env->cpuid)
+		return find_core_metrics_table(perf_env__e_machine(env, /*e_flags=*/NULL),
+					       env->cpuid);
+
+	if (!perf_env__has_pmu_metadata(env) && !env->arch && !env->e_machine)
+		return pmu_metrics_table__find();
+
+	return NULL;
+}
+
 static const char *uts_machine(void)
 {
 	static struct utsname uts;
diff --git a/tools/perf/util/env.h b/tools/perf/util/env.h
index 5a6f33c34a4b..d72ec5533000 100644
--- a/tools/perf/util/env.h
+++ b/tools/perf/util/env.h
@@ -10,6 +10,7 @@
 #include "mutex.h"
 
 struct perf_cpu_map;
+struct pmu_metrics_table;
 
 struct cpu_topology_map {
 	int	socket_id;
@@ -250,9 +251,27 @@ struct perf_env *host_env(void);
  * perf_env__pmus() - Return the struct perf_pmus associated with @env.
  * @env: Environment whose PMU collection to retrieve.
  *
+ * For non-host environments with PMU header metadata (HEADER_PMU_MAPPINGS,
+ * HEADER_HYBRID_TOPOLOGY, HEADER_CPU_PMU_CAPS, HEADER_PMU_CAPS or
+ * HEADER_PMU_FORMATS), lazily populates @env->pmus from the perf.data header
+ * on first access. If @env has no PMU metadata of its own, falls back to the
+ * live host's PMU collection.
+ *
  * Return: Pointer to the struct perf_pmus for @env.
  */
 struct perf_pmus *perf_env__pmus(struct perf_env *env);
+
+/**
+ * perf_env__metrics_table() - Return the JSON metrics table for @env.
+ * @env: Environment whose metrics table to look up, or NULL for the host.
+ *
+ * For the live host (or an unpopulated environment), returns the host CPU's
+ * metrics table. For a recorded perf.data environment, looks up the table
+ * matching @env's e_machine and cpuid.
+ *
+ * Return: Pointer to the matching struct pmu_metrics_table, or NULL if none.
+ */
+const struct pmu_metrics_table *perf_env__metrics_table(struct perf_env *env);
 #ifdef HAVE_LIBBPF_SUPPORT
 bool __perf_env__insert_bpf_prog_info(struct perf_env *env,
 				      struct bpf_prog_info_node *info_node)
diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
index f26ea4859541..f9d8bb440ad8 100644
--- a/tools/perf/util/header.c
+++ b/tools/perf/util/header.c
@@ -6004,6 +6004,30 @@ int perf_event__process_feature(const struct perf_tool *tool __maybe_unused,
 		goto out;
 	}
 
+	switch (feat) {
+	case HEADER_ARCH:
+	case HEADER_CPUID:
+	case HEADER_NRCPUS:
+	case HEADER_PMU_MAPPINGS:
+	case HEADER_CPU_PMU_CAPS:
+	case HEADER_HYBRID_TOPOLOGY:
+	case HEADER_PMU_CAPS:
+	case HEADER_PMU_FORMATS:
+	case HEADER_E_MACHINE:
+		mutex_lock(&header->env.pmus.lock);
+		if (session->evlist) {
+			struct evsel *evsel;
+
+			evlist__for_each_entry(session->evlist, evsel)
+				evsel->pmu = NULL;
+		}
+		perf_pmus__clear(&header->env.pmus);
+		mutex_unlock(&header->env.pmus.lock);
+		break;
+	default:
+		break;
+	}
+
 	if (session->tool->show_feat_hdr) {
 		if (!feat_ops[feat].full_only ||
 		    session->tool->show_feat_hdr >= SHOW_FEAT_HEADER_FULL_INFO) {
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index abb54342b3c9..61434aedfcba 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -229,6 +229,34 @@ static void perf_pmu_format__load(const struct perf_pmu *pmu, struct perf_pmu_fo
 	fclose(file);
 }
 
+int perf_pmu__clone_formats(struct perf_pmu *dst, const struct perf_pmu *src)
+{
+	struct perf_pmu_format *format;
+	bool had_formats;
+
+	if (!dst || !src)
+		return -EINVAL;
+	if (dst == src)
+		return 0;
+
+	had_formats = !list_empty(&dst->format);
+	list_for_each_entry(format, &src->format, list) {
+		struct perf_pmu_format *copy;
+
+		if (had_formats && pmu_find_format(&dst->format, format->name))
+			continue;
+		if (!format->loaded)
+			perf_pmu_format__load(src, format);
+		copy = perf_pmu__new_format(&dst->format, format->name);
+		if (!copy)
+			return -ENOMEM;
+		copy->value = format->value;
+		bitmap_copy(copy->bits, format->bits, PERF_PMU_FORMAT_BITS);
+		copy->loaded = format->loaded;
+	}
+	return 0;
+}
+
 /*
  * Parse & process all the sysfs attributes located under
  * the directory specified in 'dir' parameter.
@@ -2294,7 +2322,7 @@ static bool perf_pmu_alias__check_deprecated(struct perf_pmu *pmu, struct perf_p
 	const char *check_terms;
 	bool has_legacy_config;
 
-	if (alias->legacy_deprecated_checked)
+	if (pmu->from_env || alias->legacy_deprecated_checked)
 		return alias->deprecated;
 
 	alias->legacy_deprecated_checked = true;
@@ -2627,6 +2655,37 @@ static int perf_pmu__new_caps(struct list_head *list, char *name, char *value)
 	return -ENOMEM;
 }
 
+int perf_pmu__add_cap(struct perf_pmu *pmu, const char *name, const char *value)
+{
+	struct perf_pmu_caps *caps;
+
+	if (!pmu || !name || !value)
+		return -EINVAL;
+	if (perf_pmu__get_cap(pmu, name))
+		return 0;
+
+	caps = zalloc(sizeof(*caps));
+	if (!caps)
+		return -ENOMEM;
+
+	caps->name = strdup(name);
+	if (!caps->name) {
+		free(caps);
+		return -ENOMEM;
+	}
+	caps->value = strdup(value);
+	if (!caps->value) {
+		zfree(&caps->name);
+		free(caps);
+		return -ENOMEM;
+	}
+	list_add_tail(&caps->list, &pmu->caps);
+	pmu->nr_caps++;
+	if (!strcmp(name, "max_precise"))
+		pmu->max_precise = atoi(value);
+	return 0;
+}
+
 static void perf_pmu__del_caps(struct perf_pmu *pmu)
 {
 	struct perf_pmu_caps *caps, *tmp;
@@ -2935,6 +2994,29 @@ int perf_pmu__for_each_name_from_config(struct perf_pmu *pmu, __u32 type, u64 co
 	    (type == PERF_TYPE_HARDWARE || type == PERF_TYPE_HW_CACHE))
 		goto legacy_names;
 
+	/*
+	 * PMUs reconstructed from older perf.data headers without
+	 * HEADER_PMU_FORMATS lack format definitions, so format-based JSON
+	 * aliases cannot be parsed directly. Delegate to the matching live
+	 * host PMU when available, otherwise only resolve legacy hardware and
+	 * cache encodings.
+	 */
+	if (pmu->from_env && list_empty(&pmu->format) &&
+	    pmu->events_table != perf_pmu__default_core_events_table()) {
+		struct perf_pmu *host_pmu =
+			perf_pmus__find(perf_env__pmus(host_env()), pmu->name);
+
+		if (host_pmu && !host_pmu->from_env &&
+		    host_pmu->events_table == pmu->events_table &&
+		    (pmu->events_table || !pmu->is_core)) {
+			__u32 match_type = (type == pmu->type) ? host_pmu->type : type;
+
+			return perf_pmu__for_each_name_from_config(host_pmu, match_type,
+								   config, cb, data);
+		}
+		goto legacy_names;
+	}
+
 	pmu_aliases_parse(pmu);
 	pmu_add_cpu_aliases(pmu);
 	hashmap__for_each_entry(pmu->aliases, entry, bkt) {
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 59ae56f2f839..8527bec87957 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -291,6 +291,14 @@ struct perf_pmu_format *pmu_find_format(const struct list_head *formats,
 					const char *name);
 void perf_pmu_format__set_value(void *format, int config, unsigned long *bits);
 int perf_pmu__add_format(struct perf_pmu *pmu, const char *name, const char *str);
+/**
+ * perf_pmu__clone_formats() - Clone parsed format definitions from @src to @dst.
+ * @dst: Destination PMU receiving cloned struct perf_pmu_format entries.
+ * @src: Source PMU whose format list is copied.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int perf_pmu__clone_formats(struct perf_pmu *dst, const struct perf_pmu *src);
 bool perf_pmu__has_format(const struct perf_pmu *pmu, const char *name);
 int perf_pmu__for_each_format(struct perf_pmu *pmu, void *state, pmu_format_callback cb);
 u64 perf_pmu__format_unpack(unsigned long *format, u64 config_val);
@@ -335,6 +343,15 @@ bool pmu_uncore_identifier_match(const char *compat, const char *id);
 int perf_pmu__convert_scale(const char *scale, char **end, double *sval);
 
 struct perf_pmu_caps *perf_pmu__get_cap(struct perf_pmu *pmu, const char *name);
+/**
+ * perf_pmu__add_cap() - Add a name/value capability entry to @pmu->caps.
+ * @pmu: The PMU to add the capability to.
+ * @name: Capability name.
+ * @value: Capability value string.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int perf_pmu__add_cap(struct perf_pmu *pmu, const char *name, const char *value);
 
 int perf_pmu__caps_parse(struct perf_pmu *pmu);
 
diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
index ca770d380ac9..95d1362d9de3 100644
--- a/tools/perf/util/pmus.c
+++ b/tools/perf/util/pmus.c
@@ -7,15 +7,21 @@
 #include <subcmd/pager.h>
 #include <sys/types.h>
 #include <ctype.h>
+#include <elf.h>
+#include <errno.h>
 #include <pthread.h>
+#include <stdint.h>
+#include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
 #include <unistd.h>
 #include "cpumap.h"
 #include "debug.h"
 #include "drm_pmu.h"
+#include "dwarf-regs.h"
 #include "env.h"
 #include "evsel.h"
+#include "hashmap.h"
 #include "pmus.h"
 #include "pmu.h"
 #include "hwmon_pmu.h"
@@ -134,9 +140,10 @@ void perf_pmus__init(struct perf_pmus *pmus)
 {
 	INIT_LIST_HEAD(&pmus->core_pmus);
 	INIT_LIST_HEAD(&pmus->other_pmus);
-	pmus->read_pmu_types = 0;
+	__atomic_store_n(&pmus->read_pmu_types, 0, __ATOMIC_RELEASE);
 	pmus->num_core_pmus = 0;
 	pmus->extended_type = PERF_PMUS_EXTENDED_TYPE_UNKNOWN;
+	pmus->env = NULL;
 	mutex_init(&pmus->lock);
 }
 
@@ -159,7 +166,7 @@ void perf_pmus__clear(struct perf_pmus *pmus)
 			perf_pmu__delete(pmu);
 		}
 	}
-	pmus->read_pmu_types = 0;
+	__atomic_store_n(&pmus->read_pmu_types, 0, __ATOMIC_RELEASE);
 	pmus->num_core_pmus = 0;
 	pmus->extended_type = PERF_PMUS_EXTENDED_TYPE_UNKNOWN;
 }
@@ -1013,3 +1020,441 @@ struct perf_pmu *perf_pmus__fake_pmu(void)
 
 	return &fake;
 }
+
+static size_t env_pmu_name_hash(long key, void *ctx __maybe_unused)
+{
+	return str_hash((const char *)key);
+}
+
+static bool env_pmu_name_equal(long key1, long key2, void *ctx __maybe_unused)
+{
+	return !strcmp((const char *)key1, (const char *)key2);
+}
+
+static size_t env_pmu_prefix_hash(long key, void *ctx __maybe_unused)
+{
+	const char *s = (const char *)key;
+	size_t len = pmu_name_len_no_suffix(s);
+	size_t h = 0;
+
+	for (size_t i = 0; i < len; i++)
+		h = h * 31 + (unsigned char)s[i];
+	return h;
+}
+
+static bool env_pmu_prefix_equal(long key1, long key2, void *ctx __maybe_unused)
+{
+	const char *s1 = (const char *)key1;
+	const char *s2 = (const char *)key2;
+	size_t len1 = pmu_name_len_no_suffix(s1);
+	size_t len2 = pmu_name_len_no_suffix(s2);
+
+	return len1 == len2 && !strncmp(s1, s2, len1);
+}
+
+static struct perf_pmu *env_pmu_find(struct perf_pmus *pmus,
+				     const struct hashmap *by_name,
+				     bool by_name_complete,
+				     const char *name)
+{
+	struct perf_pmu *pmu;
+
+	if (hashmap__find(by_name, name, &pmu))
+		return pmu;
+	if (!by_name_complete)
+		return pmu_find(pmus, name);
+	return NULL;
+}
+
+static struct perf_pmu *env_pmu_find_format_rep(struct perf_pmus *pmus,
+						const struct perf_env *env,
+						const struct hashmap *by_name,
+						bool by_name_complete,
+						const struct hashmap *fmt_by_prefix,
+						bool fmt_map_complete,
+						const char *pmu_name)
+{
+	struct perf_pmu *rep = NULL;
+	size_t len;
+
+	if (hashmap__find(fmt_by_prefix, pmu_name, &rep))
+		return rep;
+	if (fmt_map_complete)
+		return NULL;
+
+	len = pmu_name_len_no_suffix(pmu_name);
+	for (int i = 0; i < env->nr_pmus_with_formats; i++) {
+		struct pmu_formats *pf = &env->pmu_formats[i];
+		struct perf_pmu *cand;
+
+		if (!pf->pmu_name || pmu_name_len_no_suffix(pf->pmu_name) != len ||
+		    strncmp(pmu_name, pf->pmu_name, len))
+			continue;
+
+		cand = env_pmu_find(pmus, by_name, by_name_complete, pf->pmu_name);
+		if (cand && !list_empty(&cand->format))
+			return cand;
+	}
+	return NULL;
+}
+
+/*
+ * Determine whether a PMU name reconstructed from perf.data headers is a
+ * core PMU, checking common core PMU prefixes, hybrid topology nodes, and
+ * the host architecture's is_pmu_core() when architectures match.
+ */
+static bool env_is_pmu_core(const char *name, struct perf_env *env, uint16_t e_machine)
+{
+	if (!strcmp(name, "cpu") || !strcmp(name, "cpum_cf") ||
+	    !strcmp(name, "default_core") || !strcmp(name, "arc_pct") ||
+	    strstarts(name, "cpu_") || strstarts(name, "armv") ||
+	    (strstarts(name, "apple_") && strstr(name, "_pmu")))
+		return true;
+
+	if (env && env->hybrid_nodes) {
+		for (int i = 0; i < env->nr_hybrid_nodes; i++) {
+			const char *pmu_name = env->hybrid_nodes[i].pmu_name;
+
+			if (pmu_name && !strcmp(name, pmu_name))
+				return true;
+		}
+		return false;
+	}
+
+	/*
+	 * On x86, core PMUs are always named "cpu" or "cpu_*" (handled above
+	 * or via hybrid_nodes). Known non-core PMU names and prefixes also
+	 * never need a host sysfs check.
+	 */
+	if (e_machine == EM_X86_64 || e_machine == EM_386 ||
+	    strstarts(name, "uncore_") || strstarts(name, "cstate_") ||
+	    strstarts(name, "intel_") || strstarts(name, "amd_") ||
+	    strstarts(name, "ibs_") || strstarts(name, "hisi_") ||
+	    strstarts(name, "nvidia_") || strstarts(name, "arm_") ||
+	    !strcmp(name, "software") || !strcmp(name, "tracepoint") ||
+	    !strcmp(name, "breakpoint") || !strcmp(name, "tool") ||
+	    !strcmp(name, "kprobe") || !strcmp(name, "uprobe") ||
+	    !strcmp(name, "msr") || !strcmp(name, "power") ||
+	    !strcmp(name, "cs_etm"))
+		return false;
+
+	if (!env || e_machine__same_arch(e_machine,
+					 perf_env__e_machine(host_env(), /*e_flags=*/NULL)))
+		return is_pmu_core(name);
+
+	return false;
+}
+
+/*
+ * Look up @name in @pmus or allocate and initialize a new perf_env-backed
+ * struct perf_pmu, upgrading PERF_PMU_TYPE_FAKE if a real type is later
+ * discovered.
+ */
+static struct perf_pmu *env_pmu_find_or_add(struct perf_pmus *pmus,
+					    struct hashmap *by_name,
+					    bool *by_name_complete,
+					    const char *name, __u32 type,
+					    struct perf_env *env,
+					    uint16_t e_machine,
+					    const struct pmu_events_table *core_table)
+{
+	struct perf_pmu *pmu = env_pmu_find(pmus, by_name, *by_name_complete, name);
+
+	if (type == PERF_PMU_TYPE_FAKE) {
+		if (!strcmp(name, "software"))
+			type = PERF_TYPE_SOFTWARE;
+		else if (!strcmp(name, "tracepoint"))
+			type = PERF_TYPE_TRACEPOINT;
+		else if (!strcmp(name, "breakpoint"))
+			type = PERF_TYPE_BREAKPOINT;
+		else if (!strcmp(name, "tool"))
+			type = PERF_PMU_TYPE_TOOL;
+	}
+
+	if (pmu) {
+		if (pmu->type == PERF_PMU_TYPE_FAKE && type != PERF_PMU_TYPE_FAKE) {
+			pmu->type = type;
+			pmu->is_uncore = false;
+			pmu->is_uncore = !pmu->is_core && !pmu->auxtrace &&
+					 !perf_pmu__is_software(pmu) &&
+					 perf_pmu__kind(pmu) == PERF_PMU_KIND_PE;
+			if (!pmu->is_core && !pmu->is_uncore &&
+			    pmu->events_table == core_table) {
+				pmu->events_table = NULL;
+			} else if (!pmu->events_table && (pmu->is_core || pmu->is_uncore) &&
+				   pmu_events_table__num_events(core_table, pmu) > 0) {
+				pmu->events_table = core_table;
+			}
+		}
+		return pmu;
+	}
+
+	pmu = zalloc(sizeof(*pmu));
+	if (!pmu)
+		return NULL;
+
+	if (perf_pmu__init(pmu, type, name, /*from_env=*/true) != 0) {
+		perf_pmu__delete(pmu);
+		return NULL;
+	}
+
+	pmu->pmus = pmus;
+	pmu->sysfs_aliases_loaded = true;
+	pmu->caps_initialized = true;
+	pmu->max_precise = -1;
+	pmu->is_core = env_is_pmu_core(name, env, e_machine);
+	pmu->auxtrace = !strcmp(name, "intel_pt") ||
+			!strcmp(name, "intel_bts") ||
+			!strcmp(name, "cs_etm") ||
+			strstarts(name, "arm_spe") ||
+			strstarts(name, "hisi_ptt");
+	pmu->is_uncore = !pmu->is_core && !pmu->auxtrace &&
+			 !perf_pmu__is_software(pmu) &&
+			 (perf_pmu__kind(pmu) == PERF_PMU_KIND_PE ||
+			  pmu->type == PERF_PMU_TYPE_FAKE);
+
+	if (!strcmp(name, "software") || !strcmp(name, "tool"))
+		pmu->events_table = perf_pmu__default_core_events_table();
+	else if ((pmu->is_core || pmu->is_uncore) &&
+		 pmu_events_table__num_events(core_table, pmu) > 0)
+		pmu->events_table = core_table;
+
+	list_add_tail(&pmu->list, pmu->is_core ? &pmus->core_pmus : &pmus->other_pmus);
+	if (hashmap__add(by_name, pmu->name, pmu) < 0)
+		*by_name_complete = false;
+	return pmu;
+}
+
+/* Parse "key=value" capability strings from perf_env into @pmu->caps. */
+static void env_pmu_add_caps_strings(struct perf_pmu *pmu, int nr_caps, char **caps)
+{
+	if (!pmu || nr_caps <= 0 || !caps)
+		return;
+
+	for (int i = 0; i < nr_caps; i++) {
+		const char *eq;
+
+		if (!caps[i])
+			continue;
+		eq = strchr(caps[i], '=');
+
+		if (eq) {
+			char *key = strndup(caps[i], eq - caps[i]);
+
+			if (key) {
+				perf_pmu__add_cap(pmu, key, eq + 1);
+				free(key);
+			}
+		} else {
+			perf_pmu__add_cap(pmu, caps[i], "");
+		}
+	}
+}
+
+/* Parse "name=spec" format strings from perf_env into @pmu->format. */
+static void env_pmu_add_format_strings(struct perf_pmu *pmu, int nr_formats, char **formats)
+{
+	if (!pmu || nr_formats <= 0 || !formats)
+		return;
+
+	for (int i = 0; i < nr_formats; i++) {
+		const char *eq;
+		char *name;
+
+		if (!formats[i])
+			continue;
+		eq = strchr(formats[i], '=');
+		if (!eq || eq == formats[i] || !eq[1])
+			continue;
+		name = strndup(formats[i], eq - formats[i]);
+		if (name) {
+			perf_pmu__add_format(pmu, name, eq + 1);
+			free(name);
+		}
+	}
+}
+
+int perf_pmus__read_from_env(struct perf_pmus *pmus, struct perf_env *env)
+{
+	const struct pmu_events_table *core_table = NULL;
+	struct hashmap by_name, fmt_by_prefix;
+	bool by_name_complete = true, fmt_map_complete = true;
+	uint16_t env_e_machine;
+	struct perf_pmu *pmu;
+
+	if (!pmus || !env)
+		return -EINVAL;
+
+	perf_pmus__clear(pmus);
+	pmus->env = env;
+
+	hashmap__init(&by_name, env_pmu_name_hash, env_pmu_name_equal, NULL);
+	hashmap__init(&fmt_by_prefix, env_pmu_prefix_hash, env_pmu_prefix_equal, NULL);
+
+	env_e_machine = perf_env__e_machine(env, /*e_flags=*/NULL);
+	if (env->cpuid)
+		core_table = find_core_events_table(env_e_machine, env->cpuid);
+
+	/* 1. Populate from HEADER_PMU_MAPPINGS */
+	if (env->nr_pmu_mappings > 0 && env->pmu_mappings) {
+		char *str = env->pmu_mappings;
+
+		for (int i = 0; i < env->nr_pmu_mappings; i++) {
+			char *colon = NULL;
+			unsigned long type = strtoul(str, &colon, 0);
+
+			if (!colon || *colon != ':')
+				break;
+			str = colon + 1;
+			env_pmu_find_or_add(pmus, &by_name, &by_name_complete,
+					    str, (__u32)type, env, env_e_machine,
+					    core_table);
+			str += strlen(str) + 1;
+		}
+	}
+
+	/* 2. Populate/enrich from HEADER_HYBRID_TOPOLOGY */
+	for (int i = 0; i < env->nr_hybrid_nodes; i++) {
+		struct hybrid_node *hn = &env->hybrid_nodes[i];
+
+		if (!hn->pmu_name)
+			continue;
+		pmu = env_pmu_find_or_add(pmus, &by_name, &by_name_complete,
+					  hn->pmu_name, PERF_PMU_TYPE_FAKE,
+					  env, env_e_machine, core_table);
+		if (!pmu)
+			continue;
+		if (!pmu->is_core) {
+			pmu->is_core = true;
+			pmu->is_uncore = false;
+			if (!pmu->events_table &&
+			    pmu_events_table__num_events(core_table, pmu) > 0)
+				pmu->events_table = core_table;
+			list_move_tail(&pmu->list, &pmus->core_pmus);
+		}
+		if (hn->cpus && !pmu->cpus)
+			pmu->cpus = perf_cpu_map__new(hn->cpus);
+	}
+
+	/* 3. Populate/enrich from HEADER_PMU_CAPS */
+	for (int i = 0; i < env->nr_pmus_with_caps; i++) {
+		struct pmu_caps *pc = &env->pmu_caps[i];
+
+		if (!pc->pmu_name)
+			continue;
+		pmu = env_pmu_find_or_add(pmus, &by_name, &by_name_complete,
+					  pc->pmu_name, PERF_PMU_TYPE_FAKE,
+					  env, env_e_machine, core_table);
+		if (pmu)
+			env_pmu_add_caps_strings(pmu, pc->nr_caps, pc->caps);
+	}
+
+	/*
+	 * 4. Populate/enrich formats from HEADER_PMU_FORMATS before attaching
+	 * unnamed HEADER_CPU_PMU_CAPS so non-"cpu" core PMUs present only in
+	 * HEADER_PMU_FORMATS are created first.
+	 */
+	for (int i = 0; i < env->nr_pmus_with_formats; i++) {
+		struct pmu_formats *pf = &env->pmu_formats[i];
+
+		if (!pf->pmu_name)
+			continue;
+		pmu = env_pmu_find_or_add(pmus, &by_name, &by_name_complete,
+					  pf->pmu_name, PERF_PMU_TYPE_FAKE,
+					  env, env_e_machine, core_table);
+		if (!pmu)
+			continue;
+		env_pmu_add_format_strings(pmu, pf->nr_formats, pf->formats);
+		if (!pmu->is_core && !list_empty(&pmu->format)) {
+			int err = hashmap__add(&fmt_by_prefix, pmu->name, pmu);
+
+			if (err < 0 && err != -EEXIST)
+				fmt_map_complete = false;
+		}
+	}
+
+	/*
+	 * 5. Populate/enrich from HEADER_CPU_PMU_CAPS.
+	 * HEADER_CPU_PMU_CAPS holds the capabilities of the first core PMU,
+	 * named "cpu" on x86 but e.g. "armv8_pmuv3_0" or "cpum_cf" elsewhere.
+	 * On hybrid systems it duplicates the first core PMU's entry in
+	 * HEADER_PMU_CAPS. Attach the capabilities to "cpu" if present,
+	 * otherwise to the first core PMU when it has no capabilities yet,
+	 * creating a "cpu" PMU only if no core PMUs exist.
+	 */
+	if (env->nr_cpu_pmu_caps > 0 && env->cpu_pmu_caps) {
+		pmu = env_pmu_find(pmus, &by_name, by_name_complete, "cpu");
+		if (!pmu && !list_empty(&pmus->core_pmus)) {
+			/* Match the writer's perf_pmus__find_core_pmu() order. */
+			list_sort(NULL, &pmus->core_pmus, pmus_cmp);
+			pmu = list_first_entry(&pmus->core_pmus, struct perf_pmu, list);
+			if (pmu->nr_caps > 0)
+				pmu = NULL;
+		} else if (!pmu) {
+			pmu = env_pmu_find_or_add(pmus, &by_name, &by_name_complete,
+						  "cpu", PERF_TYPE_RAW,
+						  env, env_e_machine, core_table);
+		}
+		if (pmu)
+			env_pmu_add_caps_strings(pmu, env->nr_cpu_pmu_caps, env->cpu_pmu_caps);
+	}
+
+	/* Ensure core_pmus is non-empty, matching pmu_read_sysfs()'s placeholder. */
+	if (list_empty(&pmus->core_pmus))
+		env_pmu_find_or_add(pmus, &by_name, &by_name_complete,
+				    "cpu", PERF_TYPE_RAW, env, env_e_machine, core_table);
+
+	/* Ensure built-in software and tool PMUs exist for event/metric parsing. */
+	if (!env_pmu_find(pmus, &by_name, by_name_complete, "software"))
+		env_pmu_find_or_add(pmus, &by_name, &by_name_complete,
+				    "software", PERF_TYPE_SOFTWARE,
+				    env, env_e_machine, core_table);
+	if (!env_pmu_find(pmus, &by_name, by_name_complete, "tool"))
+		env_pmu_find_or_add(pmus, &by_name, &by_name_complete,
+				    "tool", PERF_PMU_TYPE_TOOL,
+				    env, env_e_machine, core_table);
+
+	/*
+	 * Apply deduplicated non-core PMU formats (written via
+	 * perf_pmus__scan_skip_duplicates()) by cloning the already-parsed
+	 * format definitions from the representative PMU sharing the same
+	 * prefix rather than re-parsing format strings per sibling.
+	 */
+	if (env->nr_pmus_with_formats > 0 && env->pmu_formats) {
+		list_for_each_entry(pmu, &pmus->other_pmus, list) {
+			struct perf_pmu *rep;
+
+			if (!list_empty(&pmu->format) ||
+			    (perf_pmu__kind(pmu) != PERF_PMU_KIND_PE &&
+			     pmu->type != PERF_PMU_TYPE_FAKE))
+				continue;
+
+			rep = env_pmu_find_format_rep(pmus, env, &by_name,
+						      by_name_complete,
+						      &fmt_by_prefix,
+						      fmt_map_complete,
+						      pmu->name);
+			if (rep && !list_empty(&rep->format))
+				perf_pmu__clone_formats(pmu, rep);
+		}
+	}
+
+	hashmap__clear(&fmt_by_prefix);
+	hashmap__clear(&by_name);
+
+	/* 6. Set default core CPUs on non-hybrid systems */
+	if (env->nr_cpus_avail > 0 && env->nr_hybrid_nodes == 0) {
+		char buf[64];
+
+		snprintf(buf, sizeof(buf), "0-%d", env->nr_cpus_avail - 1);
+		list_for_each_entry(pmu, &pmus->core_pmus, list) {
+			if (!pmu->cpus)
+				pmu->cpus = perf_cpu_map__new(buf);
+		}
+	}
+
+	list_sort(NULL, &pmus->core_pmus, pmus_cmp);
+	list_sort(NULL, &pmus->other_pmus, pmus_cmp);
+	__atomic_store_n(&pmus->read_pmu_types, PERF_TOOL_PMU_TYPE_ALL_MASK, __ATOMIC_RELEASE);
+	return 0;
+}
diff --git a/tools/perf/util/pmus.h b/tools/perf/util/pmus.h
index c3d603f0d0f2..b7b0dd40939e 100644
--- a/tools/perf/util/pmus.h
+++ b/tools/perf/util/pmus.h
@@ -8,6 +8,7 @@
 #include "mutex.h"
 
 struct perf_event_attr;
+struct perf_env;
 struct perf_pmu;
 struct print_callbacks;
 
@@ -49,14 +50,23 @@ struct perf_pmus {
 	 * encoding in perf_event_attr::config is supported.
 	 */
 	enum perf_pmus_extended_type extended_type;
-	/** @lock: Protects lazy initialization of @extended_type. */
+	/**
+	 * @lock: Protects lazy initialization of @extended_type and
+	 * perf_pmus__read_from_env().
+	 */
 	struct mutex lock;
+	/**
+	 * @env: Owning struct perf_env for this PMU collection, or NULL if
+	 * standalone.
+	 */
+	struct perf_env *env;
 };
 
-#define PERF_PMUS_INIT(name) {					\
+#define PERF_PMUS_INIT(name, owner_env) {			\
 	.core_pmus = LIST_HEAD_INIT((name).core_pmus),		\
 	.other_pmus = LIST_HEAD_INIT((name).other_pmus),	\
 	.lock = { .lock = __PERF_MUTEX_INITIALIZER },		\
+	.env = (owner_env),					\
 }
 
 size_t pmu_name_len_no_suffix(const char *str);
@@ -81,6 +91,16 @@ void perf_pmus__clear(struct perf_pmus *pmus);
  */
 void perf_pmus__exit(struct perf_pmus *pmus);
 
+/**
+ * perf_pmus__read_from_env() - Populate @pmus from perf.data header metadata.
+ * @pmus: The PMU collection to populate.
+ * @env: The perf_env containing header PMU mappings, hybrid topology, caps, and
+ * formats.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int perf_pmus__read_from_env(struct perf_pmus *pmus, struct perf_env *env);
+
 /**
  * perf_pmus__find() - Find a PMU by name in @pmus.
  * @pmus: The PMU collection to search.
-- 
2.56.1.915.g69d5ec7298-goog

