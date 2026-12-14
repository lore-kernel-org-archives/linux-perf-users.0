Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215567;
	b=OrjCF6CBEIlGkbrCcXVZdNUyzZw33eLMLJlu9OWuGUzvz7psN6XDmL5xkkejTQwF9yKr
	 VaXwDQhNa7+zn9pzblF3nsIJ81Br9RvLQXk72G9jjWsUCGmS+QSvjBtv6Qd1s3ymUbxbn
	 BeaO1BZ4P3LBdaOw14RzMJMeSw3aoleOfDSSkUOHnTesHvCCdR2A4ou6pWLXH/zebIbf9
	 SohFYqd801i/9Hg6zRSJYI5E6OAmesJZcnTT5ha0CQ8zN8zyFCAjkQxpLb2ZCzIAfOugy
	 qUsp3iFW7mhPnhpqBntcU2rmJE0Nqd9zIy2o52PS0M2i8pbS326b5Cqs9V1qggmPznw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215567;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xhDVPKPhQ635MC4cguDy3GePH2Fro9TLi9PePxGQHa8=;
	b=r5+nw3e073jFRs4imUM6aq35WPhhr+XgqydN7f4xC6v9enYxXhTi2qLGZR0kXIh9yvaT
	 W6arXA71ZQd6K1t2jhnPLkbzjHpeBtITbrV6qdGh3l+/1FgaMepb5sO6MAeQVVeEHGz0N
	 yDpF45M55MyZ12gX1BtUG2ySRHHNezr1NWpE8OJuFd7Xb3MJYG5h9N7l95ImVEuaYR6Wr
	 sCSszj+Ax5+MhNFWV0u8ZOMZZ3y+0UFcJgxY1gtcRAU/Vqqrf3BtGrDnB1b/smAT8bMzr
	 Zx+tje6wIHiMax/Uw05wcxTUl5VcSzrOk+lcJHqii5ssI7jeICSr29NXeG3GDtY/Nrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GQj+9Sqz;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C9F606A31D;
	Mon, 14 Dec 2026 02:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GQj+9Sqz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797215557; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xhDVPKPhQ635MC4cguDy3GePH2Fro9TLi9PePxGQHa8=;
	b=GQj+9SqzPXwkVhvBT3vJly3y3qCCap9uJLnI98Rvd3qtZffk8HpKwGkbTfJKifuKqiCCrED1y99PXzvzQivRRv3z/w/fJngjRKw9ibedZcxFFAtnmcmc18vtXwfJeaWpmHur0cqF9cNdkVKAkktEMXtC28pEzaQkQ5nSqLWmMEk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R431e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XH3H5S5_1797215544;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XH3H5S5_1797215544 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 10:32:35 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org
Cc: mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	alexander.deucher@amd.com,
	akpm@linux-foundation.org,
	thomas.falcon@intel.com,
	tmricht@linux.ibm.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] perf: Retry unsupported implicit guest filtering
Date: Mon, 14 Dec 2026 10:32:22 +0800
Message-ID: <20261214023222.613168-1-jiangtianfeng@linux.alibaba.com>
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

When a PMU does not support guest exclusion, the PMU feature probe sets
missing_features.exclude_guest and evsel__disable_missing_features()
clears exclude_guest and exclude_host. However,
evsel__detect_missing_features() does not check this flag, so an affected
event can fail with EINVAL without using the existing fallback.

Check the PMU flag in the retry condition and clear only implicit
host/guest exclusions. The cleared attributes bound the fallback to one
retry. Preserve explicit :G/:H/:GH requests even when another missing
feature triggers the retry, so fallback cannot silently change the
requested measurement scope.

Keep exclude_GH tied to explicit event modifiers so implicit GH defaults
combined with other modifiers cannot suppress the fallback.

Qoder, an AI coding assistant, identified the missing retry and helped
prepare and validate this fix.

