Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364689;
	b=2R/p3wkgLav01auYJIbSpyca9C2jpfnZjZyBANfxr5yFoGB62C8CDfY0a4BPtJU6HEZu
	 Lp+BpOC8xTErKgS/cij1ZAIxOhcXVxQmD3gXcNyBZdrwfaR2j42DKW/Sq4ox4s2JHGBkF
	 VILrtp9r/FC77lH0Jx4du3qWZbFnrw4OMyI7OC1Ocq0K90uFN8ewAs6AdzuW3MfYiKkyX
	 RtX/eXW6h2JSEOKzQdphOaogDLbYJb5syQfPnPw/3FYwZfw8GJQPS0wDgQVdK8l/XxQ/N
	 fA1B4GuMUtTDs0j8BhT62hb5M5wOJHN1z/QA2+cBxDgRP34Gb/IHJxsf58D1HGVJg1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=t9VCk2F9m3Fzx8oAZGFM/vG51uCwOm1X1Zozsdw2Tmg=;
	b=2/odq6Kix3hifbF8nHH4Zbz/+RjTOM8rcg+DPJMQHJRIBklUxN8oyIgX7qZGSsPaI2Js
	 S6SK6fVOFg7JTKyoa35AOEmtJSX+nDGbI5Mcq2KHLgvmSrG7wSAGIfuRGWsyyICnWwQDl
	 g4R2E3yr8Avp93MN/Bsa8jNNoPXgneXfFFHfow5z/PzJVKEJO8YN4nYL3j2/CzKm3KWiF
	 P7LB3kMQFf4A0hZu6v1l4teG9nfY+kLbO7yKJEjd4KGgYg7HHhhq8cXDJnwNG/tKWHXDZ
	 1MRU9U5bgc1mSJ9bv2YA4fhXVWjXZXwEa9oMq2WVx5rRhJdkbXJcG/kUvGQ7EvQfySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V1QXg0Vq;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C61606A32C
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 06:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C61606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V1QXg0Vq
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso801268eec.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 22:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796364687; x=1796969487; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t9VCk2F9m3Fzx8oAZGFM/vG51uCwOm1X1Zozsdw2Tmg=;
        b=V1QXg0VqWsia6bm9fMdnpcMMxR3FX2h+xxHk4j0Frbe+ZDVJQ9tBMhQrwxqFvnEJfq
         dWaKsAFRMX+F/KUvMgY6tCj28dK3vDqYzZ3JGyUO443rwMFmfb2yJWC/+jYU+lLXaac0
         9hTj0OWMFJbYnfZV6ntfkCKDfmS8K+QGenykmNnW97YbA23U9wjU1jqZBUt0tHXMiiuv
         EpvJeQRzQtHYHlV74WONVoOq9Dkea2Gia0PcuUw8UZuZcdGFz6m55XSnQ2AW1Tjyi5VV
         EKK0nBsiTsUj26d7WgLWz7lOkRzuM4A131nXD8z2lpNjml4msgGWTDnQ12T5iWdF3J+Q
         WEJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364687; x=1796969487;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t9VCk2F9m3Fzx8oAZGFM/vG51uCwOm1X1Zozsdw2Tmg=;
        b=we2NU5sorJa/71Z4YGGOD1IzuxmzyQ4mUkwe+sXPSAlAvDkNFAcDARCnex4mm5oHZ+
         /cgwoct4sfqlcllMSBqBy41KX8UnpbzSQOgWNEBNEPPEyt52BgxU0yy97Zy7M22Use1S
         lYvZQcd/+Rppac983ZcCb7QiSmP0U15UdT0uMDZQ0lrnTlL/nsYY51mTT1p7+1oCXaRx
         uirkbFThrYh63TtjaTtS6l4l4lRsugIDxRyG6ec0aPB/+bK2NAihRC1GNGQqQlWVf29C
         RUNCRvrn49xcw0cpL09hdY0airOKea25w3PZRVnTKYo2rEmiULN76OMx0rzgHbi/aSx4
         42Mg==
X-Forwarded-Encrypted: i=1; AL+hErE3dWyJbqqxEzbEPcJEpo8wUs8VrXtJNkq1DsrJoSVrCDuAUgM4wGTTng383hrD8P4czlEVykgl/E/BDrXHIrbn@vger.kernel.org
X-Gm-Message-State: APuU4Z+VBz1Qs4kb8MzUlGmx8ZvuHdjJVUusWAoTzhxKFMjfGPQ1aq9j
	LtBCa8X5AX3STjenrfV+YXxP4/bknbYM/HN6OfrKulMk6MyH5KBwzesIVzZVHNGBbLHfQB+WZI5
	bkUR1d+6wDw==
X-Received: from dyvt2.prod.google.com ([2002:a05:7301:d802:b0:385:6c3c:3ea1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d0b0:b0:386:b494:864e
 with SMTP id 5a478bee46e88-3875218f964mr1117406eec.15.1796364687158; Thu, 03
 Dec 2026 22:11:27 -0800 (PST)
Date: Thu,  3 Dec 2026 22:11:23 -0800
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
Message-ID: <20261204061123.2477233-1-irogers@google.com>
Subject: [PATCH v3] libperf evlist: Update group leader and nr_members in perf_evlist__remove()
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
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
Changes in v3:
- Guard the leader dissolution evlist scan with evsel->nr_members > 1
  (matching perf_evlist__nr_groups()) so removing standalone evsels stays
  O(1) instead of O(N) (Sashiko).
- v2: https://lore.kernel.org/linux-perf-users/20261204011714.1956940-1-irogers@google.com/

Changes in v2:
- Dissolve the group (setting each remaining member's leader = self and
  nr_members = 0) instead of promoting the first remaining member to
  leader, avoiding promotion of non-perf_event_open tool PMU events to
  leader of kernel/software events and avoiding lost group_name metadata
  (Sashiko).
- Update Fixes: tag to f7e36d02d771 ("libperf: evlist: Fix --cpu
  argument on hybrid platform") (Sashiko).
- v1: https://lore.kernel.org/linux-perf-users/20261203221656.1581722-1-irogers@google.com/

 tools/lib/perf/evlist.c            |  17 +++++
 tools/lib/perf/tests/test-evlist.c | 114 +++++++++++++++++++++++++++++
 2 files changed, 131 insertions(+)

diff --git a/tools/lib/perf/evlist.c b/tools/lib/perf/evlist.c
index c1c5b0684eed..2344fa942140 100644
--- a/tools/lib/perf/evlist.c
+++ b/tools/lib/perf/evlist.c
@@ -188,8 +188,25 @@ void perf_evlist__add(struct perf_evlist *evlist,
 void perf_evlist__remove(struct perf_evlist *evlist,
 			 struct perf_evsel *evsel)
 {
+	struct perf_evsel *pos;
+
 	list_del_init(&evsel->node);
 	evlist->nr_entries -= 1;
+
+	if (evsel->leader == evsel) {
+		if (evsel->nr_members > 1) {
+			perf_evlist__for_each_evsel(evlist, pos) {
+				if (pos->leader == evsel) {
+					pos->leader = pos;
+					pos->nr_members = 0;
+				}
+			}
+		}
+	} else if (evsel->leader && evsel->leader->nr_members > 0) {
+		evsel->leader->nr_members--;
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

