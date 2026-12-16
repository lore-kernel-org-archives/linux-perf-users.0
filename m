Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407138;
	b=4pInXjoACvm/CrJEuFyBGfPYgEryXgwRIt+6jVufVLMlRB7UiodCfCgBHs3IPsmPy02F
	 fHzw45b5jovklmWobJCwiYAvGSJ9EMWZtWMHkURhledQQV0UwAlbZXJVtFhw6v25UMCbv
	 w+NZNfUA8h67NkQAuhb98gncSAf441E1zx3WCdPptHBiQdSItubAtvGteBQDN45/NZWdO
	 D15jI5yX+Xp8js0b51BuH2AFwEPwRWdBzgSd8jMTfEtAbB/O6y/MLLaDSGzl42C+lox+Y
	 PO3bfFOKWeLuPqHeHY0ZWDFFPGQYXsiH38tNmvj2Hxb/rT6lQY4oXf1qg2XYQj8ykqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qgp0RBjE5DGlZvwpP02dRZJBd2bJkmN3Bh4qF0l9V/4=;
	b=u3vXCAozrjHPaZpNz6pbMfbKB7TK6SDAGx6btitqGJT1wsASK29VRdGq043S6OhAlYu3
	 X4yVIaZkK7B6NgSeNo4GwDpJm9hzBq+YqHuVvlya4XiPIWW89vcjX5wmEnowq2DT1zSlB
	 ihz5dhbPh8ARuo2NMzIKsP11gXglrBITmKtet3V7Hs+IA6jeUEGdBBxUs9EKxXqY5be8g
	 38Dhvj1Agyvdo+BjTuzvVw5MX5k6woo2vVrDhpoabauWVz/fPn8gMIt0c25qzF2wqG/1G
	 okQiQSV09plpdbeJ5XBYM8st7RLKNg6TPXvOC+4i8tN7kIu1QUZ/Nr2OomOPz+xWsGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bFzuX+bS;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B842606A329
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B842606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bFzuX+bS
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-139b62317d0so4253813c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407137; x=1798011937; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgp0RBjE5DGlZvwpP02dRZJBd2bJkmN3Bh4qF0l9V/4=;
        b=bFzuX+bSjs9be9GM2/URbbjX6xgXPLJ9mKGI87rH0RbRnJm519/ur1BM744XUv2voe
         01dhGoS+AtK42+N4gMQ6yGLK/01jan/FNeSHNmwbvYMCifCHQY0oYjqkMRRTVfWvci5a
         4qrXcv2kXye6OqxOJYE8kzyka2BuEmUuA/j9nZgu1KOEghexBU4O9axH/GnEjMMMXVZ1
         6muM9KVpvA02TyQvJWOXwLOGDV0bnylLbdNe+yLTbxgyKkXQ8v/WObP9gVGd2ooJKf8j
         OSpV1ciW4PjmNfokw7KkO1oQRpgCtFHzUkXx1fyTKM7UTrZbhvmFq+WsYcba4HWvYEr5
         eL7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407137; x=1798011937;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgp0RBjE5DGlZvwpP02dRZJBd2bJkmN3Bh4qF0l9V/4=;
        b=zyYrbqLcXdC8feoU32MUKZlTmTexOJzi4NbZEuARHR7aJEwDar4ia0PqXl4z8oYbFl
         SdjYsl2qIODFU0Ra8sGt0/nu4ECI4FnKXvnIQPL//mVswZ8XJVW5wHgPevTJ58Gb0vB9
         2wNsQh0uQOYpwtXzJ4dp08c2DgXdCCk/6dkqClB+8pMgO+VFqoPnXjatkz4IJC7817em
         u+hgB2RFhztg/cjd+JCUL1Hice0/Fe3dSujXBNzwsqbp+aegm9RfLSnOPUvKCNlxDE83
         OmI4gusnjUECqfAZPqOa+q/+EDKDHLSwS/VTB22VMt09R0+iFA0PpTbxjjRi4tCGumzy
         0h6g==
