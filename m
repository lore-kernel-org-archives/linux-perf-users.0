Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397502;
	b=O2ghVgWM/POT/vmJlfxJX0tIMm6pBgbUJNuTCBWPJuXQ039lJrgG3qOAA/lL+TgwG2eQ
	 dGEIddW53jXg1GRTz5h9+6kJF7oCXWSn65cJzZ80KKSLtUXSAiHJX8IHhuMXnNrm8U697
	 2T7lI3i1LyyYhFI/dpuEweYHdJoGBajNASqEjBFiQSdBsX+gjF2ZHXzo5vr/otL0YgiFp
	 0AiHO7YCAC1hXkqT2Ei7JM1RN5nXS78hBB2S7+/xqppIM7bSQ0CwdiAqr1qAhPpzch1L4
	 LRu97APajnQOq1aj0s/MU5CB44rZKEFrbufOJUH5ygUCS1nYKC5+PPJO/Xj9e2CvGgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=crK18rft7+sL6UvHnUCeSf7pC89HIhB8I8F3A9wIR0g=;
	b=fnOaN3N1ND6oBzAKaksdPPrB3hLIjgYX3g0i/4gUyMGSN/+1/FJ4zZ8qu3RDdc/nkLi4
	 goJ29NCWdfbJkIOfaa54UQbChdN6qvmNAlb1F8VwqbIPfUMkH0gmc6ibIGJ7VcF81IwJQ
	 oBgJuruebIcmY3S/8hLp15mXu5gekgM2rPhRdyFT7UhN9oPThJV32Cj8/OAzc6x9V17xj
	 ylBBH5jLGtNtt/flCYoEzXu8ikZbVmd9GGEW7RTXiJWKSe9pOmD4xQRa4eSN0xgchJ32P
	 aPeNlKe5aCdNhJzSf/VyTced60O6zci76Ie+/vL1f9pDLtidByrykvZm3usmc8ZyrgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T0oSx727;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65FA606A322
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65FA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T0oSx727
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so1611419eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797397500; x=1798002300; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=crK18rft7+sL6UvHnUCeSf7pC89HIhB8I8F3A9wIR0g=;
        b=T0oSx727bi0FteuXQbmduNw1jWpsGYhtHgl15oWVGbgNf1m5dMVNbKUdNfwHCPTckf
         ifJAqr6dKvq59m7KPyr4AftVOgGhPRM4aVU8RREsjSuoPOj90bKorVGD4zDZ7z2GpBRr
         YwqgREGEMln7ViTZVomlin5EGLo5kCTn1tLs9eCu7meRujvy2BvABzqoq9p7vZItTz6c
         AHEDSgq++3V7wzJuupvCFISkyqoROCWM9WNnwwYyydM7F/GlC86GcukhBKF5MTaCP/L/
         PlwLPohJNK5/8K7z8bq6SgaM+G9zNxYd8yjFQBaaZUh5X15X6TQVO+RKD5XDCpOAObtX
         b8rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397500; x=1798002300;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=crK18rft7+sL6UvHnUCeSf7pC89HIhB8I8F3A9wIR0g=;
        b=k2ii5UzY+12E7oOqc/eYxe7JufhxSr0vAt73H9a4IUbsoEQuIbgNjTAWd39nH5jY5u
         7Vo7LqUYnTbg2m2uuBVVjmlhYyIAyKmX/2pcLjcjS09sjVKbsPMOxVxWaPL6ZkCyuA7O
         OSdBHQiYrzEFYfamOGoUDOd8xAoAzsebTPc1cFA6jSuc+oIDRWc1UIOG2hXW8DOFTHBR
         IObmwHB1Z/pq6vChdsCdfqS/upXywKLzUg7ScgWqnocyw/U2IcFDxla1bc/hja+j0DmJ
         s1NjRQf2m/emhKKX8yKJS7FZUgRViBrMVGnN969yqIRUSnZWsSjVaeYwwpGbQJW5PsJp
         wFxw==
X-Forwarded-Encrypted: i=1; AL+hErHe9RWIDW6RVj7cI/rLtFk4pkvqiE1wNbsOFVRRGaZinb0ba4BN2d3dRhvL6YXgt6Afy55TYdOAvJK48lizN3ND@vger.kernel.org
X-Gm-Message-State: AB4q+uG3RBVRStruyiKz98p84F4QuSC1Dofyb/r64s5bqGzinDxXCBqy
	9m4ETachICNGopfv2CG6FXiWHghI8OUkzuqEBv+C9n6ynF261prDE5+LW1+T2Q6m7FFff+4LqpF
	3dN+IVro8EA==
X-Received: from dybso9.prod.google.com ([2002:a05:7301:6909:b0:387:4468:72c7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2d06:b0:389:f2a8:c1d0
 with SMTP id 5a478bee46e88-38a577b56ccmr1226417eec.23.1797397499085; Tue, 15
 Dec 2026 21:04:59 -0800 (PST)
Date: Tue, 15 Dec 2026 21:04:47 -0800
In-Reply-To: <20261216050448.4104876-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216050448.4104876-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216050448.4104876-3-irogers@google.com>
Subject: [PATCH v6 2/3] perf pmu: Implement tool-provided NVMe PMU
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>
Cc: Christoph Hellwig <hch@infradead.org>, Daniel Wagner <dwagner@suse.de>, Yuzhuo Jing <yuzhuo@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Tomas Glozar <tglozar@redhat.com>, Michael Jeanson <mjeanson@efficios.com>, 
	Dmitrii Dolgov <9erthalion6@gmail.com>, Alexandre Chartre <alexandre.chartre@oracle.com>, 
	Leo Yan <leo.yan@arm.com>, German Gomez <german.gomez@arm.com>, 
	Anubhav Shelat <ashelat@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a tool-provided PMU for NVMe controllers using libnvme, similar to
the existing hwmon and drm tool PMUs. Each discovered controller is
exposed as an 'nvme_<idx>' PMU (with alias '<ctrl>', e.g. 'nvme_0' and
'nvme0') so pmu_name_len_no_suffix() and perf_pmus__scan_skip_duplicates()
deduplicate multi-controller listings by default, providing events from
standard NVMe log pages:
- SMART / Health Information (data units read/written, host read/write
  commands, controller busy time, power cycles, power on hours, unsafe
  shutdowns, media errors, error log entries, temperature, warning and
  critical temperature times)
- Endurance Group Information
- Flexible Data Placement (FDP) Statistics (host/media bytes written,
  media bytes erased)
- Error Information
- Zoned Namespaces (ZNS) Changed Zones

Exposing these controller log metrics as a perf tool PMU allows storage
activity, write amplification / FDP efficiency, error counters, and
device thermals to be measured on a unified timeline alongside CPU
hardware counters, block/kernel events, uncore counters, and hwmon
sensors in 'perf stat' (including interval mode '-I', CSV '-x', JSON
'-j', and perf metric formulas), without separate polling scripts. As
with hwmon_pmu and drm_pmu, NVMe controller discovery is gated behind
PERF_TOOL_PMU_TYPE_NVME_MASK so targeted event lookups skip NVMe
scanning, and Admin Get Log Page probing is deferred until NVMe events
are actually enumerated or opened (with perf list skipping non-matching
NVMe PMUs in both default and JSON modes before probing).

Features:
- Generic configuration encoding (log type, field size, and byte offset
  packed into attr.config), supporting symbolic event names, 'event='
  terms, raw 'config=0x...' encodings, and an optional 'endgid=<N>' term
  (in attr.config1) for Endurance Group and FDP events.
- Dynamic probing of supported log pages on /dev/nvmeX, discovering ZNS
  namespaces across both direct controller namespaces and multipath paths,
  auto-discovering the controller's default Endurance Group ID via
  Identify Endurance Group List / Identify Namespace, distinguishing
  unsupported NVMe status codes from transient controller errors, and
  leaving events visible when Admin ioctls fail with -EACCES/-EPERM.
  Unsupported log events are marked deprecated and hidden from
  'perf list' by default.
- Controller-wide single-slot reads via reads_only_on_cpu_idx0 (matching
  tool_pmu) and single-FD (0, 0) state, so NVMe events work cleanly under
  '-C' with CPU-scoped aggregation ('-A', '--per-core'), '-p', and
  '--per-thread' without dropping events, reading out of bounds, or
  multiplying FDs/counts.
- Monotonic accumulated state stored in struct evsel's tool union
  (evsel->nvme.state) with enable/disable snapshotting for '--delay' and
  '--control' (flushing a single pending post-disable snapshot and leaving
  subsequent paused intervals uncounted), safe handling of controller
  counter resets without unsigned interval delta underflow, and
  phase-tagged log-page snapshot caching across sibling events.
- Temperature is reported in native Kelvins ('K') matching the NVMe
  SMART log specification, avoiding unsigned counter underflow on
  sub-zero Celsius values while allowing metrics to convert to Celsius.

Example 'perf list' output (when only the SMART log is supported):

 $ perf list nvme

 List of pre-defined events (to be used in -e or -M):

 nvme:
   smart_crit_comp_time
        [Critical composite temperature time. Unit: nvme_0]
   smart_ctrl_busy_time
        [Controller busy time. Unit: nvme_0]
   smart_data_units_read
        [Data units read (in 1000s of 512-byte units). Unit: nvme_0]
   smart_data_units_written
        [Data units written (in 1000s of 512-byte units). Unit: nvme_0]
   smart_host_read_commands
        [Host read commands. Unit: nvme_0]
   smart_host_write_commands
        [Host write commands. Unit: nvme_0]
   smart_media_errors
        [Media errors. Unit: nvme_0]
   smart_num_err_log_entries
        [Number of error log entries. Unit: nvme_0]
   smart_power_cycles
        [Power cycles. Unit: nvme_0]
   smart_power_on_hours
        [Power on hours. Unit: nvme_0]
   smart_temperature
        [Temperature. Unit: nvme_0]
   smart_unsafe_shutdowns
        [Unsafe shutdowns. Unit: nvme_0]
   smart_warning_temp_time
        [Warning temperature time. Unit: nvme_0]

Example 'perf stat' interval output (captured with mocked libnvme SMART
log responses on /dev/nvme0):

 $ perf stat -a -I 500 -e smart_temperature,smart_data_units_read,\
   smart_data_units_written,smart_host_read_commands,\
   smart_host_write_commands -- sleep 1
 #           time             counts unit events
      0.500432960                311 K    smart_temperature
      0.500432960         36,864,000 B    smart_data_units_read
      0.500432960         12,288,000 B    smart_data_units_written
      0.500432960                900      smart_host_read_commands
      0.500432960                270      smart_host_write_commands
      1.001068028                311 K    smart_temperature
      1.001068028         36,864,000 B    smart_data_units_read
      1.001068028         12,288,000 B    smart_data_units_written
      1.001068028                900      smart_host_read_commands
      1.001068028                270      smart_host_write_commands

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Documentation/perf-list.txt |   13 +-
 tools/perf/builtin-list.c              |   66 +-
 tools/perf/builtin-stat.c              |   14 +-
 tools/perf/util/Build                  |    1 +
 tools/perf/util/evsel.c                |   73 +-
 tools/perf/util/evsel.h                |    5 +
 tools/perf/util/nvme_pmu.c             | 1243 ++++++++++++++++++++++++
 tools/perf/util/nvme_pmu.h             |  163 ++++
 tools/perf/util/parse-events.c         |   10 +-
 tools/perf/util/pmu.c                  |   20 +
 tools/perf/util/pmu.h                  |    8 +-
 tools/perf/util/pmus.c                 |   26 +-
 tools/perf/util/print-events.h         |    2 +
 13 files changed, 1594 insertions(+), 50 deletions(-)
 create mode 100644 tools/perf/util/nvme_pmu.c
 create mode 100644 tools/perf/util/nvme_pmu.h

diff --git a/tools/perf/Documentation/perf-list.txt b/tools/perf/Documentation/perf-list.txt
index 17e582998474..0b877c8450e1 100644
--- a/tools/perf/Documentation/perf-list.txt
+++ b/tools/perf/Documentation/perf-list.txt
@@ -254,8 +254,8 @@ For accessing trace point events perf needs to have read access to
 /sys/kernel/tracing, even when perf_event_paranoid is in a relaxed
 setting.
 
-TOOL/HWMON EVENTS
------------------
+TOOL/HWMON/NVME EVENTS
+----------------------
 
 Some events don't have an associated PMU instead reading values
 available to software without perf_event_open. As these events don't
@@ -268,6 +268,15 @@ Hwmon events provide easy access to hwmon sysfs data typically in
 /sys/class/hwmon. This information includes temperatures, fan speeds
 and energy usage.
 
+NVMe events (when built with libnvme) expose controller log page
+metrics for /dev/nvmeX devices under nvme_X PMUs (with alias nvmeX).
+This includes SMART health counters and temperature (in Kelvin),
+endurance group counters, Flexible Data Placement (FDP) statistics,
+error counts and Zoned Namespace (ZNS) changed zones. Endurance group
+and FDP events accept an optional 'endgid=<N>' term to select a
+specific Endurance Group ID (defaulting to the controller's first
+discovered Endurance Group).
+
 
 TRACING
 -------
diff --git a/tools/perf/builtin-list.c b/tools/perf/builtin-list.c
index 47668d66c395..54491fa78310 100644
--- a/tools/perf/builtin-list.c
+++ b/tools/perf/builtin-list.c
@@ -19,6 +19,7 @@
 #include "util/string2.h"
 #include "util/strlist.h"
 #include "util/strbuf.h"
+#include "util/nvme_pmu.h"
 #include "util/tool_pmu.h"
 #include <subcmd/pager.h>
 #include <subcmd/parse-options.h>
@@ -540,6 +541,25 @@ static bool default_skip_duplicate_pmus(void *ps)
 	return !print_state->long_desc;
 }
 
+static bool default_skip_pmu(void *ps, const struct perf_pmu *pmu)
+{
+	struct print_state *print_state = ps;
+
+	if (!perf_pmu__is_nvme(pmu))
+		return false;
+
+	if (print_state->pmu_glob &&
+	    (!pmu->name || !strglobmatch(pmu->name, print_state->pmu_glob)))
+		return true;
+
+	if (print_state->event_glob &&
+	    !strglobmatch_nocase("nvme", print_state->event_glob) &&
+	    !nvme_pmu__has_matching_event(pmu, print_state->event_glob))
+		return true;
+
+	return false;
+}
+
 /*
  * Launch the interactive textual based ilist python script via 'perf script'
  * that finds the script and sets up the python environment. Arguments are
@@ -584,12 +604,14 @@ int cmd_list(int argc, const char **argv)
 		.print_event = default_print_event,
 		.print_metric = default_print_metric,
 		.skip_duplicate_pmus = default_skip_duplicate_pmus,
+		.skip_pmu = default_skip_pmu,
 	};
 	const char *cputype = NULL;
 	const char *unit_name = NULL;
 	const char *output_path = NULL;
 	bool json = false;
 	bool use_tui = false;
+	bool print_started = false;
 	struct option list_options[] = {
 		OPT_BOOLEAN(0, "raw-dump", &default_ps.name_only, "Dump raw events"),
 		OPT_BOOLEAN('j', "json", &json, "JSON encode events and metrics"),
@@ -651,25 +673,35 @@ int cmd_list(int argc, const char **argv)
 			.print_event = json_print_event,
 			.print_metric = json_print_metric,
 			.skip_duplicate_pmus = json_skip_duplicate_pmus,
+			.skip_pmu = default_skip_pmu,
 		};
 	} else {
 		ps->last_topic = strdup("");
 		assert(ps->last_topic);
 		ps->visited_metrics = strlist__new(NULL, NULL);
 		assert(ps->visited_metrics);
-		if (unit_name)
-			ps->pmu_glob = strdup(unit_name);
-		else if (cputype) {
-			const struct perf_pmu *pmu = perf_pmus__pmu_for_pmu_filter(cputype);
+	}
+	if (unit_name) {
+		ps->pmu_glob = strdup(unit_name);
+		if (!ps->pmu_glob) {
+			ret = -1;
+			goto out;
+		}
+	} else if (cputype) {
+		const struct perf_pmu *pmu = perf_pmus__pmu_for_pmu_filter(cputype);
 
-			if (!pmu) {
-				pr_err("ERROR: cputype is not supported!\n");
-				ret = -1;
-				goto out;
-			}
-			ps->pmu_glob = strdup(pmu->name);
+		if (!pmu) {
+			pr_err("ERROR: cputype is not supported!\n");
+			ret = -1;
+			goto out;
+		}
+		ps->pmu_glob = strdup(pmu->name);
+		if (!ps->pmu_glob) {
+			ret = -1;
+			goto out;
 		}
 	}
+	print_started = true;
 	print_cb.print_start(ps);
 
 	if (argc == 0) {
@@ -685,16 +717,17 @@ int cmd_list(int argc, const char **argv)
 		char *s;
 
 		if (strcmp(argv[i], "tracepoint") == 0) {
-			char *old_pmu_glob = default_ps.pmu_glob;
+			char *old_pmu_glob = ps->pmu_glob;
 
-			default_ps.pmu_glob = strdup("tracepoint");
-			if (!default_ps.pmu_glob) {
+			ps->pmu_glob = strdup("tracepoint");
+			if (!ps->pmu_glob) {
+				ps->pmu_glob = old_pmu_glob;
 				ret = -1;
 				goto out;
 			}
 			perf_pmus__print_pmu_events(&print_cb, ps);
-			zfree(&default_ps.pmu_glob);
-			default_ps.pmu_glob = old_pmu_glob;
+			zfree(&ps->pmu_glob);
+			ps->pmu_glob = old_pmu_glob;
 		} else if (strcmp(argv[i], "hw") == 0 ||
 			   strcmp(argv[i], "hardware") == 0) {
 			char *old_event_glob = ps->event_glob;
@@ -795,7 +828,8 @@ int cmd_list(int argc, const char **argv)
 	}
 
 out:
-	print_cb.print_end(ps);
+	if (print_started)
+		print_cb.print_end(ps);
 	free(ps->pmu_glob);
 	free(ps->last_topic);
 	free(ps->last_metricgroups);
diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
index 2647878b8711..9b1f5bfdbe60 100644
--- a/tools/perf/builtin-stat.c
+++ b/tools/perf/builtin-stat.c
@@ -46,6 +46,7 @@
 #include "util/parse-events.h"
 #include "util/pmus.h"
 #include "util/pmu.h"
+#include "util/nvme_pmu.h"
 #include "util/tool_pmu.h"
 #include "util/event.h"
 #include "util/evlist.h"
@@ -321,7 +322,7 @@ static int read_single_counter(struct evsel *counter, int cpu_map_idx, int threa
  */
 static int read_counter_cpu(struct evsel *counter, int cpu_map_idx)
 {
-	int nthreads = perf_thread_map__nr(evlist__core(evsel_list)->threads);
+	int nthreads = perf_thread_map__nr(counter->core.threads);
 	int thread;
 
 	if (!counter->supported)
@@ -522,6 +523,9 @@ static int enable_counters(void)
 			if (evsel__is_tool(evsel) && evsel->supported &&
 			    !evsel__tool_pmu_enable(evsel))
 				evsel->disabled = false;
+			else if (evsel__is_nvme(evsel) && evsel->supported &&
+				 !evsel__nvme_pmu_enable(evsel))
+				evsel->disabled = false;
 		}
 	}
 	return 0;
