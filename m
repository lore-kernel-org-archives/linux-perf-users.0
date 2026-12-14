Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292085;
	b=3qRJmdT/kcfOhpnIbwrs7oyEVeLocEx2EC8ETsEvIn7dBawfzc2UNnlvluCyW6YO2xXs
	 JwdzExMIvragGahBA/KK1217SRkf8lba33uKVMpdKq2IpQanBj9g8M4D34Vw9B2yHarAr
	 Ug82PMGbsI0uxqJUJMfDWB2a0MJtwvxFhIwOt/22uS/dIRCcczKQmuo9/2TA9i9K6RgP4
	 yNBJnH8PPCokIhlw6XyeFs5CQHgkVWlAMlvJqo1r6LGuOvf6J2ZBflmrvgq80ABHceTix
	 NhWEbZqPoheB8v9PAaRsxliwI9VsrhoVt3K2hbjNDeI9WLf6IMUJC9Jq52JSo0wLOvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RaBOwoQOF8ENg6TPDk2NQdXic/NX4fSDckNI95hb9LE=;
	b=Y2kz/PaOsXQu6xSayZhvTIIr6GgD81Rohu/c7YfkYZPvu7Gu0ZRKbL7dxNwnatdtRpUr
	 ygCfrLQIIX1gZdMUzfISTFOBfziRPnvHMwHb7wd13uCJjTwki9fxBn2p9d1m1hO0txRJV
	 U1ZmpG4RProR0fiP91DRP+Nkqvs74+Be54Ca1bMg51TcsHgISobo6fl3QbSeRyHJgputy
	 n79jOmdbUqwV3Gou4XsoWkgSBJiwTX2td56N7F0fQK3PcntJBv6EHVmGd4m2V/FvkRiHT
	 eE++ayQKajdR4NZ0yw8z7/z+B1EuLfPq47tJ6Vj/t/N54lHmIhiWokwkp5g5fwvTkzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EASWPA77;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B43606A339
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B43606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EASWPA77
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4b597558c4cso206361b6e.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292084; x=1797896884; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaBOwoQOF8ENg6TPDk2NQdXic/NX4fSDckNI95hb9LE=;
        b=EASWPA77Ob7XW0TKmroOlhx2jIh71WC3N96725ZuET7bMbQ+FATETQlV6yCl9t2OAr
         PJlsv21oJE3GlTafk/wjp7Qhh69uWpNQqt3MYDv8iF/hSYmZpS2kE53wKniaNf7Y1HnW
         eS5IjdRd15RoywgT9gLC9AE6pXa6MfJaDx+7rDIF+YRNAdYHm2wZfZnsYbMHCtidwS1L
         kMMoChqrRE1kXmNzHFK+S2Pycwq4PQglIjouV3A34+6rTEeW+L2jMpVGNrynhx+JDDBw
         608P0oBOqj7g8dP/HWxWkpjwTGmXfiK9gApYjHbI2QEdCLU9EH+zuDU5KcWDsgFcv66Y
         nQEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292084; x=1797896884;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaBOwoQOF8ENg6TPDk2NQdXic/NX4fSDckNI95hb9LE=;
        b=mG3UnFC7O/VUVH9FNPJ9eyQXcsLnthosnz0v0JrZTGzwa0qYuwZg/9zf6pbYvMasfm
         G7uAqAcAEXMtgQN+7GJ0J+PXA8GZ4wQaE9Y2iYMxRndQy7sqF86dE/xLOWu3yCRYaozq
         cM0tP1t31NbyttutVYQdsrmIfH89KnH4/0nnoNhIs4ymTjHDdOt1VG+WNhc9AsfCAauJ
         uIHBiUKvfI7D8L2kMn0/IJbUZdX3FfMlBn0Usc5YGGErfZtw2C6BmQe8P5v15/zFmM8F
         xUim2u8BRLdZc1IOSGm5+/i5Lyhu1bXqUNeZow8+W+qoVef1HOFDAxhcTZbWFjrTO7sM
         w1WQ==
