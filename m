Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365425;
	b=IR5eelZlf0lsI+ZwpeewwjIDlJ+Xq0WVLtaxFJzzIFA8RRUEzDqxgBt86x1nkqh7nOeY
	 KJu6qkuXkPR0/T532/Ocm+A+/vIHvryKZ2ncvEmWnLu6QTwkn2qGiWfN02CZHowbN2WVv
	 ocjcwp89X7jguPHWjtztWMi9dYZVb37/zrXQdWnjbqwYiVu8ATxBWbMktpZP0OpTK0xL6
	 SfMhbZIxAcilHKeBOm7FoKAHeQygf7tST/bwFjq38Knw/k/QCWm+a9eNAnNX+NtH00dlg
	 93wydIVdAV15KFmF60A55TlE8Uos/Q8IZOr7MG0dPVIEEzmjsDOHDt41aFuX39SEanw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XOzG3jgyLw7ccC0ioygmzYTMSWcZmSUQ7OwSWkF/6xM=;
	b=5YaajyfK+44V+uzrk2LVsWNNIigreetNOoGCILwGc/d4CUkjS2kG0MEJpbXthd4kBNhe
	 I+FDwhUSvqFAwEq+4InytvVnb/TGRC4HQKviEe0S0XdMAfqtrRW8DxaHRki0LI/PMtG8V
	 3iRi0ydUbVixpzdLEJSrhlJCySdDc1HAcd0LVKV5xa06DOXnU+paKdQNfq7uC5kJELhzv
	 up8cdPFAHkJRLqUV6P+gkSGSoMjXPi2LBpRjbXejriHv94/iP7xSL23XMLUgalZ65vTmk
	 l9iVLxSbnb2XK5k2CczcJCOHBMmm75m5KoV5v9aQK+F4a3lPwQ9ANQdDcayNy7wMwHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N4lwNIA7;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E47606A6AB
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 06:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E47606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N4lwNIA7
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so1834587eec.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 22:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796365424; x=1796970224; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XOzG3jgyLw7ccC0ioygmzYTMSWcZmSUQ7OwSWkF/6xM=;
        b=N4lwNIA7/EeFClSX875gyg/n8TVVm49mae3Y2JNXGHWSQ/R7M7ioM3vtd4lxszrAMS
         8FjJVxsdCNopEgTdlXKSrxt0DOhWuhYE9+PGNdujyS39gdekwbdEDrtoHovQN+Oe753j
         shP2K3yymsUxBym+6xvjh2f7BN36z/CSj1B/KNhQdyWM36Qli2YZ8xgQaVfbIx88krps
         DENIQunKDteDKx6VFquhDbj5o2AlfBMjPKE318U1T1e/3DEXumrL6lmb5Y1v9p2zpwcN
         dgSGRMSJYsScOWq3aaGpmuZK76k24KsnBz8hsnNz6zkJGrKm5+PygZgeSwXFNP15fsUf
         oBMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365424; x=1796970224;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOzG3jgyLw7ccC0ioygmzYTMSWcZmSUQ7OwSWkF/6xM=;
        b=m4DuxyfIkwL8yRkvua/WJLpc6Qm54l6sCrSt8omhjsrBmHbGRwgUB8UBMZzQ3fPh7M
         w8vXEKHNq2PJjcMUR9jMhpbCvfF88pdewjMlSDOIozqmW4tUR7CoJNEL/sQvST8ZLMxw
         ejJG83fi3kx7e+D0msEvMsKJrMOJ7LN+Uu2y7LFfexac354UM6qdSH8m1jw/NYgDoSXl
         iWHe06ItgFAUFm5FGqhsuFYuu8doeuDQxH712rgPHv2JOzY1hSCmHPjUmhDAWqia8CMO
         KCbsrwUFWbuQhvY6ovff1oJV0BpMKvdzQw2A0mFdUuBgBSoHgCeX/xwQ3VlZDEQ3jrV8
         uiJA==
X-Gm-Message-State: APuU4Z81kQ66OyKYUXgTdoQ7Vzl6AnVdglVFja5ab90EC6p1x87dR/e1
	kZNPlMDs5vypY631PJX3gw/9ZrnrjNn5asHzUBi7z8+aKmFCtjokewOADOwVMNqidHEvV0h1Q9A
	asMixhy3teeK36pJ+K8qJOYq2VjWO+iiJOQ6f1b8WHbeqfiV2QM2OI+jX3BOAifRDIDAfV5UlIS
	p7tg1GvYgYTXmrtBMmDeGALgo0P8Qw1bbOBsFEdRIYN6/5oIbGKrtwyMo=
