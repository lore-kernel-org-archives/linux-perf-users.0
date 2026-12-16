Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407109;
	b=S3tgasOZ77hFR7ntrWh3cUy7KlAbSXGmXMzW30S6P70bssRuwCl1EY3Qbsi0A7NUO0DU
	 yB42jkR8F41Z/aawZ1fZ9KGj+ZVr+MJMpOWQs041co5Zl1PSedJiQyXke/6Ox2EVd6hAU
	 kmf1R80LfU6zS0nU1HRFRfDkxS5Pyx8QFyM5K6lntAnkyrdAxS1Ay0PEiyFj2A74pnhVM
	 iFi/tybvpa5Iz2nWkTsBx6XFDWr6ENFr2/5Vu7RxZdqXpEsrZgFlhwupAU1PI6fDtOkne
	 CgYPnx45UvQuhVW4LknL0NrK9gwdFl4Vsi+59/CQX8vpyVvP62t52g+0vip5eedzGVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Tn7KfWrXoguY0RifB11TJrvvXT2krawLIhvLA0Vfbv4=;
	b=MSuoMWlOUbHkbIoFmr5qEXC+uZiXALU20NK7q4jEb7ImSR5OMc4hCLbMpaxBJVndsG8Q
	 ApdIOVtjhU295LMBlY2Cp9Ky6AJ6sqc6hoBrP/HIULF62+EL/wlSKIkoqdJfOpwu9JLTV
	 uO5LnspNx/3l38eFL8ozJpfcDUmtbXJ4Kd9JN/VfkpwJD0RTyDdbgBA0D++lcT9vkqmtP
	 JAvElzFKx8ihLGy2hh8PNv48oehUn+LieNeLmt3rNjCXTzKrIZIScDWGPydS1u2P0cMGu
	 2j8ybcBRYKZe70k3TJmU2nTa+oPybMN5QAA+lTLeB2nm5yXy8dzha2uZPqmwEZ9pWng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHybe3iv;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816D1606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHybe3iv
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a4824d836so3252345eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407109; x=1798011909; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tn7KfWrXoguY0RifB11TJrvvXT2krawLIhvLA0Vfbv4=;
        b=oHybe3iv0o+BDK8TuNrrICEJDa4C0/SlfZ+o1RicBr6Y0yABmkNTKWmjld/QP1bOCa
         KjSyqTL9ab4wAHW/YzMAPVfrIDzhK5vQWSwmBU1Sxhnyu2v1OMrDSWPwXoZLgTPYUDO7
         JnV8CPGy2Ve5BwUVF3mWESfTeFJUqmbDE8W1TEj7COD+HD5H2o8y20gpFA1TWi38ctGp
         bFy8WL8B5TdwA73x4ra21UmvQY3lH7BYue+5/woPuQUMC1C0Bo34AuDfbhOt5/g7gfVN
         8iQpLNc7GWF2azvhKOz7wRTYvVcs2fwu5rWh2gkSnlhhB9qhqlyoLIbg1IJzJwHc2Zjn
         CC/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407109; x=1798011909;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tn7KfWrXoguY0RifB11TJrvvXT2krawLIhvLA0Vfbv4=;
        b=GFNmkz8GCaQeguFwtQrQ2kgY4UmUwdYialvFeJG2dkABOcMNEhNu4nNlJ6S9Hkx9dA
         GlebXlkdNHMLg/stKZSecn/aujOi6Rqh+8Ps8doQ8RG76Az8rSHNcdCRjlrBA1lggodg
         MbArRXrkql55+RJAJ9lZYqHgraCUj5mht/oArDF0rp/53uzvrW4c8NZX37jfC53B+h2N
         w4pR+Zm/Ty41Sa0qkd+vF3w1e6R+p7tWuFvKmth9uKdJAXFKQLu3jtXM4iOdLjEvIQjw
         0WRFgEPrkk6cczc5nRo9iMrMo7JAytPfG9toYc4DezV/hUCbP7ViXUHXyFvfYdacfWsl
         mxwA==
X-Forwarded-Encrypted: i=1; AL+hErHvFiywoFNXqBoiQHjR6x/A7Ni9dsXeLxtwNlLLVDInyavI0pAC2JNNygO9FyIaLsMJdE4BRszAuZMOUYaIZnFX@vger.kernel.org
X-Gm-Message-State: AB4q+uFaVlKf/3j0hYWD4qRn0CW7jZL8XSiDeApT2ExOVUyrRiGjuxkB
	nzKnDjVLd5Jxa4QXuih+/9W4HaKrk7VT0yPyGkzDWrWDrtET3d1hfdlyJir9Egwuj9ilGuwDNwv
	zb4Mor5uJNA==
