Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417958;
	b=I436vujuNcyWSxbNWr7/25MwqtSdGZcdbAitTWtE9osgFLNsZgbZmX/J1UQ55gnutM00
	 f8FF5frKcWqASXLkRqdu7jnJFiCsBnLrdoofzT0Rc95jyiZOO+XY7jjcGDHKIs32zPMv6
	 2HzyGYUCWRIsuBS/i9K87qO7Zxd5CKaz+T1UPi/+n09nFVakMtFaxw1MxHQ3CU3ios8nI
	 6HxyPGaai5jh9LrAZ/ZdLjN1InDiHdwHFXsgXvFcwFT76vsHWOhr4PTpNqJiFnzFPFhh/
	 F57T9qt7OZswFWnEkdOrYucS5aQQ9nZGcO9l13tWzv/8Jpx1rMD60q4wmYucQVmogsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eXfoTf4/8iCbowt5v8t6oZ4Zkr8eLuq0IiY/Ncp/9eU=;
	b=zj81XrjqvH1kW5R6BGR3oUsC02vTVsOj8Ygc2FJhNW6+HDfyM3EudxutvXcykMZ8NRe6
	 tsydKIMzE2Cm4CAk+UKyNxqlVyy/PYiK5wu5quuCJST2Q6IhOYkzshI/hV7jz3KokLOql
	 Yp7YL55Q+RjfB0ANilmJleCLQhY0n6wG5VvmupIAMGJxAQN5fgopqDMhRyf1HDy+GE/2Z
	 wPYRy+6/fkwEsp2cUFrOloNdoJm5pPJEjRuLKG5l5rZ8ToNlZf7xTz3iizu4KFpji8u2g
	 kN4Qun1zx75QSPu7XNeiTgf72sv6IrzeGTTGHuN/iYD+5Jfd/xjsOy6h6kOWKaW3x4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OneKxmJb;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17D2606A6A2
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 20:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17D2606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OneKxmJb
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so2630902eec.0
        for <linux-perf-users@vger.kernel.org>; Fri, 04 Dec 2026 12:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796417957; x=1797022757; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eXfoTf4/8iCbowt5v8t6oZ4Zkr8eLuq0IiY/Ncp/9eU=;
        b=OneKxmJbmlr4lK1xjSmS5Vcilttg0L2bbjOg5S5m3BKcnu+WQ9Tn89Tl8hw0EeCLxV
         V+nliRPDhyKac/iHfsXDj+lh4xjAikJQ1N/Iq7qpmMzCrW3smS5/lOBAlBKSx+n+seAa
         mQVVFqJp7feN30mrdInQzS1VYlEUo+fH0BiTI0yWBBVIDR0jq8QST6ofwLobp1F2jsBP
         zJjgQM/Cgr0oIndieulbH+PT1WVkZ/AquJyltQ/uYzu3VmSgiNx3zcsJ1KMq1xTrX/0R
         wLVE+3dqXathGURubbfo3gqxqnGexl2ECyDY7jPbcmNCMFVfuhRcE+j2uIDrdXIMC4Ji
         pDjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417957; x=1797022757;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXfoTf4/8iCbowt5v8t6oZ4Zkr8eLuq0IiY/Ncp/9eU=;
        b=YtGVvKHOMTdSg+/iRJ8gf+NNjrT9F72EtbKiNLVRZdgmbg7qX25iBdjfedvTq3VGhD
         8IDYJYlP0Jccs21FuGWyvWC5a7wI5Kd9Zjvl4/IGxEfMs7I6lrJcBpWVli1TkzSSacLU
         PM4LISfw3r/ggl5GMIdsfQ7qP88OvU9c24XgmjvFSW7Wo5wd+IJnhGGVfsclMQcxm2Zg
         xSkJhun42m9C5q2xKikbBUEfMR8aVPeh8wvtWlmny4JK5R4GDMBOSNAW3+oMfrsAuD9v
         s9xjIEl7nybb0rUDZu/1Q94Z/P3mltxbpp16dRlLtVqROTQif47MfyFRNInpsutslYTk
         vxuQ==
X-Gm-Message-State: APuU4Z/3iNlqRK3+ltI/Pw0i+nirkRkek3FmB6tFNK++rzhYNt0Li6xW
	kwudLn2e2Dj/YIMcZNbqlsCrGJiS0cxFq1UtAZKhvvy31d1N6ds6o3UVo3iGEM1Oum9ueENUQQR
	8BMtUw61n4cq4DnJzZwta3awqOy3aBoWezAnZACzmH2PqPAfYXUpGQpy+0At/rP2sgc+/WV3bDd
	SzVyqeJUNTWt6MSrCrbHEvNllIZU2wXnODB79LXdanIcz4tPAux4LEPvs=
