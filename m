Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407142;
	b=BR1skMkVxnRjHx+6+pZp2XuEA6a+QVlHkIMsuVXBFtZxrPwSTgqlSa1Ws2QSwb2u4zYi
	 AoC30vQWhBBzcJajpSN7extlYHjNgqfL+PXAxwOXDzs8bz9eFT7bqXoyCg4UkwwWpJT2n
	 y02CTSFVn94HKIIrpQF0EcZXt1M9DeZm7UOAU0kdnFi2JagPeht0rM34bye0gmxs5io4C
	 LKSE8z8MhfvOkGzJ7si0Rtq1l38ik94Ro8XwretaQKOqBwOGO+C84MAdMVVt2mH/pk+E5
	 ETUOyO+X/alHq4BIA/0YaK3bylfJZdG5KieK3+OxMXT3DFLDratsE60qOJnHJ9k8zfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=70ptIZPei49B/cWXqkkjEcEB0sGFKtQJncG93LCq/g0=;
	b=CiDgG4JCUUraKF1XO9xAzuEVar0QX8kJUvbfcr2fi+fYupOvn+hXLGsnPbE+z4O3DdFq
	 C4XyVoxJb4lYUOaJv6PuxCBywYEoLXYUzALlErhfjRW90Kx1NS4RRf2fB1IhUKAJ9vJO1
	 SXo06pbRSyMU9/A45/JcEZTWZ0O6nRz6OpZCjier0qwJaLBFOi2KT+ZQv49avgvrcQdkz
	 5PAde7eglQjy2vPEtw0EJR+vM6BdioZqpUmlD4YLvOec1i71LTvpJb+nclRwaVk79p3hf
	 wY6yPvZrKC1KGFISIc925A1q37Dvlhxfzm1ZnYd8voeiH88pz84yAKzUdwYVZLKSA4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FW6i8l7O;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B234606A33D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B234606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FW6i8l7O
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso4276870eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407141; x=1798011941; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=70ptIZPei49B/cWXqkkjEcEB0sGFKtQJncG93LCq/g0=;
        b=FW6i8l7OKCQoGOkle/uveU0eKZkM4YM+yEzkHkx3tuKng/NynFHMo3D+Duz0olEVqR
         /rNFQf0smLg17a9X530cg8ETX9TmRa71Vnik+EdCmQXcD0ANi4dXlHqJsQxgjM9ZfKpu
         G55moBkaRN/cxKJPs8mJ99sb2/ZXzw+nZCnIt6eVXs7E0V9yjxeA47nJT5Sl+COekckl
         HK9aIuhq0PBaShwxrv5RnWUAVU6Ecty3c7qaZhv2NlH1f+4vY/TQkcaGzMiY3sEcXZRr
         COV+wmFaWgb8RjGqRQsgoUOPv52MfFFGno4cQiT8ZVkQdxyPLyk9yHDdHqA4hq4MBjYX
         RUeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407141; x=1798011941;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=70ptIZPei49B/cWXqkkjEcEB0sGFKtQJncG93LCq/g0=;
        b=Xw3oCiiXtjafdD2fqYCg0SLzBatn9Nfx9MRtjHw08wqUxBK+Q9vcWy8YKfxgwce8J7
         4u33GokivRCGGOcaIaihSFnz6bZxU0VSVVhwZV4I3V5rniKXlRia1nxkhRtMOK/whH7S
         IA9HrFw+aQLvbFmVd1VEXiQqMxH/jJKu3zl4ZgTFoxIBfSvNkERXlHkzzX+6YULN4yDp
         Uuc9djYC9LtWnHaxOYlfFomAX7FZ3ecVCbYJ7dwIvIpn3eI+liDK0feHdArLBM/wTNbM
         +f2uJW4IkjKbiFYljoDpMxGIu65wr0M7ApDB0k3XlDAvZR3s21zMAIYonjOzLKbdvP5W
         gibw==
