Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336222;
	b=DiHS2fHxCH3Z0u6cjL4EOIXbqDYQcP6R95bq/4HyziOi5X7kd0DQzAR6SjpLQS1wfTWV
	 cAlKYL/zyVGKC1iFKCagvxGTTkw4VO0Rq6xTxMd/RAprAadbHE4+0zFCohitZWzO7sCeQ
	 08Qs5jVfC1SGJzdOmCUZ7CABjjuUsvo1tqFFAVTYdJAUXtb3mQlbkuzxm2WMWPZM+7cjc
	 Cpl20YmpNLCYsWqQys5Y8XMu5eMaN8l2ABuTbwxBuAKYcBkuMMYPovEGRaRYZOGR27Ywd
	 6uH2G6hQCu1P0d9kSVhceTnq+TEpEZlnii4KQ7VhJJEEa6wNqFY7xO1cQOVTdhoSLVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=twh4ileIL3LHQWRRBM8UzqVjtyfTFkdQBSafAk1YdzY=;
	b=2BdXhPuA7nL0gaAG/FY3PFvlNHDMlZhjLk8Jjpu96ub1VTH+6HUQ4Yci2iwBqnsLwbCq
	 Y3knd/Wg+91tScEBVkowz3BSTfuAX6psg/43dueO/GPzP4hN3cXm6PQ1baUhryBjNARcd
	 clBfW5oGnTpo7P9kDw9W/O8r4A0i93KZsygf/Rz6jRS5QebjAiK4iS/UqnZdXa9At/xGS
	 23QtFunPDYC/etyUzNCpCNlgV5TRnrDvdX/aK+rORb74X4CrUiOH+ze0+MM5i68L3pgjL
	 vSRpaibD6BluH0VOaaMp9zyqUysm6bRdHtXDS9yxMS8Uuvw4nNIf8vnHJqMb0xg6gsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CcC66TcN;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5B1606A32C
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 22:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D5B1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CcC66TcN
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387504b29bfso661170eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 14:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796336221; x=1796941021; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=twh4ileIL3LHQWRRBM8UzqVjtyfTFkdQBSafAk1YdzY=;
        b=CcC66TcN2RPI/1n/retTa/+rkAYVsw0Yua5kXs3n7xthg2QFBWq/yEuUUtm2ZZEwjk
         I1R0u+w4LL7rbiklmRVlmTygNtwyCPegUe+YdehsjVfKn2S5GfOeG3yR5dfO/fi0PB4t
         RLxTXFi23yq5f1H/DM3BmqqxSQ4JI0p9nlq/GULvdQM2itiGZ2lXcXSpfMN58/vXSkrc
         lzTc4bt510TLoCaFE5MfZDVIxG7MsSV4gCwcTG88GEguVMGbBYCp7PHRmhac1/oIAooL
         15CYw6cVsD4Ksm9O7g1c4qgIrtliOmH9/3I/BLYKXuXXRz10TU3wckiHHFOYDTF7e4oy
         dE3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336221; x=1796941021;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=twh4ileIL3LHQWRRBM8UzqVjtyfTFkdQBSafAk1YdzY=;
        b=OuIKNshZYx671t7QV8UbqYe5lyo9sQ8Lv1CFM2I/+ajNC2+A73tT9mjPL+txcDnufU
         srAurOs6C1vS1wOvKkXaVuH/c1UdFeNyd81UWoX/rXU3nVXp3jSBZ4T90diS3VwcuMQn
         XEUyeGTWf3YGAb+DDLqrme7ITx9uTm4zJKGJsfSV95nPRANOYHUCamviHkT4TJXVf19W
         ERnDBCyqfyUuddVy7mkpUBZlMG6BBw74TCvJ08lR0Gqeprc/kK6qrm9b4ZIX7zYFVCq4
         xb2mk3FxaNf0B/vEg1dgDkbwa34l/XEId5OBwk+wjumGJjqeAZPx5/IcPHhfGICuqwv4
         mI5Q==
X-Forwarded-Encrypted: i=1; AL+hErHqW839Jy6bgs4Sviv2x4EYODki43v9RvuHuJ93fGUZ3CDxqqtgRIGReIgmjtDNGtPTkUzGuyrEhVRvPj15xOI/@vger.kernel.org
X-Gm-Message-State: APuU4Z90EsJW0QUSvGI0FcEoane5BOZmlk+n+YBs07zxTquB7dQ4zni1
	zro/krVdnfbf6ksmsD1txcmMZprYtnmUjGPIqRSkZUMY3LHtsdWcbfFSZE0D7Qzsy44wWJSMnqt
	MkH3MVVRq0g==
