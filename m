Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796347038;
	b=mUN/LuKGt6xJ/3tHiRqAiLDne+C05nRyLnOM2w+nlnY31TuKEjZooL3fEjVFYsl6D8Pt
	 hgWCi6PZ2Y4DYsiTSVF0eIs3n8SKI34Q13Lf61B8Rclh5DxZQEOPp/vSpIjI7E4VYaDKO
	 c2j6dbC+4b+TdDs2ybVtZO2KsgNn0rMBAP9Fpct1jugJkfSe3+CB+zDNrIg+qikw2RbYU
	 xE78ubOrihOMyeh+3qzs+n6M3tojb1+FXwDudQvI4keR6UiKJttBGL1ZhnSbj5H2Afh3K
	 AYGyDbeMrR/OAmS0qkgpqg2vXMculQ8ZTcIxQPExk8qdgaYaMZw4XD86BJNWXGt3KPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=af1kaO80YfHd46lClZ8d6uDGEaMU5toGDsbi17R56nk=;
	b=Xbgv5elq2VYIB3ar2/TGKIzmdQzoYQYbC3Cvf1PETJrJ9QPL1piusl/dGludEQX3Q7I4
	 rjNblwgviRtOBPkzFpdVPQvWc/sVPgUwk3IEAK3TbUT303fzsIDRi2GRqgA5ZkLmsq3Ha
	 AaWZk57IVY/t547iIcEg+iBqPQpPwJoxaaub3CRX7iPngQypNuXFiUyx9hMBqyaTK6qlA
	 wPWY5xwl6xkNHa2/mJ5aO7t+J4SAw+yCl2F5zve39Ophrjmgek6QeY+bYn59sfXfCfWG1
	 ixLqAAVH/c16qEoyzOe7RdHTliR0CoM82rpNmEZtMXxjmZfHV5wDQdVb5XCf8LCDsbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lf9qHSyB;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7BD4606A337
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7BD4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lf9qHSyB
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5b37993ecso1882085c88.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 17:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796347037; x=1796951837; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=af1kaO80YfHd46lClZ8d6uDGEaMU5toGDsbi17R56nk=;
        b=lf9qHSyB50cPWwTUfb3wBIj4PmN7DKFkoNhvAcsvt6dH8ppf/9sC/5ak6LwFL6tbMu
         ZomsxCLjSKBlldM+5QZCqfRhPubv+rYu1qAZc/C8rRqBkE6P0OAqSrF0vps/p9TVvX/L
         APSTsELJmgt9pqo7QcwxxX5z94MUAU0od+4yvLQwe4GV1IUMNre+Rc4FPiNVmcB3BeON
         W/ODlpOqjuTFCvtqRZPZFgtEXPilD83v8k4EDOIjHWKLVdIvqArAX7UmogYxuiSGAA4I
         dFULeNHFIb3UhYyttE8SEDWvWY76vEjLbm82fOotBfkS/5gLUiVBz6mjKpsC9MuxQlK3
         8MUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796347037; x=1796951837;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=af1kaO80YfHd46lClZ8d6uDGEaMU5toGDsbi17R56nk=;
        b=rXM2PLVxuT/rfA8gxj+QORcydk1SuiallEVDqLBLONpgnwLDnAkJLBHJwu62eVP3Yz
         BZaaQMYM8oQYY+6F+irH4qF3oWVNigvfeu6+U3Dnjr89SfdjBwJn6ooG2j9CJm0/uoNd
         Fl1GNZIj7slmQ7WHyrVA2SC9/D57bS0Zx2GUdEXQGSI477fMq7JkvzFk1bc0HLrWi/dm
         bRi8QFU8e7xLLzqyUFi/b3YWOuzdIxYX2mpf0kRg+f5c84YeDXy0fgmss9+Hpuh4TmCB
         +HhujuYtIsql/aC8f7HPVN8Go9prOfds40JqwgbHLNuLatYDQhwjGu/ma6ckN8a8a0RR
         5RrQ==
X-Forwarded-Encrypted: i=1; AL+hErH7J2hn/RWjdsFL7jSwu9wxD5mSRDNT/a6iI4JKASu5wrP5alfMQb2xyuXydtBsZHEmUwjCkJFcl6tne/unGDgm@vger.kernel.org
X-Gm-Message-State: APuU4Z9v4Q9Rfx6lCi17YlfYgw+3x1z678V8ETKszi1lXBf8clUNwWym
	SNNSatogYoqKoUesiOKaf3udbbNry/H29dowYzgYC/hSZ6lrUDFl6+bFbqoOei8FbmWrQLSTQAW
	+NOav4cot2A==
