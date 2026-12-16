Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407116;
	b=oMxJGSQJpovdMC9gMOltkdCkYvEcZJWL1FvbcttJupN2wlsP51y0PV/Ve8ICaq7nwDEr
	 0hPCFaPPzyKOorRGW+/1KH9JyBpLl2k7hTNlUQLeQBiNAS8TklduLQy4sCEQwtCrDbuK4
	 TK5JZ2Ceg6Ce9VbhZ7j2oCfoVlgQmqT1ocoPuS5FdRkM6xMiK+w5g/d1Qiip62SBQ3j2m
	 3ShE3vSIccD/17bV6j/wNSsK4kEearRkmq6RBpLIg6kn77vjq9S9YQXtjLPZwwup7CyAw
	 VMHF68XBMvbTEqrE8seX/AqgpuafcgLhm4WuaydbZrUokNyzJsex7BmoCCm79oTiuiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cuM5MjSlFIAb76dO5n0vmdxP/HTBwds3h6xhxWP4ev8=;
	b=VlM/UucNqVGMwgZCjv3FSJX3PiCDScW8OSfDe3euZcBeGX11T4Ild/EYXS9ZXhpyndwG
	 FI3cZsqzrjdahvMwSnzhlpxXZE4NBuOk8qMMciux2i+VKDnto40AWCscwou8hECJiVwpi
	 S9He39zgR1KthOZnB4ki0llHp4frTqEfVcPgIKisEkPFJvtkgW9MS4c9B/RN2PogqL5VA
	 H+JpWWeA6kn9gLRkYDEaRU+pdLYBXsdFyc2TuqnRcJcEHupqSAtn9R4bNeS77DwIzqoX7
	 acfwSjM0x1iELfKzEdcmGUJ4QPD/gQcwaJCfbp9TEsENTxXXrZneF83R1W7h/hI/Yvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ud1mkKTz;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CE5606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38CE5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ud1mkKTz
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a489564e1so1321003eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407115; x=1798011915; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cuM5MjSlFIAb76dO5n0vmdxP/HTBwds3h6xhxWP4ev8=;
        b=Ud1mkKTzpFcDOI3rBY24ykwE5FW7oDRD1QKdWxcvYqX5iNtCpqABoJc9rVgFneIvFe
         20TgAMH1C/NYVZDYm9PzAFF+73nx9mhXPytaKqUcdLkUWoUkAPDK8gG7yekRop4hfojv
         O+qdt9NHOOvQ/Fi2vThwSG4fGNjUXZDMAFvDn99un3Jfbis1a2Gx74iAFULpRCHn3/Sy
         K1P2MBh+Xtc4LUNFj7tSLxHeMTq7rb0eB14380vkIizCU8taT7/6D0NWJNcYaUAUo/eM
         9081VAgS8q2RE+o1VzLQHrUK20OKQ0Rpj1C3M089SJ9V1k9wR6SCtBdlacD7CdNd1kmv
         CLxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407115; x=1798011915;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cuM5MjSlFIAb76dO5n0vmdxP/HTBwds3h6xhxWP4ev8=;
        b=HAwCO43XbNvm1GIbKb1bVV6fdreyI5idm2aKBxtt8sXbzy+Nb7RAg1rge+NZVjKPt1
         f+Ar5fILXt7WD6eGIbGTCjJ5gfRW8NBhGNR4YD3ap5kgnNjwSVUh7gQgw7KRriihhqvL
         lCoP3SKGursdi1ktugiyXSorumyOR/7Agg5YxRNITKIjeogajo5urolQWXdvVxwMAnFT
         vwXi+ZUFjaa0KNwLLAPxI+4dPejhRmp9r1HWhlvav/ZNd0yvA2DApxO0XdlEDb6vQFNz
         RvZbJYJ6CFxfCe4/tTQiLHXw0YU8O+0k2/4oHnXZ0gOi47mxUMkVRa3BBiu3KwUi4h3n
         acMg==
X-Forwarded-Encrypted: i=1; AL+hErHTZyvuWCyKfUeA1LcEBiyAoLbs6cHfIsoNLaXJNxj9SCNx3S0uZj3T8XLiex05mYbpv5+FTP7goxr3rtG+hIBG@vger.kernel.org
X-Gm-Message-State: AB4q+uE0mc7ce11fm0jp7QS8RS3OZQinpwOEQx0vPzj9YIPvsI9Pl4Qj
	FZ3QF2TRUbwPClDcDyTJJ4reTaorZOvQ50qVpXIDkrjVwVm+huDXtq18pQp5QozCT4SP9GdjLIr
	w10xCDH+Mjw==
