Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618000;
	b=oJ/HcWug6MMDVohOg5OZotwGYl2LsVOadYYeONKqt51B4BEocMtsZ0zSyPqoOi74TPLt
	 G7iLrTkqm7B7yGZv/KRHZlSNH3YBWRRA3MBcvDGXPDf9nWQ8xswAK38wPWas9v8sQ3peW
	 jVjHOqSvLmAIMFJ8NMSe/Kd/jSAYB4Dz5defU9ULRSk0X/j3j+tlTAsZI9IhYFFpIUEpj
	 SQqNmUl2KcYLkU+/Ip9Si7q82vbG9xN8ahPLEhpgILnM0cMRMipE8g8KnPQWOdIcukPdH
	 U21eCQUJCCKlP1rD0+xgmDOaWzYui/A9/kiUVj/PzXl6G54ST/GjN7N0Pudu1Yn9O/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=DSr/5RQceBT+/dWsEqkzrgurBF2/BSLdd6tVe3pyS3w=;
	b=yIMOqL9cZey57ByADFJ69HWr26foNh+usjPebbRb6pYSp3YqU/EMwdc1trPGUSi2bdAt
	 nzhzrpFC5iGVGRkpPzOzsZsTZLQVd7KJ33ZsTb+tMYKBDbKJvZKkPGixi+bBM/tejSGz/
	 bGh+JlYqii5fz+wD1nPXS5I/2TN6MksIM0cVj7D2TUK3kI9rD1Xota6vjqOP+trXA9t+4
	 Z5QswXwJimUGyvj7ln2fF2WAJno9EBaOjw+iSm1YUVymSFQDlDI4B3/2x3bFnoNXpO9tT
	 W/TVuzBtYhAevkdoSNithzYTj0vh8x8Wvyg5AK+Qgm8FGUDBtOBx3XnxhIBGutHpz8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="YJ0uCn/Z";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0904D606A321
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0904D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YJ0uCn/Z
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3810145eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 20:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796617998; x=1797222798; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DSr/5RQceBT+/dWsEqkzrgurBF2/BSLdd6tVe3pyS3w=;
        b=YJ0uCn/Z3om6fAI8f5SsJfBHS6lkZe1dMWIPnXvbcULiCCWEqalXzGcKE1dti//ujw
         GsW69HJj55UbVUxC94o6RdLMWzdJYS25x5Der2D9yK69vJbU/6DQnBE7yEyc+ItbM1zO
         6N+4osfxJlNKXgSDCsYbHAgPuNQp5W/aINfyEV9IC7aQoZxNV9SIIl8cqv33GQiEb4Tx
         Npv+qK7QWssXVVKPQmVNUL39n/4YYW7E16Vtdw4cQdB1fHXLK6mvdCLowO6miE8pIQmp
         TrY+EZj+w0dWOiougZ+bKCAl5ZpmlveWOosjfts1+Wlxauze8DlIQpjnbHR9+/5uUJoO
         Qh2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617998; x=1797222798;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DSr/5RQceBT+/dWsEqkzrgurBF2/BSLdd6tVe3pyS3w=;
        b=F5WMbn9snSrMS2TdGVhNWt2YMcq7Sm9sWahD/LqXSUAwlnPwsCz96fi2sU6CohswPV
         cXa1mUu/ADQ7Lsyna91R/o30QjmsRGTC7iGdKyV4wFH4KxaXIhXL/WQhejdZcI4bTcxY
         JMj3xAsvqWgooL9ykUQ4Nm7cPaz7GyqxS8OZHyiXx6vjFouTjf411ETVUyqJLoV3rPTN
         TXCe0h/QppYUGyG/DcS4aFT+ITvkzaDqZ1OW7Sl6Gw8t2kuxYvqN8CR/3iiphKyoxAoS
         nh5gh702LrSvUefF+C4AX4Z08zKvpfCMF4GHDLjuzV95PA7sChaPNGYqorEzy4tiQxjm
         zuMA==