X-Received: from dlbur21-n1.prod.google.com ([2002:a05:7022:ea55:10b0:1b5:ce69:6bfd])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:451b:20b0:1ae:e0f5:2cdd
 with SMTP id a92af1059eb24-1b5d70fbfaamr598697c88.28.1796347036636; Thu, 03
 Dec 2026 17:17:16 -0800 (PST)
Date: Thu,  3 Dec 2026 17:17:14 -0800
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
Message-ID: <20261204011714.1956940-1-irogers@google.com>
Subject: [PATCH v2] libperf evlist: Update group leader and nr_members in perf_evlist__remove()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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

Update perf_evlist__remove() to dissolve the group (making each
remaining member its own leader with nr_members = 0) when removing a
group leader, decrement leader->nr_members when removing a non-leader
member, and reset the removed evsel's leader and nr_members. Dissolving
rather than promoting a remaining member avoids promoting a
non-perf_event_open PMU event (such as duration_time or user_time in
'{cycles,duration_time,task-clock}') to be the leader of kernel or
software events, and avoids losing leader-only metadata such as
group_name.

Add unit tests in tools/lib/perf/tests/test-evlist.c covering direct
removal and empty-CPU map propagation removal for both group leaders and
group members.

Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platform")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Changes in v2:
- Dissolve the group (setting each remaining member's leader = self and
  nr_members = 0) instead of promoting the first remaining member to
  leader, avoiding promotion of non-perf_event_open tool PMU events to
  leader of kernel/software events and avoiding lost group_name metadata
  (Sashiko).
- Update Fixes: tag to f7e36d02d771 ("libperf: evlist: Fix --cpu
  argument on hybrid platform") (Sashiko).
- v1: https://lore.kernel.org/linux-perf-users/20261203221656.1581722-1-irogers@google.com/

 tools/lib/perf/evlist.c            |  16 ++++
 tools/lib/perf/tests/test-evlist.c | 114 +++++++++++++++++++++++++++++
 2 files changed, 130 insertions(+)

diff --git a/tools/lib/perf/evlist.c b/tools/lib/perf/evlist.c
index c1c5b0684eed..1baa6691d7b6 100644
--- a/tools/lib/perf/evlist.c
+++ b/tools/lib/perf/evlist.c
@@ -188,8 +188,24 @@ void perf_evlist__add(struct perf_evlist *evlist,
 void perf_evlist__remove(struct perf_evlist *evlist,
 			 struct perf_evsel *evsel)
 {
+	struct perf_evsel *pos;
+
 	list_del_init(&evsel->node);
 	evlist->nr_entries -= 1;
+
+	if (evsel->leader == evsel) {
+		perf_evlist__for_each_evsel(evlist, pos) {
+			if (pos->leader == evsel) {
+				pos->leader = pos;
+				pos->nr_members = 0;
+			}
+		}
+	} else if (evsel->leader) {
+		if (evsel->leader->nr_members > 0)
+			evsel->leader->nr_members--;
+	}
+	evsel->leader = evsel;
+	evsel->nr_members = 0;
 }
 
 struct perf_evlist *perf_evlist__new(void)
diff --git a/tools/lib/perf/tests/test-evlist.c b/tools/lib/perf/tests/test-evlist.c
index 10f70cb41ff1..1403e04ae212 100644
--- a/tools/lib/perf/tests/test-evlist.c
+++ b/tools/lib/perf/tests/test-evlist.c
@@ -20,6 +20,7 @@
 #include <internal/tests.h>
 #include <api/fs/fs.h>
 #include "tests.h"
+#include <internal/evlist.h>
 #include <internal/evsel.h>
 
 #define EVENT_NUM 15
@@ -571,6 +572,118 @@ static int test_stat_multiplexing(void)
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
+	__T("remaining member not dissolved", e3->leader == e3 && e3->nr_members == 0);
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
+	__T("first remaining member not dissolved",
+	    e2->leader == e2 && e2->nr_members == 0 && e2->idx == 0);
+	__T("second remaining member not dissolved",
+	    e3->leader == e3 && e3->nr_members == 0 && e3->idx == 1);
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
@@ -583,6 +696,7 @@ int test_evlist(int argc, char **argv)
 	test_mmap_thread();
 	test_mmap_cpus();
 	test_stat_multiplexing();
+	test_remove_group_leader();
 
 	__T_END;
 	return tests_failed == 0 ? 0 : -1;
-- 
2.56.1.915.g69d5ec7298-goog

