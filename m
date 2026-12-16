Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407634;
	b=rK9DoeUxv7drCR8tWLJ88wwNB99gkUEPa4OpETRbA5IKfw56krcQU/hnuK0v2jRj4LXP
	 A+1mxoSLI+rgUGtmtr0biTGdf9HLNikF9qHSy6TjtbSFvSTPmLB4N/A+/KT2+PKas2Eai
	 xPuF+xm9Y9in8ZyHsuWVAgE9T1+y0VsswDRBN5wpsW1Csyy8bG4iaPYAdKhyqenfpAkDE
	 qq2UchoKo69NWO3KVI5xOpQugoWqviVp78Q4rrmz2U4OqJWI2pweqZHnk5lurCX2rfYkr
	 zyZcBtWSKyYG9/zdkWoTK+ndjkDeoAKd4Ficn1ifv+nYwI7dZFCv3INF7doqwaMfsEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=DVl5lM49pjccKRoD7ZbvLNT/4jeK+H91icKRhEqGAIM=;
	b=Cx8EETXPerx4M1WAx2zHWnjKo3VduF4jSjFkskjDbGdirlFyjHL9bsz3eEjfLulzAr/d
	 5CYBSVxK0YkhKDD4abPW3vJjpbbvJvNOvWyMKbwXrzp6cv/qh6lOSXnv9fQUZvCQouPPr
	 Lx853WVavxcpVVpoJ70sZf55IblZGt9KSM+1z2UUJw6A/iAWfVNn/k8bndB0CPTc7oFuJ
	 zQZaw41VaQZW63JfpAUxwGFe+LBkXWu7sAtdDeO9FN1ryDiqYKhLbM4muuQwdjwQHMBq1
	 ZP8j2+SX14+ZTrL8o5aaz3nekmsoPmjSZ20ScvCF7R0hmD3nyr06f3mC/uEeDy9dkpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IAFNAfTB;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B76606A32C
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B76606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IAFNAfTB
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso808221a12.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797407634; x=1798012434; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DVl5lM49pjccKRoD7ZbvLNT/4jeK+H91icKRhEqGAIM=;
        b=IAFNAfTBBJXWqyZWqW9kdJgLVS6d/9YtoC6do5K8hnapJSb0HDfqcuts8h599/33Ij
         Bnmygk7uvF3WZ5y4MLKfkhj/4YQeQ4hhtCksSsTdxKyvN4pm9g70bzS47hY2WRSglzpP
         S1AXhQWuW8cY6KP41VHy8x7H+3+aYt3ofy+/Nxj/1Od+xxho5qfhQegTEBekCgH1aN4J
         eOqZQkQX1FYS5H642PZQ4AYZTo/vfTwoufdSXrEkqF3I7Go0qC84FCQn378/c4BSy2pl
         ZGAV9LhDFaMF2+zuImTmA9szFjrnm1T97iCt4MP9g4Dpew9Dw63k7piIBn7mLn1moO8y
         hCnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407634; x=1798012434;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVl5lM49pjccKRoD7ZbvLNT/4jeK+H91icKRhEqGAIM=;
        b=vIaixNz1c4rQrZ3LfJET+/mjmcT0Q9dl6NHzqerpWs1yKlwyCFdZZtBmPiO8lEX4IE
         dRu4ZEBE2Vo0F1rVJXzY570learYplt3cw1puGeZroOQh7Ba9l2QeDZgWtfzVQYZzywc
         5Q0X/ccEkT/uXlGJ/kUjk8UZ3cS92xd3SALCCea/4NYqS3uqN+kuoQ8oEQIWanfzoJIa
         TLFODrf5rJKNjT1kWRcFOD7jRpYkg7fPZWm22eLyN/my4Tm9i9P8m0PthrS5z9nrh6/C
         BGsUn8Gvt/yyEXnk5AoTv7yG/HIVDM+HjBLZP6j8ss4t7m4/JW9ZAdNZmrXFuh5qIK5t
         3kPA==
