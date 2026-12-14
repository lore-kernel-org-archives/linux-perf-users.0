Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285296;
	b=fWR2OFGZINwjhbn0kNHNzB8ocQo3rLlUxByN4rfLNF8wQPqo26W06H5+H36IR95GjMd5
	 YJZsxxXM5p++qSH1yi10bQF7GbXBxUYlZ5vxUtmNpwYZEDlsvJfXVkgHtiYC63kQpvXUn
	 PQtidmELCfZUD8b8jH/mj+C/9cqP9zRf5vlQqmeTBL1fM3boitEzsmJVLniRRcv7hSddf
	 hQcvKOejTBqViCW/d60p38FxmanTdhO6fNCbnM/rgZiRN7zK2AezOlXTwrgPq+Z3yqU3u
	 kn6xoEh8sagkVyj2iUnUyY8c+beMwjvzeEwNAIskcY8ttgCAJbqYEwcIDoIUvezDPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YR5CZkikf3+ZYf4Fg0eKJlj/5qXx12zBFyQRTsMeWzA=;
	b=hbcvmYwp2Gs7addm3XeDDTS5LN/yzR17EZXwOE7tGT7kEkzo05eCNEXD8uo0rBrq/0Rg
	 jp6/JLppSD9zIr3p8a/G8XXOHx1+xG3zclLQJMI++qEvt7IKpeGUAMnUQSddkWIFRHIPv
	 oxeW5oGy7+XSDPfov/AcRpWHw7NbbftI6wsFmEqbmgqMsW3Q/YmRVZ3FvlrnYvGsSDB3C
	 I2S6OHgROOq2X4q8SIhrS7Tq3pSrE3uHfRyjQyHDGlqCjZCedJkEsw4zH73jkhryUDSC+
	 JJbmF79UnbZmeLzCpcjqMh4DLha9QMTPslihhdqm3K5aR9jZmGDjO3yNVMwjc8FsI1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M3q71dfP;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B26606A32D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 21:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37B26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M3q71dfP
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b56c696405so211243c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 13:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797285295; x=1797890095; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YR5CZkikf3+ZYf4Fg0eKJlj/5qXx12zBFyQRTsMeWzA=;
        b=M3q71dfPhpPpppiXj7ulrQmHS7gPeALKkQhZfZsvWZhCPuMcNUHCFyqrON6JYBTnnH
         K5Ufi1ZdDTY3KZOLwZQpvRRrzl7vU9JgxKUfy+3ne7GdIIM8enXIbfgK11LSgxYysI7y
         X3nLJJfOe346qGHGxy70L88r4l+W3cZqIDJiFaUchkVxOHh+a/y3dsLskgg50vetTrAE
         WlOm70wFXS29df95NBZpwYCjd0YorNq9nz5G5AODgfEcFzR4VKPfqzUHxg6CdWXvQjpq
         KDzGzp7gttv+sX3J+1zRMt4oy7QFP1yKxBVOfnDr7SmCxmd4++2QdCJkpuJx1wgzUJ2n
         YLiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285295; x=1797890095;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YR5CZkikf3+ZYf4Fg0eKJlj/5qXx12zBFyQRTsMeWzA=;
        b=vxRSc7Pe4GUZHFCks76qaB9MH3KSDzQmjegm7LncXufqvC0D4f5f7pDQ/NN2n5Juo5
         dSZ1BvFEMuBnOsMRaQNg55cXV6zHVbCIy6dUUiSp//3gvtO9YdlRlptDQaa1FA5AmrAC
         0Dpv+F0RrPHSNuNBr2zjTrVj7OktO5jbr6d80wzE/FBfVVdHB/f7Jk6lXaMEFtzUt3t1
         6cRnLHN1PAWL5AjR+sPzhelaG7bjaGX37kcOU5rQ35XgLY9KsoFYUxX6a7gyvZ0zKfwG
         xglObZhHIhm1uyde5hxHhTY9ZlIXBE7W7ioScdLlpIafek3VNmMXzaUJeMHT649CsJHF
         cHlQ==
X-Forwarded-Encrypted: i=1; AL+hErHxwLDosIlwsckuPZGFhIY7dr5OZ7B4RuCXnQeXoJZeGkQ9AJ9kx2bD5wxYi2+qgLK3uemk3OR1vU/wo2a0fu2C@vger.kernel.org
X-Gm-Message-State: APuU4Z+DwFDQHYKkM1NGbK0acoAqwLvm3VrcfrmB1JIF+Y8TnbruRZv8
	eU3tE60no7ahPkf1M7AkVg1I4Q6rvmpY13Bp/ZG4njfc1xqcsWr5JU/MFMtc9W8KCOnQ937+4wS
	eULFo+d69nw==
