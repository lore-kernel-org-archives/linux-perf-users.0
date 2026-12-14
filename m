Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292399;
	b=hgMVkPLBLqlW04foAbHwD42LC8WXlfBUkluxUT53eVvaUtvzgkiCELQLps7tKFOmRJsS
	 d1KgVXr8lW5OGypqUOyY9MRNkCU96qPMo2IgZ6B4S4q+jOoVBAMzhoVAfxahM6kiPSZxk
	 L5WEua8C8RcjftU60rdyEMF8Euz4noQk80Li6orCdI9VFwr3DontL8iWAeEt1R1XtKfpE
	 +WE9MpnBpeUX6N3VGwV0Pcozeokg5FUiS8DFRsUqINd9SeUMaa31NqakQK6ioRk9Fp8iY
	 941gyOqpceccaGB5x8OgiB6cLlkb0ftvJ+vq3Jx0GlxBNPPBAeNAFVv6su+71sYwkDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=x/mZYTi53v5dGAl9m3b/t6t0CFGdq08TA2WoQqVATYg=;
	b=5SchuES25n6NqQeGomI9fZIih7/Fxch5WaoU3DYIkNZmCnQIzphtG+mb28/g1gRogOho
	 6c63hAEpeSUfmgpJhawYLTalhbUSmrR2ptp0xdT+FXGIJxJKvtAReNhEj6OMn7mE3yZ8K
	 BuqtLFQTkID2dvukZGoXIR3lygc4VLZFMtFc/h5qkCTQJ82vyW3kJZdCWx1UZ8C0GM19m
	 NyxSD5WBCEO6jyJaQM4PIaeekRHb69i/gQ1N6mVvsf76qsY14wypOYb0m0bRK1WADmwYK
	 K9B7DVWtRoRKgfQAIVXmZnOKbX/isCPez+TiB4ge3De35p8WszxmxX4OOfRO5Mqsg1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=foFZy9Ou;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A010606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A010606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=foFZy9Ou
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f81059so116681c88.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292398; x=1797897198; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x/mZYTi53v5dGAl9m3b/t6t0CFGdq08TA2WoQqVATYg=;
        b=foFZy9OuY2nSXXPa/09FHiRIeY3+SmPibdt3QEVo9QlwNBgcpbZ5V0TieqgjCtXCaU
         YfvLbmNfU6ha8sRStg+W39KZd9T4yrWM0B5v8VEQnq6qzv3rDbyH+0uNqXxYLGyJJMhm
         k0BKeTIIWcpTvg1XpkjlaJHgXdvaVwXMq/VOQFECvmidO7gR7E7o2VVFTCCvArNrfMSD
         Lh8AV5O0eXwgalY1E/ur//hkRsyinI6/eL5VLqh4Kr7f0T6220yk4n7R5Exv6H/s+s1n
         CxOzqpUaU7ZDA1fE1mzAH71KKhd9JskLxf1agxzD5eZxodu2B8eGrNoFcjDCTMk0wcTR
         nW7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292398; x=1797897198;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x/mZYTi53v5dGAl9m3b/t6t0CFGdq08TA2WoQqVATYg=;
        b=p7nS3ejyhBTSnZvqVEmPoClixidVM9YNnHiJY+VRGxkc+iK+rXUdwET/W9I14EZpOc
         QxJkGyyxI6SSa6HEQrr0nV/E9k0Jmq8zHvUZm+jWf5rYx41irXiitEJ4aLz0WGSgwomx
         nVQgOnsXutJugog59PYbmNk3ORY/2K3kLd6XDM7dceAHMsOEHui1I/AAMtw7jUaAWpcy
         Vg5dAFLQSggynneMjASFPGfmY1p8iR7cq3TjzN4f1mQm0jKh33MMgPJ6BOsSpuhAZFiH
         tzleY7bs4gVYzPZ3YdpL3el0SCsMRWFEVb4Xqio+SQ/w/MMIcMs5jQq+VlZHO/H7o8TC
         uvFg==