X-Received: from dlar19-n1.prod.google.com ([2002:a05:701b:21d3:10b0:163:a42e:b837])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b1d4:20b0:184:5f2e:aa52
 with SMTP id a92af1059eb24-1b5d70fe4a7mr225791c88.16.1796336220888; Thu, 03
 Dec 2026 14:17:00 -0800 (PST)
Date: Thu,  3 Dec 2026 14:16:56 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203221656.1581722-1-irogers@google.com>
Subject: [PATCH] libperf evlist: Update group leader and nr_members in perf_evlist__remove()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: Thomas Falcon <thomas.falcon@intel.com>, TAKANO Mitsuhiro <takano32@gmail.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

perf_evlist__remove() deletes the evsel from evlist->entries via
list_del_init() without updating group leadership or member counts:

1. If the removed evsel is a group leader, remaining members in the
   evlist keep a dangling leader pointer to the detached evsel whose
   list_head now points to itself. Subsequent group walks such as
   for_each_group_evsel() in evsel__group_desc() then spin in an
   infinite loop.

   This can be triggered directly on hybrid x86 systems (for example,
   with cpu_core on CPUs 0-15 and cpu_atom on CPUs 16-27):

     $ perf stat -C 0 -e '{cycles,duration_time}' -- true

   The parser regroups this into '{cpu_atom/cycles/,duration_time},
   cpu_core/cycles/', __perf_evlist__propagate_maps() removes
   cpu_atom/cycles/ because its CPU intersection with -C 0 is empty,
   leaving duration_time->core.leader pointing to the removed
   cpu_atom/cycles/, and evlist__check_cpu_maps() hangs forever in
   evsel__group_desc().

2. If the removed evsel is a non-leader group member, its leader's
   nr_members is never decremented, leaving stale group sizes.

Update perf_evlist__remove() to promote the first remaining group member
to leader (reparenting all remaining members and updating nr_members)
when removing a group leader, decrement leader->nr_members when removing
a non-leader member, and reset the removed evsel's leader and nr_members.

Add unit tests in tools/lib/perf/tests/test-evlist.c covering direct
removal and empty-CPU map propagation removal for both group leaders and
group members.

Fixes: 811082e4b668 ("perf parse-events: Support user CPUs mixed with threads/processes")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/lib/perf/evlist.c            |  23 ++++++
 tools/lib/perf/tests/test-evlist.c | 112 +++++++++++++++++++++++++++++
 2 files changed, 135 insertions(+)

diff --git a/tools/lib/perf/evlist.c b/tools/lib/perf/evlist.c
index c1c5b0684eed..65a88e6d767e 100644
--- a/tools/lib/perf/evlist.c
+++ b/tools/lib/perf/evlist.c
@@ -188,8 +188,31 @@ void perf_evlist__add(struct perf_evlist *evlist,
 void perf_evlist__remove(struct perf_evlist *evlist,
 			 struct perf_evsel *evsel)
 {
+	struct perf_evsel *pos;
+
 	list_del_init(&evsel->node);
 	evlist->nr_entries -= 1;
+
+	if (evsel->leader == evsel) {
+		struct perf_evsel *new_leader = NULL;
+		int nr_members = 0;
+
+		perf_evlist__for_each_evsel(evlist, pos) {
+			if (pos->leader == evsel) {
+				if (!new_leader)
+					new_leader = pos;
+				pos->leader = new_leader;
+				nr_members++;
+			}
+		}
+		if (new_leader)
+			new_leader->nr_members = nr_members;
+	} else if (evsel->leader) {
+		if (evsel->leader->nr_members > 0)
+			evsel->leader->nr_members--;
+	}
+	evsel->leader = evsel;
+	evsel->nr_members = 0;
 }
 
 struct perf_evlist *perf_evlist__new(void)
diff --git a/tools/lib/perf/tests/test-evlist.c b/tools/lib/perf/tests/test-evlist.c
index 10f70cb41ff1..2b8de4767ba4 100644
--- a/tools/lib/perf/tests/test-evlist.c
+++ b/tools/lib/perf/tests/test-evlist.c
@@ -20,6 +20,7 @@
 #include <internal/tests.h>
 #include <api/fs/fs.h>
 #include "tests.h"
+#include <internal/evlist.h>
 #include <internal/evsel.h>
 
 #define EVENT_NUM 15
@@ -571,6 +572,116 @@ static int test_stat_multiplexing(void)
 	return 0;
 }
 