X-Forwarded-Encrypted: i=1; AL+hErH/dg+ebN1EkRseCEQKWe43o6kL60w6qy0K0dz2Ue+bze/D10JstcYO935fFlmumbi2ICGBdjRZDjVC2dYmKaho@vger.kernel.org
X-Gm-Message-State: AB4q+uEG53JVLD8HikqUUHN2r7fymcyviTiHl5uxzCnQtaZq2L5PW31c
	BzbOTClq0sOFx6ZaIG0XioWkhhLCn/kH+HCm3UHpMzv1NZ/wLEITjB5KQmoUqo8x/fsvDaUD44v
	Twm8hvhLY6A==
X-Received: from dlbem11.prod.google.com ([2002:a05:7022:100b:b0:1b6:68fb:e550])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:d21c:10b0:1b7:71dc:8d7c
 with SMTP id a92af1059eb24-1b8e7ed6bcbmr1603580c88.1.1797407136436; Tue, 15
 Dec 2026 23:45:36 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:54 -0800
In-Reply-To: <20261216074458.971558-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216074458.971558-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216074458.971558-14-irogers@google.com>
Subject: [PATCH 13/16] perf tests parse-events: Add tests for CPU-based group splitting
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Chun-Tse Shao <ctshao@google.com>, Perry Taylor <perry.taylor@intel.com>, 
	Dapeng Mi <dapeng1.mi@intel.com>, Sandipan Das <sandipan.das@amd.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a parse_to_evlist() helper and a new "Group splitting for differing
event CPUs" subtest verifying that grouped events split when effective
CPU maps differ while keeping matching-CPU groups, core-PMU superset
CPU masks, unrestricted software+hardware groups, and matched-CPU
software+hardware groups intact.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/parse-events.c | 206 ++++++++++++++++++++++++++++++++
 1 file changed, 206 insertions(+)

diff --git a/tools/perf/tests/parse-events.c b/tools/perf/tests/parse-events.c
index d5f0f4ca7ccd..6b02c63e8c91 100644
--- a/tools/perf/tests/parse-events.c
+++ b/tools/perf/tests/parse-events.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 #include "parse-events.h"
+#include "cpumap.h"
 #include "evsel.h"
 #include "evsel_fprintf.h"
 #include "evlist.h"
@@ -11,6 +12,7 @@
 #include "strbuf.h"
 #include <dirent.h>
 #include <errno.h>
+#include <stdio.h>
 #include "fncache.h"
 #include <sys/types.h>
 #include <sys/stat.h>
@@ -2946,6 +2948,209 @@ static int test__pmu_events_alias2(struct test_suite *test __maybe_unused,
 	return ret;
 }
 