Fixes: 3b193a57baf1 ("perf tools: Detect missing kernel features properly")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 tools/perf/tests/parse-events.c | 109 ++++++++++++++++++++++++++++++--
 tools/perf/util/evsel.c         |   8 ++-
 tools/perf/util/parse-events.c  |   2 +-
 3 files changed, 113 insertions(+), 6 deletions(-)

diff --git a/tools/perf/tests/parse-events.c b/tools/perf/tests/parse-events.c
index 5f6f95c8a5b4..4b1ecbfb8d09 100644
--- a/tools/perf/tests/parse-events.c
+++ b/tools/perf/tests/parse-events.c
@@ -5,6 +5,7 @@
 #include "evlist.h"
 #include <api/fs/fs.h>
 #include "tests.h"
+#include "util.h"
 #include "debug.h"
 #include "pmu.h"
 #include "pmus.h"
@@ -400,6 +401,7 @@ static int test__checkevent_exclude_host_modifier(struct evlist *evlist)
 	evlist__for_each_entry(evlist, evsel) {
 		TEST_ASSERT_EVSEL("wrong exclude guest", !evsel->core.attr.exclude_guest, evsel);
 		TEST_ASSERT_EVSEL("wrong exclude host", evsel->core.attr.exclude_host, evsel);
+		TEST_ASSERT_EVSEL("wrong exclude_GH", evsel->exclude_GH, evsel);
 	}
 	return test__checkevent_symbolic_name(evlist);
 }
@@ -415,10 +417,44 @@ static int test__checkevent_exclude_guest_modifier(struct evlist *evlist)
 	evlist__for_each_entry(evlist, evsel) {
 		TEST_ASSERT_EVSEL("wrong exclude guest", evsel->core.attr.exclude_guest, evsel);
 		TEST_ASSERT_EVSEL("wrong exclude host", !evsel->core.attr.exclude_host, evsel);
+		TEST_ASSERT_EVSEL("wrong exclude_GH", evsel->exclude_GH, evsel);
 	}
 	return test__checkevent_symbolic_name(evlist);
 }
 
+static int test__implicit_gh(struct evlist *evlist)
+{
+	struct evsel *evsel = evlist__first(evlist);
+
+	TEST_ASSERT_EVSEL("wrong implicit exclude_GH", !evsel->exclude_GH, evsel);
+	TEST_ASSERT_EVSEL("wrong implicit exclude guest",
+			  !evsel->core.attr.exclude_guest, evsel);
+	TEST_ASSERT_EVSEL("wrong implicit exclude host",
+			  evsel->core.attr.exclude_host, evsel);
+	return test__checkevent_symbolic_name(evlist);
+}
+
+static int test__group_implicit_gh(struct evlist *evlist)
+{
+	struct evsel *evsel;
+
+	TEST_ASSERT_EVLIST("wrong number of entries",
+			   evlist__nr_entries(evlist) == (2 * num_core_entries(evlist)),
+			   evlist);
+	TEST_ASSERT_EVLIST("wrong number of groups",
+			   evlist__nr_groups(evlist) == num_core_entries(evlist),
+			   evlist);
+
+	evlist__for_each_entry(evlist, evsel) {
+		TEST_ASSERT_EVSEL("wrong implicit exclude_GH", !evsel->exclude_GH, evsel);
+		TEST_ASSERT_EVSEL("wrong implicit exclude guest",
+				  !evsel->core.attr.exclude_guest, evsel);
+		TEST_ASSERT_EVSEL("wrong implicit exclude host",
+				  evsel->core.attr.exclude_host, evsel);
+	}
+	return TEST_OK;
+}
+
 static int test__checkevent_symbolic_alias_modifier(struct evlist *evlist)
 {
 	struct evsel *evsel = evlist__first(evlist);
@@ -1283,6 +1319,16 @@ static int test__group5(struct evlist *evlist __maybe_unused)
 	return TEST_OK;
 }
 