X-Forwarded-Encrypted: i=1; AL+hErEFWWOg9ZPiVjk17BfRynrQh7BLRtvhNP8/ovprSS5h3iTG9J+UURB/yPwrR8C6CfRHTjtaZwB4DQm0L02iMglr@vger.kernel.org
X-Gm-Message-State: AB4q+uEZwHHZvbBg2PNJ2q5ZhWFKNnLTor7ofObAZumuRsHphKedoyDe
	dCC3JO3pyKvnTwjcfOBm480x3BAIc5Il07hedMNbLMj9rn0otxkmC9THho16+nBL20ShJMmLrbr
	Hw2/G7yJc/A==
X-Received: from pgha8.prod.google.com ([2002:a05:6a02:8708:b0:ce1:c02f:872f])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a20:10c9:b0:426:33a3:b631
 with SMTP id adf61e73a8af0-4282da30d1cmr1764142637.6.1797407633713; Tue, 15
 Dec 2026 23:53:53 -0800 (PST)
Date: Tue, 15 Dec 2026 23:52:38 -0800
In-Reply-To: <20261216075243.1039370-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216075243.1039370-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216075243.1039370-5-irogers@google.com>
Subject: [PATCH v3 4/9] perf stat bperf cgroup: Map per-CPU array slots via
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
back to 0..(cpu__max_cpu() - 1) if unreadable or empty) and an O(1)
logical-CPU-to-slot table at load time in bperf_load_program(), free it
in bperf_cgrp__destroy(), and index PERCPU_ARRAY buffers by slot in
bperf_cgrp__read(). Also include <stdbool.h>, <stdio.h>, and <stdlib.h>
explicitly.

Fixes: 944138f048f7 ("perf stat: Enable BPF counter with --for-each-cgroup")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_counter_cgroup.c | 116 +++++++++++++++++++++++++--
 1 file changed, 110 insertions(+), 6 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 93936e5cc8d5..1b0504486ff3 100644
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
@@ -40,6 +43,89 @@ static struct perf_event_attr cgrp_switch_attr = {
 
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
+		if (buf && buf[0] != '\0')
+			cpus = perf_cpu_map__new(buf);
+		free(buf);
+	}
+	if (!cpus || perf_cpu_map__has_any_cpu_or_is_empty(cpus)) {
+		char fallback[32];
+		int nr = cpu__max_cpu().cpu;
+
+		perf_cpu_map__put(cpus);
+		cpus = NULL;
+		if (nr > 0) {
+			snprintf(fallback, sizeof(fallback), "0-%d", nr - 1);
+			cpus = perf_cpu_map__new(fallback);
+		}
+	}
+	if (!cpus || perf_cpu_map__has_any_cpu_or_is_empty(cpus)) {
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
 
@@ -118,12 +204,17 @@ static int bperf_load_program(struct evlist *evlist)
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
 
@@ -227,6 +318,8 @@ static int bperf_load_program(struct evlist *evlist)
 	}
 
 out:
+	if (err)
+		bperf_cgrp__free_cpu_slots();
 	return err;
 }
 
@@ -297,7 +390,7 @@ static int bperf_cgrp__disable(struct evsel *evsel)
 static int bperf_cgrp__read(struct evsel *evsel)
 {
 	struct evlist *evlist = evsel->evlist;
-	int total_cpus = cpu__max_cpu().cpu;
+	int nr_possible;
 	struct perf_counts_values *counts;
 	struct bpf_perf_event_value *values;
 	int reading_map_fd, err = 0;
@@ -305,9 +398,14 @@ static int bperf_cgrp__read(struct evsel *evsel)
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
 
@@ -326,10 +424,15 @@ static int bperf_cgrp__read(struct evsel *evsel)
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
 
@@ -345,6 +448,7 @@ static int bperf_cgrp__destroy(struct evsel *evsel)
 
 	bperf_cgroup_bpf__destroy(skel);
 	evsel__put(cgrp_switch);  // it'll destroy on_switch progs too
+	bperf_cgrp__free_cpu_slots();
 
 	return 0;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