X-Forwarded-Encrypted: i=1; AL+hErEb6s8IekGfXobgdM0ZB0V6tvgRDKrvMp47CV3iM12ECh6TUAbTnObO9iUfdJR+5EYgj0uweO8FcnU34FHZGHu8@vger.kernel.org
X-Gm-Message-State: APuU4Z/4zB+wkgJW3Af2IHeow0BlMwx87W5hfAZTKnP52TekjSKeNUa5
	L0cZtsi3YmezLQcS4ZtFm+v87QdtWOeyVVIMNkwWCwaiKQMMAuf1MAhLbnGZjZSuOkBBxIogsVM
	v0HFQZ7ygaw==
X-Received: from oacw8-n1.prod.google.com ([2002:a05:6870:4248:10b0:4ad:9384:2faa])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:180e:b0:572:f8ec:5334
 with SMTP id 5614622812f47-580407dce02mr450516b6e.50.1797292084111; Mon, 14
 Dec 2026 15:48:04 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:35 -0800
In-Reply-To: <20261214234747.2858617-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214234747.2858617-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214234747.2858617-5-irogers@google.com>
Subject: [PATCH v4 04/16] perf pmu: Add from_env parameter to perf_pmu__init()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a boolean from_env field to struct perf_pmu initialized via
perf_pmu__init() to distinguish PMUs reconstructed from perf_env
headers from live host PMUs. Guard tp_pmu, hwmon_pmu, drm_pmu, and
sysfs file/format/alias/caps helpers on !pmu->from_env (and initialize
sysfs_aliases_loaded and caps_initialized from from_env) so
perf.data-derived PMUs do not access host sysfs or tracepoints or cast
plain struct perf_pmu allocations via container_of(). Avoid size_t
underflow in perf_pmu__num_events() for tool PMUs without an
events_table, and fail with -EINVAL in hwmon, drm, and tool evsel open
and read callbacks for from_env PMUs.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/pmu-events.c |  4 +--
 tools/perf/util/drm_pmu.c     | 16 ++++++---
 tools/perf/util/hwmon_pmu.c   | 16 +++++++--
 tools/perf/util/pmu.c         | 65 ++++++++++++++++++++++-------------
 tools/perf/util/pmu.h         | 13 ++++++-
 tools/perf/util/tool_pmu.c    |  8 ++++-
 6 files changed, 87 insertions(+), 35 deletions(-)

diff --git a/tools/perf/tests/pmu-events.c b/tools/perf/tests/pmu-events.c
index c986ac0f5982..3f8b8fc5216d 100644
--- a/tools/perf/tests/pmu-events.c
+++ b/tools/perf/tests/pmu-events.c
@@ -519,7 +519,7 @@ static int __test_core_pmu_event_aliases(const char *pmu_name, int *count)
 	if (!pmu)
 		return -1;
 
-	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, pmu_name) != 0) {
+	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, pmu_name, /*from_env=*/false) != 0) {
 		perf_pmu__delete(pmu);
 		return -1;
 	}
@@ -571,7 +571,7 @@ static int __test_uncore_pmu_event_aliases(struct perf_pmu_test_pmu *test_pmu)
 	if (!pmu)
 		return -1;
 
-	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, test_pmu->pmu_name) != 0) {
+	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, test_pmu->pmu_name, /*from_env=*/false) != 0) {
 		perf_pmu__delete(pmu);
 		return -1;
 	}