X-Forwarded-Encrypted: i=1; AL+hErF93MU+eypRAEbmFOFNm3JuxAgkz4888R2qJH1Z67C2WTzhi7ckvvtblamySTd9apJA+V6i/YeJxhPkHyXOfSdQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFQHSOiSu9tX1+SEzm6MIZSA5Zc33I1STYY1EaaHMeyfDIuYLMI
	KWKRja/I469qYaubtRNH8jwqlCGgsO+O8Ysj1bHB81Nk/6u9xFJGAOk/ipzZWTvd+U8ADKnicGm
	GQ4gJuxoCvA==
X-Received: from dycpw12.prod.google.com ([2002:a05:7300:de4c:b0:383:9b3f:7909])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2287:b0:386:688:7f25
 with SMTP id 5a478bee46e88-38a546494fbmr2762315eec.18.1797407140325; Tue, 15
 Dec 2026 23:45:40 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:56 -0800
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
Message-ID: <20261216074458.971558-16-irogers@google.com>
Subject: [PATCH 15/16] perf tests pmu: Add tests for PMU topology modifier precedence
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

Allow test_pmu_put() to clean up temporary directories when pmu is NULL
and add a "PMU topology modifier precedence" subtest using synthetic
sysfs PMUs to verify that:
- PMU sysfs format attributes named socket, core, node, die, or cluster
  take precedence over the topology modifiers and populate attr.config
  without altering the CPU mask.
- Parameterized aliases (such as core=? and node=?) resolve against
  user-provided core= and node= values.
- PMU event aliases named after topology terms (e.g. socket) and
  assignments such as event=socket continue to resolve to the PMU event.
- Topology filtering intersects with an uncore PMU's cpumask rather
  than expanding to all online CPUs on the matching socket.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/pmu.c | 308 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 305 insertions(+), 3 deletions(-)

diff --git a/tools/perf/tests/pmu.c b/tools/perf/tests/pmu.c
index f208932590df..2fce17640fd7 100644
--- a/tools/perf/tests/pmu.c
+++ b/tools/perf/tests/pmu.c
@@ -1,4 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0
+#include "cpumap.h"
 #include "evlist.h"
 #include "evsel.h"
 #include "parse-events.h"
@@ -14,11 +15,19 @@
 #include <fcntl.h>
 #include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 #include <unistd.h>
 #include <sys/stat.h>
 #include <sys/types.h>
 
-/* Cleanup test PMU directory. */
+/**
+ * test_pmu_put() - Remove a synthetic test PMU directory and optional PMU.
+ * @dir: Temporary sysfs root directory created for the test PMU.
+ * @pmu: Registered &struct perf_pmu to unlink and free, or %NULL if setup
+ *       failed before registration.
+ *
+ * Return: %0 on success, or non-zero if cleanup failed.
+ */
 static int test_pmu_put(const char *dir, struct perf_pmu *pmu)
 {
 	char buf[PATH_MAX + 20];
@@ -32,8 +41,10 @@ static int test_pmu_put(const char *dir, struct perf_pmu *pmu)
 	if (ret)
 		pr_err("Failure to \"%s\"\n", buf);
 
-	list_del(&pmu->list);
-	perf_pmu__delete(pmu);
+	if (pmu) {
+		list_del(&pmu->list);
+		perf_pmu__delete(pmu);
+	}
 	return ret;
 }
 
@@ -628,6 +639,296 @@ static int test__pmu_match(struct test_suite *test __maybe_unused, int subtest _
 	return TEST_OK;
 }
 