@@ -732,9 +736,10 @@ static int create_perf_stat_counter(struct evsel *evsel,
 	/*
 	 * The event is part of non trivial group, let's enable
 	 * the group read (for leader) and ID retrieval for all
-	 * members.
+	 * members. NVMe PMU leaders do not form kernel perf_event
+	 * groups, so their members are read individually.
 	 */
-	if (leader->core.nr_members > 1)
+	if (leader->core.nr_members > 1 && !evsel__is_nvme(leader))
 		attr->read_format |= PERF_FORMAT_ID|PERF_FORMAT_GROUP;
 
 	attr->inherit = !config->no_inherit && list_empty(&evsel->bpf_counter_list);
@@ -2446,7 +2451,8 @@ static void setup_system_wide(int forks)
 
 		evlist__for_each_entry(evsel_list, counter) {
 			if (!counter->core.requires_cpu &&
-			    !evsel__name_is(counter, "duration_time")) {
+			    !evsel__name_is(counter, "duration_time") &&
+			    !evsel__is_nvme(counter)) {
 				return;
 			}
 		}
diff --git a/tools/perf/util/Build b/tools/perf/util/Build
index 2c1f880c4c47..d7740aa06249 100644
--- a/tools/perf/util/Build
+++ b/tools/perf/util/Build
@@ -23,6 +23,7 @@ perf-util-y += disasm.o
 perf-util-y += env.o
 perf-util-y += event.o
 perf-util-y += evlist.o
+perf-util-y += nvme_pmu.o
 perf-util-y += sideband_evlist.o
 perf-util-y += evsel.o
 perf-util-y += evsel_fprintf.o
diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
index 72f34098e1e5..b3843bd753e8 100644
--- a/tools/perf/util/evsel.c
+++ b/tools/perf/util/evsel.c
@@ -63,6 +63,7 @@
 #include "hashmap.h"
 #include "hist.h"
 #include "hwmon_pmu.h"
+#include "nvme_pmu.h"
 #include "intel-tpebs.h"
 #include "memswap.h"
 #include "off_cpu.h"
@@ -1604,11 +1605,10 @@ void evsel__config(struct evsel *evsel, const struct record_opts *opts,
 
 		/*
 		 * Apply group format only if we belong to group
-		 * with more than one members.
+		 * with more than one members and a kernel perf_event leader.
 		 */
-		if (leader->core.nr_members > 1) {
+		if (leader->core.nr_members > 1 && !evsel__is_nvme(leader))
 			attr->read_format |= PERF_FORMAT_GROUP;
-		}
 
 		/*
 		 * Inherit + SAMPLE_READ requires SAMPLE_TID in the read_format
@@ -1906,10 +1906,12 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable_cpu(evsel, cpu_map_idx);
+	else if (evsel__is_nvme(evsel))
+		err = evsel__nvme_pmu_enable_cpu(evsel, cpu_map_idx);
 	else
 		err = perf_evsel__enable_cpu(&evsel->core, cpu_map_idx);
 
-	if (!err && evsel__is_group_leader(evsel)) {
+	if (evsel__is_group_leader(evsel) && (!err || evsel__is_nvme(evsel))) {
 		struct evsel *member;
 
 		for_each_group_member(member, evsel) {
@@ -1924,8 +1926,8 @@ int evsel__enable_cpu(struct evsel *evsel, int cpu_map_idx)
 				 */
 				int mem_err = evsel__enable_cpu(member, cpu_map_idx);
 
-				if (mem_err)
-					return mem_err;
+				if (mem_err && !err)
+					err = mem_err;
 			}
 		}
 	}
@@ -1938,13 +1940,15 @@ int evsel__enable(struct evsel *evsel)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_enable(evsel);
+	else if (evsel__is_nvme(evsel))
+		err = evsel__nvme_pmu_enable(evsel);
 	else
 		err = perf_evsel__enable(&evsel->core);
 
 	if (!err)
 		evsel->disabled = false;
 
-	if (!err && evsel__is_group_leader(evsel)) {
+	if (evsel__is_group_leader(evsel) && (!err || evsel__is_nvme(evsel))) {
 		struct evsel *member;
 
 		for_each_group_member(member, evsel) {
@@ -1959,8 +1963,11 @@ int evsel__enable(struct evsel *evsel)
 				 */
 				int mem_err = evsel__enable(member);
 
-				if (mem_err)
-					return mem_err;
+				if (mem_err) {
+					if (!err)
+						err = mem_err;
+					continue;
+				}
 			}
 			member->disabled = false;
 		}
@@ -1976,10 +1983,12 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_map_idx)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable_cpu(evsel, cpu_map_idx);
+	else if (evsel__is_nvme(evsel))
+		err = evsel__nvme_pmu_disable_cpu(evsel, cpu_map_idx);
 	else
 		err = perf_evsel__disable_cpu(&evsel->core, cpu_map_idx);
 
-	if (!err && evsel__is_group_leader(evsel)) {
+	if (evsel__is_group_leader(evsel) && (!err || evsel__is_nvme(evsel))) {
 		struct evsel *member;
 
 		for_each_group_member(member, evsel) {
@@ -1993,8 +2002,8 @@ int evsel__disable_cpu(struct evsel *evsel, int cpu_map_idx)
 				 */
 				int mem_err = evsel__disable_cpu(member, cpu_map_idx);
 
-				if (mem_err)
-					return mem_err;
+				if (mem_err && !err)
+					err = mem_err;
 			}
 		}
 	}