+static int test__explicit_gh_evlist(struct evlist *evlist)
+{
+	struct evsel *evsel;
+
+	evlist__for_each_entry(evlist, evsel) {
+		TEST_ASSERT_EVSEL("wrong exclude_GH", evsel->exclude_GH, evsel);
+	}
+	return TEST_OK;
+}
+
 static int test__group_gh1(struct evlist *evlist)
 {
 	struct evsel *evsel = NULL, *leader;
@@ -1325,7 +1371,7 @@ static int test__group_gh1(struct evlist *evlist)
 		TEST_ASSERT_EVSEL("wrong leader", evsel__has_leader(evsel, leader), evsel);
 		TEST_ASSERT_EVSEL("wrong group_idx", evsel__group_idx(evsel) == 1, evsel);
 	}
-	return TEST_OK;
+	return test__explicit_gh_evlist(evlist);
 }
 
 static int test__group_gh2(struct evlist *evlist)
@@ -1370,7 +1416,7 @@ static int test__group_gh2(struct evlist *evlist)
 		TEST_ASSERT_EVSEL("wrong leader", evsel__has_leader(evsel, leader), evsel);
 		TEST_ASSERT_EVSEL("wrong group_idx", evsel__group_idx(evsel) == 1, evsel);
 	}
-	return TEST_OK;
+	return test__explicit_gh_evlist(evlist);
 }
 
 static int test__group_gh3(struct evlist *evlist)
@@ -1415,7 +1461,7 @@ static int test__group_gh3(struct evlist *evlist)
 		TEST_ASSERT_EVSEL("wrong leader", evsel__has_leader(evsel, leader), evsel);
 		TEST_ASSERT_EVSEL("wrong group_idx", evsel__group_idx(evsel) == 1, evsel);
 	}
-	return TEST_OK;
+	return test__explicit_gh_evlist(evlist);
 }
 
 static int test__group_gh4(struct evlist *evlist)
@@ -1460,7 +1506,7 @@ static int test__group_gh4(struct evlist *evlist)
 		TEST_ASSERT_EVSEL("wrong leader", evsel__has_leader(evsel, leader), evsel);
 		TEST_ASSERT_EVSEL("wrong group_idx", evsel__group_idx(evsel) == 1, evsel);
 	}
-	return TEST_OK;
+	return test__explicit_gh_evlist(evlist);
 }
 
 static int test__leader_sample1(struct evlist *evlist)
@@ -1972,6 +2018,7 @@ struct evlist_test {
 	const char *name;
 	bool (*valid)(void);
 	int (*check)(struct evlist *evlist);
+	bool implicit_gh;
 };
 
 static const struct evlist_test test__events[] = {
@@ -2532,6 +2579,43 @@ static const struct evlist_test test__events_pmu[] = {
 	},
 };
 