+/**
+ * write_test_file() - Create and write a text file relative to a directory fd.
+ * @dirfd: Open file descriptor for the parent directory.
+ * @path: Relative path of the file to create under @dirfd.
+ * @content: NUL-terminated string written to the file.
+ *
+ * Return: %0 on success, or %-1 on open/write failure.
+ */
+static int write_test_file(int dirfd, const char *path, const char *content)
+{
+	ssize_t len = strlen(content);
+	int fd = openat(dirfd, path, O_WRONLY | O_CREAT, 0600);
+
+	if (fd < 0)
+		return -1;
+	if (write(fd, content, len) < len) {
+		close(fd);
+		return -1;
+	}
+	close(fd);
+	return 0;
+}
+
+/**
+ * test__pmu_topology_precedence() - Verify PMU formats/events override topology terms.
+ * @test: Test suite descriptor (unused).
+ * @subtest: Subtest index (unused).
+ *
+ * Creates two synthetic sysfs PMUs to verify that PMU sysfs format attributes
+ * and event aliases named socket/core/node/die/cluster take precedence over
+ * the built-in topology modifiers, and that topology filtering intersects with
+ * an uncore PMU's cpumask.
+ *
+ * Return: %TEST_OK on success, %TEST_SKIP if no online CPUs exist, or
+ *         %TEST_FAIL on failure.
+ */
+static int test__pmu_topology_precedence(struct test_suite *test __maybe_unused,
+					 int subtest __maybe_unused)
+{
+	static const struct {
+		const char *name;
+		const char *value;
+	} formats[] = {
+		{ "socket", "config:0-3\n" },
+		{ "core", "config:4-7\n" },
+		{ "node", "config:8-11\n" },
+		{ "die", "config:12-15\n" },
+		{ "cluster", "config:16-19\n" },
+		{ "event", "config:20-27\n" },
+	};
+	char dir1[PATH_MAX] = "", dir2[PATH_MAX] = "";
+	char path[PATH_MAX], cpumask_buf[64], event_buf[256];
+	struct perf_pmu *pmu1 = NULL, *pmu2 = NULL;
+	struct perf_cpu_map *online = NULL;
+	struct perf_cpu cpu0, cpu1 = { .cpu = -1 };
+	struct evlist *evlist = NULL;
+	struct evsel *evsel;
+	struct parse_events_error err;
+	struct parse_events_terms terms;
+	struct perf_event_attr attr;
+	int dirfd1 = -1, dirfd2 = -1;
+	int socket0;
+	int ret = TEST_FAIL;
+
+	online = cpu_map__online();
+	if (perf_cpu_map__is_empty(online)) {
+		ret = TEST_SKIP;
+		goto out;
+	}
+	cpu0 = perf_cpu_map__cpu(online, 0);
+	if (perf_cpu_map__nr(online) >= 2)
+		cpu1 = perf_cpu_map__cpu(online, 1);
+
+	if (cpu1.cpu >= 0)
+		snprintf(cpumask_buf, sizeof(cpumask_buf), "%d,%d\n", cpu0.cpu, cpu1.cpu);
+	else
+		snprintf(cpumask_buf, sizeof(cpumask_buf), "%d\n", cpu0.cpu);
+
+	/*
+	 * PMU 1: defines its own sysfs format terms named socket, core, node,
+	 * die, cluster, plus parameterized events referencing core=? and node=?.
+	 */
+	scnprintf(dir1, sizeof(dir1), "/tmp/perf-pmu-topo1-XXXXXX");
+	if (!mkdtemp(dir1)) {
+		dir1[0] = '\0';
+		goto out;
+	}
+	dirfd1 = open(dir1, O_DIRECTORY);
+	if (dirfd1 < 0)
+		goto out;
+	if (mkdirat(dirfd1, "perf-topo-fmt", 0755) < 0 ||
+	    mkdirat(dirfd1, "perf-topo-fmt/format", 0755) < 0 ||
+	    mkdirat(dirfd1, "perf-topo-fmt/events", 0755) < 0 ||
+	    write_test_file(dirfd1, "perf-topo-fmt/type", "9997\n") < 0 ||
+	    write_test_file(dirfd1, "perf-topo-fmt/cpumask", cpumask_buf) < 0 ||
+	    write_test_file(dirfd1, "perf-topo-fmt/events/param-core", "event=0x5,core=?\n") < 0 ||
+	    write_test_file(dirfd1, "perf-topo-fmt/events/param-node", "event=0x6,node=?\n") < 0)
+		goto out;
+
+	for (size_t i = 0; i < ARRAY_SIZE(formats); i++) {
+		scnprintf(path, sizeof(path), "perf-topo-fmt/format/%s", formats[i].name);
+		if (write_test_file(dirfd1, path, formats[i].value) < 0)
+			goto out;
+	}
+
+	pmu1 = perf_pmus__add_test_pmu(dirfd1, "perf-topo-fmt");
+	if (!pmu1)
+		goto out;
+
+	/* Existing PMU format modifiers must not be shadowed by topology terms. */
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+	parse_events_error__init(&err);
+	if (parse_events(evlist, "perf-topo-fmt/socket=3,core=5,node=7,die=2,cluster=4/", &err)) {
+		parse_events_error__print(&err, "perf-topo-fmt");
+		parse_events_error__exit(&err);
+		goto out;
+	}
+	parse_events_error__exit(&err);
+	evsel = evlist__first(evlist);
+	if (evsel->core.attr.config !=
+	    (3ULL | (5ULL << 4) | (7ULL << 8) | (2ULL << 12) | (4ULL << 16))) {
+		pr_debug("wrong format config %llx\n", evsel->core.attr.config);
+		goto out;
+	}
+	if (!perf_cpu_map__equal(evsel->core.cpus, pmu1->cpus)) {
+		pr_debug("pmu format terms should not filter cpumask\n");
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	/* Parameterized alias with core=? (like hv_24x7) and node=? (like arm-ccn). */
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+	parse_events_error__init(&err);
+	if (parse_events(evlist,
+			 "perf-topo-fmt/param-core,core=9/,perf-topo-fmt/param-node,node=6/",
+			 &err)) {
+		parse_events_error__print(&err, "perf-topo-fmt param");
+		parse_events_error__exit(&err);
+		goto out;
+	}
+	parse_events_error__exit(&err);
+	evsel = evlist__first(evlist);
+	if (evsel->core.attr.config != ((0x5ULL << 20) | (9ULL << 4))) {
+		pr_debug("wrong config %llx for param-core\n", evsel->core.attr.config);
+		goto out;
+	}
+	if (!perf_cpu_map__equal(evsel->core.cpus, pmu1->cpus)) {
+		pr_debug("param-core should not filter cpumask\n");
+		goto out;
+	}
+	evsel = evsel__next(evsel);
+	if (evsel->core.attr.config != ((0x6ULL << 20) | (6ULL << 8))) {
+		pr_debug("wrong config %llx for param-node\n", evsel->core.attr.config);
+		goto out;
+	}
+	if (!perf_cpu_map__equal(evsel->core.cpus, pmu1->cpus)) {
+		pr_debug("param-node should not filter cpumask\n");
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	/* Direct perf_pmu__config_terms() also respects PMU formats over topology terms. */
+	parse_events_terms__init(&terms);
+	if (parse_events_terms(&terms, "socket=3,core=5,node=7")) {
+		parse_events_terms__exit(&terms);
+		goto out;
+	}
+	memset(&attr, 0, sizeof(attr));
+	if (perf_pmu__config_terms(pmu1, &attr, &terms, /*zero=*/false,
+				   /*apply_hardcoded=*/false, /*err=*/NULL)) {
+		parse_events_terms__exit(&terms);
+		goto out;
+	}
+	parse_events_terms__exit(&terms);
+	if (attr.config != (3ULL | (5ULL << 4) | (7ULL << 8))) {
+		pr_debug("wrong direct config_terms result %llx\n", attr.config);
+		goto out;
+	}
+
+	/*
+	 * PMU 2: does NOT have format/socket, HAS event named 'socket', and has
+	 * a cpumask. Verify event alias 'socket' works alongside socket=<N>
+	 * topology filtering (intersected with pmu->cpus).
+	 */
+	scnprintf(dir2, sizeof(dir2), "/tmp/perf-pmu-topo2-XXXXXX");
+	if (!mkdtemp(dir2)) {
+		dir2[0] = '\0';
+		goto out;
+	}
+	dirfd2 = open(dir2, O_DIRECTORY);
+	if (dirfd2 < 0)
+		goto out;
+	if (mkdirat(dirfd2, "perf-topo-uncore", 0755) < 0 ||
+	    mkdirat(dirfd2, "perf-topo-uncore/format", 0755) < 0 ||
+	    mkdirat(dirfd2, "perf-topo-uncore/events", 0755) < 0 ||
+	    write_test_file(dirfd2, "perf-topo-uncore/type", "9996\n") < 0 ||
+	    write_test_file(dirfd2, "perf-topo-uncore/cpumask", cpumask_buf) < 0 ||
+	    write_test_file(dirfd2, "perf-topo-uncore/format/event", "config:0-7\n") < 0 ||
+	    write_test_file(dirfd2, "perf-topo-uncore/events/socket", "event=0x42\n") < 0)
+		goto out;
+
+	pmu2 = perf_pmus__add_test_pmu(dirfd2, "perf-topo-uncore");
+	if (!pmu2)
+		goto out;
+
+	/* Event alias named 'socket' works both bare and via event=socket. */
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+	parse_events_error__init(&err);
+	if (parse_events(evlist, "perf-topo-uncore/socket/,perf-topo-uncore/event=socket/", &err)) {
+		parse_events_error__print(&err, "perf-topo-uncore/socket/");
+		parse_events_error__exit(&err);
+		goto out;
+	}
+	parse_events_error__exit(&err);
+	evsel = evlist__first(evlist);
+	if (evsel->core.attr.config != 0x42ULL) {
+		pr_debug("wrong config %llx for bare socket event\n", evsel->core.attr.config);
+		goto out;
+	}
+	evsel = evsel__next(evsel);
+	if (evsel->core.attr.config != 0x42ULL) {
+		pr_debug("wrong config %llx for event=socket\n", evsel->core.attr.config);
+		goto out;
+	}
+	evlist__put(evlist);
+	evlist = NULL;
+
+	/* socket=<N> intersects pmu->cpus (does not expand to all socket CPUs). */
+	socket0 = cpu__get_socket_id(cpu0);
+	if (socket0 >= 0) {
+		struct perf_cpu c;
+		unsigned int idx;
+
+		evlist = evlist__new();
+		if (!evlist)
+			goto out;
+		snprintf(event_buf, sizeof(event_buf),
+			 "perf-topo-uncore/socket,socket=%d/", socket0);
+		parse_events_error__init(&err);
+		if (parse_events(evlist, event_buf, &err)) {
+			parse_events_error__print(&err, event_buf);
+			parse_events_error__exit(&err);
+			goto out;
+		}
+		parse_events_error__exit(&err);
+		evsel = evlist__first(evlist);
+		if (evsel->core.attr.config != 0x42ULL) {
+			pr_debug("wrong config %llx for socket,socket=<N>\n",
+				 evsel->core.attr.config);
+			goto out;
+		}
+		if (!perf_cpu_map__has(evsel->core.cpus, cpu0)) {
+			pr_debug("cpu0 should be in filtered cpumask\n");
+			goto out;
+		}
+		perf_cpu_map__for_each_cpu_skip_any(c, idx, evsel->core.cpus) {
+			if (!perf_cpu_map__has(pmu2->cpus, c) ||
+			    cpu__get_socket_id(c) != socket0) {
+				pr_debug("filtered cpu %d invalid for pmu2/socket %d\n",
+					 c.cpu, socket0);
+				goto out;
+			}
+		}
+		evlist__put(evlist);
+		evlist = NULL;
+	}
+
+	ret = TEST_OK;
+out:
+	evlist__put(evlist);
+	if (dirfd2 >= 0)
+		close(dirfd2);
+	if (dirfd1 >= 0)
+		close(dirfd1);
+	if (dir2[0])
+		test_pmu_put(dir2, pmu2);
+	if (dir1[0])
+		test_pmu_put(dir1, pmu1);
+	perf_cpu_map__put(online);
+	return ret;
+}
+
 static struct test_case tests__pmu[] = {
 	TEST_CASE("Parsing with PMU format directory", pmu_format),
 	TEST_CASE("Parsing with PMU event", pmu_events),
@@ -636,6 +937,7 @@ static struct test_case tests__pmu[] = {
 	TEST_CASE("PMU name comparison", name_cmp),
 	TEST_CASE("PMU cmdline match", pmu_match),
 	TEST_CASE("PMU config helpers", pmu_config_helpers),
+	TEST_CASE("PMU topology modifier precedence", pmu_topology_precedence),
 	{	.name = NULL, }
 };
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

