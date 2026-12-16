Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407112;
	b=JzVIG+NIa6vRU1qy79lkO9X2vLDXLevQ94c4oLRx0DEbafbkAB1JV3GNTsvImvfJji+G
	 dqhQbHJjo8ZXv69HO3jkrMQ9paXBP+5GZAucSp4og/WwBOLZnjFPBVPIWCxx1FVmJi9Gd
	 YzNGgHAcBaMI0fVVLx16h20W0boZqAN/vZfR9s/qd4THcgIgYIuT+WvnTP97QpmXOa9df
	 7o7cmB2GiXhZxxl8nNlKM92mqpOh4EF5ZaKHLyeDX2kDdPCf5K2IwhDIALB2ENEZ1A85B
	 HvAk1jRVC/tptSOSTFWpw5mw5JMPAYD4gETX4bvrNEOOe7yk5RSZnExcbWbpDWebBZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tldFtV0aQ2r1/lVmqD5qZtzF3DmmOdPquMqTpZNrYhM=;
	b=daaA0poSV7yE5wVIhK7NdF098qQpiVCpfz3oE/XUzSfoS4PF4fudEhYZeEoqRcbbpVmC
	 eJ38/q73NJjvHjyGL45sUTU4LFrswLaJl87k1G0YIZMCUO23DSex20KK3Uz5lWPUHlcYy
	 sx81AN9UK/d7vK61DRT4O7LdUsXcX5MlQns3WWViR9FzrvsXmLZy6VKKIdjv9H7QIEO8Z
	 d1/nVWg09qt3/YoFACEk4137K5otbySyPmnBY4OZOzBWosdqmZR07XBYReiveJbMNj9/P
	 AtfbfkyfYcBVtHrqSpe1MomdyPG/hDCA5+rUocqtP+SFVjUxg/Lwj1W6i1meT0Zh9mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FVmID1ma;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDFC606A320
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCDFC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FVmID1ma
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b77be1cc6dso1475780c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407111; x=1798011911; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tldFtV0aQ2r1/lVmqD5qZtzF3DmmOdPquMqTpZNrYhM=;
        b=FVmID1mazA0E7iOAgJaq/VKHFXGuT+Y00R6/wUOHsxCWquF54hEuJP4RZWphJHPtjU
         aJWo/nZZQPtPWWdy6vjBfb0nxbxvCu7OVqi1Co9c2D9gdSoY65WANNREaVpuOXYw+t40
         GxV/dlBqZAsFbC9Dh4m9LGGKgtR8lkI1jxP0K+Ygvzxv2HAsW46GhEl2nLKXqtDYEQkr
         gRUCrvb4QPmv7SRvaOEyi0Iptux43wUAAb7ADnhQmwyY79mZw41ix2lvocDrfJJOGl7K
         t0bOnzYESSzFat1wbMKXN+DdVlFn9YzFR0jPQump3Vm3TTN4eP67rp+gQvQLsSCB9VE7
         zYhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407111; x=1798011911;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tldFtV0aQ2r1/lVmqD5qZtzF3DmmOdPquMqTpZNrYhM=;
        b=xv7SKt8WFH8cq0cowWEUHDUHqYIK9jAADQLSwtfrV9zjrm0ZlGww08EkJ4sNDeJ4bF
         EQL20mryIRmasusPW8fvr+ujrXE/HRNGa+xblwPLOTynkDkNr+5F2LGCtOZgwudzp20x
         L5ZOWBdPbnYrlKtIJNCgDRjlsJoTGZTr+8DZvd/yfnKYdXaNVDBJe1V2nbIfOuVgT0A7
         uybE1JvwOLq/aUBvN2rNyEYVra83+GseOZf1438TZ5VAvG5tojlOT7WbRjYp4lABzUos
         I5jOK635qQCiPoG5K8pQz1tlfY4bKUSVaPFRZbC81bEcJJ6XvTSGiYe9OSZpq+LMI8po
         HhAg==
X-Forwarded-Encrypted: i=1; AL+hErFvh8rtP77jJnTNnVp7i0kpcVLwJZxArECMXevcwEU4SH3g9dLBGK9qAi0vjlhJLFkujMIK5tpyuaRQzFFvyHiv@vger.kernel.org
X-Gm-Message-State: AB4q+uH7F22Vcvs93//5ph7Alc3NA+k3cWBwQyGl23p7AFBCvDuTFeZW
	PzP9Svjn1m7kSUp4sKjxEFyGbMWEUmam4Qpbh1XrOKSVI4/mbvlgLmqElO3a7S23mX6m8bnTdl3
	4mW8GFX7A7A==
X-Received: from dled11-n2.prod.google.com ([2002:a05:701b:42cb:20b0:1b7:7295:9234])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9da:20b0:1b7:3ad5:7c45
 with SMTP id a92af1059eb24-1b85879394cmr1973791c88.15.1797407110618; Tue, 15
 Dec 2026 23:45:10 -0800 (PST)
Date: Tue, 15 Dec 2026 23:44:45 -0800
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
Message-ID: <20261216074458.971558-5-irogers@google.com>
Subject: [PATCH 04/16] libperf evlist: Populate empty pmu_cpus even when
 evsel->cpus is set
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

In __perf_evlist__propagate_maps(), initializing an empty evsel->pmu_cpus
to online CPUs was nested inside if (perf_cpu_map__is_empty(evsel->cpus)).
When a non-uncore event without a sysfs PMU (such as a breakpoint when
/sys/bus/event_source/devices/breakpoint is absent) already has user
CPUs in evsel->cpus, evsel->pmu_cpus stayed NULL and the subsequent
intersection with evsel->pmu_cpus cleared evsel->cpus, silently removing
the event.

Move the empty evsel->pmu_cpus fallback outside the evsel->cpus empty
check so user-specified CPUs are intersected against online CPUs.

Fixes: 811082e4b668 ("perf parse-events: Support user CPUs mixed with threads/processes")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/lib/perf/evlist.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/tools/lib/perf/evlist.c b/tools/lib/perf/evlist.c
index 2344fa942140..9355b73a3ad6 100644
--- a/tools/lib/perf/evlist.c
+++ b/tools/lib/perf/evlist.c
@@ -36,14 +36,15 @@ void perf_evlist__init(struct perf_evlist *evlist)
 static void __perf_evlist__propagate_maps(struct perf_evlist *evlist,
 					  struct perf_evsel *evsel)
 {
+	if (perf_cpu_map__is_empty(evsel->pmu_cpus)) {
+		/*
+		 * Assume the unset PMU cpus were for a system-wide
+		 * event, like a software or tracepoint.
+		 */
+		perf_cpu_map__put(evsel->pmu_cpus);
+		evsel->pmu_cpus = perf_cpu_map__new_online_cpus();
+	}
 	if (perf_cpu_map__is_empty(evsel->cpus)) {
-		if (perf_cpu_map__is_empty(evsel->pmu_cpus)) {
-			/*
-			 * Assume the unset PMU cpus were for a system-wide
-			 * event, like a software or tracepoint.
-			 */
-			evsel->pmu_cpus = perf_cpu_map__new_online_cpus();
-		}
 		if (evlist->has_user_cpus && !evsel->system_wide) {
 			/*
 			 * Use the user CPUs unless the evsel is set to be
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