X-Received: from dyin9.prod.google.com ([2002:a05:7300:2449:b0:36a:ead:4dcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:c019:10b0:381:1eb7:938e
 with SMTP id 5a478bee46e88-38751fc9377mr1282343eec.4.1796365423508; Thu, 03
 Dec 2026 22:23:43 -0800 (PST)
Date: Thu,  3 Dec 2026 22:23:27 -0800
In-Reply-To: <20261204062328.2508164-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204062328.2508164-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204062328.2508164-7-irogers@google.com>
Subject: [PATCH v3 6/7] perf bench synthesize: Add --procmap-query option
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
use of PROCMAP_QUERY.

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

Notes:
    This change was developed with the help of an AI coding assistant
    (Gemini in Jetski), which wrote the initial code, tests and
    changelog; it was reviewed, built and tested by the author.

 tools/perf/Documentation/perf-bench.txt  | 4 +++-
 tools/perf/Documentation/perf-config.txt | 5 +++++
 tools/perf/bench/synthesize.c            | 6 ++++++
 tools/perf/util/config.c                 | 4 ++++
 tools/perf/util/synthetic-events.c       | 3 ++-
 tools/perf/util/synthetic-events.h       | 6 ++++++
 6 files changed, 26 insertions(+), 2 deletions(-)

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
index 6cff6f26af8d..aad31a33ce56 100644
--- a/tools/perf/Documentation/perf-config.txt
+++ b/tools/perf/Documentation/perf-config.txt
@@ -210,6 +210,11 @@ core.*::
 		Sets a timeout (in milliseconds) for parsing /proc/<pid>/maps files.
 		Can be overridden by the --proc-map-timeout option on supported
 		subcommands. The default timeout is 500ms.
+	procmap-query::
+		When 'true' (the default) mmap events for existing processes
+		are synthesized using the PROCMAP_QUERY ioctl, if supported by
+		the kernel, which also provides the build ID of the mapped
+		file. When 'false' the text of /proc/<pid>/maps is parsed.
 	addr2line-disable-warn::
 		When set to 'true' disable all warnings from 'addr2line' output.
 		Default setting is 'false' to show these warnings.
diff --git a/tools/perf/bench/synthesize.c b/tools/perf/bench/synthesize.c
index fdc5465db3f0..c1217f5c1fb3 100644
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
 
@@ -268,6 +270,10 @@ int bench_synthesize(int argc, const char **argv)
 		return err;
 	}
 
+	printf("Reading mmaps using %s\n",
+	       synthesize_procmap_query ? "the PROCMAP_QUERY ioctl, if supported"
+					: "/proc/pid/maps text");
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
index fe2c36962d1d..d84449c7e98c 100644
--- a/tools/perf/util/synthetic-events.c
+++ b/tools/perf/util/synthetic-events.c
@@ -54,6 +54,7 @@
 #define DEFAULT_PROC_MAP_PARSE_TIMEOUT 500
 
 unsigned int proc_map_timeout = DEFAULT_PROC_MAP_PARSE_TIMEOUT;
+bool synthesize_procmap_query = true;
 
 int perf_tool__process_synth_event(const struct perf_tool *tool,
 				   union perf_event *event,
@@ -1017,7 +1018,7 @@ int perf_event__synthesize_mmap_events(const struct perf_tool *tool,
 	event->header.type = PERF_RECORD_MMAP2;
 	state.t = rdclock();
 
-	if (procmap_query__supported())
+	if (synthesize_procmap_query && procmap_query__supported())
 		rc = synth_mmap2_state__procmap_query(&state, fd);
 
 	if (rc > 0)
diff --git a/tools/perf/util/synthetic-events.h b/tools/perf/util/synthetic-events.h
index 243115ea61ae..2f018c51b98e 100644
--- a/tools/perf/util/synthetic-events.h
+++ b/tools/perf/util/synthetic-events.h
@@ -41,6 +41,12 @@ enum perf_record_synth {
 
 int parse_synth_opt(char *str);
 
+/*
+ * Synthesize mmap events using the PROCMAP_QUERY ioctl, when supported by the
+ * kernel, rather than parsing the text of /proc/<pid>/maps. Defaults to true.
+ */
+extern bool synthesize_procmap_query;
+
 typedef int (*perf_event__handler_t)(const struct perf_tool *tool, union perf_event *event,
 				     struct perf_sample *sample, struct machine *machine);
 
-- 
2.56.1.915.g69d5ec7298-goog