X-Received: from dybso16.prod.google.com ([2002:a05:7301:6910:b0:387:46b7:3e71])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8b2b:b0:387:13e7:d0bf
 with SMTP id 5a478bee46e88-38a576588d4mr1702735eec.12.1797407114994; Tue, 15
 Dec 2026 23:45:14 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:47 -0800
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
Message-ID: <20261216074458.971558-7-irogers@google.com>
Subject: [PATCH 06/16] perf x86 evlist: Insert topdown slots per PMU and CPU map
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

Previously, arch_evlist__add_required_events() stopped as soon as any
slots event existed in the evlist or inserted a single slots event using
the first topdown metric event's CPU map. When topdown metric events are
scoped to different CPU maps (for example via cpu= or topology
modifiers) and split into separate groups, groups without a matching
slots leader fail perf_event_open(2) with -EINVAL.

Ensure every topdown metric event has a slots event on the same PMU and
CPU map, inserting one per distinct (PMU, evsel->core.cpus) combination
that lacks a matching slots event.

Fixes: 8dcd27b1b866 ("perf parse-events: Fix missing slots for Intel topdown metric events")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/arch/x86/util/evlist.c | 64 +++++++++++++++++++++++++------
 1 file changed, 52 insertions(+), 12 deletions(-)

diff --git a/tools/perf/arch/x86/util/evlist.c b/tools/perf/arch/x86/util/evlist.c
index 75e9d00a1494..bed69f3dea50 100644
--- a/tools/perf/arch/x86/util/evlist.c
+++ b/tools/perf/arch/x86/util/evlist.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <string.h>
+#include <perf/cpumap.h>
 #include "../../../util/evlist.h"
 #include "../../../util/evsel.h"
 #include "topdown.h"
@@ -82,26 +83,65 @@ int arch_evlist__cmp(const struct evsel *lhs, const struct evsel *rhs)
 	return lhs->core.idx - rhs->core.idx;
 }
 
+/**
+ * evsel__matches_slots() - Check if a slots event can lead a topdown metric.
+ * @slots: Candidate topdown slots event.
+ * @metric: Topdown metric event requiring a slots leader.
+ *
+ * Return: %true if @slots and @metric belong to the same PMU and have equal
+ *         CPU maps, %false otherwise.
+ */
+static bool evsel__matches_slots(const struct evsel *slots,
+				 const struct evsel *metric)
+{
+	if (evsel__find_pmu(slots) != evsel__find_pmu(metric))
+		return false;
+
+	return perf_cpu_map__equal(slots->core.cpus, metric->core.cpus);
+}
+
+/**
+ * arch_evlist__add_required_events() - Insert missing x86 topdown slots events.
+ * @list: List of parsed &struct evsel entries to inspect and augment.
+ *
+ * On Intel CPUs with perf metrics, every topdown metric group must be led by a
+ * slots event on the same PMU and CPU map. Insert a slots event for each
+ * distinct (PMU, CPU map) combination that has topdown metric events without a
+ * matching slots event.
+ *
+ * Return: %0 on success, or %-ENOMEM if allocating a slots event fails.
+ */
 int arch_evlist__add_required_events(struct list_head *list)
 {
-	struct evsel *pos, *metric_event = NULL;
+	struct evsel *pos, *slots;
 	int idx = 0;
 
 	if (!topdown_sys_has_perf_metrics())
 		return 0;
 
+	list_for_each_entry(pos, list, core.node)
+		idx++;
+
 	list_for_each_entry(pos, list, core.node) {
-		if (arch_is_topdown_slots(pos)) {
-			/* Slots event already present, nothing to do. */
-			return 0;
+		bool has_slots = false;
+		int ret;
+
+		if (!arch_is_topdown_metrics(pos))
+			continue;
+
+		list_for_each_entry(slots, list, core.node) {
+			if (arch_is_topdown_slots(slots) &&
+			    evsel__matches_slots(slots, pos)) {
+				has_slots = true;
+				break;
+			}
 		}
-		if (metric_event == NULL && arch_is_topdown_metrics(pos))
-			metric_event = pos;
-		idx++;
-	}
-	if (metric_event == NULL) {
-		/* No topdown metric events, nothing to do. */
-		return 0;
+		if (has_slots)
+			continue;
+
+		ret = topdown_insert_slots_event(list, ++idx, pos);
+		if (ret)
+			return ret;
 	}
-	return topdown_insert_slots_event(list, idx + 1, metric_event);
+	return 0;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