X-Forwarded-Encrypted: i=1; AL+hErG3B9MzIGwMF3V7VRlOLnciNfB7NHPigk6AvnnsUPwaeGkhtWCi28Aa3Ka0AX89NL7zmEohA467QFWtRHtZ+y67@vger.kernel.org
X-Gm-Message-State: APuU4Z9tb4lQcmqpZtPaOzJXAl95evM9SUe7Ssy33B1zz3b3hPCAKaBN
	BY2W0re9YTRuxzMEdBgWdLt9DFxu57Qs03NcT6VDmAVw0GVkgzTZuS/vCRfLPFsoWmEOFGP0Q0h
	DSmTBnwk9Yg==
X-Received: from dlaj15.prod.google.com ([2002:a05:701b:280f:b0:1b7:70e3:3975])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b184:20b0:1b5:5915:bb34
 with SMTP id a92af1059eb24-1b783b0806emr273730c88.4.1797292397294; Mon, 14
 Dec 2026 15:53:17 -0800 (PST)
Date: Mon, 14 Dec 2026 15:52:56 -0800
In-Reply-To: <20261214235301.2946772-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214235301.2946772-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214235301.2946772-5-irogers@google.com>
Subject: [PATCH v2 4/9] perf stat bperf cgroup: Map per-CPU array slots via
 possible CPUs
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Full-map bpf_map_lookup_elem() on BPF_MAP_TYPE_PERCPU_ARRAY packs values
densely in for_each_possible_cpu() order, whereas bperf_cgrp__read()
previously indexed `values[cpu.cpu]` by logical CPU ID (which reads the
wrong slot or goes out of bounds on hosts with a non-contiguous
cpu_possible_mask).

Cache the possible-CPU map from /sys/devices/system/cpu/possible (falling
back to 0..(cpu__max_cpu() - 1)) and an O(1) logical-CPU-to-slot table at
load time in bperf_load_program(), free it in bperf_cgrp__destroy(), and
index PERCPU_ARRAY buffers by slot in bperf_cgrp__read(). Also include
<stdbool.h>, <stdio.h>, and <stdlib.h> explicitly.

Fixes: 944138f048f7 ("perf stat: Enable BPF counter with --for-each-cgroup")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_counter_cgroup.c | 113 +++++++++++++++++++++++++--
 1 file changed, 107 insertions(+), 6 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 93936e5cc8d5..7132c4c0b5d1 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -6,6 +6,9 @@
 #include <assert.h>
 #include <errno.h>
 #include <limits.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
 #include <unistd.h>
 #include <sys/file.h>
 #include <sys/time.h>
@@ -40,6 +43,86 @@ static struct perf_event_attr cgrp_switch_attr = {
 
 static struct evsel *cgrp_switch;
 static struct bperf_cgroup_bpf *skel;
+static struct perf_cpu_map *bperf_possible_cpus;
+static int *bperf_cpu_to_slot;
+static int bperf_cpu_to_slot_len;
+
+static void bperf_cgrp__free_cpu_slots(void)
+{
+	free(bperf_cpu_to_slot);
+	bperf_cpu_to_slot = NULL;
+	bperf_cpu_to_slot_len = 0;
+	perf_cpu_map__put(bperf_possible_cpus);
+	bperf_possible_cpus = NULL;
+}
+
+/*
+ * Cache the possible-CPU map matching the dense for_each_possible_cpu() slot
+ * order returned by full-map bpf_map_lookup_elem() on PERCPU_ARRAY maps, plus
+ * an O(1) logical-CPU-to-slot lookup table for bperf_cgrp__read().
+ */
+static int bperf_cgrp__init_cpu_slots(void)
+{
+	struct perf_cpu_map *cpus = NULL;
+	struct perf_cpu cpu;
+	char *buf = NULL;
+	size_t size;
+	int max_cpu = -1, slot;
+	unsigned int idx;
+
+	bperf_cgrp__free_cpu_slots();
+
+	if (!sysfs__read_str("devices/system/cpu/possible", &buf, &size)) {
+		cpus = perf_cpu_map__new(buf);
+		free(buf);
+	}
+	if (!cpus) {
+		char fallback[32];
+		int nr = cpu__max_cpu().cpu;
+
+		if (nr > 0) {
+			snprintf(fallback, sizeof(fallback), "0-%d", nr - 1);
+			cpus = perf_cpu_map__new(fallback);
+		}
+	}
+	if (!cpus || perf_cpu_map__nr(cpus) <= 0) {
+		perf_cpu_map__put(cpus);
+		return -ENOMEM;
+	}
+
+	perf_cpu_map__for_each_cpu(cpu, idx, cpus) {
+		if (cpu.cpu > max_cpu)
+			max_cpu = cpu.cpu;
+	}
+	if (max_cpu < 0) {
+		perf_cpu_map__put(cpus);
+		return -EINVAL;
+	}
+
+	bperf_cpu_to_slot = malloc((max_cpu + 1) * sizeof(*bperf_cpu_to_slot));
+	if (!bperf_cpu_to_slot) {
+		perf_cpu_map__put(cpus);
+		return -ENOMEM;
+	}
+	bperf_cpu_to_slot_len = max_cpu + 1;
+	for (slot = 0; slot < bperf_cpu_to_slot_len; slot++)
+		bperf_cpu_to_slot[slot] = -1;
+
+	perf_cpu_map__for_each_cpu(cpu, idx, cpus) {
+		if (cpu.cpu >= 0)
+			bperf_cpu_to_slot[cpu.cpu] = (int)idx;
+	}
+
+	bperf_possible_cpus = cpus;
+	return 0;
+}
+
+static inline int bperf_cgrp__cpu_slot(struct perf_cpu cpu)
+{
+	if (cpu.cpu < 0 || cpu.cpu >= bperf_cpu_to_slot_len)
+		return -1;
+	return bperf_cpu_to_slot[cpu.cpu];
+}
 
 #define FD(evt, cpu) (*(int *)xyarray__entry(evt->core.fd, cpu, 0))
 
@@ -118,12 +201,17 @@ static int bperf_load_program(struct evlist *evlist)
 	}
 	num_events = evlist__nr_entries(evlist) / nr_cgroups;
 