+static const struct evlist_test test__gh_events[] = {
+	{
+		.name = "instructions:u",
+		.check = test__implicit_gh,
+		.implicit_gh = true,
+	},
+	{
+		.name = "{cpu-cycles,instructions}:u",
+		.check = test__group_implicit_gh,
+		.implicit_gh = true,
+	},
+	{
+		.name = "instructions:G",
+		.check = test__checkevent_exclude_host_modifier,
+	},
+	{
+		.name = "instructions:H",
+		.check = test__checkevent_exclude_guest_modifier,
+	},
+	{
+		.name = "{cpu-cycles,cache-misses:G}:H",
+		.check = test__group_gh1,
+	},
+	{
+		.name = "{cpu-cycles,cache-misses:H}:G",
+		.check = test__group_gh2,
+	},
+	{
+		.name = "{cpu-cycles:G,cache-misses:H}:u",
+		.check = test__group_gh3,
+	},
+	{
+		.name = "{cpu-cycles:G,cache-misses:H}:uG",
+		.check = test__group_gh4,
+	},
+};
+
 struct terms_test {
 	const char *str;
 	int (*check)(struct parse_events_terms *terms);
@@ -2548,6 +2632,9 @@ static int test_event(const struct evlist_test *e)
 {
 	struct parse_events_error err;
 	struct evlist *evlist;
+	bool saved_exclude_gh = exclude_GH_default;
+	bool saved_perf_host = perf_host;
+	bool saved_perf_guest = perf_guest;
 	int ret;
 
 	if (e->valid && !e->valid()) {
@@ -2561,6 +2648,11 @@ static int test_event(const struct evlist_test *e)
 		return TEST_FAIL;
 	}
 	parse_events_error__init(&err);
+	if (e->implicit_gh) {
+		exclude_GH_default = true;
+		perf_host = false;
+		perf_guest = true;
+	}
 	ret = __parse_events(evlist, e->name, /*pmu_filter=*/NULL,
 			     /*cputype_filter=*/false, &err, /*fake_pmu=*/false,
 			     /*warn_if_reordered=*/true,
@@ -2576,6 +2668,9 @@ static int test_event(const struct evlist_test *e)
 	}
 	parse_events_error__exit(&err);
 	evlist__put(evlist);
+	exclude_GH_default = saved_exclude_gh;
+	perf_host = saved_perf_host;
+	perf_guest = saved_perf_guest;
 
 	return ret;
 }
@@ -2655,6 +2750,11 @@ static int test__events2(struct test_suite *test __maybe_unused, int subtest __m
 	return test_events(test__events, ARRAY_SIZE(test__events));
 }
 
+static int test__gh_modifiers(struct test_suite *test __maybe_unused, int subtest __maybe_unused)
+{
+	return test_events(test__gh_events, ARRAY_SIZE(test__gh_events));
+}
+
 static int test_term(const struct terms_test *t)
 {
 	struct parse_events_terms terms;
@@ -2952,6 +3052,7 @@ static struct test_case tests__parse_events[] = {
 			 "no aliases in sysfs"),
 	TEST_CASE("Parsing of aliased events", pmu_events_alias2),
 	TEST_CASE("Parsing of terms (event modifiers)", terms2),
+	TEST_CASE("Parsing of implicit and explicit GH modifiers", gh_modifiers),
 	{	.name = NULL, }
 };
 
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index d060fca8090f..bed592791268 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -2572,7 +2572,8 @@ static void evsel__disable_missing_features(struct evsel *evsel)
 		evsel->open_flags &= ~(unsigned long)PERF_FLAG_FD_CLOEXEC;
 	if (perf_missing_features.mmap2)
 		evsel->core.attr.mmap2 = 0;
-	if (evsel->pmu && evsel->pmu->missing_features.exclude_guest)
+	if (!evsel->exclude_GH && evsel->pmu &&
+	    evsel->pmu->missing_features.exclude_guest)
 		evsel->core.attr.exclude_guest = evsel->core.attr.exclude_host = 0;
 	if (perf_missing_features.lbr_flags)
 		evsel->core.attr.branch_sample_type &= ~(PERF_SAMPLE_BRANCH_NO_FLAGS |
@@ -2943,6 +2944,11 @@ static bool evsel__detect_missing_features(struct evsel *evsel, struct perf_cpu
 	errno = old_errno;
 
 check:
+	if ((evsel->core.attr.exclude_guest || evsel->core.attr.exclude_host) &&
+	    !evsel->exclude_GH && evsel->pmu &&
+	    evsel->pmu->missing_features.exclude_guest)
+		return true;
+
 	if ((evsel->core.attr.defer_callchain || evsel->core.attr.defer_output) &&
 	    perf_missing_features.defer_callchain)
 		return true;
diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index f3ba70d4f76b..ab8e79b3197b 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -1815,7 +1815,7 @@ static int parse_events__modifier_list(struct parse_events_state *parse_state,
 		int eH = group ? evsel->core.attr.exclude_host : 0;
 		int eG = group ? evsel->core.attr.exclude_guest : 0;
 		int exclude = eu | ek | eh;
-		int exclude_GH = eG | eH;
+		int exclude_GH = evsel->exclude_GH;
 
 		if (mod.user) {
 			if (!exclude)

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.47.3