X-Received: from dleb10-n2.prod.google.com ([2002:a05:701b:424a:20b0:1b7:743c:39b2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:a47:20b0:1b6:2b65:a574
 with SMTP id a92af1059eb24-1b62b65aaa6mr4819581c88.19.1797285295066; Mon, 14
 Dec 2026 13:54:55 -0800 (PST)
Date: Mon, 14 Dec 2026 13:54:45 -0800
In-Reply-To: <20261214215445.1896086-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214215445.1896086-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214215445.1896086-4-irogers@google.com>
Subject: [PATCH v4 3/3] perf tests: Add NVMe PMU event parsing test
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>
Cc: Christoph Hellwig <hch@infradead.org>, Daniel Wagner <dwagner@suse.de>, Yuzhuo Jing <yuzhuo@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Tomas Glozar <tglozar@redhat.com>, Michael Jeanson <mjeanson@efficios.com>, 
	Dmitrii Dolgov <9erthalion6@gmail.com>, Alexandre Chartre <alexandre.chartre@oracle.com>, 
	Leo Yan <leo.yan@arm.com>, German Gomez <german.gomez@arm.com>, 
	Anubhav Shelat <ashelat@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Introduce a unit test suite for the NVMe tool PMU event parser. The test
registers a mock test NVMe PMU ('nvme_a_test_nvme_pmu' with alias
'nvme1234') and verifies:
- Event parsing without a PMU prefix and with both PMU name and alias.
- Event config encoding, unit, and scale across SMART, Endurance, FDP,
  Error, and ZNS log events (including Kelvin temperature scaling).
- Support for 'event=<name>', raw 'config=0x...', and 'name=' qualifiers.
- Clean rejection of unknown event names, invalid raw configs, duplicate
  event terms, and unsupported string terms where term->config is NULL.
- Proper errno propagation, threads->err_thread preservation, and
  evsel enable/disable handling without ioctl failures on character
  device descriptors, plus TEST_SKIP reporting when built without
  libnvme.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/Build          |   1 +
 tools/perf/tests/builtin-test.c |   1 +
 tools/perf/tests/nvme_pmu.c     | 444 ++++++++++++++++++++++++++++++++
 tools/perf/tests/tests.h        |   1 +
 tools/perf/util/pmus.c          |   5 +
 tools/perf/util/pmus.h          |   1 +
 6 files changed, 453 insertions(+)
 create mode 100644 tools/perf/tests/nvme_pmu.c

diff --git a/tools/perf/tests/Build b/tools/perf/tests/Build
index ce36ee23a5e9..e1f36c54078d 100644
--- a/tools/perf/tests/Build
+++ b/tools/perf/tests/Build
@@ -73,6 +73,7 @@ perf-test-y += symbols.o
 perf-test-y += symbol-lazy.o
 perf-test-y += util.o
 perf-test-y += hwmon_pmu.o
+perf-test-y += nvme_pmu.o
 perf-test-y += tool_pmu.o
 perf-test-y += subcmd-help.o
 perf-test-y += kallsyms-split.o
diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index 26e608167d9f..1b110c09e872 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -124,6 +124,7 @@ static struct test_suite *generic_tests[] = {
 	&suite__pmu,
 	&suite__pmu_events,
 	&suite__hwmon_pmu,
+	&suite__nvme_pmu,
 	&suite__tool_pmu,
 	&suite__dso_data,
 	&suite__perf_evsel__roundtrip_name_test,
diff --git a/tools/perf/tests/nvme_pmu.c b/tools/perf/tests/nvme_pmu.c
new file mode 100644
index 000000000000..a84c56cc647d
--- /dev/null
+++ b/tools/perf/tests/nvme_pmu.c
@@ -0,0 +1,444 @@
+// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+#include "nvme_pmu.h"
+
+#include <errno.h>
+#include <fcntl.h>
+#include <inttypes.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#include <internal/threadmap.h>
+#include <internal/xyarray.h>
+#include <linux/compiler.h>
+#include <linux/kernel.h>
+#include <linux/list.h>
+#include <linux/string.h>
+#include <perf/evsel.h>
+#include <perf/threadmap.h>
+
+#include "debug.h"
+#include "evlist.h"
+#include "evsel.h"
+#include "parse-events.h"
+#include "pmus.h"
+#include "tests.h"
+#include "thread_map.h"
+
+#ifdef HAVE_LIBNVME_SUPPORT
+
+enum test_encoding_mode {
+	TEST_ENCODING_NAME,
+	TEST_ENCODING_ALIAS_PMU,
+	TEST_ENCODING_EVENT_TERM,
+	TEST_ENCODING_RAW_CONFIG,
+	TEST_ENCODING_WITH_NAME_QUALIFIER,
+};
+
+static const struct test_event {
+	const char *name;
+	const char *unit;
+	double scale;
+	uint64_t config;
+} test_events[] = {
+	{
+		"smart_temperature",
+		"K",
+		1.0,
+		NVME_SMART(2, temperature),
+	},
+	{
+		"smart_data_units_read",
+		"B",
+		512000.0,
+		NVME_SMART(16, data_units_read),
+	},
+	{
+		"endurance_percent_used",
+		"",
+		1.0,
+		NVME_ENDURANCE(1, percent_used),
+	},
+	{
+		"endurance_data_units_read",
+		"B",
+		1000000000.0,
+		NVME_ENDURANCE(16, data_units_read),
+	},
+	{
+		"fdp_hbmw",
+		"B",
+		1.0,
+		NVME_FDP(16, hbmw),
+	},
+	{
+		"error_count",
+		"",
+		1.0,
+		NVME_ERROR(8, error_count),
+	},
+	{
+		"zns_nrzid",
+		"",
+		1.0,
+		NVME_ZNS(2, nrzid),
+	},
+};
+
+static int do_test(size_t i, bool with_pmu, enum test_encoding_mode mode)
+{
+	struct evlist *evlist = evlist__new();
+	struct evsel *evsel;
+	struct parse_events_error err;
+	int ret;
+	char str[128];
+	bool found = false;
+
+	if (!evlist) {
+		pr_err("evlist allocation failed\n");
+		return TEST_FAIL;
+	}
+
+	if (!with_pmu) {
+		strlcpy(str, test_events[i].name, sizeof(str));
+	} else {
+		switch (mode) {
+		case TEST_ENCODING_NAME:
+			snprintf(str, sizeof(str), "nvme_a_test_nvme_pmu/%s/",
+				 test_events[i].name);
+			break;
+		case TEST_ENCODING_ALIAS_PMU:
+			snprintf(str, sizeof(str), "nvme1234/%s/", test_events[i].name);
+			break;
+		case TEST_ENCODING_EVENT_TERM:
+			snprintf(str, sizeof(str), "nvme_a_test_nvme_pmu/event=%s/",
+				 test_events[i].name);
+			break;
+		case TEST_ENCODING_RAW_CONFIG:
+			snprintf(str, sizeof(str), "nvme_a_test_nvme_pmu/config=0x%" PRIx64 "/",
+				 test_events[i].config);
+			break;
+		case TEST_ENCODING_WITH_NAME_QUALIFIER:
+			snprintf(str, sizeof(str),
+				 "nvme_a_test_nvme_pmu/%s,name=custom_nvme_event/",
+				 test_events[i].name);
+			break;
+		default:
+			ret = TEST_FAIL;
+			goto out_put;
+		}
+	}
+
+	pr_debug("Testing '%s'\n", str);
+	parse_events_error__init(&err);
+	ret = parse_events(evlist, str, &err);
+	if (ret) {
+		pr_debug("FAILED %s:%d failed to parse event '%s', err %d\n",
+			 __FILE__, __LINE__, str, ret);
+		parse_events_error__print(&err, str);
+		ret = TEST_FAIL;
+		goto out;
+	}
+
+	ret = TEST_OK;
+	if (with_pmu ? (evlist__nr_entries(evlist) != 1)
+		     : (evlist__nr_entries(evlist) < 1)) {
+		pr_debug("FAILED %s:%d Unexpected number of events for '%s' of %d\n",
+			 __FILE__, __LINE__, str, evlist__nr_entries(evlist));
+		ret = TEST_FAIL;
+		goto out;
+	}
+
+	evlist__for_each_entry(evlist, evsel) {
+		if (!evsel->pmu || !evsel->pmu->name ||
+		    strcmp(evsel->pmu->name, "nvme_a_test_nvme_pmu"))
+			continue;
+
+		if (evsel->core.attr.config != test_events[i].config) {
+			pr_debug("FAILED %s:%d Unexpected config for '%s', %"
+				 PRIu64 " != %" PRIu64 "\n",
+				 __FILE__, __LINE__, str,
+				 (uint64_t)evsel->core.attr.config,
+				 test_events[i].config);
+			ret = TEST_FAIL;
+			goto out;
+		}
+		if (!evsel->unit || strcmp(evsel->unit, test_events[i].unit) != 0 ||
+		    evsel->scale != test_events[i].scale) {
+			pr_debug("FAILED %s:%d Unexpected unit/scale for '%s', '%s'/%g != '%s'/%g\n",
+				 __FILE__, __LINE__, str,
+				 evsel->unit ?: "(null)", evsel->scale,
+				 test_events[i].unit, test_events[i].scale);
+			ret = TEST_FAIL;
+			goto out;
+		}
+		if (mode == TEST_ENCODING_WITH_NAME_QUALIFIER &&
+		    strcmp(evsel__name(evsel), "custom_nvme_event") != 0) {
+			pr_debug("FAILED %s:%d Unexpected custom name '%s'\n",
+				 __FILE__, __LINE__, evsel__name(evsel));
+			ret = TEST_FAIL;
+			goto out;
+		}
+		found = true;
+	}
+
+	if (!found) {
+		pr_debug("FAILED %s:%d Didn't find nvme event '%s' in parsed evsels\n",
+			 __FILE__, __LINE__, str);
+		ret = TEST_FAIL;
+	}
+
+out:
+	parse_events_error__exit(&err);
+out_put:
+	evlist__put(evlist);
+	return ret;
+}
+
+static int test__nvme_pmu(bool with_pmu)
+{
+	struct perf_pmu *pmu = perf_pmus__add_test_nvme_pmu("nvme1234", "a_test_nvme_pmu");
+	int ret = TEST_OK;
+
+	if (!pmu)
+		return TEST_FAIL;
+
+	for (size_t i = 0; i < ARRAY_SIZE(test_events); i++) {
+		ret = do_test(i, with_pmu, TEST_ENCODING_NAME);
+		if (ret != TEST_OK)
+			break;
+
+		if (with_pmu) {
+			ret = do_test(i, with_pmu, TEST_ENCODING_ALIAS_PMU);
+			if (ret != TEST_OK)
+				break;
+
+			ret = do_test(i, with_pmu, TEST_ENCODING_EVENT_TERM);
+			if (ret != TEST_OK)
+				break;
+
+			ret = do_test(i, with_pmu, TEST_ENCODING_RAW_CONFIG);
+			if (ret != TEST_OK)
+				break;
+
+			ret = do_test(i, with_pmu, TEST_ENCODING_WITH_NAME_QUALIFIER);
+			if (ret != TEST_OK)
+				break;
+		}
+	}
+
+	list_del(&pmu->list);
+	perf_pmu__delete(pmu);
+	return ret;
+}
+
+static int test__nvme_pmu_invalid_terms(struct test_suite *test __maybe_unused,
+					int subtest __maybe_unused)
+{
+	static const char * const invalid_events[] = {
+		"nvme_a_test_nvme_pmu/nonexistent_event/",
+		"nvme_a_test_nvme_pmu/call-graph=fp/",
+		"nvme_a_test_nvme_pmu/config=0xffffffff/",
+		"nvme_a_test_nvme_pmu/name=only_name/",
+		"nvme_a_test_nvme_pmu/smart_temperature,error_count/",
+		"nvme_a_test_nvme_pmu/smart_temperature=2/",
+	};
+	struct perf_pmu *pmu = perf_pmus__add_test_nvme_pmu("nvme1234", "a_test_nvme_pmu");
+	int ret = TEST_OK;
+
+	if (!pmu)
+		return TEST_FAIL;
+
+	for (size_t i = 0; i < ARRAY_SIZE(invalid_events); i++) {
+		struct evlist *evlist = evlist__new();
+		struct parse_events_error err;
+		int parse_ret;
+
+		if (!evlist) {
+			ret = TEST_FAIL;
+			break;
+		}
+		parse_events_error__init(&err);
+		parse_ret = parse_events(evlist, invalid_events[i], &err);
+		if (parse_ret == 0 || list_empty(&err.list)) {
+			pr_debug("FAILED %s:%d Unexpected parse result %d for invalid event '%s'\n",
+				 __FILE__, __LINE__, parse_ret, invalid_events[i]);
+			parse_events_error__exit(&err);
+			evlist__put(evlist);
+			ret = TEST_FAIL;
+			break;
+		}
+		parse_events_error__exit(&err);
+		evlist__put(evlist);
+	}
+
+	list_del(&pmu->list);
+	perf_pmu__delete(pmu);
+	return ret;
+}
+
+static int test__nvme_pmu_open_and_enable(struct test_suite *test __maybe_unused,
+					  int subtest __maybe_unused)
+{
+	struct perf_pmu *pmu = perf_pmus__add_test_nvme_pmu("nvme1234", "a_test_nvme_pmu");
+	struct evlist *evlist = NULL;
+	struct perf_thread_map *threads = NULL;
+	struct evsel *evsel;
+	struct parse_events_error err;
+	int ret = TEST_FAIL, open_ret, devnull_fd;
+
+	if (!pmu)
+		return TEST_FAIL;
+
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+
+	parse_events_error__init(&err);
+	open_ret = parse_events(evlist, "nvme_a_test_nvme_pmu/smart_temperature/", &err);
+	parse_events_error__exit(&err);
+	if (open_ret)
+		goto out;
+
+	evsel = evlist__first(evlist);
+	threads = thread_map__new_by_tid(getpid());
+	if (!evsel || !threads)
+		goto out;
+
+	/* Sampling must be rejected with errno == EINVAL and err_thread untouched. */
+	threads->err_thread = -1;
+	evsel->core.attr.sample_period = 100;
+	errno = 0;
+	open_ret = evsel__open_per_thread(evsel, threads);
+	if (open_ret != -EINVAL || errno != EINVAL || threads->err_thread != -1) {
+		pr_debug("FAILED %s:%d Unexpected sampling open result %d errno %d err_thread %d\n",
+			 __FILE__, __LINE__, open_ret, errno, threads->err_thread);
+		goto out;
+	}
+	evsel->core.attr.sample_period = 0;
+
+	/* Missing /dev/nvme1234 must set errno == ENOENT and leave err_thread == -1. */
+	errno = 0;
+	open_ret = evsel__open_per_thread(evsel, threads);
+	if (open_ret != -ENOENT || errno != ENOENT || threads->err_thread != -1) {
+		pr_debug("FAILED %s:%d Unexpected missing-dev open result %d errno %d err_thread %d\n",
+			 __FILE__, __LINE__, open_ret, errno, threads->err_thread);
+		goto out;
+	}
+
+	/*
+	 * Character device fds reject PERF_EVENT_IOC_ENABLE/DISABLE with -ENOTTY;
+	 * verify evsel enable/disable handles NVMe evsels without ioctl errors.
+	 */
+	devnull_fd = open("/dev/null", O_RDONLY | O_CLOEXEC);
+	if (devnull_fd < 0)
+		goto out;
+	*(int *)xyarray__entry(evsel->core.fd, 0, 0) = devnull_fd;
+	evsel->disabled = true;
+
+	if (evsel__enable(evsel) != 0 || evsel->disabled) {
+		pr_debug("FAILED %s:%d evsel__enable failed\n", __FILE__, __LINE__);
+		goto out;
+	}
+	if (evsel__disable(evsel) != 0 || !evsel->disabled) {
+		pr_debug("FAILED %s:%d evsel__disable failed\n", __FILE__, __LINE__);
+		goto out;
+	}
+	if (evsel__enable_cpu(evsel, 0) != 0 || evsel__disable_cpu(evsel, 0) != 0) {
+		pr_debug("FAILED %s:%d evsel__enable_cpu/disable_cpu failed\n", __FILE__, __LINE__);
+		goto out;
+	}
+
+	/*
+	 * Verify mixed groups of NVMe and software events split cleanly rather
+	 * than leaving the software event as a non-leader PERF_FORMAT_GROUP member.
+	 */
+	evlist__for_each_entry(evlist, evsel)
+		evsel__close(evsel);
+	evlist__put(evlist);
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+
+	parse_events_error__init(&err);
+	open_ret = parse_events(evlist, "{nvme_a_test_nvme_pmu/smart_temperature/,faults}", &err);
+	parse_events_error__exit(&err);
+	if (open_ret || evlist__nr_entries(evlist) != 2) {
+		pr_debug("FAILED %s:%d Unexpected mixed group parse result %d nr %d\n",
+			 __FILE__, __LINE__, open_ret, evlist__nr_entries(evlist));
+		goto out;
+	}
+	evlist__for_each_entry(evlist, evsel) {
+		if (!evsel__is_group_leader(evsel) || evsel->core.nr_members != 1) {
+			pr_debug("FAILED %s:%d Mixed group event '%s' was not split\n",
+				 __FILE__, __LINE__, evsel__name(evsel));
+			goto out;
+		}
+	}
+
+	ret = TEST_OK;
+out:
+	if (evlist) {
+		evlist__for_each_entry(evlist, evsel)
+			evsel__close(evsel);
+		evlist__put(evlist);
+	}
+	perf_thread_map__put(threads);
+	list_del(&pmu->list);
+	perf_pmu__delete(pmu);
+	return ret;
+}
+
+static int test__nvme_pmu_without_pmu(struct test_suite *test __maybe_unused,
+				      int subtest __maybe_unused)
+{
+	return test__nvme_pmu(/*with_pmu=*/false);
+}
+
+static int test__nvme_pmu_with_pmu(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	return test__nvme_pmu(/*with_pmu=*/true);
+}
+
+#else
+
+static int test__nvme_pmu_without_pmu(struct test_suite *test __maybe_unused,
+				      int subtest __maybe_unused)
+{
+	return TEST_SKIP;
+}
+
+static int test__nvme_pmu_with_pmu(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	return TEST_SKIP;
+}
+
+static int test__nvme_pmu_invalid_terms(struct test_suite *test __maybe_unused,
+					int subtest __maybe_unused)
+{
+	return TEST_SKIP;
+}
+
+static int test__nvme_pmu_open_and_enable(struct test_suite *test __maybe_unused,
+					  int subtest __maybe_unused)
+{
+	return TEST_SKIP;
+}
+
+#endif
+
+static struct test_case tests__nvme_pmu[] = {
+	TEST_CASE_REASON("Parsing without PMU name", nvme_pmu_without_pmu, "not compiled in"),
+	TEST_CASE_REASON("Parsing with PMU name", nvme_pmu_with_pmu, "not compiled in"),
+	TEST_CASE_REASON("Rejecting invalid event terms", nvme_pmu_invalid_terms,
+			 "not compiled in"),
+	TEST_CASE_REASON("Open error handling and enable/disable", nvme_pmu_open_and_enable,
+			 "not compiled in"),
+	{	.name = NULL, }
+};
+
+struct test_suite suite__nvme_pmu = {
+	.desc = "NVMe PMU",
+	.test_cases = tests__nvme_pmu,
+};
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index 1cef7de18183..de22d62ab571 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -135,6 +135,7 @@ DECLARE_SUITE(syscall_openat_tp_fields);
 DECLARE_SUITE(pmu);
 DECLARE_SUITE(pmu_events);
 DECLARE_SUITE(hwmon_pmu);
+DECLARE_SUITE(nvme_pmu);
 DECLARE_SUITE(tool_pmu);
 DECLARE_SUITE(attr);
 DECLARE_SUITE(dso_data);
diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
index a831e4f81606..3b48d11df081 100644
--- a/tools/perf/util/pmus.c
+++ b/tools/perf/util/pmus.c
@@ -948,6 +948,11 @@ struct perf_pmu *perf_pmus__add_test_hwmon_pmu(const char *hwmon_dir,
 	return hwmon_pmu__new(&other_pmus, hwmon_dir, sysfs_name, name);
 }
 
+struct perf_pmu *perf_pmus__add_test_nvme_pmu(const char *sysfs_name, const char *name)
+{
+	return nvme_pmu__new(&other_pmus, sysfs_name, name);
+}
+
 struct perf_pmu *perf_pmus__fake_pmu(void)
 {
 	static struct perf_pmu fake = {
diff --git a/tools/perf/util/pmus.h b/tools/perf/util/pmus.h
index 0d55edb3f2fc..2045d4cf44d1 100644
--- a/tools/perf/util/pmus.h
+++ b/tools/perf/util/pmus.h
@@ -37,6 +37,7 @@ struct perf_pmu *perf_pmus__add_test_pmu(int test_sysfs_dirfd, const char *name)
 struct perf_pmu *perf_pmus__add_test_hwmon_pmu(const char *hwmon_dir,
 					       const char *sysfs_name,
 					       const char *name);
+struct perf_pmu *perf_pmus__add_test_nvme_pmu(const char *sysfs_name, const char *name);
 struct perf_pmu *perf_pmus__fake_pmu(void);
 struct perf_pmu *perf_pmus__find_core_pmu(void);
 
-- 
2.56.1.987.g2ec0ab4260-goog