diff --git a/tools/perf/util/drm_pmu.c b/tools/perf/util/drm_pmu.c
index 5e4bdd8e7fa8..7ef4126ee7e9 100644
--- a/tools/perf/util/drm_pmu.c
+++ b/tools/perf/util/drm_pmu.c
@@ -115,7 +115,7 @@ static struct drm_pmu *add_drm_pmu(struct list_head *pmus, char *line, size_t li
 	if (!drm)
 		return NULL;
 
-	if (perf_pmu__init(&drm->pmu, type, name) != 0) {
+	if (perf_pmu__init(&drm->pmu, type, name, /*from_env=*/false) != 0) {
 		perf_pmu__delete(&drm->pmu);
 		return NULL;
 	}
@@ -515,10 +515,12 @@ int evsel__drm_pmu_open(struct evsel *evsel,
 			struct perf_thread_map *threads,
 			int start_cpu_map_idx, int end_cpu_map_idx)
 {
-	(void)evsel;
 	(void)threads;
 	(void)start_cpu_map_idx;
 	(void)end_cpu_map_idx;
+	/* PMUs reconstructed from a perf.data file can't be opened. */
+	if (!evsel->pmu || evsel->pmu->from_env)
+		return -EINVAL;
 	return 0;
 }
 
@@ -657,11 +659,17 @@ static uint64_t drm_pmu__read_for_pid(struct drm_pmu *drm, struct evsel *evsel,
 
 int evsel__drm_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread)
 {
-	struct drm_pmu *drm = container_of(evsel->pmu, struct drm_pmu, pmu);
+	struct drm_pmu *drm;
 	struct perf_counts_values *count, *old_count = NULL;
-	int pid = perf_thread_map__pid(evsel->core.threads, thread);
+	int pid;
 	uint64_t counter;
 
+	if (!evsel->pmu || evsel->pmu->from_env)
+		return -EINVAL;
+
+	drm = container_of(evsel->pmu, struct drm_pmu, pmu);
+	pid = perf_thread_map__pid(evsel->core.threads, thread);
+
 	if (pid != -1)
 		counter = drm_pmu__read_for_pid(drm, evsel, pid);
 	else
diff --git a/tools/perf/util/hwmon_pmu.c b/tools/perf/util/hwmon_pmu.c
index 96aeb379e169..1526afa37e87 100644
--- a/tools/perf/util/hwmon_pmu.c
+++ b/tools/perf/util/hwmon_pmu.c
@@ -365,7 +365,7 @@ struct perf_pmu *hwmon_pmu__new(struct list_head *pmus, const char *hwmon_dir,
 	if (!hwm)
 		return NULL;
 
-	if (perf_pmu__init(&hwm->pmu, type, buf) != 0) {
+	if (perf_pmu__init(&hwm->pmu, type, buf, /*from_env=*/false) != 0) {
 		perf_pmu__delete(&hwm->pmu);
 		return NULL;
 	}
@@ -763,12 +763,18 @@ int evsel__hwmon_pmu_open(struct evsel *evsel,
 			  struct perf_thread_map *threads,
 			  int start_cpu_map_idx, int end_cpu_map_idx)
 {
-	struct hwmon_pmu *hwm = container_of(evsel->pmu, struct hwmon_pmu, pmu);
+	struct hwmon_pmu *hwm;
 	union hwmon_pmu_event_key key = {
 		.type_and_num = evsel->core.attr.config,
 	};
 	int idx = 0, thread = 0, nthreads, err = 0;
-	int dir = open(hwm->hwmon_dir, O_CLOEXEC | O_DIRECTORY | O_RDONLY);
+	int dir;
+
+	if (!evsel->pmu || evsel->pmu->from_env)
+		return -EINVAL;
+
+	hwm = container_of(evsel->pmu, struct hwmon_pmu, pmu);
+	dir = open(hwm->hwmon_dir, O_CLOEXEC | O_DIRECTORY | O_RDONLY);
 
 	if (dir < 0)
 		return -errno;
@@ -815,6 +821,10 @@ int evsel__hwmon_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread)
 	ssize_t len;
 	struct perf_counts_values *count, *old_count = NULL;
 
+	/* PMUs reconstructed from a perf.data file can't be read. */
+	if (!evsel->pmu || evsel->pmu->from_env)
+		return -EINVAL;
+
 	if (evsel->prev_raw_counts)
 		old_count = perf_counts(evsel->prev_raw_counts, cpu_map_idx, thread);
 
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index adf85d0c26c2..77900dde66f2 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -169,7 +169,7 @@ static void perf_pmu_format__load(const struct perf_pmu *pmu, struct perf_pmu_fo
 	char path[PATH_MAX];
 	FILE *file = NULL;
 
-	if (format->loaded)
+	if (format->loaded || pmu->from_env)
 		return;
 
 	if (!perf_pmu__pathname_scnprintf(path, sizeof(path), pmu->name, "format"))
@@ -748,7 +748,7 @@ static int pmu_aliases_parse(struct perf_pmu *pmu)
 	size_t len;
 	int events_dir_fd, ret;
 
-	if (pmu->sysfs_aliases_loaded)
+	if (pmu->sysfs_aliases_loaded || pmu->from_env)
 		return 0;
 
 	len = perf_pmu__event_source_devices_scnprintf(path, sizeof(path));
@@ -1200,9 +1200,12 @@ static bool aliases__equal(long key1, long key2, void *ctx __maybe_unused)
 	return strcasecmp((const char *)key1, (const char *)key2) == 0;
 }
 
-int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name)
+int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name, bool from_env)
 {
 	pmu->type = type;
+	pmu->from_env = from_env;
+	pmu->sysfs_aliases_loaded = from_env;
+	pmu->caps_initialized = from_env;
 	INIT_LIST_HEAD(&pmu->format);
 	INIT_LIST_HEAD(&pmu->caps);
 
@@ -1252,7 +1255,7 @@ struct perf_pmu *perf_pmu__lookup(struct list_head *pmus, int dirfd, const char
 	if (!pmu)
 		return NULL;
 
-	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, name) != 0) {
+	if (perf_pmu__init(pmu, PERF_PMU_TYPE_FAKE, name, /*from_env=*/false) != 0) {
 		perf_pmu__delete(pmu);
 		return NULL;
 	}
@@ -1707,9 +1710,9 @@ int perf_pmu__config_terms(const struct perf_pmu *pmu,
 	struct parse_events_term *term;
 
 	if (perf_pmu__is_hwmon(pmu))
-		return hwmon_pmu__config_terms(pmu, attr, terms, err);
+		return pmu->from_env ? -EINVAL : hwmon_pmu__config_terms(pmu, attr, terms, err);
 	if (perf_pmu__is_drm(pmu))
-		return drm_pmu__config_terms(pmu, attr, terms, err);
+		return pmu->from_env ? -EINVAL : drm_pmu__config_terms(pmu, attr, terms, err);
 
 	list_for_each_entry(term, &terms->terms, list) {
 		if (pmu_config_term(pmu, attr, term, terms, zero, apply_hardcoded, err))
@@ -1869,11 +1872,11 @@ int perf_pmu__check_alias(struct perf_pmu *pmu, struct parse_events_terms *head_
 	info->retirement_latency_max = 0.0;
 
 	if (perf_pmu__is_hwmon(pmu)) {
-		ret = hwmon_pmu__check_alias(head_terms, info, err);
+		ret = pmu->from_env ? 0 : hwmon_pmu__check_alias(head_terms, info, err);
 		goto out;
 	}
 	if (perf_pmu__is_drm(pmu)) {
-		ret = drm_pmu__check_alias(pmu, head_terms, info, err);
+		ret = pmu->from_env ? 0 : drm_pmu__check_alias(pmu, head_terms, info, err);
 		goto out;
 	}
 
@@ -2130,11 +2133,11 @@ bool perf_pmu__have_event(struct perf_pmu *pmu, const char *name)
 	if (perf_pmu__is_tool(pmu) && tool_pmu__skip_event(name))
 		return false;
 	if (perf_pmu__is_tracepoint(pmu))
-		return tp_pmu__have_event(pmu, name);
+		return pmu->from_env ? false : tp_pmu__have_event(pmu, name);
 	if (perf_pmu__is_hwmon(pmu))
-		return hwmon_pmu__have_event(pmu, name);
+		return pmu->from_env ? false : hwmon_pmu__have_event(pmu, name);
 	if (perf_pmu__is_drm(pmu))
-		return drm_pmu__have_event(pmu, name);
+		return pmu->from_env ? false : drm_pmu__have_event(pmu, name);
 	if (perf_pmu__find_alias(pmu, name, /*load=*/ true) != NULL)
 		return true;
 	if (pmu->cpu_aliases_added || (!pmu->events_table && !pmu->is_core))
@@ -2151,11 +2154,11 @@ size_t perf_pmu__num_events(struct perf_pmu *pmu)
 	size_t nr;
 
 	if (perf_pmu__is_tracepoint(pmu))
-		return tp_pmu__num_events(pmu);
+		return pmu->from_env ? 0 : tp_pmu__num_events(pmu);
 	if (perf_pmu__is_hwmon(pmu))
-		return hwmon_pmu__num_events(pmu);
+		return pmu->from_env ? 0 : hwmon_pmu__num_events(pmu);
 	if (perf_pmu__is_drm(pmu))
-		return drm_pmu__num_events(pmu);
+		return pmu->from_env ? 0 : drm_pmu__num_events(pmu);
 
 	pmu_aliases_parse(pmu);
 	nr = pmu->sysfs_aliases + pmu->sys_json_aliases;
@@ -2173,8 +2176,11 @@ size_t perf_pmu__num_events(struct perf_pmu *pmu)
 		assert(pmu->cpu_json_aliases == 0 && pmu->cpu_common_json_aliases == 0);
 	}
 
-	if (perf_pmu__is_tool(pmu))
-		nr -= tool_pmu__num_skip_events();
+	if (perf_pmu__is_tool(pmu)) {
+		size_t skip = tool_pmu__num_skip_events();
+
+		nr = nr > skip ? nr - skip : 0;
+	}
 
 	return pmu->selectable ? nr + 1 : nr;
 }
@@ -2287,11 +2293,11 @@ int perf_pmu__for_each_event(struct perf_pmu *pmu, bool skip_duplicate_pmus,
 	size_t size_rem;
 
 	if (perf_pmu__is_tracepoint(pmu))
-		return tp_pmu__for_each_event(pmu, state, cb);
+		return pmu->from_env ? 0 : tp_pmu__for_each_event(pmu, state, cb);
 	if (perf_pmu__is_hwmon(pmu))
-		return hwmon_pmu__for_each_event(pmu, state, cb);
+		return pmu->from_env ? 0 : hwmon_pmu__for_each_event(pmu, state, cb);
 	if (perf_pmu__is_drm(pmu))
-		return drm_pmu__for_each_event(pmu, state, cb);
+		return pmu->from_env ? 0 : drm_pmu__for_each_event(pmu, state, cb);
 
 	pmu_aliases_parse(pmu);
 	pmu_add_cpu_aliases(pmu);
@@ -2490,6 +2496,9 @@ FILE *perf_pmu__open_file(const struct perf_pmu *pmu, const char *name)
 {
 	char path[PATH_MAX];
 
+	if (pmu->from_env)
+		return NULL;
+
 	if (!perf_pmu__pathname_scnprintf(path, sizeof(path), pmu->name, name) ||
 	    !file_available(path))
 		return NULL;
@@ -2501,6 +2510,9 @@ FILE *perf_pmu__open_file_at(const struct perf_pmu *pmu, int dirfd, const char *
 {
 	int fd;
 
+	if (pmu->from_env)
+		return NULL;
+
 	fd = perf_pmu__pathname_fd(dirfd, pmu->name, name, O_RDONLY);
 	if (fd < 0)
 		return NULL;
@@ -2546,6 +2558,9 @@ bool perf_pmu__file_exists(const struct perf_pmu *pmu, const char *name)
 {
 	char path[PATH_MAX];
 
+	if (pmu->from_env)
+		return false;
+
 	if (!perf_pmu__pathname_scnprintf(path, sizeof(path), pmu->name, name))
 		return false;
 
@@ -2611,7 +2626,7 @@ int perf_pmu__caps_parse(struct perf_pmu *pmu)
 	struct io_dirent64 *evt_ent;
 	int caps_fd;
 
-	if (pmu->caps_initialized)
+	if (pmu->caps_initialized || pmu->from_env)
 		return pmu->nr_caps;
 
 	pmu->nr_caps = 0;
@@ -2796,10 +2811,12 @@ void perf_pmu__delete(struct perf_pmu *pmu)
 	if (!pmu)
 		return;
 
-	if (perf_pmu__is_hwmon(pmu))
-		hwmon_pmu__exit(pmu);
-	else if (perf_pmu__is_drm(pmu))
-		drm_pmu__exit(pmu);
+	if (!pmu->from_env) {
+		if (perf_pmu__is_hwmon(pmu))
+			hwmon_pmu__exit(pmu);
+		else if (perf_pmu__is_drm(pmu))
+			drm_pmu__exit(pmu);
+	}
 
 	perf_pmu__del_formats(&pmu->format);
 	perf_pmu__del_aliases(pmu);
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 2c8916ad073e..ea55882ce670 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -161,6 +161,8 @@ struct perf_pmu {
 	uint32_t cpu_common_json_aliases;
 	/** @sysfs_aliases_loaded: Are sysfs aliases loaded from disk? */
 	bool sysfs_aliases_loaded;
+	/** @from_env: Was the PMU reconstructed from a perf_env header? */
+	bool from_env;
 	/**
 	 * @cpu_aliases_added: Have all json events table entries for the PMU
 	 * been added?
@@ -345,7 +347,16 @@ int perf_pmu__pathname_scnprintf(char *buf, size_t size,
 int perf_pmu__event_source_devices_fd(void);
 int perf_pmu__pathname_fd(int dirfd, const char *pmu_name, const char *filename, int flags);
 
-int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name);
+/**
+ * perf_pmu__init() - Initialize a pre-allocated struct perf_pmu.
+ * @pmu: The PMU structure to initialize.
+ * @type: The PMU type identifier (PERF_TYPE_* or dynamic sysfs type).
+ * @name: The PMU name string (copied via strdup).
+ * @from_env: True if reconstructed from a perf_env header rather than live sysfs.
+ *
+ * Return: 0 on success, -ENOMEM if duplicating @name fails.
+ */
+int perf_pmu__init(struct perf_pmu *pmu, __u32 type, const char *name, bool from_env);
 struct perf_pmu *perf_pmu__lookup(struct list_head *pmus, int dirfd, const char *lookup_name,
 				  bool eager_load);
 struct perf_pmu *perf_pmu__create_placeholder_core_pmu(struct list_head *core_pmus);
diff --git a/tools/perf/util/tool_pmu.c b/tools/perf/util/tool_pmu.c
index d2f7591747d9..02a008593333 100644
--- a/tools/perf/util/tool_pmu.c
+++ b/tools/perf/util/tool_pmu.c
@@ -265,6 +265,9 @@ int evsel__tool_pmu_open(struct evsel *evsel,
 	enum tool_pmu_event ev = evsel__tool_event(evsel);
 	int pid = -1, idx = 0, thread = 0, nthreads, err = 0, old_errno;
 
+	if (evsel->pmu && evsel->pmu->from_env)
+		return -EINVAL;
+
 	if (ev == TOOL_PMU__EVENT_NUM_CPUS)
 		return 0;
 
@@ -627,6 +630,9 @@ int evsel__tool_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread)
 	bool adjust = false;
 	enum tool_pmu_event ev = evsel__tool_event(evsel);
 
+	if (evsel->pmu && evsel->pmu->from_env)
+		return -EINVAL;
+
 	count = perf_counts(evsel->counts, cpu_map_idx, thread);
 	if (evsel->prev_raw_counts)
 		old_count = perf_counts(evsel->prev_raw_counts, cpu_map_idx, thread);
@@ -714,7 +720,7 @@ struct perf_pmu *tool_pmu__new(void)
 	if (!tool)
 		return NULL;
 
-	if (perf_pmu__init(tool, PERF_PMU_TYPE_TOOL, "tool") != 0) {
+	if (perf_pmu__init(tool, PERF_PMU_TYPE_TOOL, "tool", /*from_env=*/false) != 0) {
 		perf_pmu__delete(tool);
 		return NULL;
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

