Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360406;
	b=BCGog28IIuSSNxdcsvc0lKEkmJJQoyMlZ0n7Kuvq1hLisBDMsxgalQMegTRiWFZVGTqd
	 PSBYHfacIUX6WOo8A/USM5MWD7imP9oPeDSCpapZbQjILT1+4o0dOayERycfXh+jMlG5W
	 ZW2xUfixChpmFk40cCcoosSWo+BuUXrxWpjfUKyBXUTnFiati9EhIZOCC07+up3/aKv0+
	 zuhDTq9k2pcyVgitpVoMWE/eAsD1navvXwC/NGSIlXgP2pkoG26ejqrnv+afIFl4SrNjE
	 YVjVs15D7nrkpVegaszH6zToKELhvrhAtiMwyYg9xI/lw+Qzncz1AJOWDqluXpBWBsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=hH0WeM1tZ9g4W+ZAcRgPmD+1ktsacg/rNA2IwLqwgpA=;
	b=ZZDgNJg8Wvyxp+tzJrw7pa12N86x1B6AGRzZE7xntXHu+UmuEHvTe7Dq8/k+/CPwncMC
	 gq5fc/wTtREv23wIwuJHuRBEC10LDktmGMBFTQ1/64Ew+XpCw4y2btc37e+HPrhvlMsLa
	 /WALeE9AoboKGngjj6jL95MqL3sFZzDf9UxHGoBTimwWmEPFLZlVkWdpg6AARHz02/A6h
	 VdXB6RedoUR8AvpGcWuCX/kt+7Os0mhdskDjLvXiCFK8DrCQhFhrM3bzXRGNssLiRWKRf
	 DMBrYafZIenSEVxTeWAtc37qpzoiTmxExLdiiKyVWrVNsZFifEHYtzxsRoZ80fmM7zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JIfwuLYe;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFBC606A6B4
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 05:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BFBC606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JIfwuLYe
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b56c696405so1627324c88.1
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 21:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796360405; x=1796965205; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hH0WeM1tZ9g4W+ZAcRgPmD+1ktsacg/rNA2IwLqwgpA=;
        b=JIfwuLYeI+kGyNGH/KJz2ih4ErR46U3G7mpH0y+GyfUr17wR8cB1Ko7ww0Oc01keV3
         0QVnyJKXFgIDbj3EEUJhuvbxg2KnE++L/ud1iiKy6w6Xo5lvj7YMg58f5A/7DM2njwjh
         9uPeivWiNbztzOna1s8tng1UnLt0TrMDokKJEoAePAnr0YEEq2QrTHcMAou6itXlH/Bt
         t0bI2JGgeASZOWPtdW2//umJgHiUqhF1n0Jc12apYA2ReSQ3iyWLznr1YZDC1o6vJjUa
         kQizDSH3gnFrOWK815Y8PURuKP668dRuR82h+mup4y6Sf1b5RG2YvysuopL4ADSeU/wN
         Zx6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796360405; x=1796965205;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hH0WeM1tZ9g4W+ZAcRgPmD+1ktsacg/rNA2IwLqwgpA=;
        b=1Kn0heSgcleXlFA11v+3bBbs6t76RUuVisPzcJsMMxQ/aiAO9djwTxy42rikpdsDZO
         UWHilmfK98oCtR52yvbjghP6kiHG6xbJFfh+Rq89U4RbH637t7l+ScH/IsISgNX3AQdp
         3yMkdYF7e+HaOCenvYdiJ1BCX+eZH4pwTX1duFX3Hb9LV62OoQw6yYoLE/Gq2cPYCo06
         VSn10ASXdEAfQPO+0CpxS+Blt097GoAmHKYNdEVlReQnD0sVb1Vwjai7FOOhaxE2vJ3B
         wo4JB/W7D/7HDGxc2ytNtjElRF/xk1iRGUVNrGOnfcJjG+NQCyMg2Nmp4LxHalSRF8Mo
         0TBQ==
X-Gm-Message-State: APuU4Z/+VTfqvA6lAQVYNQM6O08loVHbOhu7kGRlCVtEPTeB5xC7iB+/
	ADpytTPIg8NtZ7aPxOr1WtMSH/I7hXYfQP6h/rL1NJwmKmpvfenJxcybZDdhIdfrt9A2Uy5/1EP
	oQsvDpNLjy3xulY4ayLpNrWv55or1NS6RAkLZptcgqEFtAnGDx5tOyLvUgrlhHvekGjFLGbAhsy
	mlR4yPkF8/5Wen7Dv4ElIktpz2Re1AXkfttZmflHikn2A6dHeCmCQk0pI=
X-Received: from dled5-n1.prod.google.com ([2002:a05:701b:42c5:10b0:1b5:a9b3:6bcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:b1e2:10b0:1b4:fa58:9d8
 with SMTP id a92af1059eb24-1b5d70e3712mr957398c88.20.1796360404355; Thu, 03
 Dec 2026 21:00:04 -0800 (PST)
Date: Thu,  3 Dec 2026 20:59:47 -0800
In-Reply-To: <20261204045948.2254888-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204045948.2254888-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204045948.2254888-6-irogers@google.com>
Subject: [PATCH v2 5/6] perf bench synthesize: Add --procmap-query option
From: Ian Rogers <irogers@google.com>
To: linux-perf-users@vger.kernel.org, acme@kernel.org, namhyung@kernel.org
Cc: linux-kernel@vger.kernel.org, peterz@infradead.org, mingo@redhat.com, 
	jolsa@kernel.org, adrian.hunter@intel.com, james.clark@linaro.org, 
	dsahern@gmail.com, andrii@kernel.org, Ian Rogers <irogers@google.com>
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
index d6d99de1774b..8901a0595767 100644
--- a/tools/perf/util/synthetic-events.c
+++ b/tools/perf/util/synthetic-events.c
@@ -53,6 +53,7 @@
 #define DEFAULT_PROC_MAP_PARSE_TIMEOUT 500
 
 unsigned int proc_map_timeout = DEFAULT_PROC_MAP_PARSE_TIMEOUT;
+bool synthesize_procmap_query = true;
 
 int perf_tool__process_synth_event(const struct perf_tool *tool,
 				   union perf_event *event,
@@ -990,7 +991,7 @@ int perf_event__synthesize_mmap_events(const struct perf_tool *tool,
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