+static int test_remove_group_leader(void)
+{
+	struct perf_cpu_map *cpus;
+	struct perf_evlist *evlist;
+	struct perf_evsel *e1, *e2, *e3, *evsel;
+	struct perf_event_attr attr = {
+		.type	= PERF_TYPE_SOFTWARE,
+		.config	= PERF_COUNT_SW_TASK_CLOCK,
+	};
+	int count;
+
+	/* 1. Direct removal of a member and then the leader. */
+	evlist = perf_evlist__new();
+	__T("failed to create evlist", evlist);
+
+	e1 = perf_evsel__new(&attr);
+	e2 = perf_evsel__new(&attr);
+	e3 = perf_evsel__new(&attr);
+	__T("failed to create evsels", e1 && e2 && e3);
+
+	perf_evlist__add(evlist, e1);
+	perf_evlist__add(evlist, e2);
+	perf_evlist__add(evlist, e3);
+	perf_evlist__set_leader(evlist);
+	__T("wrong initial group size", e1->nr_members == 3);
+
+	perf_evlist__remove(evlist, e2);
+	__T("removed member leader not reset", e2->leader == e2 && e2->nr_members == 0);
+	__T("leader nr_members not decremented", e1->leader == e1 && e1->nr_members == 2);
+	__T("remaining member leader changed", e3->leader == e1);
+	perf_evsel__delete(e2);
+
+	perf_evlist__remove(evlist, e1);
+	__T("removed leader not reset", e1->leader == e1 && e1->nr_members == 0);
+	__T("remaining member not promoted", e3->leader == e3 && e3->nr_members == 1);
+	perf_evsel__delete(e1);
+
+	perf_evlist__delete(evlist);
+
+	/* 2. Leader removal via empty CPU map intersection in propagate_maps. */
+	evlist = perf_evlist__new();
+	__T("failed to create evlist", evlist);
+
+	e1 = perf_evsel__new(&attr);
+	e2 = perf_evsel__new(&attr);
+	e3 = perf_evsel__new(&attr);
+	__T("failed to create evsels", e1 && e2 && e3);
+
+	e1->pmu_cpus = perf_cpu_map__new("1");
+	e2->pmu_cpus = perf_cpu_map__new("0");
+	e3->pmu_cpus = perf_cpu_map__new("0");
+	cpus = perf_cpu_map__new("0");
+	__T("failed to create cpu maps", e1->pmu_cpus && e2->pmu_cpus && e3->pmu_cpus && cpus);
+
+	perf_evlist__add(evlist, e1);
+	perf_evlist__add(evlist, e2);
+	perf_evlist__add(evlist, e3);
+	perf_evlist__set_leader(evlist);
+
+	evlist->has_user_cpus = true;
+	perf_evlist__set_maps(evlist, cpus, NULL);
+
+	count = 0;
+	perf_evlist__for_each_evsel(evlist, evsel) {
+		__T("dangling leader pointer", evsel->leader != e1);
+		count++;
+	}
+	__T("wrong evlist entry count", count == 2);
+	__T("removed leader not reset", e1->leader == e1 && e1->nr_members == 0);
+	__T("new leader not promoted", e2->leader == e2 && e2->nr_members == 2 && e2->idx == 0);
+	__T("member not reparented", e3->leader == e2 && e3->idx == 1);
+
+	perf_evsel__delete(e1);
+	perf_evlist__delete(evlist);
+	perf_cpu_map__put(cpus);
+
+	/* 3. Member removal via empty CPU map intersection in propagate_maps. */
+	evlist = perf_evlist__new();
+	__T("failed to create evlist", evlist);
+
+	e1 = perf_evsel__new(&attr);
+	e2 = perf_evsel__new(&attr);
+	__T("failed to create evsels", e1 && e2);
+
+	e1->pmu_cpus = perf_cpu_map__new("0");
+	e2->pmu_cpus = perf_cpu_map__new("1");
+	cpus = perf_cpu_map__new("0");
+	__T("failed to create cpu maps", e1->pmu_cpus && e2->pmu_cpus && cpus);
+
+	perf_evlist__add(evlist, e1);
+	perf_evlist__add(evlist, e2);
+	perf_evlist__set_leader(evlist);
+
+	evlist->has_user_cpus = true;
+	perf_evlist__set_maps(evlist, cpus, NULL);
+
+	count = 0;
+	perf_evlist__for_each_evsel(evlist, evsel)
+		count++;
+	__T("wrong evlist entry count", count == 1);
+	__T("leader nr_members not decremented", e1->leader == e1 && e1->nr_members == 1);
+	__T("removed member not reset", e2->leader == e2 && e2->nr_members == 0);
+
+	perf_evsel__delete(e2);
+	perf_evlist__delete(evlist);
+	perf_cpu_map__put(cpus);
+
+	return 0;
+}
+
 int test_evlist(int argc, char **argv)
 {
 	__T_START;
@@ -583,6 +694,7 @@ int test_evlist(int argc, char **argv)
 	test_mmap_thread();
 	test_mmap_cpus();
 	test_stat_multiplexing();
+	test_remove_group_leader();
 
 	__T_END;
 	return tests_failed == 0 ? 0 : -1;
-- 
2.56.1.915.g69d5ec7298-goog