+	err = bperf_cgrp__init_cpu_slots();
+	if (err)
+		return err;
+
 	test_max_events_program_load();
 
 	skel = bperf_cgroup_bpf__open();
 	if (!skel) {
 		pr_err("Failed to open cgroup skeleton\n");
-		return -1;
+		err = -1;
+		goto out;
 	}
 	setup_rodata(skel, evlist__nr_entries(evlist));
 
@@ -227,6 +315,8 @@ static int bperf_load_program(struct evlist *evlist)
 	}
 
 out:
+	if (err)
+		bperf_cgrp__free_cpu_slots();
 	return err;
 }
 
@@ -297,7 +387,7 @@ static int bperf_cgrp__disable(struct evsel *evsel)
 static int bperf_cgrp__read(struct evsel *evsel)
 {
 	struct evlist *evlist = evsel->evlist;
-	int total_cpus = cpu__max_cpu().cpu;
+	int nr_possible;
 	struct perf_counts_values *counts;
 	struct bpf_perf_event_value *values;
 	int reading_map_fd, err = 0;
@@ -305,9 +395,14 @@ static int bperf_cgrp__read(struct evsel *evsel)
 	if (evsel->core.idx)
 		return 0;
 
+	nr_possible = bperf_possible_cpus ?
+		      perf_cpu_map__nr(bperf_possible_cpus) : 0;
+	if (!bperf_possible_cpus || nr_possible <= 0)
+		return -EINVAL;
+
 	bperf_cgrp__sync_counters(evsel->evlist);
 
-	values = calloc(total_cpus, sizeof(*values));
+	values = calloc(nr_possible, sizeof(*values));
 	if (values == NULL)
 		return -ENOMEM;
 
@@ -326,10 +421,15 @@ static int bperf_cgrp__read(struct evsel *evsel)
 		}
 
 		perf_cpu_map__for_each_cpu(cpu, i, evsel->core.cpus) {
+			int slot = bperf_cgrp__cpu_slot(cpu);
+
+			if (slot < 0)
+				continue;
+
 			counts = perf_counts(evsel->counts, i, 0);
-			counts->val = values[cpu.cpu].counter;
-			counts->ena = values[cpu.cpu].enabled;
-			counts->run = values[cpu.cpu].running;
+			counts->val = values[slot].counter;
+			counts->ena = values[slot].enabled;
+			counts->run = values[slot].running;
 		}
 	}
 
@@ -345,6 +445,7 @@ static int bperf_cgrp__destroy(struct evsel *evsel)
 
 	bperf_cgroup_bpf__destroy(skel);
 	evsel__put(cgrp_switch);  // it'll destroy on_switch progs too
+	bperf_cgrp__free_cpu_slots();
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