@@ -2007,6 +2016,8 @@ int evsel__disable(struct evsel *evsel)
 
 	if (evsel__is_tool(evsel))
 		err = evsel__tool_pmu_disable(evsel);
+	else if (evsel__is_nvme(evsel))
+		err = evsel__nvme_pmu_disable(evsel);
 	else
 		err = perf_evsel__disable(&evsel->core);
 
@@ -2016,10 +2027,10 @@ int evsel__disable(struct evsel *evsel)
 	 * already a few more events queued up before the kernel got the stop
 	 * request.
 	 */
-	if (!err)
+	if (!err || evsel__is_nvme(evsel))
 		evsel->disabled = true;
 
-	if (!err && evsel__is_group_leader(evsel)) {
+	if (evsel__is_group_leader(evsel) && (!err || evsel__is_nvme(evsel))) {
 		struct evsel *member;
 
 		for_each_group_member(member, evsel) {
@@ -2033,8 +2044,8 @@ int evsel__disable(struct evsel *evsel)
 				 */
 				int mem_err = evsel__disable(member);
 
-				if (mem_err)
-					return mem_err;
+				if (mem_err && !err)
+					err = mem_err;
 			}
 			member->disabled = true;
 		}
@@ -2104,6 +2115,8 @@ static void evsel__exit(struct evsel *evsel)
 		xyarray__delete(evsel->process_time.start_times);
 		xyarray__delete(evsel->process_time.accumulated_times);
 	}
+	if (evsel__is_nvme(evsel))
+		zfree(&evsel->nvme.state);
 }
 
 void evsel__put(struct evsel *evsel)
@@ -2167,7 +2180,7 @@ static bool evsel__group_has_tpebs(struct evsel *leader)
 	struct evsel *evsel;
 
 	for_each_group_evsel(evsel, leader) {
-		if (evsel__is_retire_lat(evsel))
+		if (evsel__is_retire_lat(evsel) || evsel__is_nvme(evsel))
 			return true;
 	}
 	return false;
@@ -2179,7 +2192,7 @@ static u64 evsel__group_read_nr_members(struct evsel *leader)
 	struct evsel *evsel;
 
 	for_each_group_evsel(evsel, leader) {
-		if (evsel__is_retire_lat(evsel))
+		if (evsel__is_retire_lat(evsel) || evsel__is_nvme(evsel))
 			nr--;
 	}
 	return nr;
@@ -2303,18 +2316,20 @@ bool __evsel__match(const struct evsel *evsel, u32 type, u64 config)
 
 int evsel__read_counter(struct evsel *evsel, int cpu_map_idx, int thread)
 {
+	if (evsel__is_retire_lat(evsel))
+		return evsel__tpebs_read(evsel, cpu_map_idx, thread);
+
 	if (evsel__is_tool(evsel))
 		return evsel__tool_pmu_read(evsel, cpu_map_idx, thread);
 
 	if (evsel__is_hwmon(evsel))
 		return evsel__hwmon_pmu_read(evsel, cpu_map_idx, thread);
+	if (evsel__is_nvme(evsel))
+		return evsel__nvme_pmu_read(evsel, cpu_map_idx, thread);
 
 	if (evsel__is_drm(evsel))
 		return evsel__drm_pmu_read(evsel, cpu_map_idx, thread);
 
-	if (evsel__is_retire_lat(evsel))
-		return evsel__tpebs_read(evsel, cpu_map_idx, thread);
-
 	if (evsel->core.attr.read_format & PERF_FORMAT_GROUP)
 		return evsel__read_group(evsel, cpu_map_idx, thread);
 
@@ -2369,6 +2384,8 @@ static int get_group_fd(struct evsel *evsel, int cpu_map_idx, int thread)
 
 	if (!evsel->supported || evsel__is_group_leader(evsel))
 		return -1;
+	if (evsel__is_nvme(leader))
+		return leader->supported ? -1 : -2;
 
 	/*
 	 * Leader must be already processed/open,
@@ -3067,8 +3084,12 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 	}
 	if (evsel__is_hwmon(evsel)) {
 		err = evsel__hwmon_pmu_open(evsel, threads,
-					    start_cpu_map_idx,
-					    end_cpu_map_idx);
+					    start_cpu_map_idx, end_cpu_map_idx);
+		goto out;
+	}
+	if (evsel__is_nvme(evsel)) {
+		err = evsel__nvme_pmu_open(evsel, threads,
+					   start_cpu_map_idx, end_cpu_map_idx);
 		goto out;
 	}
 	if (evsel__is_drm(evsel)) {
@@ -3078,6 +3099,9 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
 		goto out;
 	}
 
+	if (evsel__is_nvme(evsel__leader(evsel)))
+		evsel->core.attr.read_format &= ~PERF_FORMAT_GROUP;
+
 	for (idx = start_cpu_map_idx; idx < end_cpu_map_idx; idx++) {
 		cpu = perf_cpu_map__cpu(cpus, idx);
 
@@ -4313,6 +4337,9 @@ bool evsel__fallback(struct evsel *evsel, struct target *target, int err,
 {
 	int paranoid;
 
+	if (evsel__is_nvme(evsel))
+		goto no_fallback;
+
 	if ((err == ENODEV || err == ENOENT || err == ENXIO) &&
 	    evsel__match(evsel, HARDWARE, HW_CPU_CYCLES)) {
 		/*
diff --git a/tools/perf/util/evsel.h b/tools/perf/util/evsel.h
index 53f3641b66e1..052cc3118849 100644
--- a/tools/perf/util/evsel.h
+++ b/tools/perf/util/evsel.h
@@ -21,6 +21,7 @@ struct bpf_counter_ops;
 struct bpf_object;
 struct cgroup;
 struct hashmap;
+struct nvme_pmu_count_state;
 struct perf_counts;
 struct perf_pmu;
 struct perf_stat_config;
@@ -208,6 +209,10 @@ struct evsel {
 			struct xyarray *start_times;
 			struct xyarray *accumulated_times;
 		} process_time;
+		/* For NVMe events */
+		struct {
+			struct nvme_pmu_count_state *state;
+		} nvme;
 	};
 	/* Is the tool's fd for /proc/pid/stat or /proc/stat. */
 	bool pid_stat;