X-Received: from dyjz2.prod.google.com ([2002:a05:7300:b02:b0:37a:8a0f:3aba])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:3aa5:b0:386:a728:6c11
 with SMTP id 5a478bee46e88-3875211c357mr3068510eec.17.1796417956628; Fri, 04
 Dec 2026 12:59:16 -0800 (PST)
Date: Fri,  4 Dec 2026 12:58:52 -0800
In-Reply-To: <20261204205854.3973609-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204205854.3973609-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204205854.3973609-7-irogers@google.com>
Subject: [PATCH v4 6/7] perf bench synthesize: Add --procmap-query option
From: Ian Rogers <irogers@google.com>
To: linux-perf-users@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com, 
	acme@kernel.org, namhyung@kernel.org, jolsa@kernel.org, 
	adrian.hunter@intel.com, james.clark@linaro.org, dsahern@gmail.com, 
	andrii@kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a --[no-]procmap-query option to 'perf bench internals synthesize'
so that synthesizing mmap events using the PROCMAP_QUERY ioctl can be
compared with parsing the text of /proc/<pid>/maps. The mode used is
printed at the start of the benchmark. As the text parser may be
wanted for debugging or comparison when recording, also add a
core.procmap-query perf config option that, when false, disables the
use of PROCMAP_QUERY. Export perf_event__procmap_query_supported() so
the benchmark (and tests) can query whether the running kernel supports
PROCMAP_QUERY synthesis.

  $ perf bench internals synthesize --no-procmap-query
  # Running 'internals/synthesize' benchmark:
  Reading mmaps using /proc/pid/maps text
  Computing performance of single threaded perf event synthesis by
  synthesizing events on the perf process itself:
    Average synthesis took: 273.436 usec (+- 2.084 usec)
    Average num. events: 62.000 (+- 0.000)
    Average time per event 4.410 usec
    Average data synthesis took: 1680.164 usec (+- 12.119 usec)
    Average num. events: 333.000 (+- 0.000)
    Average time per event 5.046 usec

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Documentation/perf-bench.txt  | 4 +++-
 tools/perf/Documentation/perf-config.txt | 6 ++++++
 tools/perf/bench/synthesize.c            | 7 +++++++
 tools/perf/util/config.c                 | 4 ++++
 tools/perf/util/synthetic-events.c       | 5 +++--
 tools/perf/util/synthetic-events.h       | 7 +++++++
 6 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/tools/perf/Documentation/perf-bench.txt b/tools/perf/Documentation/perf-bench.txt
index c65dd8f4131f..ca53d6de2851 100644
--- a/tools/perf/Documentation/perf-bench.txt
+++ b/tools/perf/Documentation/perf-bench.txt
@@ -349,7 +349,9 @@ Suite for evaluating multiple epoll_ctl calls.
 SUITES FOR 'internals'
 ~~~~~~~~~~~~~~~~~~~~~~
 *synthesize*::
-Suite for evaluating perf's event synthesis performance.
+Suite for evaluating perf's event synthesis performance. The
+--no-procmap-query option reads mmaps by parsing the text of
+/proc/<pid>/maps rather than with the PROCMAP_QUERY ioctl.
 
 *symbols*::
 Suite for evaluating ELF symbol loading, sorting, and lookup performance.
diff --git a/tools/perf/Documentation/perf-config.txt b/tools/perf/Documentation/perf-config.txt
index 6cff6f26af8d..e68d6bfa32c3 100644
--- a/tools/perf/Documentation/perf-config.txt
+++ b/tools/perf/Documentation/perf-config.txt
@@ -210,6 +210,12 @@ core.*::
 		Sets a timeout (in milliseconds) for parsing /proc/<pid>/maps files.
 		Can be overridden by the --proc-map-timeout option on supported
 		subcommands. The default timeout is 500ms.
+	procmap-query::
+		When 'true' (the default) mmap events for existing processes
+		are synthesized using the PROCMAP_QUERY ioctl on Linux 6.19+,
+		if supported by the kernel, which also provides the build ID
+		of the mapped file. When 'false' the text of /proc/<pid>/maps
+		is parsed.
 	addr2line-disable-warn::
 		When set to 'true' disable all warnings from 'addr2line' output.
 		Default setting is 'false' to show these warnings.