X-Gm-Message-State: AB4q+uGDOMhJc/1uGt7iY0reh8+VAZFu73qbGSjZprCRouH08JGoppIV
	KyeeGtSjAb201IWV0KkHnUbRgq82AgGvXuWs9NkP28NtzJ1nT0hACcho9Wa9YWz23fWdBWucM8C
	C1MNwZ786YQ==
X-Received: from dybpk23.prod.google.com ([2002:a05:7301:4297:b0:387:491a:9d74])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:10c7:b0:387:4c27:ccf4
 with SMTP id 5a478bee46e88-38751fe211cmr12774716eec.4.1796617997723; Sun, 06
 Dec 2026 20:33:17 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:43 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-1-irogers@google.com>
Subject: [PATCH v4 00/32] perf: Per-env PMUs, metric event sharing, and
 recorded event metrics
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series fixes some PMU and metric bugs, refactors PMU state
management into struct perf_env, makes 'perf stat' share metric events
by what they count, and computes and displays metrics from recorded
perf.data files in 'perf stat report' and 'perf script' (including
cross-architecture analysis now that JEVENTS_ARCH defaults to all).

The 'perf sysinfo' subcommand is sent as a second series that depends on
this one.

Prior versions:
  v3: https://lore.kernel.org/all/20261120221332.2245191-1-irogers@google.com/
  v2: https://lore.kernel.org/all/20261113195335.2865725-1-irogers@google.com/
  v1: https://lore.kernel.org/all/20261103234502.1008382-1-irogers@google.com/

The series is ordered as: independent fixes (Patches 1-4), clean ups
(Patches 5-22), 'perf stat' metric event sharing (Patches 23-24) and
perf.data metric support (Patches 25-32).

1. Independent fixes (Patches 1-4)
==================================

These fix existing bugs and apply independently of the rest of the
series:

  - Patch 1 stops 'perf list' treating core PMUs whose names differ by
    a suffix, such as armv8_pmuv3_0 and armv8_pmuv3_1, as duplicates
    and so hiding the events of all but the first core PMU.
  - Patch 2 fixes 'perf script -F +metric' sample-based metric
    calculation, the counts of other CPUs were left as deltas giving
    wrong (negative) values, metrics of unrelated events were shown and
    the output was garbled.
  - Patch 3 stops 'perf script -F metric' dropping samples whose CPU
    isn't in the evsel's CPU map, which for perf record data is the
    host's online CPUs.
  - Patch 4 stops 'perf stat' displaying a metric alongside a tool
    event, such as duration_time, when a non-tool event is available.

2. Clean ups (Patches 5-22)
===========================

