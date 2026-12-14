Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227684;
	b=KnsKkVMXhYadRR+EdcwxVgOmByMoaQyD5oGvJUiNysGn5/+PXumw00SVAX5HfpqFXzcC
	 hPL3IQIVo0HQ6c/YLS2H4T/6b7KXUflYgbrh8CUFd+/71hpA2z/Pt0JKZ8Iv2wSaYGyiP
	 ESz/fKDkyW0Sq79hA9BMCVcpwA51smS1Fq6kN6MMVgzDvOj/2MCOvs3sJ1tEsZfSBWAgp
	 pHNsDWxJretvEsF69Gp1DY1iq9TQ73TRp7Y+pNNHyjsehEp1YSh46G4a5vUxsKNYt8iaa
	 0fZ4EnoF/vLOP4GUr8zYssMZdgvEdW301Xm6PianOSB6z69/1U5g8De+40niJZAi+zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/x37bKQRBD5NdsrGoQRwgPByCRKhfyB0x/lzzHFbzLo=;
	b=vQn/mlVlH/etjiP7Z/aCGgk/+gTbj7eDKdWXPDF+9GN4zEHedONzNsQx6tcxOJ38qYnz
	 B7yU3iaECRxjB04IOJyx0Y+fTUYgzVl7JLI7SAzsSepx14ED+yaMBUUvzTUsx/VA/YJNZ
	 AV2KuLKg/Sg6xG8Vj2cwYCU2555guWzxR7py2hdV+sASqMNnrSckEIoLO+HrATNBgJ/WV
	 /oCJOvskQVtgsa5bmiYGXzDeNc+v0/wdQXJppd6TC6rrc3zMrbywAe0Xgfaq+ABqtuLCC
	 GQlSGlFe5w7uIdgHmMk5tZqclUzQx8jUtF6rWkezcxNFS+f9nMB252XOFZZ2L+osVEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WJj8Yk9w;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4D8606A32F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 05:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4D8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WJj8Yk9w
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so7438255eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 21:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797227683; x=1797832483; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/x37bKQRBD5NdsrGoQRwgPByCRKhfyB0x/lzzHFbzLo=;
        b=WJj8Yk9w4HyJxtjjFFq/n9N8ASTiPaSRTLiN846Ulw1LljfRw8VbwqaWc3AY5LIyip
         SgEWKzbupuYdcPBfUWWB+0C316eGBamgUZxctkOGfU3WrS09iGiHzVOX+fP1tQWwJKvs
         tvca6xwF9/dRu/Kad/U05qkEfFYKCjvojmv6Qcc1wl8kZxnY2TF93AbKfOMSRckyGA3L
         XhwicGLRJjTY4N7r5T6UshsSiM3ndma+d4pGIibpbTFfPe2+pUpJ+VjZ49r6u+/3A72T
         wwp9kdJSRb+OgqqMvTvLZdXoBK191ljjysYhKn1UCG9JPPQRUZO3Gly0ZtXgU5p7SASa
         TpIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797227683; x=1797832483;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/x37bKQRBD5NdsrGoQRwgPByCRKhfyB0x/lzzHFbzLo=;
        b=XeRu22nZNCu9fC3bRnPPiAEZqO4rgxk/WJHjhyXBjOgsNJmU+BZMR5K9sfw4Te3HD5
         zEazF53/VgjTiO916pE4H5EegOO1E47U1NsUeoLN8ZOPCWcifux73ndKHw01Dz/afhDE
         gRsGWMMd7dOkiAkhcrRtTpNZmckchckk9sjZwnYHZZkXmiVx2nPtPvFugbxStslQEMaR
         BVnrM8jTm80LEa/DoyiC9WlPdrYo2cLQdnyGv5eJ9/h3XBAv8QvUCRrEfwZQcvY5Hk+u
         DZHjQbheDh1QHAwogGmV6Q3hN296P58skXq2tTxusQZ91bsdOBup8tNe4E+wbgfgN3qI
         5yoA==
X-Forwarded-Encrypted: i=1; AL+hErHeeXIwENLekfA9HdMnlhEZani/QoG5HXrCZ8G70k0iw4ui2gBqE2tE8eOTFRfpY60ZDyVpC2Q4UDHTDJp6DXRB@vger.kernel.org
X-Gm-Message-State: AB4q+uFRQmEGOkkbtYWOI9p2SgWZtBUM34ZeSesDe0bvyR2oQ6LPwpY3
	srVVpR7cae4bSyY3KHiIc4dBIWbVq0YgSJO9Np28YuIUSv7nks+57kp/CyfvLQEvnFzNVk+Yo+8
	41jfmpfP9mg==
X-Received: from dyq13-n1.prod.google.com ([2002:a05:693c:a78d:10b0:38a:e73:b79a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6d08:b0:384:7b4c:8564
 with SMTP id 5a478bee46e88-389fc9a2eddmr5916146eec.41.1797227683004; Sun, 13
 Dec 2026 21:54:43 -0800 (PST)
Date: Sun, 13 Dec 2026 21:54:23 -0800
In-Reply-To: <20261214055428.1575757-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214055428.1575757-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214055428.1575757-2-irogers@google.com>
Subject: [PATCH v1 1/6] perf stat bperf cgroup: Populate maps before attaching
 and drop dead PERCPU_ARRAY updates
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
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