diff --git a/tools/perf/bench/synthesize.c b/tools/perf/bench/synthesize.c
index fdc5465db3f0..db2747fd4e09 100644
--- a/tools/perf/bench/synthesize.c
+++ b/tools/perf/bench/synthesize.c
@@ -41,6 +41,8 @@ static const struct option options[] = {
 		"Number of iterations used to compute single-threaded average"),
 	OPT_UINTEGER('I', "multi-iterations", &multi_iterations,
 		"Number of iterations used to compute multi-threaded average"),
+	OPT_BOOLEAN(0, "procmap-query", &synthesize_procmap_query,
+		    "Use PROCMAP_QUERY, if supported, rather than /proc/pid/maps text"),
 	OPT_END()
 };
 
@@ -268,6 +270,11 @@ int bench_synthesize(int argc, const char **argv)
 		return err;
 	}
 
+	printf("Reading mmaps using %s\n",
+	       synthesize_procmap_query && perf_event__procmap_query_supported()
+			? "the PROCMAP_QUERY ioctl"
+			: "/proc/pid/maps text");
+
 	if (run_st)
 		err = run_single_threaded(&host_env);
 
diff --git a/tools/perf/util/config.c b/tools/perf/util/config.c
index 0e6b77a0a5e7..83963e607506 100644
--- a/tools/perf/util/config.c
+++ b/tools/perf/util/config.c
@@ -39,6 +39,7 @@
 #include "util/evsel.h" /* evsel__hw_names, evsel__use_bpf_counters */
 #include "util/hist.h" /* perf_hist_config */
 #include "util/stat.h" /* perf_stat__set_big_num */
+#include "util/synthetic-events.h" /* synthesize_procmap_query */
 
 #define MAXNAME (256)
 
@@ -483,6 +484,9 @@ static int perf_default_core_config(const char *var, const char *value)
 	if (!strcmp(var, "core.proc-map-timeout"))
 		proc_map_timeout = strtoul(value, NULL, 10);
 
+	if (!strcmp(var, "core.procmap-query"))
+		synthesize_procmap_query = perf_config_bool(var, value);
+
 	if (!strcmp(var, "core.addr2line-timeout"))
 		symbol_conf.addr2line_timeout_ms = strtoul(value, NULL, 10);
 
diff --git a/tools/perf/util/synthetic-events.c b/tools/perf/util/synthetic-events.c
index 4152d0ae5270..b4ec38bfa547 100644
--- a/tools/perf/util/synthetic-events.c
+++ b/tools/perf/util/synthetic-events.c
@@ -54,6 +54,7 @@
 #define DEFAULT_PROC_MAP_PARSE_TIMEOUT 500
 
 unsigned int proc_map_timeout = DEFAULT_PROC_MAP_PARSE_TIMEOUT;
+bool synthesize_procmap_query = true;
 
 int perf_tool__process_synth_event(const struct perf_tool *tool,
 				   union perf_event *event,
@@ -716,7 +717,7 @@ static void procmap_query__probe(void)
 		pr_debug("PROCMAP_QUERY not supported, reading maps files as text\n");
 }
 
-static bool procmap_query__supported(void)
+bool perf_event__procmap_query_supported(void)
 {
 	static pthread_once_t once = PTHREAD_ONCE_INIT;
 
@@ -1016,7 +1017,7 @@ int perf_event__synthesize_mmap_events(const struct perf_tool *tool,
 	event->header.type = PERF_RECORD_MMAP2;
 	state.t = rdclock();
 
-	if (procmap_query__supported())
+	if (synthesize_procmap_query && perf_event__procmap_query_supported())
 		rc = synth_mmap2_state__procmap_query(&state, fd);
 
 	if (rc > 0)
diff --git a/tools/perf/util/synthetic-events.h b/tools/perf/util/synthetic-events.h
index 243115ea61ae..bb9e691e3c4c 100644
--- a/tools/perf/util/synthetic-events.h
+++ b/tools/perf/util/synthetic-events.h
@@ -41,6 +41,13 @@ enum perf_record_synth {
 
 int parse_synth_opt(char *str);
 
+/*
+ * Synthesize mmap events using the PROCMAP_QUERY ioctl, when supported by the
+ * kernel, rather than parsing the text of /proc/<pid>/maps. Defaults to true.
+ */
+extern bool synthesize_procmap_query;
+bool perf_event__procmap_query_supported(void);
+
 typedef int (*perf_event__handler_t)(const struct perf_tool *tool, union perf_event *event,
 				     struct perf_sample *sample, struct machine *machine);
 
-- 
2.56.1.915.g69d5ec7298-goog