Previously, core_pmus, other_pmus, and sysfs scanning state were global
variables in tools/perf/util/pmus.c, preventing perf from maintaining
both the live host's PMUs and a recorded perf.data session's PMUs
simultaneously.

   - Patch 5 makes lazy perf_env initialization thread-safe using
     env->lock.
   - Patch 6 introduces the host_env() singleton to represent the live
     host environment explicitly, replacing the global perf_env variable
     and session->header.env fallbacks.
   - Patch 7 adds a from_env parameter to perf_pmu__init() to
     distinguish PMUs reconstructed from perf_env headers from live host
     PMUs so they never query host sysfs or get cast via container_of()
     to struct hwmon_pmu or struct drm_pmu.
   - Patches 8-10 introduce struct perf_pmus embedded in struct perf_env
     (accessed via perf_env__pmus()) and pass struct perf_pmus to the
     PMU find and scan helpers.
   - Patches 11-13 record the ELF machine (e_machine) of each pmu-events
     table's CPUIDs in struct pmu_events_map, so host lookups only
     consider the host architecture's tables, find the core events and
     metrics tables by e_machine rather than an architecture name, and
     pass the e_machine of the CPUIDs to strcmp_cpuid_str().
   - Patch 14 moves the architecture-specific strcmp_cpuid_str()
     implementations from arch/{x86,arm64}/util/header.c into common
     tools/perf/util/header.c, selecting the comparison by e_machine, so
     CPUID matching works across architectures when analyzing cross-arch
     perf.data files.
   - Patches 15-16 move the arm64 CPUID matching test to
     tools/perf/tests so it runs on all architectures, and add CPUID
     matching tests for exact (test/common), x86, PowerPC, RISC-V and
     s390 CPUIDs.
   - Patch 17 adds e_machine__same_arch() to compare ELF machines
     ignoring word size differences, such as EM_386 and EM_X86_64.
   - Patch 18 passes struct perf_pmus to metricgroup__for_each_metric()
     and pmu_metrics_table__find().
   - Patch 19 moves the matching of metrics to recorded events
     (metricgroup__add_matching_metrics()) from builtin-script.c into
     util/metricgroup.c.
   - Patch 20 moves the encoding and decoding of metric-id term values
     into parse-events.c so the metric-id is decoded when the evsel is
     created, rather than metricgroup rewriting each evsel's metric-id
     after parsing.
   - Patch 21 generalizes evsel::metric_id to a set of unique
     evsel::metric_ids, so that an evsel shared by metrics, or matched
     by metrics to a recorded event, has the identifiers of all of them.
     The set's representation is private to evsel.c and accessed through
     evsel__add_metric_id(), evsel__copy_metric_ids(),
     evsel__has_metric_id(), evsel__shares_metric_id() and the
     evsel__for_each_metric_id() callback iterator.
   - Patch 22 adds perf_pmu__for_each_name_from_config() to find the event
     names of a PMU for an encoding, including legacy hardware and cache
     event names from the legacy event tables, and uses it for
     perf_pmu__name_from_config().

3. 'perf stat' metric event sharing (Patches 23-24)
===================================================

Metrics shared events by the names of the identifiers in their
expressions, so events spelled differently but counting the same thing
weren't shared, and events were only shared within one metric group
parsing call.

   - Patch 23 adds an evsel matcher comparing a key of the PMU, the
     perf_event_attr encoding (with legacy hardware events converted to
     the equivalent sysfs/json encoding), modifiers, CPUs and cgroup, and
     uses it to share events between metrics, earlier metric groups and
     the command line without splitting a metric's events across
     different groups, while preserving multi-PMU metric leadership and
     merging forced architecture groups such as x86 topdown events.
   - Patch 24 makes the -T, --smi-cost, --topdown and Default metrics
     share events with the command line events and each other.

4. perf.data metric support (Patches 25-32)
===========================================

