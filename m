Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292392;
	b=BRTnJ0Fcyr870vGvjQwjuhX992NwH8a5P5H5ljcZ0MHQJYdY2VPkI6xEWo9EXJX2FwPJ
	 G3vQ8v9SFJWnsgV7uZ81xityW62HBlnKYplnvPNgtRskOPzyYlIowEHm9LnbbE1jgMIDF
	 tKFK6xDNsz07xGP1eqKziBhOOeMkn/ZJmCl2VfO5HeuUQDeTHZU4LfYtxVNOFKPNVFgwp
	 HRl8R1bjHuxRUPQf2Z3mmiHBdTzApDu01c+YHlZXYSyVq8sxwRTaGddURRsj3r/nWc7u2
	 hLerUrpCj5uNo9lIkKn2HwVavP6JePb1tHvicnhzZ5CQtDpZtZeTCGp8eRPH7JrXiGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/x37bKQRBD5NdsrGoQRwgPByCRKhfyB0x/lzzHFbzLo=;
	b=tRh6l90x2yDJgldoR5Fub3rVJpboXQGT2yqcvkfvqBInTnoVPqDFParIHc6R3y1SpS3k
	 WQmXKOeJ6B3HSjHwqpv+D+kdcP0yDuj+8zXJHnqEUfX/GM6S/02TvHjXxm8A0gI6J97Ca
	 ZKBwaF5RBZilGDIi+ugvKn2AGTF89/sS7aSjgadshAgrqLTWhum43JU6yfdh44ORDzC0d
	 TMJs3ynZin1MvuYBcw/b4WUhl3jDmqEnRie3wFuWWs1rzuEuoUCdN7AmWlk68w/EhL4W/
	 XhPd2PILSvpXfcUZ8+d/9vXshn3cTFanFbsODb8hzT4e7PLgVC68GBvinZWZZNp5VXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZlD0JAWu;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB283606A32D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB283606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZlD0JAWu
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71b793871dcso369219eaf.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292390; x=1797897190; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/x37bKQRBD5NdsrGoQRwgPByCRKhfyB0x/lzzHFbzLo=;
        b=ZlD0JAWub2zghlxbkMMQetQN+GUacbt4PlzumbDDzkgoi2rVKViRMcYVirJ/O0gbqG
         14Nbq6B4fs95V1AXQe9MQSiydjtfo37yRRY+TaPzfXMdfgGKf4C3XBqnwCCXEBwcPq4L
         YIoC8arKISaxVwjKQRu74wi7c8zHrbTihXkTfWbidh5qtiTXBtIG79GZQAvHI/qtI7nd
         oCqY5hEdVLeoW7SSLoxGxzS/IHq7Ju3vcXKXQhvDCHZO80f1ePDfXi2yqEwaIuIKWKWj
         DZblZAsflOAQu+G5pHRCg3Nob21Lp/fw+0tGx7PmKhmiV2z4oHFsrbJCJRU8PFTeLjsb
         t7kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292390; x=1797897190;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/x37bKQRBD5NdsrGoQRwgPByCRKhfyB0x/lzzHFbzLo=;
        b=LwuUtPPXO8Us9H2uvAHr6ICAUvnP5jsCett3ic7Nztjo9G/pzDxnE33l8xCsDohj9t
         Lxs26ZX9NKNqYTDcN0v+nmnsnbxtrqMJrRM/4o49EOhoVFXOUN9oKMAHtKhRuO6kKsz2
         FPoZ4Ubkt1kHd+6yT6tBMC+qM2Hgmca3gM1Nd+J5q8IXKNw9/1NFtu+9RgH8E/cjw05m
         4KYLTKpt5rRnl99s69oesjAp68WaEqcUmGFSKhrMMh5W8C3ya3zKz+qfQ4dylFSUFpEi
         PqQob2OyDMI1cgY3NSzebHLD9sUSz/6JUmYfOqc95UyBxWGu7n1mtxio+/kxDJksKh7l
         mz9Q==
X-Forwarded-Encrypted: i=1; AL+hErFoLYEdFZBbmT4GvVCsFog6/DsX9rfJ7lZT6IW7NXutAfBi5dsxvzlUjn7rYhdJkqy7nk2HZMIsL6yz0l0jwLT2@vger.kernel.org
X-Gm-Message-State: APuU4Z/f4oILAgLurO6lWKJLSkdyMJ8cWFi0eTRZr7a4VfzTVzRUTI4Z
	GVcqHQxDcDGw7lVgM40BHHHveeYeEdCFd31SIat6YZtmuTSK/rVK4OL+sdcj7WXmlZAa7RewKln
	uuOmEjlqOxQ==
X-Received: from jagp12-n1.prod.google.com ([2002:a05:6638:8c:10b0:624:431a:23ce])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:8105:b0:71c:5797:360d
 with SMTP id 006d021491bc7-71c62520248mr7272738eaf.80.1797292389592; Mon, 14
 Dec 2026 15:53:09 -0800 (PST)