diff --git a/tools/perf/util/nvme_pmu.c b/tools/perf/util/nvme_pmu.c
new file mode 100644
index 000000000000..8c9997ccc517
--- /dev/null
+++ b/tools/perf/util/nvme_pmu.c
@@ -0,0 +1,1243 @@
+// SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+#include "counts.h"
+#include "debug.h"
+#include "evsel.h"
+#include "nvme_pmu.h"
+#include "pmu.h"
+#include "pmus.h"
+#include "rlimit.h"
+#include "string2.h"
+#include <internal/xyarray.h>
+#include <internal/threadmap.h>
+#include <perf/threadmap.h>
+#include <sys/types.h>
+#include <assert.h>
+#include <ctype.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <inttypes.h>
+#include <limits.h>
+#include <stddef.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <strings.h>
+#include <time.h>
+#include <unistd.h>
+#include <linux/build_bug.h>
+#include <linux/kernel.h>
+#include <linux/string.h>
+#include <linux/time64.h>
+#include <linux/unaligned.h>
+#include <linux/zalloc.h>
+
+#ifdef HAVE_LIBNVME_SUPPORT
+#include <libnvme.h>
+
+/* Valid NVMe Endurance Group Identifiers start at 1 (0 is reserved). */
+#define NVME_DEFAULT_ENDGID 1
+
+/* Max window for sharing a log page snapshot across sibling events in one pass. */
+#define NVME_LOG_CACHE_TTL_NS NSEC_PER_MSEC
+
+#define NVME_SMART(size, field) \
+	NVME_CONFIG(NVME_LOG_SMART, size, offsetof(struct nvme_smart_log, field))
+
+#define NVME_ENDURANCE(size, field) \
+	NVME_CONFIG(NVME_LOG_ENDURANCE, size, offsetof(struct nvme_endurance_group_log, field))
+
+#define NVME_FDP(size, field) \
+	NVME_CONFIG(NVME_LOG_FDP, size, offsetof(struct nvme_fdp_stats_log, field))
+
+#define NVME_ERROR(size, field) \
+	NVME_CONFIG(NVME_LOG_ERROR, size, offsetof(struct nvme_error_log_page, field))
+
+#define NVME_ZNS(size, field) \
+	NVME_CONFIG(NVME_LOG_ZNS, size, offsetof(struct nvme_zns_changed_zone_log, field))
+
+struct nvme_event {
+	const char *name;
+	const char *desc;
+	const char *scale_unit;
+	uint64_t config;
+};
+
+static const struct nvme_event nvme_events[] = {
+	{ "smart_data_units_read",
+	  "Data units read (in 1000s of 512-byte units)",
+	  "512000B", NVME_SMART(16, data_units_read) },
+	{ "smart_data_units_written",
+	  "Data units written (in 1000s of 512-byte units)",
+	  "512000B", NVME_SMART(16, data_units_written) },
+	{ "smart_host_read_commands", "Host read commands", NULL, NVME_SMART(16, host_reads) },
+	{ "smart_host_write_commands", "Host write commands", NULL, NVME_SMART(16, host_writes) },
+	{ "smart_ctrl_busy_time", "Controller busy time", "60s", NVME_SMART(16, ctrl_busy_time) },
+	{ "smart_power_cycles", "Power cycles", NULL, NVME_SMART(16, power_cycles) },
+	{ "smart_power_on_hours", "Power on hours", "1h", NVME_SMART(16, power_on_hours) },
+	{ "smart_unsafe_shutdowns", "Unsafe shutdowns", NULL, NVME_SMART(16, unsafe_shutdowns) },
+	{ "smart_media_errors", "Media errors", NULL, NVME_SMART(16, media_errors) },
+	{ "smart_num_err_log_entries",
+	  "Number of error log entries",
+	  NULL, NVME_SMART(16, num_err_log_entries) },
+	{ "smart_warning_temp_time",
+	  "Warning temperature time",
+	  "60s", NVME_SMART(4, warning_temp_time) },
+	{ "smart_crit_comp_time",
+	  "Critical composite temperature time",
+	  "60s", NVME_SMART(4, critical_comp_time) },
+	{ "smart_temperature", "Temperature", "1K", NVME_SMART(2, temperature) },
+
+	{ "endurance_percent_used",
+	  "Endurance group percentage used",
+	  NULL, NVME_ENDURANCE(1, percent_used) },
+	{ "endurance_data_units_read",
+	  "Endurance group data units read (in 1000s of 512-byte units)",
+	  "512000B", NVME_ENDURANCE(16, data_units_read) },
+	{ "endurance_data_units_written",
+	  "Endurance group data units written (in 1000s of 512-byte units)",
+	  "512000B", NVME_ENDURANCE(16, data_units_written) },
+	{ "endurance_media_units_written",
+	  "Endurance group media units written (in 1000s of 512-byte units)",
+	  "512000B", NVME_ENDURANCE(16, media_units_written) },
+	{ "endurance_host_read_cmds",
+	  "Endurance group host read commands",
+	  NULL, NVME_ENDURANCE(16, host_read_cmds) },
+	{ "endurance_host_write_cmds",
+	  "Endurance group host write commands",
+	  NULL, NVME_ENDURANCE(16, host_write_cmds) },
+	{ "endurance_num_err_info_log_entries",
+	  "Endurance group number of error information log entries",
+	  NULL, NVME_ENDURANCE(16, num_err_info_log_entries) },
+
+	{ "fdp_hbmw", "FDP host bytes with metadata written", "1B", NVME_FDP(16, hbmw) },
+	{ "fdp_mbmw", "FDP media bytes with metadata written", "1B", NVME_FDP(16, mbmw) },
+	{ "fdp_mbe", "FDP media bytes erased", "1B", NVME_FDP(16, mbe) },
+
+	{ "error_count", "Error info log error count", NULL, NVME_ERROR(8, error_count) },
+
+	{ "zns_nrzid", "ZNS changed zone nrzid", NULL, NVME_ZNS(2, nrzid) },
+};
+
+union nvme_log_buf {
+	struct nvme_smart_log smart;
+	struct nvme_endurance_group_log endurance;
+	struct nvme_fdp_stats_log fdp;
+	struct nvme_error_log_page error;
+	struct nvme_zns_changed_zone_log zns;
+};
+
+enum nvme_log_cache_phase {
+	NVME_CACHE_OPEN,
+	NVME_CACHE_ENABLE,
+	NVME_CACHE_DISABLE,
+	NVME_CACHE_READ,
+};
+
+struct nvme_pmu_log_cache {
+	union nvme_log_buf buf;
+	uint64_t ts_ns;
+	uint64_t consumed_mask;
+	enum nvme_log_cache_phase phase;
+	uint16_t endgid;
+	bool valid;
+};
+
+struct nvme_pmu_count_state {
+	uint64_t last_val;
+	uint64_t accumulated;
+	int disable_err;
+	bool active;
+	bool pending_read;
+	bool last_read_counted;
+};
+
+struct nvme_pmu {
+	struct perf_pmu pmu;
+	char *dev_name;
+	uint32_t first_nsid;
+	uint32_t zns_nsid;
+	uint16_t default_endgid;
+	bool endgid_discovered;
+	bool support_checked;
+	bool log_supported[NVME_LOG_MAX];
+	struct nvme_pmu_log_cache log_cache[NVME_LOG_MAX];
+};
+
+bool perf_pmu__is_nvme(const struct perf_pmu *pmu)
+{
+	return pmu && pmu->type >= PERF_PMU_TYPE_NVME_START &&
+		pmu->type <= PERF_PMU_TYPE_NVME_END;
+}
+
+bool evsel__is_nvme(const struct evsel *evsel)
+{
+	return perf_pmu__is_nvme(evsel->pmu);
+}
+
+struct perf_pmu *nvme_pmu__new(struct list_head *pmus, const char *sysfs_name, const char *name)
+{
+	struct perf_pmu *existing;
+	struct nvme_pmu *nvm;
+	char buf[64];
+	unsigned long idx = 0;
+	__u32 type;
+
+	if (!sysfs_name || !name)
+		return NULL;
+
+	/*
+	 * Usually sysfs_name is something like "nvme0".
+	 * Extract the controller index; if parsing fails, use 0.
+	 */
+	if (!strncmp(sysfs_name, "nvme", 4) && isdigit((unsigned char)sysfs_name[4]))
+		idx = strtoul(sysfs_name + 4, NULL, 10);
+
+	if (idx > PERF_PMU_TYPE_NVME_END - PERF_PMU_TYPE_NVME_START) {
+		pr_err("Unable to encode NVMe type from %s in valid PMU type\n", sysfs_name);
+		return NULL;
+	}
+	type = PERF_PMU_TYPE_NVME_START + idx;
+
+	if (strstarts(name, "nvme") && isdigit((unsigned char)name[4]))
+		snprintf(buf, sizeof(buf), "nvme_%s", name + 4);
+	else
+		snprintf(buf, sizeof(buf), "nvme_%s", name);
+
+	list_for_each_entry(existing, pmus, list) {
+		if (!strcmp(existing->name, buf) || existing->type == type)
+			return NULL;
+	}
+
+	nvm = zalloc(sizeof(*nvm));
+	if (!nvm)
+		return NULL;
+
+	if (perf_pmu__init(&nvm->pmu, type, buf) != 0) {
+		perf_pmu__delete(&nvm->pmu);
+		return NULL;
+	}
+
+	nvm->dev_name = strdup(sysfs_name);
+	if (!nvm->dev_name) {
+		perf_pmu__delete(&nvm->pmu);
+		return NULL;
+	}
+	nvm->pmu.alias_name = strdup(sysfs_name);
+	if (!nvm->pmu.alias_name) {
+		perf_pmu__delete(&nvm->pmu);
+		return NULL;
+	}
+
+	list_add_tail(&nvm->pmu.list, pmus);
+	return &nvm->pmu;
+}
+
+void nvme_pmu__exit(struct perf_pmu *pmu)
+{
+	struct nvme_pmu *nvm = container_of(pmu, struct nvme_pmu, pmu);
+
+	zfree(&nvm->dev_name);
+}
+
+static bool nvme_pmu__probe_denied(int ret, int saved_errno)
+{
+	return ret < 0 && (saved_errno == EACCES || saved_errno == EPERM);
+}
+
+static int nvme_pmu__status_to_errno(int ret, int saved_errno)
+{
+	__u16 status_val, sct, sc;
+
+	if (ret == 0)
+		return 0;
+	if (ret < 0)
+		return saved_errno ? -saved_errno : -EIO;
+
+	if (nvme_status_get_type(ret) != NVME_STATUS_TYPE_NVME)
+		return -EIO;
+
+	status_val = nvme_status_get_value(ret);
+	sct = nvme_status_code_type(status_val);
+	sc = nvme_status_code(status_val);
+
+	switch (sct) {
+	case NVME_SCT_GENERIC:
+		switch (sc) {
+		case NVME_SC_INVALID_OPCODE:
+		case NVME_SC_INVALID_FIELD:
+		case NVME_SC_INVALID_NS:
+		case NVME_SC_FDP_DISABLED:
+			return -EOPNOTSUPP;
+		case NVME_SC_ABORT_REQ:
+		case NVME_SC_ABORT_QUEUE:
+		case NVME_SC_CMD_INTERRUPTED:
+		case NVME_SC_NS_NOT_READY:
+		case NVME_SC_FORMAT_IN_PROGRESS:
+		case NVME_SC_SANITIZE_IN_PROGRESS:
+			return -EAGAIN;
+		default:
+			return -EIO;
+		}
+	case NVME_SCT_CMD_SPECIFIC:
+		switch (sc) {
+		case NVME_SC_INVALID_LOG_PAGE:
+		case NVME_SC_IOCS_NOT_SUPPORTED:
+		case NVME_SC_IOCS_NOT_ENABLED:
+		case NVME_SC_INVALID_IOCS:
+			return -EOPNOTSUPP;
+		default:
+			return -EIO;
+		}
+	case NVME_SCT_PATH:
+		if (sc == NVME_SC_ANA_TRANSITION || sc == NVME_SC_CMD_ABORTED_BY_HOST)
+			return -EAGAIN;
+		return -EIO;
+	default:
+		return -EIO;
+	}
+}
+
+static bool nvme_pmu__probe_unsupported(int ret, int saved_errno)
+{
+	int err = nvme_pmu__status_to_errno(ret, saved_errno);
+
+	return err == -EOPNOTSUPP || err == -ENOTTY;
+}
+
+static uint16_t nvme_pmu__resolve_endgid(struct nvme_pmu *nvm, int fd, bool *denied)
+{
+	struct nvme_id_endurance_group_list eg_list;
+	struct nvme_id_ns id_ns;
+	bool transient = false;
+	int ret, saved_errno;
+
+	if (denied)
+		*denied = false;
+
+	if (!nvm)
+		return NVME_DEFAULT_ENDGID;
+
+	if (nvm->endgid_discovered)
+		return nvm->default_endgid;
+
+	nvm->default_endgid = NVME_DEFAULT_ENDGID;
+
+	memset(&eg_list, 0, sizeof(eg_list));
+	errno = 0;
+	ret = nvme_identify_endurance_group_list(fd, 0, &eg_list);
+	saved_errno = errno;
+	if (nvme_pmu__probe_denied(ret, saved_errno)) {
+		if (denied)
+			*denied = true;
+		return nvm->default_endgid;
+	}
+	if (ret == 0 && get_unaligned_le16(&eg_list.num) > 0) {
+		uint16_t id = get_unaligned_le16(&eg_list.identifier[0]);
+
+		if (id > 0) {
+			nvm->default_endgid = id;
+			nvm->endgid_discovered = true;
+			return nvm->default_endgid;
+		}
+	} else if (ret != 0 && !nvme_pmu__probe_unsupported(ret, saved_errno)) {
+		transient = true;
+	}
+
+	if (nvm->first_nsid > 0) {
+		memset(&id_ns, 0, sizeof(id_ns));
+		errno = 0;
+		ret = nvme_identify_ns(fd, nvm->first_nsid, &id_ns);
+		saved_errno = errno;
+		if (nvme_pmu__probe_denied(ret, saved_errno)) {
+			if (denied)
+				*denied = true;
+			return nvm->default_endgid;
+		}
+		if (ret == 0) {
+			uint16_t id = get_unaligned_le16(&id_ns.endgid);
+
+			if (id > 0) {
+				nvm->default_endgid = id;
+				nvm->endgid_discovered = true;
+				return nvm->default_endgid;
+			}
+		} else if (!nvme_pmu__probe_unsupported(ret, saved_errno)) {
+			transient = true;
+		}
+	}
+
+	if (!transient)
+		nvm->endgid_discovered = true;
+	return nvm->default_endgid;
+}
+
+static void nvme_pmu__check_support(struct nvme_pmu *nvm)
+{
+	int fd, ret;
+	uint16_t endgid;
+	bool denied = false;
+	char path[PATH_MAX];
+	union nvme_log_buf log;
+
+	if (nvm->support_checked)
+		return;
+
+	nvm->support_checked = true;
+
+	/* Assume all supported if we can't test, except ZNS when no ZNS NS exists. */
+	memset(nvm->log_supported, 1, sizeof(nvm->log_supported));
+	if (!nvm->zns_nsid)
+		nvm->log_supported[NVME_LOG_ZNS] = false;
+
+	snprintf(path, sizeof(path), "/dev/%s", nvm->dev_name);
+	fd = open(path, O_RDONLY | O_CLOEXEC);
+	if (fd < 0)
+		return;
+
+	errno = 0;
+	ret = nvme_get_log_smart(fd, NVME_NSID_ALL, true, &log.smart);
+	if (nvme_pmu__probe_denied(ret, errno))
+		goto out;
+	if (nvme_pmu__probe_unsupported(ret, errno))
+		nvm->log_supported[NVME_LOG_SMART] = false;
+
+	endgid = nvme_pmu__resolve_endgid(nvm, fd, &denied);
+	if (denied)
+		goto out;
+
+	errno = 0;
+	ret = nvme_get_log_endurance_group(fd, endgid, &log.endurance);
+	if (nvme_pmu__probe_denied(ret, errno))
+		goto out;
+	if (nvme_pmu__probe_unsupported(ret, errno))
+		nvm->log_supported[NVME_LOG_ENDURANCE] = false;
+
+	errno = 0;
+	ret = nvme_get_log_fdp_stats(fd, endgid, 0, sizeof(log.fdp), &log.fdp);
+	if (nvme_pmu__probe_denied(ret, errno))
+		goto out;
+	if (nvme_pmu__probe_unsupported(ret, errno))
+		nvm->log_supported[NVME_LOG_FDP] = false;
+
+	errno = 0;
+	ret = nvme_get_log_error(fd, 1, true, &log.error);
+	if (nvme_pmu__probe_denied(ret, errno))
+		goto out;
+	if (nvme_pmu__probe_unsupported(ret, errno))
+		nvm->log_supported[NVME_LOG_ERROR] = false;
+
+	if (nvm->zns_nsid) {
+		errno = 0;
+		ret = nvme_get_log_zns_changed_zones(fd, nvm->zns_nsid, true, &log.zns);
+		if (nvme_pmu__probe_denied(ret, errno))
+			goto out;
+		if (nvme_pmu__probe_unsupported(ret, errno))
+			nvm->log_supported[NVME_LOG_ZNS] = false;
+	}
+
+out:
+	close(fd);
+}
+
+int nvme_pmu__for_each_event(struct perf_pmu *pmu, bool skip_duplicate_pmus,
+			     void *state, pmu_event_callback cb)
+{
+	struct nvme_pmu *nvm = container_of(pmu, struct nvme_pmu, pmu);
+	size_t pmu_name_len = skip_duplicate_pmus
+		? pmu_name_len_no_suffix(pmu->name)
+		: strlen(pmu->name);
+	size_t i;
+
+	nvme_pmu__check_support(nvm);
+	for (i = 0; i < ARRAY_SIZE(nvme_events); i++) {
+		const struct nvme_event *e = &nvme_events[i];
+		unsigned int log_type = (e->config >> 24) & 0xFF;
+		char encoding_buf[128];
+		struct pmu_event_info info = {
+			.pmu = pmu,
+			.name = e->name,
+			.alias = NULL,
+			.scale_unit = e->scale_unit,
+			.desc = e->desc,
+			.long_desc = NULL,
+			.encoding_desc = encoding_buf,
+			.topic = "nvme",
+			.pmu_name = pmu->name,
+			.event_type_desc = "NVMe event",
+			.deprecated = log_type >= NVME_LOG_MAX ||
+				      !nvm->log_supported[log_type],
+		};
+		int ret;
+
+		snprintf(encoding_buf, sizeof(encoding_buf),
+			 "%.*s/config=0x%" PRIx64 "/",
+			 (int)pmu_name_len, pmu->name, e->config);
+
+		ret = cb(state, &info);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+size_t nvme_pmu__num_events(struct perf_pmu *pmu __maybe_unused)
+{
+	return ARRAY_SIZE(nvme_events);
+}
+
+bool nvme_pmu__have_event(struct perf_pmu *pmu __maybe_unused, const char *name)
+{
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(nvme_events); i++) {
+		if (!strcasecmp(name, nvme_events[i].name))
+			return true;
+	}
+	return false;
+}
+
+bool nvme_pmu__has_matching_event(const struct perf_pmu *pmu __maybe_unused, const char *glob)
+{
+	size_t i;
+
+	if (!glob)
+		return true;
+
+	for (i = 0; i < ARRAY_SIZE(nvme_events); i++) {
+		if (strglobmatch(nvme_events[i].name, glob))
+			return true;
+	}
+	return false;
+}
+
+static bool nvme_pmu__valid_config(uint64_t config)
+{
+	unsigned int log_type = (config >> 24) & 0xFF;
+	unsigned int size = (config >> 16) & 0xFF;
+	unsigned int offset = config & 0xFFFF;
+	size_t log_size;
+
+	if (config >> 32)
+		return false;
+
+	if (size != 1 && size != 2 && size != 4 && size != 8 && size != 16)
+		return false;
+
+	switch (log_type) {
+	case NVME_LOG_SMART:
+		log_size = sizeof(struct nvme_smart_log);
+		break;
+	case NVME_LOG_ENDURANCE:
+		log_size = sizeof(struct nvme_endurance_group_log);
+		break;
+	case NVME_LOG_FDP:
+		log_size = sizeof(struct nvme_fdp_stats_log);
+		break;
+	case NVME_LOG_ERROR:
+		log_size = sizeof(struct nvme_error_log_page);
+		break;
+	case NVME_LOG_ZNS:
+		log_size = sizeof(struct nvme_zns_changed_zone_log);
+		break;
+	default:
+		return false;
+	}
+
+	return offset + size <= log_size;
+}
+
+static const struct nvme_event *nvme_pmu__find_user_event(const struct parse_events_term *term)
+{
+	const char *event_name = NULL;
+
+	if (term->type_term != PARSE_EVENTS__TERM_TYPE_USER)
+		return NULL;
+
+	if (term->type_val == PARSE_EVENTS__TERM_TYPE_NUM && term->no_value)
+		event_name = term->config;
+	else if (term->type_val == PARSE_EVENTS__TERM_TYPE_STR &&
+		 term->config && !strcasecmp(term->config, "event"))
+		event_name = term->val.str;
+
+	if (!event_name)
+		return NULL;
+
+	for (size_t i = 0; i < ARRAY_SIZE(nvme_events); i++) {
+		if (!strcasecmp(event_name, nvme_events[i].name))
+			return &nvme_events[i];
+	}
+	return NULL;
+}
+
+static int nvme_pmu__find_config_index(uint64_t config)
+{
+	for (size_t i = 0; i < ARRAY_SIZE(nvme_events); i++) {
+		if (nvme_events[i].config == config)
+			return (int)i;
+	}
+	return -1;
+}
+
+static const struct nvme_event *nvme_pmu__find_config_event(uint64_t config)
+{
+	int idx = nvme_pmu__find_config_index(config);
+
+	return idx >= 0 ? &nvme_events[idx] : NULL;
+}
+
+static int nvme_pmu__err_term(struct parse_events_error *err,
+			      const struct parse_events_term *term)
+{
+	if (err) {
+		char *err_str;
+		int idx = term->err_term ?: term->err_val;
+
+		if (term->config) {
+			if (asprintf(&err_str,
+				     "unexpected nvme event term (%s) %s",
+				     parse_events__term_type_str(term->type_term),
+				     term->config) < 0)
+				err_str = strdup("unexpected nvme event term");
+		} else {
+			if (asprintf(&err_str,
+				     "unexpected nvme event term (%s)",
+				     parse_events__term_type_str(term->type_term)) < 0)
+				err_str = strdup("unexpected nvme event term");
+		}
+		parse_events_error__handle(err, idx, err_str, NULL);
+	}
+	return -EINVAL;
+}
+
+static bool nvme_pmu__is_passthrough_term(const struct parse_events_term *term)
+{
+	return term->type_term == PARSE_EVENTS__TERM_TYPE_NAME ||
+	       term->type_term == PARSE_EVENTS__TERM_TYPE_METRIC_ID;
+}
+
+static bool nvme_pmu__is_endgid_term(const struct parse_events_term *term)
+{
+	return term->type_term == PARSE_EVENTS__TERM_TYPE_USER &&
+	       term->config && !strcasecmp(term->config, "endgid");
+}
+
+static bool nvme_pmu__config_uses_endgid(uint64_t config)
+{
+	unsigned int log_type = (config >> 24) & 0xFF;
+
+	return log_type == NVME_LOG_ENDURANCE || log_type == NVME_LOG_FDP;
+}
+
+int nvme_pmu__config_terms(const struct perf_pmu *pmu __maybe_unused,
+			   struct perf_event_attr *attr,
+			   struct parse_events_terms *terms,
+			   struct parse_events_error *err)
+{
+	struct parse_events_term *term;
+	const struct parse_events_term *endgid_term = NULL;
+	uint64_t config = 0;
+	uint16_t endgid = 0;
+	bool have_event = false;
+
+	list_for_each_entry(term, &terms->terms, list) {
+		const struct nvme_event *e = nvme_pmu__find_user_event(term);
+
+		if (e) {
+			if (have_event)
+				return nvme_pmu__err_term(err, term);
+			config = e->config;
+			have_event = true;
+			continue;
+		}
+		if (term->type_term == PARSE_EVENTS__TERM_TYPE_CONFIG &&
+		    !term->no_value && nvme_pmu__valid_config(term->val.num)) {
+			if (have_event)
+				return nvme_pmu__err_term(err, term);
+			config = term->val.num;
+			have_event = true;
+			continue;
+		}
+		if (nvme_pmu__is_endgid_term(term)) {
+			if (endgid_term || term->type_val != PARSE_EVENTS__TERM_TYPE_NUM ||
+			    term->no_value || term->val.num == 0 || term->val.num > 0xFFFF)
+				return nvme_pmu__err_term(err, term);
+			endgid = (uint16_t)term->val.num;
+			endgid_term = term;
+			continue;
+		}
+		if (nvme_pmu__is_passthrough_term(term))
+			continue;
+
+		return nvme_pmu__err_term(err, term);
+	}
+
+	if (!have_event) {
+		if (err)
+			parse_events_error__handle(err, 0,
+						   strdup("missing nvme event or config term"),
+						   NULL);
+		return -EINVAL;
+	}
+	if (endgid_term && !nvme_pmu__config_uses_endgid(config))
+		return nvme_pmu__err_term(err, endgid_term);
+
+	attr->config = config;
+	attr->config1 = endgid;
+	return 0;
+}
+
+static int nvme_pmu__set_info_scale(const struct nvme_event *e, struct perf_pmu_info *info)
+{
+	char *unit = NULL;
+
+	if (!e || !e->scale_unit)
+		return 0;
+
+	if (perf_pmu__convert_scale(e->scale_unit, &unit, &info->scale) < 0)
+		return -ENOMEM;
+
+	info->unit = unit;
+	return 0;
+}
+
+int nvme_pmu__check_alias(struct parse_events_terms *terms, struct perf_pmu_info *info,
+			  struct parse_events_error *err)
+{
+	struct parse_events_term *term;
+	const struct parse_events_term *endgid_term = NULL;
+	uint64_t config = 0;
+	bool have_event = false;
+
+	list_for_each_entry(term, &terms->terms, list) {
+		const struct nvme_event *e = nvme_pmu__find_user_event(term);
+		int ret;
+
+		if (!e && term->type_term == PARSE_EVENTS__TERM_TYPE_CONFIG &&
+		    !term->no_value && nvme_pmu__valid_config(term->val.num)) {
+			if (have_event)
+				return nvme_pmu__err_term(err, term);
+			have_event = true;
+			config = term->val.num;
+			e = nvme_pmu__find_config_event(term->val.num);
+			ret = nvme_pmu__set_info_scale(e, info);
+			if (ret)
+				return ret;
+			continue;
+		}
+		if (e) {
+			if (have_event)
+				return nvme_pmu__err_term(err, term);
+			have_event = true;
+			config = e->config;
+			ret = nvme_pmu__set_info_scale(e, info);
+			if (ret)
+				return ret;
+			continue;
+		}
+		if (nvme_pmu__is_endgid_term(term)) {
+			if (endgid_term || term->type_val != PARSE_EVENTS__TERM_TYPE_NUM ||
+			    term->no_value || term->val.num == 0 || term->val.num > 0xFFFF)
+				return nvme_pmu__err_term(err, term);
+			endgid_term = term;
+			continue;
+		}
+		if (nvme_pmu__is_passthrough_term(term))
+			continue;
+
+		return nvme_pmu__err_term(err, term);
+	}
+
+	if (!have_event) {
+		if (err)
+			parse_events_error__handle(err, 0,
+						   strdup("missing nvme event or config term"),
+						   NULL);
+		return -EINVAL;
+	}
+	if (endgid_term && !nvme_pmu__config_uses_endgid(config))
+		return nvme_pmu__err_term(err, endgid_term);
+	return 0;
+}
+
+static void nvme_ctrl__record_ns(nvme_ns_t n, uint32_t *first_nsid, uint32_t *zns_nsid)
+{
+	int nsid;
+
+	if (!n)
+		return;
+
+	nsid = nvme_ns_get_nsid(n);
+	if (nsid <= 0)
+		return;
+
+	if (!*first_nsid)
+		*first_nsid = (uint32_t)nsid;
+
+	if (!*zns_nsid && nvme_ns_get_csi(n) == NVME_CSI_ZNS)
+		*zns_nsid = (uint32_t)nsid;
+}
+
+static void nvme_ctrl__find_nsids(nvme_ctrl_t c, uint32_t *first_nsid, uint32_t *zns_nsid)
+{
+	nvme_ns_t n;
+	nvme_path_t p;
+
+	*first_nsid = 0;
+	*zns_nsid = 0;
+
+	nvme_ctrl_for_each_ns(c, n) {
+		nvme_ctrl__record_ns(n, first_nsid, zns_nsid);
+		if (*first_nsid && *zns_nsid)
+			return;
+	}
+	nvme_ctrl_for_each_path(c, p) {
+		nvme_ctrl__record_ns(nvme_path_get_ns(p), first_nsid, zns_nsid);
+		if (*first_nsid && *zns_nsid)
+			return;
+	}
+}
+
+int perf_pmus__read_nvme_pmus(struct list_head *pmus)
+{
+	nvme_root_t r = nvme_scan(NULL);
+	nvme_host_t h;
+	nvme_subsystem_t s;
+	nvme_ctrl_t c;
+
+	if (!r)
+		return 0;
+
+	nvme_for_each_host(r, h) {
+		nvme_for_each_subsystem(h, s) {
+			nvme_subsystem_for_each_ctrl(s, c) {
+				const char *ctrl_name = nvme_ctrl_get_name(c);
+				struct perf_pmu *pmu;
+
+				if (!ctrl_name)
+					continue;
+				pmu = nvme_pmu__new(pmus, ctrl_name, ctrl_name);
+				if (pmu) {
+					struct nvme_pmu *nvm =
+						container_of(pmu, struct nvme_pmu, pmu);
+
+					nvme_ctrl__find_nsids(c, &nvm->first_nsid,
+							      &nvm->zns_nsid);
+				}
+			}
+		}
+	}
+	nvme_free_tree(r);
+	return 0;
+}
+
+static uint64_t nvme_pmu__now_ns(void)
+{
+	struct timespec ts;
+
+	if (clock_gettime(CLOCK_MONOTONIC, &ts) != 0)
+		return 0;
+	return (uint64_t)ts.tv_sec * NSEC_PER_SEC + (uint64_t)ts.tv_nsec;
+}
+
+static int nvme_pmu__extract_val(const union nvme_log_buf *log, uint64_t config, uint64_t *val)
+{
+	unsigned int size = (config >> 16) & 0xFF;
+	unsigned int offset = config & 0xFFFF;
+	const uint8_t *p = (const uint8_t *)log + offset;
+
+	/*
+	 * 16-byte NVMe log counters are 128-bit little-endian integers;
+	 * reading the first 8 bytes extracts the lower 64 bits.
+	 */
+	if (size == 16 || size == 8)
+		*val = get_unaligned_le64(p);
+	else if (size == 4)
+		*val = get_unaligned_le32(p);
+	else if (size == 2)
+		*val = get_unaligned_le16(p);
+	else if (size == 1)
+		*val = *p;
+	else
+		return -EINVAL;
+
+	return 0;
+}
+
+static int nvme_pmu__read_val(struct nvme_pmu *nvm, int fd, uint64_t config,
+			      uint64_t config1, uint64_t *val,
+			      enum nvme_log_cache_phase phase)
+{
+	unsigned int log_type = (config >> 24) & 0xFF;
+	int event_idx = nvme_pmu__find_config_index(config);
+	uint16_t endgid = 0;
+	bool can_cache;
+	uint64_t now_ns = 0;
+	union nvme_log_buf log;
+	int ret;
+
+	BUILD_BUG_ON(ARRAY_SIZE(nvme_events) > 64);
+
+	if (!nvme_pmu__valid_config(config))
+		return -EINVAL;
+
+	if (nvme_pmu__config_uses_endgid(config)) {
+		if (config1 > 0xFFFF)
+			return -EINVAL;
+		endgid = config1 ? (uint16_t)config1 : nvme_pmu__resolve_endgid(nvm, fd, NULL);
+	} else if (config1) {
+		return -EINVAL;
+	}
+
+	can_cache = nvm && event_idx >= 0 && log_type < NVME_LOG_MAX;
+	if (can_cache) {
+		struct nvme_pmu_log_cache *cache = &nvm->log_cache[log_type];
+
+		now_ns = nvme_pmu__now_ns();
+		if (cache->valid &&
+		    cache->phase == phase &&
+		    cache->endgid == endgid &&
+		    !(cache->consumed_mask & (1ULL << event_idx)) &&
+		    now_ns >= cache->ts_ns &&
+		    (now_ns - cache->ts_ns) < NVME_LOG_CACHE_TTL_NS) {
+			cache->consumed_mask |= 1ULL << event_idx;
+			return nvme_pmu__extract_val(&cache->buf, config, val);
+		}
+	}
+
+	memset(&log, 0, sizeof(log));
+	errno = 0;
+
+	switch (log_type) {
+	case NVME_LOG_SMART:
+		ret = nvme_get_log_smart(fd, NVME_NSID_ALL, true, &log.smart);
+		break;
+	case NVME_LOG_ENDURANCE:
+		ret = nvme_get_log_endurance_group(fd, endgid, &log.endurance);
+		break;
+	case NVME_LOG_FDP:
+		ret = nvme_get_log_fdp_stats(fd, endgid, 0, sizeof(log.fdp), &log.fdp);
+		break;
+	case NVME_LOG_ERROR:
+		ret = nvme_get_log_error(fd, 1, true, &log.error);
+		break;
+	case NVME_LOG_ZNS:
+		if (!nvm || !nvm->zns_nsid)
+			return -EOPNOTSUPP;
+		ret = nvme_get_log_zns_changed_zones(fd, nvm->zns_nsid, true, &log.zns);
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (ret != 0)
+		return nvme_pmu__status_to_errno(ret, errno);
+
+	if (can_cache) {
+		struct nvme_pmu_log_cache *cache = &nvm->log_cache[log_type];
+
+		cache->buf = log;
+		cache->ts_ns = nvme_pmu__now_ns();
+		cache->consumed_mask = 1ULL << event_idx;
+		cache->phase = phase;
+		cache->endgid = endgid;
+		cache->valid = true;
+	}
+
+	return nvme_pmu__extract_val(&log, config, val);
+}
+
+static bool nvme_pmu__is_gauge(uint64_t config)
+{
+	if (config == NVME_SMART(2, temperature) ||
+	    config == NVME_ENDURANCE(1, percent_used) ||
+	    config == NVME_ZNS(2, nrzid))
+		return true;
+	return false;
+}
+
+#define FD(e, x, y) (*(int *)xyarray__entry(e->core.fd, x, y))
+
+int evsel__nvme_pmu_open(struct evsel *evsel,
+			 struct perf_thread_map *threads,
+			 int start_cpu_map_idx, int end_cpu_map_idx)
+{
+	struct nvme_pmu *nvm = container_of(evsel->pmu, struct nvme_pmu, pmu);
+	enum rlimit_action set_rlimit = NO_CHANGE;
+	bool start_disabled;
+	int idx, thread, nthreads, err = 0;
+	char path[PATH_MAX];
+
+	if (evsel->core.attr.sample_period || !evsel->core.fd) {
+		errno = EINVAL;
+		return -EINVAL;
+	}
+
+	if (!evsel__is_group_leader(evsel) && !evsel__leader(evsel)->supported) {
+		pr_debug("broken group leader for %s\n", evsel->name);
+		errno = EINVAL;
+		return -EINVAL;
+	}
+
+	if (!evsel->nvme.state) {
+		evsel->nvme.state = zalloc(sizeof(*evsel->nvme.state));
+		if (!evsel->nvme.state) {
+			errno = ENOMEM;
+			return -ENOMEM;
+		}
+	}
+
+	snprintf(path, sizeof(path), "/dev/%s", nvm->dev_name);
+
+	nthreads = perf_thread_map__nr(threads);
+	start_disabled = evsel->core.attr.disabled ||
+			 evsel__leader(evsel)->core.attr.disabled;
+
+	for (idx = start_cpu_map_idx; idx < end_cpu_map_idx; idx++) {
+		for (thread = 0; thread < nthreads; thread++) {
+			uint64_t initial_val = 0;
+			int fd;
+
+			/* Controller-wide NVMe events only open and read on (0, 0). */
+			if (idx != 0 || thread != 0) {
+				FD(evsel, idx, thread) = -1;
+				continue;
+			}
+
+retry_open:
+			fd = open(path, O_RDONLY | O_CLOEXEC);
+			if (fd < 0 && errno == EMFILE &&
+			    rlimit__increase_nofile(&set_rlimit))
+				goto retry_open;
+
+			FD(evsel, idx, thread) = fd;
+			if (fd < 0) {
+				err = -errno ?: -EIO;
+				errno = -err;
+				return err;
+			}
+			err = nvme_pmu__read_val(nvm, fd, evsel->core.attr.config,
+						 evsel->core.attr.config1,
+						 &initial_val, NVME_CACHE_OPEN);
+			if (err) {
+				close(fd);
+				FD(evsel, idx, thread) = -1;
+				errno = -err;
+				return err;
+			}
+			evsel->nvme.state->accumulated = 0;
+			evsel->nvme.state->last_val = initial_val;
+			evsel->nvme.state->disable_err = 0;
+			evsel->nvme.state->active = !start_disabled;
+			evsel->nvme.state->pending_read = false;
+			evsel->nvme.state->last_read_counted = false;
+		}
+	}
+	evsel->disabled = start_disabled;
+	return 0;
+}
+
+int evsel__nvme_pmu_enable_cpu(struct evsel *evsel, int cpu_map_idx)
+{
+	struct nvme_pmu *nvm = container_of(evsel->pmu, struct nvme_pmu, pmu);
+	struct nvme_pmu_count_state *state = evsel->nvme.state;
+	int fd;
+
+	if (cpu_map_idx != 0 || !state || !evsel->core.fd ||
+	    xyarray__max_x(evsel->core.fd) <= 0 ||
+	    xyarray__max_y(evsel->core.fd) <= 0)
+		return 0;
+
+	if (state->active)
+		return 0;
+
+	fd = FD(evsel, 0, 0);
+	if (fd < 0)
+		return 0;
+
+	if (!nvme_pmu__is_gauge(evsel->core.attr.config)) {
+		uint64_t val = 0;
+		int err = nvme_pmu__read_val(nvm, fd, evsel->core.attr.config,
+					     evsel->core.attr.config1, &val,
+					     NVME_CACHE_ENABLE);
+
+		if (err) {
+			errno = -err;
+			return err;
+		}
+		state->last_val = val;
+	}
+	state->disable_err = 0;
+	state->active = true;
+	state->pending_read = false;
+	return 0;
+}
+
+int evsel__nvme_pmu_enable(struct evsel *evsel)
+{
+	return evsel__nvme_pmu_enable_cpu(evsel, 0);
+}
+
+int evsel__nvme_pmu_disable_cpu(struct evsel *evsel, int cpu_map_idx)
+{
+	struct nvme_pmu *nvm = container_of(evsel->pmu, struct nvme_pmu, pmu);
+	struct nvme_pmu_count_state *state = evsel->nvme.state;
+	int fd, err = 0;
+
+	if (cpu_map_idx != 0 || !state || !evsel->core.fd ||
+	    xyarray__max_x(evsel->core.fd) <= 0 ||
+	    xyarray__max_y(evsel->core.fd) <= 0)
+		return 0;
+
+	if (!state->active)
+		return 0;
+
+	fd = FD(evsel, 0, 0);
+	if (fd >= 0) {
+		uint64_t val = 0;
+
+		err = nvme_pmu__read_val(nvm, fd, evsel->core.attr.config,
+					 evsel->core.attr.config1, &val,
+					 NVME_CACHE_DISABLE);
+		if (err) {
+			state->disable_err = err;
+			state->pending_read = false;
+		} else {
+			if (nvme_pmu__is_gauge(evsel->core.attr.config))
+				state->accumulated = val;
+			else
+				state->accumulated += val >= state->last_val
+					? val - state->last_val : val;
+			state->last_val = val;
+			state->disable_err = 0;
+			state->pending_read = true;
+		}
+	}
+	state->active = false;
+	if (err) {
+		errno = -err;
+		return err;
+	}
+	return 0;
+}
+
+int evsel__nvme_pmu_disable(struct evsel *evsel)
+{
+	return evsel__nvme_pmu_disable_cpu(evsel, 0);
+}
+
+int evsel__nvme_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread)
+{
+	struct nvme_pmu *nvm = container_of(evsel->pmu, struct nvme_pmu, pmu);
+	struct perf_counts_values *count, *old_count = NULL;
+	struct nvme_pmu_count_state *state = evsel->nvme.state;
+	uint64_t val = 0;
+	int fd, err;
+
+	if (evsel->prev_raw_counts)
+		old_count = perf_counts(evsel->prev_raw_counts, cpu_map_idx, thread);
+
+	count = perf_counts(evsel->counts, cpu_map_idx, thread);
+	if (!evsel->core.fd || !state ||
+	    cpu_map_idx < 0 || thread < 0 ||
+	    cpu_map_idx >= xyarray__max_x(evsel->core.fd) ||
+	    thread >= xyarray__max_y(evsel->core.fd)) {
+		count->lost = (old_count ? old_count->lost : count->lost) + 1;
+		errno = EINVAL;
+		return -EINVAL;
+	}
+
+	/*
+	 * Controller-wide NVMe events report their count on (0, 0) only.
+	 * Mirror whether (0, 0) counted into run/ena on secondary slots so
+	 * CPU-scoped aggregation does not flag them as errors while keeping
+	 * disabled intervals uncounted.
+	 */
+	if (cpu_map_idx != 0 || thread != 0) {
+		count->val = old_count ? old_count->val : 0;
+		count->lost = old_count ? old_count->lost : 0;
+		if (state->last_read_counted) {
+			count->run = old_count ? old_count->run + 1 : 1;
+			count->ena = old_count ? old_count->ena + 1 : 1;
+		} else {
+			count->run = old_count ? old_count->run : 0;
+			count->ena = old_count ? old_count->ena : 0;
+		}
+		return 0;
+	}
+
+	fd = FD(evsel, 0, 0);
+	if (fd < 0) {
+		count->lost = (old_count ? old_count->lost : count->lost) + 1;
+		errno = EINVAL;
+		return -EINVAL;
+	}
+
+	if (state->disable_err) {
+		err = state->disable_err;
+		state->disable_err = 0;
+		state->last_read_counted = false;
+		count->lost = (old_count ? old_count->lost : count->lost) + 1;
+		errno = -err;
+		return err;
+	}
+	if (!state->active && !state->pending_read) {
+		state->last_read_counted = false;
+		count->val = old_count ? old_count->val : 0;
+		count->run = old_count ? old_count->run : 0;
+		count->ena = old_count ? old_count->ena : 0;
+		count->lost = old_count ? old_count->lost : 0;
+		return 0;
+	}
+
+	if (nvme_pmu__is_gauge(evsel->core.attr.config)) {
+		if (state->active) {
+			err = nvme_pmu__read_val(nvm, fd, evsel->core.attr.config,
+						 evsel->core.attr.config1, &val,
+						 NVME_CACHE_READ);
+			if (err) {
+				state->last_read_counted = false;
+				count->lost = (old_count ? old_count->lost : count->lost) + 1;
+				errno = -err;
+				return err;
+			}
+			state->accumulated = val;
+			state->last_val = val;
+		} else {
+			val = state->accumulated;
+			state->pending_read = false;
+		}
+		count->val = old_count ? old_count->val + val : val;
+	} else {
+		if (state->active) {
+			err = nvme_pmu__read_val(nvm, fd, evsel->core.attr.config,
+						 evsel->core.attr.config1, &val,
+						 NVME_CACHE_READ);
+			if (err) {
+				state->last_read_counted = false;
+				count->lost = (old_count ? old_count->lost : count->lost) + 1;
+				errno = -err;
+				return err;
+			}
+			state->accumulated += val >= state->last_val
+				? val - state->last_val : val;
+			state->last_val = val;
+		} else {
+			state->pending_read = false;
+		}
+		count->val = state->accumulated;
+	}
+
+	state->last_read_counted = true;
+	if (old_count) {
+		count->run = old_count->run + 1;
+		count->ena = old_count->ena + 1;
+		count->lost = old_count->lost;
+	} else {
+		count->run++;
+		count->ena++;
+		count->lost = 0;
+	}
+	return 0;
+}
+
+#endif
diff --git a/tools/perf/util/nvme_pmu.h b/tools/perf/util/nvme_pmu.h
new file mode 100644
index 000000000000..ce08a611a4f1
--- /dev/null
+++ b/tools/perf/util/nvme_pmu.h
@@ -0,0 +1,163 @@
+/* SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause) */
+#ifndef __NVME_PMU_H
+#define __NVME_PMU_H
+
+#include "pmu.h"
+#include <errno.h>
+#include <stdbool.h>
+#include <stddef.h>
+#include <stdint.h>
+
+#define NVME_CONFIG(log, size, offset) \
+	(((uint64_t)(log) << 24) | ((uint64_t)(size) << 16) | (offset))
+
+enum nvme_log_type {
+	NVME_LOG_SMART = 0,
+	NVME_LOG_ENDURANCE = 1,
+	NVME_LOG_FDP = 2,
+	NVME_LOG_ERROR = 3,
+	NVME_LOG_ZNS = 4,
+	NVME_LOG_MAX = 5,
+};
+
+struct list_head;
+struct perf_thread_map;
+struct evsel;
+
+#ifdef HAVE_LIBNVME_SUPPORT
+struct perf_pmu *nvme_pmu__new(struct list_head *pmus, const char *sysfs_name, const char *name);
+void nvme_pmu__exit(struct perf_pmu *pmu);
+
+int nvme_pmu__for_each_event(struct perf_pmu *pmu, bool skip_duplicate_pmus,
+			     void *state, pmu_event_callback cb);
+size_t nvme_pmu__num_events(struct perf_pmu *pmu);
+bool nvme_pmu__have_event(struct perf_pmu *pmu, const char *name);
+bool nvme_pmu__has_matching_event(const struct perf_pmu *pmu, const char *glob);
+int nvme_pmu__config_terms(const struct perf_pmu *pmu,
+			   struct perf_event_attr *attr,
+			   struct parse_events_terms *terms,
+			   struct parse_events_error *err);
+int nvme_pmu__check_alias(struct parse_events_terms *terms, struct perf_pmu_info *info,
+			  struct parse_events_error *err);
+
+bool perf_pmu__is_nvme(const struct perf_pmu *pmu);
+bool evsel__is_nvme(const struct evsel *evsel);
+
+int perf_pmus__read_nvme_pmus(struct list_head *pmus);
+
+int evsel__nvme_pmu_open(struct evsel *evsel,
+			 struct perf_thread_map *threads,
+			 int start_cpu_map_idx, int end_cpu_map_idx);
+int evsel__nvme_pmu_enable_cpu(struct evsel *evsel, int cpu_map_idx);
+int evsel__nvme_pmu_enable(struct evsel *evsel);
+int evsel__nvme_pmu_disable_cpu(struct evsel *evsel, int cpu_map_idx);
+int evsel__nvme_pmu_disable(struct evsel *evsel);
+int evsel__nvme_pmu_read(struct evsel *evsel, int cpu_map_idx, int thread);
+#else
+static inline struct perf_pmu *nvme_pmu__new(struct list_head *pmus __maybe_unused,
+					     const char *sysfs_name __maybe_unused,
+					     const char *name __maybe_unused)
+{
+	return NULL;
+}
+
+static inline void nvme_pmu__exit(struct perf_pmu *pmu __maybe_unused)
+{
+}
+
+static inline int nvme_pmu__for_each_event(struct perf_pmu *pmu __maybe_unused,
+					   bool skip_duplicate_pmus __maybe_unused,
+					   void *state __maybe_unused,
+					   pmu_event_callback cb __maybe_unused)
+{
+	return 0;
+}
+
+static inline size_t nvme_pmu__num_events(struct perf_pmu *pmu __maybe_unused)
+{
+	return 0;
+}
+
+static inline bool nvme_pmu__have_event(struct perf_pmu *pmu __maybe_unused,
+					const char *name __maybe_unused)
+{
+	return false;
+}
+
+static inline bool nvme_pmu__has_matching_event(const struct perf_pmu *pmu __maybe_unused,
+						const char *glob __maybe_unused)
+{
+	return false;
+}
+
+static inline int nvme_pmu__config_terms(const struct perf_pmu *pmu __maybe_unused,
+					 struct perf_event_attr *attr __maybe_unused,
+					 struct parse_events_terms *terms __maybe_unused,
+					 struct parse_events_error *err __maybe_unused)
+{
+	return -EINVAL;
+}
+
+static inline int nvme_pmu__check_alias(struct parse_events_terms *terms __maybe_unused,
+					struct perf_pmu_info *info __maybe_unused,
+					struct parse_events_error *err __maybe_unused)
+{
+	return -EINVAL;
+}
+
+static inline bool perf_pmu__is_nvme(const struct perf_pmu *pmu __maybe_unused)
+{
+	return false;
+}
+
+static inline bool evsel__is_nvme(const struct evsel *evsel __maybe_unused)
+{
+	return false;
+}
+
+static inline int perf_pmus__read_nvme_pmus(struct list_head *pmus __maybe_unused)
+{
+	return 0;
+}
+
+static inline int evsel__nvme_pmu_open(struct evsel *evsel __maybe_unused,
+				       struct perf_thread_map *threads __maybe_unused,
+				       int start_cpu_map_idx __maybe_unused,
+				       int end_cpu_map_idx __maybe_unused)
+{
+	errno = EOPNOTSUPP;
+	return -EOPNOTSUPP;
+}
+
+static inline int evsel__nvme_pmu_enable_cpu(struct evsel *evsel __maybe_unused,
+					     int cpu_map_idx __maybe_unused)
+{
+	return 0;
+}
+
+static inline int evsel__nvme_pmu_enable(struct evsel *evsel __maybe_unused)
+{
+	return 0;
+}
+
+static inline int evsel__nvme_pmu_disable_cpu(struct evsel *evsel __maybe_unused,
+					      int cpu_map_idx __maybe_unused)
+{
+	return 0;
+}
+
+static inline int evsel__nvme_pmu_disable(struct evsel *evsel __maybe_unused)
+{
+	return 0;
+}
+
+static inline int evsel__nvme_pmu_read(struct evsel *evsel __maybe_unused,
+				       int cpu_map_idx __maybe_unused,
+				       int thread __maybe_unused)
+{
+	errno = EOPNOTSUPP;
+	return -EOPNOTSUPP;
+}
+#endif
+
+#endif /* __NVME_PMU_H */
diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-events.c
index aada1ca55b45..9ec5f56ba1cb 100644
--- a/tools/perf/util/parse-events.c
+++ b/tools/perf/util/parse-events.c
@@ -22,6 +22,7 @@
 #include <util/parse-events-flex.h>
 #include "pmu.h"
 #include "pmus.h"
+#include "nvme_pmu.h"
 #include "tp_pmu.h"
 #include "asm/bug.h"
 #include "ui/ui.h"
@@ -2037,7 +2038,8 @@ static int evsel__compute_group_pmu_name(struct evsel *evsel,
 	 * Aux event leaders, like intel_pt, expect a group with events from
 	 * other PMUs, so substitute the AUX event's PMU in this case.
 	 */
-	if (perf_pmu__is_software(pmu) || evsel__is_aux_event(leader)) {
+	if (!perf_pmu__is_nvme(pmu) &&
+	    (perf_pmu__is_software(pmu) || evsel__is_aux_event(leader))) {
 		struct perf_pmu *leader_pmu = evsel__find_pmu(leader);
 
 		if (!leader_pmu) {
@@ -2050,7 +2052,8 @@ static int evsel__compute_group_pmu_name(struct evsel *evsel,
 		 * the list isn't yet sorted putting evsel's in the same group
 		 * together.
 		 */
-		if (leader_pmu && !perf_pmu__is_software(leader_pmu)) {
+		if (leader_pmu && !perf_pmu__is_software(leader_pmu) &&
+		    !perf_pmu__is_nvme(leader_pmu)) {
 			group_pmu_name = leader_pmu->name;
 		} else if (leader->core.nr_members > 1) {
 			list_for_each_entry(pos, head, core.node) {
@@ -2063,7 +2066,8 @@ static int evsel__compute_group_pmu_name(struct evsel *evsel,
 					/* As with determining pmu above. */
 					pos_pmu = perf_pmus__scan_core(NULL);
 				}
-				if (pos_pmu && !perf_pmu__is_software(pos_pmu)) {
+				if (pos_pmu && !perf_pmu__is_software(pos_pmu) &&
+				    !perf_pmu__is_nvme(pos_pmu)) {
 					group_pmu_name = pos_pmu->name;
 					break;
 				}
diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
index adf85d0c26c2..0d9e71dab82c 100644
--- a/tools/perf/util/pmu.c
+++ b/tools/perf/util/pmu.c
@@ -25,6 +25,7 @@
 #include "pmu.h"
 #include "drm_pmu.h"
 #include "hwmon_pmu.h"
+#include "nvme_pmu.h"
 #include "pmus.h"
 #include "tool_pmu.h"
 #include "tp_pmu.h"
@@ -1708,6 +1709,8 @@ int perf_pmu__config_terms(const struct perf_pmu *pmu,
 
 	if (perf_pmu__is_hwmon(pmu))
 		return hwmon_pmu__config_terms(pmu, attr, terms, err);
+	if (perf_pmu__is_nvme(pmu))
+		return nvme_pmu__config_terms(pmu, attr, terms, err);
 	if (perf_pmu__is_drm(pmu))
 		return drm_pmu__config_terms(pmu, attr, terms, err);
 
@@ -1872,6 +1875,12 @@ int perf_pmu__check_alias(struct perf_pmu *pmu, struct parse_events_terms *head_
 		ret = hwmon_pmu__check_alias(head_terms, info, err);
 		goto out;
 	}
+	if (perf_pmu__is_nvme(pmu)) {
+		ret = nvme_pmu__check_alias(head_terms, info, err);
+		if (ret)
+			return ret;
+		goto out;
+	}
 	if (perf_pmu__is_drm(pmu)) {
 		ret = drm_pmu__check_alias(pmu, head_terms, info, err);
 		goto out;
@@ -2133,6 +2142,8 @@ bool perf_pmu__have_event(struct perf_pmu *pmu, const char *name)
 		return tp_pmu__have_event(pmu, name);
 	if (perf_pmu__is_hwmon(pmu))
 		return hwmon_pmu__have_event(pmu, name);
+	if (perf_pmu__is_nvme(pmu))
+		return nvme_pmu__have_event(pmu, name);
 	if (perf_pmu__is_drm(pmu))
 		return drm_pmu__have_event(pmu, name);
 	if (perf_pmu__find_alias(pmu, name, /*load=*/ true) != NULL)
@@ -2154,6 +2165,8 @@ size_t perf_pmu__num_events(struct perf_pmu *pmu)
 		return tp_pmu__num_events(pmu);
 	if (perf_pmu__is_hwmon(pmu))
 		return hwmon_pmu__num_events(pmu);
+	if (perf_pmu__is_nvme(pmu))
+		return nvme_pmu__num_events(pmu);
 	if (perf_pmu__is_drm(pmu))
 		return drm_pmu__num_events(pmu);
 
@@ -2290,6 +2303,8 @@ int perf_pmu__for_each_event(struct perf_pmu *pmu, bool skip_duplicate_pmus,
 		return tp_pmu__for_each_event(pmu, state, cb);
 	if (perf_pmu__is_hwmon(pmu))
 		return hwmon_pmu__for_each_event(pmu, state, cb);
+	if (perf_pmu__is_nvme(pmu))
+		return nvme_pmu__for_each_event(pmu, skip_duplicate_pmus, state, cb);
 	if (perf_pmu__is_drm(pmu))
 		return drm_pmu__for_each_event(pmu, state, cb);
 
@@ -2798,6 +2813,8 @@ void perf_pmu__delete(struct perf_pmu *pmu)
 
 	if (perf_pmu__is_hwmon(pmu))
 		hwmon_pmu__exit(pmu);
+	else if (perf_pmu__is_nvme(pmu))
+		nvme_pmu__exit(pmu);
 	else if (perf_pmu__is_drm(pmu))
 		drm_pmu__exit(pmu);
 
@@ -2838,6 +2855,9 @@ bool perf_pmu__reads_only_on_cpu_idx0(const struct perf_event_attr *attr)
 {
 	enum tool_pmu_event event;
 
+	if (attr->type >= PERF_PMU_TYPE_NVME_START && attr->type <= PERF_PMU_TYPE_NVME_END)
+		return true;
+
 	if (attr->type != PERF_PMU_TYPE_TOOL)
 		return false;
 
diff --git a/tools/perf/util/pmu.h b/tools/perf/util/pmu.h
index 2c8916ad073e..fd33835da4de 100644
--- a/tools/perf/util/pmu.h
+++ b/tools/perf/util/pmu.h
@@ -46,6 +46,8 @@ enum pmu_kind {
 	PERF_PMU_KIND_DRM,
 	/* A perf tool provided HWMON PMU. */
 	PERF_PMU_KIND_HWMON,
+	/* A perf tool provided NVME PMU. */
+	PERF_PMU_KIND_NVME,
 	/* Perf tool provided PMU for tool events like time. */
 	PERF_PMU_KIND_TOOL,
 	/* A testing PMU kind. */
@@ -54,7 +56,9 @@ enum pmu_kind {
 
 enum {
 	PERF_PMU_TYPE_PE_START    = 0,
-	PERF_PMU_TYPE_PE_END      = 0xFFFDFFFF,
+	PERF_PMU_TYPE_PE_END      = 0xFFFCFFFF,
+	PERF_PMU_TYPE_NVME_START  = 0xFFFD0000,
+	PERF_PMU_TYPE_NVME_END    = 0xFFFDFFFF,
 	PERF_PMU_TYPE_DRM_START   = 0xFFFE0000,
 	PERF_PMU_TYPE_DRM_END     = 0xFFFEFFFF,
 	PERF_PMU_TYPE_HWMON_START = 0xFFFF0000,
@@ -366,6 +370,8 @@ static inline enum pmu_kind perf_pmu__kind(const struct perf_pmu *pmu)
 	type = pmu->type;
 	if (type <= PERF_PMU_TYPE_PE_END)
 		return PERF_PMU_KIND_PE;
+	if (type <= PERF_PMU_TYPE_NVME_END)
+		return PERF_PMU_KIND_NVME;
 	if (type <= PERF_PMU_TYPE_DRM_END)
 		return PERF_PMU_KIND_DRM;
 	if (type <= PERF_PMU_TYPE_HWMON_END)
diff --git a/tools/perf/util/pmus.c b/tools/perf/util/pmus.c
index 8d3238fd23f1..bcd4ada7805e 100644
--- a/tools/perf/util/pmus.c
+++ b/tools/perf/util/pmus.c
@@ -18,6 +18,7 @@
 #include "pmus.h"
 #include "pmu.h"
 #include "hwmon_pmu.h"
+#include "nvme_pmu.h"
 #include "tool_pmu.h"
 #include "print-events.h"
 #include "strbuf.h"
@@ -45,18 +46,21 @@ enum perf_tool_pmu_type {
 	PERF_TOOL_PMU_TYPE_PE_OTHER,
 	PERF_TOOL_PMU_TYPE_TOOL,
 	PERF_TOOL_PMU_TYPE_HWMON,
+	PERF_TOOL_PMU_TYPE_NVME,
 	PERF_TOOL_PMU_TYPE_DRM,
 
 #define PERF_TOOL_PMU_TYPE_PE_CORE_MASK (1 << PERF_TOOL_PMU_TYPE_PE_CORE)
 #define PERF_TOOL_PMU_TYPE_PE_OTHER_MASK (1 << PERF_TOOL_PMU_TYPE_PE_OTHER)
 #define PERF_TOOL_PMU_TYPE_TOOL_MASK (1 << PERF_TOOL_PMU_TYPE_TOOL)
 #define PERF_TOOL_PMU_TYPE_HWMON_MASK (1 << PERF_TOOL_PMU_TYPE_HWMON)
+#define PERF_TOOL_PMU_TYPE_NVME_MASK (1 << PERF_TOOL_PMU_TYPE_NVME)
 #define PERF_TOOL_PMU_TYPE_DRM_MASK (1 << PERF_TOOL_PMU_TYPE_DRM)
 
 #define PERF_TOOL_PMU_TYPE_ALL_MASK (PERF_TOOL_PMU_TYPE_PE_CORE_MASK |	\
 					PERF_TOOL_PMU_TYPE_PE_OTHER_MASK | \
 					PERF_TOOL_PMU_TYPE_TOOL_MASK |	\
 					PERF_TOOL_PMU_TYPE_HWMON_MASK | \
+					PERF_TOOL_PMU_TYPE_NVME_MASK | \
 					PERF_TOOL_PMU_TYPE_DRM_MASK)
 };
 static unsigned int read_pmu_types;
@@ -203,6 +207,8 @@ struct perf_pmu *perf_pmus__find(const char *name)
 	/* Looking up an individual perf event PMU failed, check if a tool PMU should be read. */
 	if (!strncmp(name, "hwmon_", 6))
 		to_read_pmus |= PERF_TOOL_PMU_TYPE_HWMON_MASK;
+	else if (!strncmp(name, "nvme", 4))
+		to_read_pmus |= PERF_TOOL_PMU_TYPE_NVME_MASK;
 	else if (!strncmp(name, "drm_", 4))
 		to_read_pmus |= PERF_TOOL_PMU_TYPE_DRM_MASK;
 	else if (!strcmp(name, "tool"))
@@ -305,6 +311,10 @@ static void pmu_read_sysfs(unsigned int to_read_types)
 	    (read_pmu_types & PERF_TOOL_PMU_TYPE_HWMON_MASK) == 0)
 		perf_pmus__read_hwmon_pmus(&other_pmus);
 
+	if ((to_read_types & PERF_TOOL_PMU_TYPE_NVME_MASK) != 0 &&
+	    (read_pmu_types & PERF_TOOL_PMU_TYPE_NVME_MASK) == 0)
+		perf_pmus__read_nvme_pmus(&other_pmus);
+
 	if ((to_read_types & PERF_TOOL_PMU_TYPE_DRM_MASK) != 0 &&
 	    (read_pmu_types & PERF_TOOL_PMU_TYPE_DRM_MASK) == 0)
 		perf_pmus__read_drm_pmus(&other_pmus);
@@ -341,6 +351,8 @@ struct perf_pmu *perf_pmus__find_by_type(unsigned int type)
 	if (type >= PERF_PMU_TYPE_PE_START && type <= PERF_PMU_TYPE_PE_END) {
 		to_read_pmus = PERF_TOOL_PMU_TYPE_PE_CORE_MASK |
 			PERF_TOOL_PMU_TYPE_PE_OTHER_MASK;
+	} else if (type >= PERF_PMU_TYPE_NVME_START && type <= PERF_PMU_TYPE_NVME_END) {
+		to_read_pmus = PERF_TOOL_PMU_TYPE_NVME_MASK;
 	} else if (type >= PERF_PMU_TYPE_DRM_START && type <= PERF_PMU_TYPE_DRM_END) {
 		to_read_pmus = PERF_TOOL_PMU_TYPE_DRM_MASK;
 	} else if (type >= PERF_PMU_TYPE_HWMON_START && type <= PERF_PMU_TYPE_HWMON_END) {
@@ -413,6 +425,10 @@ struct perf_pmu *perf_pmus__scan_for_event(struct perf_pmu *pmu, const char *eve
 		if (strlen(event) > 4 && strncmp("drm-", event, 4) == 0)
 			to_read_pmus |= PERF_TOOL_PMU_TYPE_DRM_MASK;
 
+		/* Could the event be an nvme event? */
+		if (nvme_pmu__have_event(NULL, event))
+			to_read_pmus |= PERF_TOOL_PMU_TYPE_NVME_MASK;
+
 		pmu_read_sysfs(to_read_pmus);
 		pmu = list_prepare_entry(pmu, &core_pmus, list);
 	}
@@ -450,11 +466,14 @@ struct perf_pmu *perf_pmus__scan_matching_wildcard(struct perf_pmu *pmu, const c
 		 */
 		if (strisglob(wildcard)) {
 			to_read_pmus |= PERF_TOOL_PMU_TYPE_HWMON_MASK |
+				PERF_TOOL_PMU_TYPE_NVME_MASK |
 				PERF_TOOL_PMU_TYPE_DRM_MASK;
 		} else if (strlen(wildcard) >= 4 && strncmp("drm_", wildcard, 4) == 0) {
 			to_read_pmus |= PERF_TOOL_PMU_TYPE_DRM_MASK;
 		} else if (strlen(wildcard) >= 5 && strncmp("hwmon", wildcard, 5) == 0) {
 			to_read_pmus |= PERF_TOOL_PMU_TYPE_HWMON_MASK;
+		} else if (strlen(wildcard) >= 4 && strncmp("nvme", wildcard, 4) == 0) {
+			to_read_pmus |= PERF_TOOL_PMU_TYPE_NVME_MASK;
 		}
 
 		pmu_read_sysfs(to_read_pmus);
@@ -670,8 +689,11 @@ void perf_pmus__print_pmu_events(const struct print_callbacks *print_cb, void *p
 
 	pmu = NULL;
 	len = 0;
-	while ((pmu = scan_fn(pmu)) != NULL)
+	while ((pmu = scan_fn(pmu)) != NULL) {
+		if (print_cb->skip_pmu && print_cb->skip_pmu(print_state, pmu))
+			continue;
 		len += perf_pmu__num_events(pmu);
+	}
 
 	aliases = calloc(len, sizeof(struct sevent));
 	if (!aliases) {
@@ -685,6 +707,8 @@ void perf_pmus__print_pmu_events(const struct print_callbacks *print_cb, void *p
 		.index = 0,
 	};
 	while ((pmu = scan_fn(pmu)) != NULL) {
+		if (print_cb->skip_pmu && print_cb->skip_pmu(print_state, pmu))
+			continue;
 		perf_pmu__for_each_event(pmu, skip_duplicate_pmus, &state,
 					 perf_pmus__print_pmu_events__callback);
 	}
diff --git a/tools/perf/util/print-events.h b/tools/perf/util/print-events.h
index eabba5d4a1fd..debaf71f32bd 100644
--- a/tools/perf/util/print-events.h
+++ b/tools/perf/util/print-events.h
@@ -7,6 +7,7 @@
 #include <stdbool.h>
 
 struct event_symbol;
+struct perf_pmu;
 
 struct print_callbacks {
 	void (*print_start)(void *print_state);
@@ -28,6 +29,7 @@ struct print_callbacks {
 			const char *unit,
 			const char *pmu_name);
 	bool (*skip_duplicate_pmus)(void *print_state);
+	bool (*skip_pmu)(void *print_state, const struct perf_pmu *pmu);
 };
 
 /** Print all events, the default when no options are specified. */
-- 
2.56.1.987.g2ec0ab4260-goog