With per-perf_env PMUs reconstructed from perf.data headers, perf can
resolve the recorded machine's PMUs, format bitfields, topology/PMU
literals, and JSON metric tables offline and match metrics against
recorded evsels across architectures.

   - Patch 25 adds the HEADER_PMU_FORMATS (37) feature to record PMU
     sysfs format definitions (deduplicating sibling non-core PMUs via
     perf_pmus__scan_skip_duplicates()), adds perf_pmu__add_format(),
     and hardens util/pmu.y bounds checking for untrusted perf.data
     inputs.
   - Patch 26 adds perf_pmus__read_from_env(), perf_pmu__add_cap(), and
     perf_env__metrics_table() to reconstruct a perf_env's core_pmus and
     other_pmus lists, capabilities, format definitions, CPU maps, and
     JSON event/metric tables from perf.data headers.
   - Patch 27 makes evlist, expr, tool_pmu, pmu, and stat-shadow
     perf_env-aware so metric literals (#slots, #smt_on, #num_cores,
     #num_cpus, #num_cpus_online, #num_dies, #num_packages, #core_wide,
     #has_pmem, #system_tsc_freq), has_event(), and strcmp_cpuid_str()
     evaluate against the recorded perf_env rather than the live host.
   - Patch 28 improves metricgroup__add_matching_metrics() to match
     each candidate metric's events to recorded evlist entries with the
     evsel matcher, in a mode tolerating evsel__fallback() exclusion
     changes and preferring events with counts, attaching copies of the
     metric to each PMU's events, supporting uncore PMU instance fan-out
     and hybrid PMUs, propagating perf_env through metric parsing and
     matching, seeding missing sysfs-only aliases from recorded events
     via perf_pmu__add_alias(), and falling back to normalized
     event-name matching for older perf.data files lacking
     HEADER_PMU_FORMATS.
   - Patch 29 adds metricgroup__add_recorded_metrics() and
     metricgroup__add_matching_metric_groups() to reconstruct the
     metrics requested on a recorded 'perf stat record' command line
     from perf_env (including -M, --transaction, --smi-cost, --topdown,
     -d, or the Default metricgroups when no events or metrics were
     specified), or optionally add all matching JSON metrics when
     --all-metrics is enabled.
   - Patch 30 enables displaying metrics for recorded events in
     'perf stat report' (and adds --all-metrics and stat.all-metrics).
   - Patch 31 enables displaying metrics for 'perf stat record'
     PERF_RECORD_STAT data in 'perf script' (and adds --all-metrics).
   - Patch 32 adds a shell test verifying metric reporting across
     'perf stat record', 'perf stat report', and 'perf script' (plus
     HEADER_PMU_FORMATS), and adds cross-architecture arm64 and perf_env
     literal unit tests in tests/parse-metric.c.

Changes since v3
================
- Rebased onto the latest perf-tools-next (including JEVENTS_ARCH=all,
  zstd jevents compression, HEADER_BOOT_ID, and nsinfo; updating
  builtin-kvm.c, tests/maps.c, tests/symbol-lazy.c, tests/namespaces.c,
  perf_env__os_release()/perf_env__boot_id() in Patch 6, and
  jevents.py / empty-pmu-events.c / tests/pmu-events.c in Patches
  11-12).
- Added full cross-architecture support for 'perf stat report' and
  'perf script' metric lookup and evaluation:
  - New Patch 25: HEADER_PMU_FORMATS feature (37) and
    perf_pmu__add_format() so recorded PMU format bitfields are
    available offline across architectures.
  - Patch 26: reconstruct PMU formats (with deduplicated non-core
    sibling inheritance) and add pmus->env + perf_env__metrics_table();
    stop treating all PERF_TYPE_RAW PMUs as core PMUs so s390's non-core
    cpum_sf is not misclassified onto core_pmus, reset pmu->is_uncore
    before recomputing on fake-PMU type upgrades, and extend
    test__pmu_read_from_env() for s390, hybrid, and arm64 formats
    (Sashiko).
  - New Patch 27: make evlist, expr, tool_pmu, pmu, and stat-shadow
    perf_env-aware for architecture-gated tool events, topology/slots
    literals, has_event(), and strcmp_cpuid_str().
  - Patches 28-29: wire perf_env__metrics_table() and struct perf_env
    throughout metricgroup, seed missing sysfs-only aliases from
    recorded events (e.g. Intel topdown-*, msr/tsc), support cross-arch
    legacy-to-raw inference, and add formatless name-matching fallback
    for older perf.data files lacking HEADER_PMU_FORMATS.
  - Patch 32: add cross-architecture arm64 Neoverse-N2 (with-formats,
    formatless, and legacy-to-raw) and perf_env literal unit tests in
    tests/parse-metric.c, and verify HEADER_PMU_FORMATS in stat.sh.
- Addressed v4 Sashiko review feedback:
  - Patch 2: export and reuse evsel__copy_prev_raw_counts() from
    util/stat.c in perf_sample__fprint_metric().
  - Patches 5, 6, 26: add acquire/release atomic fast paths for cached
    perf_env fields (nr_cpus_avail, kernel_is_64_bit, e_machine, cpuid,
    nr_numa_map, and pmus.read_pmu_types), lock-free host_env() fast
    paths, and split perf_pmus__clear() from perf_pmus__exit(); process
    HEADER_PMU_FORMATS before HEADER_CPU_PMU_CAPS, index reconstructed
    PMUs with hashmaps, clone parsed formats to sibling PMUs (including
    PERF_PMU_TYPE_FAKE siblings) via perf_pmu__clone_formats(), and avoid
    unnecessary host sysfs checks in env_is_pmu_core().
  - Patches 11, 15: strip leftover conflict comment lines from commit
    messages; add explicit <stddef.h> include in tests/cpuid-match.c.
  - Patch 14: use GENMASK_ULL() for arm64 MIDR masks so 32-bit hosts
    don't truncate upper u64 bits in strcmp_arm64_cpuid_str().
  - Patches 20-21: propagate -EINVAL (instead of -ENOMEM) on malformed
    metric-id terms and validate in config_term_common(); preserve
    evsel__for_each_metric_id() explicit-before-implicit ordering without
    materializing the implicit tool ID in evsel->metric_ids[].
  - Patch 22: resolve legacy PERF_TYPE_HARDWARE/PERF_TYPE_HW_CACHE
    encodings directly from perf_pmu__default_core_events_table() in
    perf_pmu__for_each_name_from_config() without eagerly parsing all
    core PMU aliases.
  - Patches 23-24, 28-29: include filter, inherit/noinherit, per_pkg,
    snapshot, and bpf_filter in counter_key; share CPU map propagation
    via libperf's perf_evlist__propagated_cpus(), index evsel_matcher
    with by_key and by_evsel hashmaps and index metric__adopt_events()
    with struct own_evsel_map and BFS rollback (avoiding O(N^2)/O(N^3)
    scans), cache count_score per entry, and gate matcher setup on
    !metric_no_merge; preserve multi-PMU source_count, maintain group
    leader/nr_members and transitive drop_remap resolution when
    evlist__add() drops evsels, avoid clobbering me->is_default, cache
    perf_pmus__online_cpus() on struct perf_pmus, walk rbtree in
    metric_events__contains(), check pmu->from_env before parsing unit
    in read_alias_info(), verify base names for formatless matches in
    evsel_matcher__mark_default(), guard transaction/smi/topdown on
    !rec_null, accumulate recorded metrics with struct strbuf, preserve
    caller pmu_filter/cputype_filter, keep modifier-qualified recorded
    metrics under --all-metrics, and support abbreviated long options
    and --no-* negations in recorded stat command lines.
  - Patch 27: centralize offline perf_env detection (including
    env->offline) into perf_env__is_offline() and reject mismatched
    pmus->env in env_cpu_slots_per_cycle().
  - Patch 30: reject --metric-only with per-thread aggregation in
    'perf stat report' (with proper cleanup), set metric_no_threshold
    for CSV and metric-only JSON report output, and guard metric_only in
    stat round processing.
  - Patch 32: make floating-point metric assertions in parse-metric.c
    reject NaN and isolate test_stat_record_metrics() in stat.sh with
    PERF_CONFIG=/dev/null.

Changes since v2
================
- Rebased onto the latest perf-tools-next (updating bench/maps.c in
  Patch 6).
- Addressed Sashiko review feedback:
  - Patch 6: route the direct 'trace' alias in main() through
    handle_internal_command() so run_builtin() populates and cleans up
    host_env(), and always write HEADER_CMDLINE from host_env() so
    commands such as 'perf inject' record their own invocation rather
    than duplicating perf_exe() onto an input file's command line.
  - Patch 16: fix the RISC-V CPUID regular expression test to match 3
    hyphens (mvendorid-marchid-mimpid).
  - Patch 22: free help_msg in pmu_config_term() when formatting error
    help without a caller parse_events_error.
  - Patches 23, 26, 27: compare CPU maps in struct counter_key
    (computing the propagated CPU map when perf_evlist's
    needs_map_propagation is set, recovering explicit cpu= terms from
    recorded event names, and copying has_user_cpus in evsel__clone()) so
    per-PMU events such as msr/tsc,cpu=cpu_core/ and
    msr/tsc,cpu=cpu_atom/ remain distinct and pre-propagated evlists
    share events; allow single-event grouped and forced-group metrics to
    share events with existing groups; balance counter_key__exit() across
    all evsel_matcher__key() callers.
  - Patch 25: guard perf_pmu__for_each_name_from_config() and
    perf_pmu_alias__check_deprecated() on formatless from_env PMUs, add a
    fallback "cpu" core PMU when perf.data lacks PMU header features, and
    only fall back to host->pmus in perf_env__pmus() when
    read_pmu_types == 0.

Changes since v1
================
- Split the series into two, this series and a 'perf sysinfo' series.
- Reordered the series as independent fixes, clean ups, 'perf stat'
  metric event sharing and perf.data metric support, so the fixes
  (Patches 1-4) can be applied independently.
- New patch 1: don't skip core PMUs as duplicates, affecting both
  'perf list' and 'perf sysinfo'.
- New patch 4: don't prefer tool events for displaying a metric.
- New patch 17: add e_machine__same_arch() so that comparing a
  perf_env's architecture with the host's ignores word size differences
  (EM_386 vs EM_X86_64) without string comparisons, and use it for
  pmu-events table matching, is_pmu_core_len() and env_is_pmu_core().
- New patches 23-24: share metric events in 'perf stat' using the same
  evsel matcher as used for matching metrics to perf.data events, so
  there is one implementation of deciding whether two events count the
  same thing (Patch 26 now builds on it). Previously metrics shared
  events by the names in their expressions.
- Rebased onto perf-tools-next and addressed v1 Sashiko review feedback.

This patch series was generated with the assistance of antigravity and
Gemini 4.0.

Ian Rogers (32):
  perf pmus: Don't skip core PMUs as duplicates
  perf script: Fix metrics computed from samples
  perf script: Don't drop metric samples for CPUs missing from the evsel
  perf metricgroup: Don't prefer tool events for displaying a metric
  perf env: Make lazy perf_env initialization thread-safe
  perf env: Add host_env() singleton
  perf pmu: Add from_env parameter to perf_pmu__init()
  perf pmus: Introduce struct perf_pmus and perf_env__pmus()
  perf pmus: Pass struct perf_pmus to find helpers
  perf pmus: Pass struct perf_pmus to scan helpers
  perf pmu-events: Add e_machine to struct pmu_events_map
  perf pmu-events: Pass e_machine to find_core_*_table()
  perf header: Pass e_machine to strcmp_cpuid_str()
  perf header: Support CPUID matching across all architectures
  perf test: Make the CPUID matching test architecture independent
  perf test: Add CPUID matching tests for other architectures
  perf dwarf-regs: Add e_machine__same_arch()
  perf metricgroup: Pass struct perf_pmus to
    metricgroup__for_each_metric()
  perf metricgroup: Move matching of metrics to recorded events from
    perf script
  perf parse-events: Decode metric-id terms when adding events
  perf evsel: Generalize metric_id to a set of metric_ids
  perf pmu: Add perf_pmu__for_each_name_from_config()
  perf metricgroup: Share metric events by their counter encoding
  perf stat: Share events between metrics and command line events
  perf header: Add HEADER_PMU_FORMATS feature
  perf pmus: Add perf_pmus__read_from_env()
  perf expr: Support perf_env for literals, has_event(), and
    strcmp_cpuid_str()
  perf metricgroup: Improve matching of metrics to recorded events
  perf metricgroup: Add metricgroup__add_recorded_metrics()
  perf stat report: Display metrics for recorded events
  perf script: Display metrics for perf stat record data
  perf test: Add stat record metrics test

 tools/lib/perf/evlist.c                       |   78 +-
 tools/lib/perf/include/internal/evlist.h      |    2 +
 tools/perf/Documentation/perf-config.txt      |    7 +
 tools/perf/Documentation/perf-script.txt      |    6 +
 tools/perf/Documentation/perf-stat.txt        |    5 +
 .../Documentation/perf.data-file-format.txt   |   16 +
 tools/perf/arch/arm/util/auxtrace.c           |    9 +-
 tools/perf/arch/arm/util/cs-etm.c             |    3 +-
 tools/perf/arch/arm64/include/arch-tests.h    |    1 -
 tools/perf/arch/arm64/tests/Build             |    1 -
 tools/perf/arch/arm64/tests/arch-tests.c      |    4 -
 tools/perf/arch/arm64/tests/cpuid-match.c     |   37 -
 tools/perf/arch/arm64/util/header.c           |   48 -
 tools/perf/arch/arm64/util/pmu.c              |    3 +-
 tools/perf/arch/x86/tests/amd-ibs-period.c    |    5 +-
 .../arch/x86/tests/amd-ibs-via-core-pmu.c     |    3 +-
 tools/perf/arch/x86/tests/hybrid.c            |    6 +-
 tools/perf/arch/x86/tests/topdown.c           |    6 +-
 tools/perf/arch/x86/util/auxtrace.c           |    9 +-
 tools/perf/arch/x86/util/evsel.c              |    6 +-
 tools/perf/arch/x86/util/header.c             |   64 -
 tools/perf/arch/x86/util/intel-bts.c          |    4 +-
 tools/perf/arch/x86/util/intel-pt.c           |    4 +-
 tools/perf/arch/x86/util/pmu.c                |   10 +-
 tools/perf/arch/x86/util/topdown.c            |    3 +-
 tools/perf/bench/maps.c                       |   11 +-
 tools/perf/bench/pmu-scan.c                   |   16 +-
 tools/perf/bench/synthesize.c                 |   13 +-
 tools/perf/builtin-buildid-list.c             |    5 +-
 tools/perf/builtin-inject.c                   |    4 +-
 tools/perf/builtin-kallsyms.c                 |   12 +-
 tools/perf/builtin-kvm.c                      |    8 +-
 tools/perf/builtin-list.c                     |   19 +-
 tools/perf/builtin-lock.c                     |    6 +-
 tools/perf/builtin-record.c                   |    2 +-
 tools/perf/builtin-script.c                   |  325 +-
 tools/perf/builtin-stat.c                     |  168 +-
 tools/perf/builtin-top.c                      |   17 +-
 tools/perf/builtin-trace.c                    |   18 +-
 tools/perf/perf.c                             |    6 +-
 tools/perf/pmu-events/empty-pmu-events.c      |   30 +-
 tools/perf/pmu-events/jevents.py              |   41 +-
 tools/perf/pmu-events/pmu-events.h            |    9 +-
 tools/perf/tests/Build                        |    1 +
 tools/perf/tests/builtin-test.c               |    1 +
 tools/perf/tests/code-reading.c               |    5 +-
 tools/perf/tests/cpuid-match.c                |  129 +
 tools/perf/tests/dlfilter-test.c              |    5 +-
 tools/perf/tests/dwarf-unwind.c               |    5 +-
 tools/perf/tests/event_groups.c               |    4 +-
 tools/perf/tests/expand-cgroup.c              |    3 +-
 tools/perf/tests/hwmon_pmu.c                  |    4 +-
 tools/perf/tests/maps.c                       |   21 +-
 tools/perf/tests/mmap-basic.c                 |    6 +-
 tools/perf/tests/mmap-thread-lookup.c         |    5 +-
 tools/perf/tests/namespaces.c                 |    6 +-
 tools/perf/tests/parse-events.c               |   38 +-
 tools/perf/tests/parse-metric.c               |  410 +-
 tools/perf/tests/pmu-events.c                 |   19 +-
 tools/perf/tests/pmu.c                        |  218 +-
 tools/perf/tests/shell/stat.sh                |  153 +
 tools/perf/tests/symbol-lazy.c                |    6 +-
 tools/perf/tests/symbols.c                    |    7 +-
 tools/perf/tests/tests.h                      |    1 +
 tools/perf/tests/uncore-event-sorting.c       |    6 +-
 tools/perf/trace/beauty/perf_event_open.c     |    4 +-
 tools/perf/util/aslr.c                        |    7 +-
 tools/perf/util/config.c                      |    3 +
 tools/perf/util/cputopo.c                     |    5 +-
 tools/perf/util/debug.c                       |    6 +-
 tools/perf/util/drm_pmu.c                     |   16 +-
 tools/perf/util/env.c                         |  391 +-
 tools/perf/util/env.h                         |   59 +
 tools/perf/util/evlist.c                      |   31 +-
 tools/perf/util/evlist.h                      |    4 +
 tools/perf/util/evsel.c                       |  183 +-
 tools/perf/util/evsel.h                       |   12 +-
 tools/perf/util/evsel_fprintf.c               |    6 +-
 tools/perf/util/evsel_fprintf.h               |    4 +-
 tools/perf/util/expr.c                        |   40 +-
 tools/perf/util/expr.h                        |    4 +-
 tools/perf/util/header.c                      |  418 +-
 tools/perf/util/header.h                      |    7 +-
 tools/perf/util/hwmon_pmu.c                   |   16 +-
 tools/perf/util/include/dwarf-regs.h          |   37 +
 .../util/kvm-stat-arch/kvm-stat-powerpc.c     |    3 +-
 tools/perf/util/machine.c                     |   16 +-
 tools/perf/util/machine.h                     |   28 +-
 tools/perf/util/mem-events.c                  |    5 +-
 tools/perf/util/metricgroup.c                 | 3627 +++++++++++++++--
 tools/perf/util/metricgroup.h                 |   95 +-
 tools/perf/util/parse-events.c                |  261 +-
 tools/perf/util/parse-events.h                |    4 +
 .../perf/util/perf-regs-arch/perf_regs_x86.c  |   11 +-
 tools/perf/util/perf_api_probe.c              |    3 +-
 tools/perf/util/perf_event_attr_fprintf.c     |    7 +-
 tools/perf/util/pfm.c                         |    6 +-
 tools/perf/util/pmu.c                         |  322 +-
 tools/perf/util/pmu.h                         |   38 +-
 tools/perf/util/pmu.y                         |   17 +-
 tools/perf/util/pmus.c                        |  839 +++-
 tools/perf/util/pmus.h                        |  302 +-
 tools/perf/util/print-events.c                |   10 +-
 tools/perf/util/probe-event.c                 |    5 +-
 tools/perf/util/python.c                      |   38 +-
 tools/perf/util/rwsem.h                       |    6 +
 tools/perf/util/s390-sample-raw.c             |   16 +-
 tools/perf/util/session.c                     |   37 +-
 tools/perf/util/session.h                     |   22 +-
 tools/perf/util/stat-display.c                |    4 +-
 tools/perf/util/stat-shadow.c                 |   45 +-
 tools/perf/util/stat.c                        |    2 +-
 tools/perf/util/stat.h                        |    2 +
 tools/perf/util/tool_pmu.c                    |  258 +-
 tools/perf/util/tool_pmu.h                    |    6 +
 115 files changed, 7798 insertions(+), 1593 deletions(-)
 delete mode 100644 tools/perf/arch/arm64/tests/cpuid-match.c
 create mode 100644 tools/perf/tests/cpuid-match.c


base-commit: 0c5b14dd4501568d92fe5b61402f2f4b7089f35c
-- 
2.56.1.915.g69d5ec7298-goog