Date: Mon, 14 Dec 2026 15:52:53 -0800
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
Message-ID: <20261214235301.2946772-2-irogers@google.com>
Subject: [PATCH v2 1/9] perf stat bperf cgroup: Populate maps before attaching
 and drop dead PERCPU_ARRAY updates
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In bperf_load_program(), on_cgrp_switch was attached to the per-CPU
PERF_COUNT_SW_CGROUP_SWITCHES events before the global events and
cgrp_idx maps were populated. Early cgroup switches could therefore
observe partially initialized maps (and would cache stale empty
entries once ancestor caching is added).

Reorder bperf_load_program() so both events and cgrp_idx are fully
populated before opening cgrp_switch and attaching on_cgrp_switch.
Also drop the dead bpf_map_update_elem() fallbacks after NULL
lookups on BPF_MAP_TYPE_PERCPU_ARRAY maps (prev_readings and
cgrp_readings), since PERCPU_ARRAY elements are pre-allocated and
lookup only returns NULL for out-of-bounds keys.

Fixes: 944138f048f7 ("perf stat: Enable BPF counter with --for-each-cgroup")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/bpf_counter_cgroup.c        | 38 ++++++++++-----------
 tools/perf/util/bpf_skel/bperf_cgroup.bpf.c | 13 ++-----
 2 files changed, 21 insertions(+), 30 deletions(-)

diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_counter_cgroup.c
index 4e5f4b9dd442..43eaa405c7b4 100644
--- a/tools/perf/util/bpf_counter_cgroup.c
+++ b/tools/perf/util/bpf_counter_cgroup.c
@@ -124,26 +124,9 @@ static int bperf_load_program(struct evlist *evlist)
 		goto out;
 	}
 
-	err = -1;
-
-	cgrp_switch = evsel__new(&cgrp_switch_attr);
-	if (evsel__open_per_cpu(cgrp_switch, evlist__core(evlist)->all_cpus, -1) < 0) {
-		pr_err("Failed to open cgroup switches event\n");
-		goto out;
-	}
-
-	perf_cpu_map__for_each_cpu(cpu, i, evlist__core(evlist)->all_cpus) {
-		link = bpf_program__attach_perf_event(skel->progs.on_cgrp_switch,
-						      FD(cgrp_switch, i));
-		if (IS_ERR(link)) {
-			pr_err("Failed to attach cgroup program\n");
-			err = PTR_ERR(link);
-			goto out;
-		}
-	}
-
 	/*
-	 * Update cgrp_idx map from cgroup-id to event index.
+	 * Populate global perf events and cgrp_idx before attaching
+	 * on_cgrp_switch so early context switches see initialized maps.
 	 */
 	cgrp = NULL;
 	i = 0;
@@ -206,6 +189,23 @@ static int bperf_load_program(struct evlist *evlist)
 		}
 	}
 
+	err = -1;
+	cgrp_switch = evsel__new(&cgrp_switch_attr);
+	if (evsel__open_per_cpu(cgrp_switch, evlist__core(evlist)->all_cpus, -1) < 0) {
+		pr_err("Failed to open cgroup switches event\n");
+		goto out;
+	}
+
+	perf_cpu_map__for_each_cpu(cpu, i, evlist__core(evlist)->all_cpus) {
+		link = bpf_program__attach_perf_event(skel->progs.on_cgrp_switch,
+						      FD(cgrp_switch, i));
+		if (IS_ERR(link)) {
+			pr_err("Failed to attach cgroup program\n");
+			err = PTR_ERR(link);
+			goto out;
+		}
+	}
+
 	/*
 	 * bperf uses BPF_PROG_TEST_RUN to get accurate reading. Check
 	 * whether the kernel support it
diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
index c2298a2decc9..79be507e9518 100644
--- a/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
+++ b/tools/perf/util/bpf_skel/bperf_cgroup.bpf.c
@@ -164,14 +164,8 @@ static int bperf_cgroup_count(void)
 		key = idx;
 		// this is per-cpu array for diff
 		prev_val = bpf_map_lookup_elem(&prev_readings, &key);
-		if (!prev_val) {
-			val.counter = val.enabled = val.running = 0;
-			bpf_map_update_elem(&prev_readings, &key, &val, BPF_ANY);
-
-			prev_val = bpf_map_lookup_elem(&prev_readings, &key);
-			if (!prev_val)
-				continue;
-		}
+		if (!prev_val)
+			continue;
 
 		// read from global perf_event array
 		key = idx * num_cpus + cpu;
@@ -197,9 +191,6 @@ static int bperf_cgroup_count(void)
 					cgrp_val->counter += delta.counter;
 					cgrp_val->enabled += delta.enabled;
 					cgrp_val->running += delta.running;
-				} else {
-					bpf_map_update_elem(&cgrp_readings, &key,
-							    &delta, BPF_ANY);
 				}
 			}
 		}
-- 
2.56.1.987.g2ec0ab4260-goog