+/**
+ * parse_to_evlist() - Parse an event string into a freshly allocated evlist.
+ * @str: Event specification string to parse.
+ * @fake_pmu: Whether to enable fake PMU mode during parsing.
+ * @out: Output pointer receiving the parsed &struct evlist on success.
+ *
+ * Return: %0 on success, or a non-zero error code on parse or allocation failure.
+ */
+static int parse_to_evlist(const char *str, bool fake_pmu, struct evlist **out)
+{
+	struct parse_events_error err;
+	struct evlist *evlist;
+	int ret;
+
+	*out = NULL;
+	evlist = evlist__new();
+	if (!evlist)
+		return -ENOMEM;
+
+	parse_events_error__init(&err);
+	ret = __parse_events(evlist, str, /*pmu_filter=*/NULL,
+			     /*cputype_filter=*/false, &err, fake_pmu,
+			     /*warn_if_reordered=*/false, /*fake_tp=*/true);
+	parse_events_error__exit(&err);
+	if (ret) {
+		evlist__put(evlist);
+		return ret;
+	}
+	*out = evlist;
+	return 0;
+}
+
+/**
+ * test__group_cpu_splitting() - Verify event group splitting for differing CPUs.
+ * @test: Test suite descriptor (unused).
+ * @subtest: Subtest index (unused).
+ *
+ * Return: %TEST_OK on success, %TEST_SKIP if fewer than two online CPUs exist
+ *         on a core PMU, or %TEST_FAIL on mismatch.
+ */
+static int test__group_cpu_splitting(struct test_suite *test __maybe_unused,
+				     int subtest __maybe_unused)
+{
+	struct perf_pmu *core_pmu = perf_pmus__find_core_pmu();
+	struct perf_cpu_map *online = NULL, *pmu_cpus = NULL;
+	struct perf_cpu cpu0, cpu1;
+	struct evlist *evlist = NULL;
+	struct evsel *e0, *e1, *e2, *e3;
+	char buf[512];
+	int max_cpu;
+	int ret = TEST_FAIL;
+
+	if (!core_pmu)
+		return TEST_SKIP;
+
+	online = cpu_map__online();
+	pmu_cpus = perf_cpu_map__is_empty(core_pmu->cpus)
+		   ? perf_cpu_map__get(online)
+		   : perf_cpu_map__intersect(core_pmu->cpus, online);
+	if (perf_cpu_map__nr(pmu_cpus) < 2) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+
+	cpu0 = perf_cpu_map__cpu(pmu_cpus, 0);
+	cpu1 = perf_cpu_map__cpu(pmu_cpus, 1);
+	max_cpu = perf_cpu_map__max(online).cpu;
+	if (!perf_cpu_map__is_empty(core_pmu->cpus))
+		max_cpu = max_t(int, max_cpu,
+				perf_cpu_map__max(core_pmu->cpus).cpu);
+
+	/* Mixed-CPU group splits by effective CPU while keeping matching CPUs together. */
+	snprintf(buf, sizeof(buf),
+		 "{%s/cycles,cpu=%d/,%s/instructions,cpu=%d/,%s/cache-references,cpu=%d/,%s/cache-misses,cpu=%d/}",
+		 core_pmu->name, cpu0.cpu, core_pmu->name, cpu1.cpu,
+		 core_pmu->name, cpu0.cpu, core_pmu->name, cpu1.cpu);
+	if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Failed to parse mixed-CPU group '%s'\n", buf);
+		goto out;
+	}
+	if (evlist__nr_entries(evlist) != 4 || evlist__nr_groups(evlist) != 2) {
+		pr_debug("Expected 4 events in 2 groups for '%s'\n", buf);
+		goto out;
+	}
+	e0 = evlist__first(evlist);
+	e1 = evsel__next(e0);
+	e2 = evsel__next(e1);
+	e3 = evsel__next(e2);
+	if (e0->core.nr_members != 2 || !evsel__has_leader(e1, e0) ||
+	    !perf_cpu_map__equal(e0->core.cpus, e1->core.cpus) ||
+	    e2->core.nr_members != 2 || !evsel__has_leader(e3, e2) ||
+	    !perf_cpu_map__equal(e2->core.cpus, e3->core.cpus) ||
+	    perf_cpu_map__equal(e0->core.cpus, e2->core.cpus)) {
+		pr_debug("Mixed-CPU group split mismatch for '%s'\n", buf);
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	/* Same CPU stays in a single group. */
+	snprintf(buf, sizeof(buf), "{%s/cycles,cpu=%d/,%s/instructions,cpu=%d/}",
+		 core_pmu->name, cpu0.cpu, core_pmu->name, cpu0.cpu);
+	if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Failed to parse same-CPU group '%s'\n", buf);
+		goto out;
+	}
+	if (evlist__nr_groups(evlist) != 1 ||
+	    evlist__first(evlist)->core.nr_members != 2) {
+		pr_debug("Expected 1 group of 2 members for '%s'\n", buf);
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	/* Superset CPU mask on a core PMU stays grouped with unrestricted sibling. */
+	if (max_cpu >= 0) {
+		snprintf(buf, sizeof(buf), "{%s/cycles,cpu=0-%d/,%s/instructions/}",
+			 core_pmu->name, max_cpu, core_pmu->name);
+		if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+			pr_debug("Failed to parse superset-CPU group '%s'\n", buf);
+			goto out;
+		}
+		if (evlist__nr_groups(evlist) != 1 ||
+		    evlist__first(evlist)->core.nr_members != 2) {
+			pr_debug("Expected superset group to stay intact for '%s'\n", buf);
+			goto out;
+		}
+		evlist__put(evlist);
+		evlist = NULL;
+	}
+
+	/* Unrestricted software + unrestricted hardware stays grouped. */
+	snprintf(buf, sizeof(buf), "{software/cpu-clock/,%s/cycles/}", core_pmu->name);
+	if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Failed to parse unrestricted sw+hw group '%s'\n", buf);
+		goto out;
+	}
+	if (evlist__nr_groups(evlist) != 1) {
+		pr_debug("Expected unrestricted sw+hw in 1 group for '%s'\n", buf);
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	/* Software and hardware with matching explicit CPU stay grouped. */
+	snprintf(buf, sizeof(buf), "{software/cpu-clock,cpu=%d/,%s/cycles,cpu=%d/}",
+		 cpu0.cpu, core_pmu->name, cpu0.cpu);
+	if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Failed to parse matched-CPU sw+hw group '%s'\n", buf);
+		goto out;
+	}
+	if (evlist__nr_groups(evlist) != 1) {
+		pr_debug("Expected matched-CPU sw+hw in 1 group for '%s'\n", buf);
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	/* Unrestricted software (all CPUs) splits from single-CPU hardware event. */
+	snprintf(buf, sizeof(buf), "{software/cpu-clock/,%s/cycles,cpu=%d/}",
+		 core_pmu->name, cpu0.cpu);
+	if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Failed to parse mismatched sw+hw group '%s'\n", buf);
+		goto out;
+	}
+	if (evlist__nr_groups(evlist) != 0) {
+		pr_debug("Expected mismatched sw+hw group to split for '%s'\n", buf);
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	/* Software follower with explicit CPU stays grouped with matching non-leader member. */
+	snprintf(buf, sizeof(buf),
+		 "{%s/cycles,cpu=%d/,%s/instructions,cpu=%d/,software/task-clock,cpu=%d/}",
+		 core_pmu->name, cpu0.cpu, core_pmu->name, cpu1.cpu, cpu1.cpu);
+	if (parse_to_evlist(buf, /*fake_pmu=*/false, &evlist)) {
+		pr_debug("Failed to parse sw follower matched-member group '%s'\n", buf);
+		goto out;
+	}
+	if (evlist__nr_entries(evlist) != 3 || evlist__nr_groups(evlist) != 1) {
+		pr_debug("Expected sw follower to stay grouped with cpu1 member for '%s'\n", buf);
+		goto out;
+	}
+	e0 = evlist__first(evlist);
+	e1 = evsel__next(e0);
+	e2 = evsel__next(e1);
+	if (e0->core.nr_members != 1 || e1->core.nr_members != 2 ||
+	    !evsel__has_leader(e2, e1)) {
+		pr_debug("Unexpected group layout for '%s'\n", buf);
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	ret = TEST_OK;
+out:
+	evlist__put(evlist);
+	perf_cpu_map__put(pmu_cpus);
+	perf_cpu_map__put(online);
+	return ret;
+}
+
 static struct test_case tests__parse_events[] = {
 	TEST_CASE_REASON("Test event parsing",
 			 events2,
@@ -2960,6 +3165,7 @@ static struct test_case tests__parse_events[] = {
 			 "no aliases in sysfs"),
 	TEST_CASE("Parsing of aliased events", pmu_events_alias2),
 	TEST_CASE("Parsing of terms (event modifiers)", terms2),
+	TEST_CASE("Group splitting for differing event CPUs", group_cpu_splitting),
 	{	.name = NULL, }
 };
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