X-Received: from dybdr15.prod.google.com ([2002:a05:7300:b28f:b0:386:9d73:d06d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:3b24:b0:389:e910:b742
 with SMTP id 5a478bee46e88-38a57807183mr1754993eec.32.1797407108173; Tue, 15
 Dec 2026 23:45:08 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:44 -0800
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
Message-ID: <20261216074458.971558-4-irogers@google.com>
Subject: [PATCH 03/16] perf parse-events: Intersect user CPUs with non-uncore
 PMU CPUs in __add_event()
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

Previously, __add_event() stored raw user_cpus in evsel->core.cpus and
deferred intersecting non-uncore PMUs with evsel->core.pmu_cpus until
__perf_evlist__propagate_maps(). As a result, code running during
__parse_events() (such as group sorting/splitting and x86 topdown slots
insertion) saw different evsel->core.cpus for events that open on the
same CPUs (e.g. {cpu_core/cycles,cpu=0-27/, cpu_core/instructions/} on a
hybrid system).

Intersect user_cpus with pmu_cpus in __add_event() for non-uncore PMUs
(matching __perf_evlist__propagate_maps()) when the intersection is
non-empty. Uncore PMUs still keep user_cpus verbatim so callers can
override a PMU's default cpumask, and a disjoint user_cpus is kept
non-empty so __perf_evlist__propagate_maps() removes the evsel rather
than treating empty cpus as unset.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/parse-events.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index aada1ca55b45..e6af05528bd4 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -179,7 +179,7 @@ __add_event(struct list_head *list, int *idx,
 	    struct perf_cpu_map *user_cpus, u64 alternate_hw_config)
 {
 	struct evsel *evsel;
-	bool is_pmu_core;
+	bool is_pmu_core, is_pmu_uncore;
 	struct perf_cpu_map *cpus, *pmu_cpus;
 	bool has_user_cpus = !perf_cpu_map__is_empty(user_cpus);
 
@@ -228,19 +228,38 @@ __add_event(struct list_head *list, int *idx,
 
 	if (pmu) {
 		is_pmu_core = pmu->is_core;
+		is_pmu_uncore = pmu->is_uncore;
 		pmu_cpus = perf_cpu_map__get(pmu->cpus);
 		if (perf_cpu_map__is_empty(pmu_cpus))
 			pmu_cpus = cpu_map__online();
 	} else {
 		is_pmu_core = (attr->type == PERF_TYPE_HARDWARE ||
 			       attr->type == PERF_TYPE_HW_CACHE);
+		is_pmu_uncore = false;
 		pmu_cpus = is_pmu_core ? cpu_map__online() : NULL;
 	}
 
-	if (has_user_cpus)
-		cpus = perf_cpu_map__get(user_cpus);
-	else
+	if (has_user_cpus) {
+		if (!is_pmu_uncore && !perf_cpu_map__is_empty(pmu_cpus) &&
+		    !perf_cpu_map__has_any_cpu(user_cpus) &&
+		    !perf_cpu_map__is_subset(pmu_cpus, user_cpus)) {
+			/*
+			 * Mirror __perf_evlist__propagate_maps() so evsel->core.cpus
+			 * is already accurate for non-uncore PMUs at parse time. Keep
+			 * a disjoint user_cpus non-empty so propagation still removes
+			 * the evsel instead of treating empty cpus as unset.
+			 */
+			cpus = perf_cpu_map__intersect(pmu_cpus, user_cpus);
+			if (perf_cpu_map__is_empty(cpus)) {
+				perf_cpu_map__put(cpus);
+				cpus = perf_cpu_map__get(user_cpus);
+			}
+		} else {
+			cpus = perf_cpu_map__get(user_cpus);
+		}
+	} else {
 		cpus = perf_cpu_map__get(pmu_cpus);
+	}
 
 	if (init_attr)
 		event_attr_init(attr);
@@ -267,9 +286,9 @@ __add_event(struct list_head *list, int *idx,
 	(*idx)++;
 	evsel->core.cpus = cpus;
 	evsel->core.pmu_cpus = pmu_cpus;
-	evsel->core.requires_cpu = pmu ? pmu->is_uncore : false;
+	evsel->core.requires_cpu = is_pmu_uncore;
 	evsel->core.is_pmu_core = is_pmu_core;
-	evsel->core.is_pmu_uncore = pmu ? pmu->is_uncore : false;
+	evsel->core.is_pmu_uncore = is_pmu_uncore;
 	evsel->core.reads_only_on_cpu_idx0 = perf_pmu__reads_only_on_cpu_idx0(attr);
 	evsel->pmu = pmu;
 	evsel->alternate_hw_config = alternate_hw_config;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

