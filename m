Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397082;
	b=1eGc9H90F8HQmaKelCBlVqIon4r9LUeIu6CzPkwLg7ahQzcrBoFcww9tMtqDW4O/5iX1
	 hXDXk2/92F8TnRONneBMW/CqqfvJ75m/BMNG+DdEAaaVIcPhX6lrGhP3yCm/zSYsRQGcE
	 JHq1/4DPdsNVC6EeBpkpSu8UqzuW/k/OoRppde5/4dNbbs8wb4sVcMRN8hL7EZHbyn/yQ
	 jSpSrbo/lwcTc+X8Xu7Be6AtkkODm7qqMqpVu1oAANbe4AAmZBt3B4hwp3trPoxLnjqSK
	 vWClR6nUH3SfBZr4pvv7zr4GpvuW8FsA+yiuSa52hLEKsteAwwbEqyKcp77KZZ/7DWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ltwPfuHst5AAdBks51+Kq1pEDQyoCcX03dYc0H/Cdbc=;
	b=O3Iw1YAJW9iQY0okE4SXr24w62zLC3a2/O8ZoReGXBBpS5wIgc1Xt+RKHAuG/kjVO8kX
	 wenSTrWZdK57pUr/WWKIkm1xIPjeq7eyKskzYhbafPq8sfCaHiDQrK8zMJ/ApRxVXzwaT
	 JSo5ygs0xniZN2ET3x0GCh+v2WACrBEHy7bwRZ1ulQXPlJ5fIFx18A+qq7sbBAessrTYS
	 3pGkWr3oZ1Uw2IOOYr357EZHmt0FMlx9/Y/hjbAtNFYFZ8d+bZips74Cilpu0Qgjyg986
	 5ntcYURcFl4ts0u7AzCIZ+BzAvUO9GW6Uu7al4Yg7Cz19n9BceMUt64cen3zXGJfhdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A+akc9NL;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01087606A321
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01087606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A+akc9NL
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-47b7f5b898aso810673fac.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797397081; x=1798001881; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ltwPfuHst5AAdBks51+Kq1pEDQyoCcX03dYc0H/Cdbc=;
        b=A+akc9NL0vevousXAOzCrtdPpG7xlm7/aR+q9Na2PKzLZdYcbvLo+rac6cxiDQYrrg
         ROBgG1dUysdulA+qM+XHVyej87AgkTcJ2yUEKN476aYdktVxsClFkjtyGWH44bqcCxbM
         cy/DF8Pr9NluGVOyd6/eiSKLW7UaBcNevSECBMtxa8KOQVHHZ5YZWhI19i6SgAXwbKIk
         ZQCMgIIA8E6Xzth0B4iQyaSm0QA+KL5bXc66H7YEZV+yZMh5JcKczh/Uq3cNFyAXT+O4
         hjPAXbVchy16UBQI0Wfa9DyhlKt2FBEH+6tUjHVAIkNa0j0VOBZOPZibzdkJcLGckp99
         oicw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397081; x=1798001881;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ltwPfuHst5AAdBks51+Kq1pEDQyoCcX03dYc0H/Cdbc=;
        b=ctL0Y0AYTjs6GgsZgidOzSexoFx1fOef0T4gYtml+Y7Q9H8udDj3gKOGQKzHaqlF8j
         agB8UIo3Zt2Bg8pjpiSbio/NRY57gA0f8f/agcRbdLJL0vjwm+cu3YTrIKPGdFQao+JB
         c9fCd3bymZwEGz7VT67CCZxWo3LZfAbAjyZwaX4njapLBjhbJsJYGsXUbrlGtcy9hycn
         YH1R1qa7iLFesBk64B0dos0RpcjYEuWNSmiNjicGyxK0ehRJ0O/uteaDQOFNuoyPD8Cp
         4+AYSGPs35hGL2t59JjCw1WLGu8sL88v01x46h1RMV7vw26f7odBSZrJV8BNr0DvceYE
         ct8Q==
X-Forwarded-Encrypted: i=1; AL+hErG4dOyWlcoJf5A4e9MqyFXni3b8oPo1MivzCLFKRakcLE60PJgI/nYLk64ABvKnE+DFMytsAzY25eBnyy06G0Oe@vger.kernel.org
X-Gm-Message-State: AB4q+uEj2oa3mgHScnHkLU86O0lit6Vw3O5HC0KUHXLuydI+VV6W/N+j
	1Hpo6drN3czzx90bF1ub2czEVzyoKaT8R6iq57t3pecaqZMhYhYGEHFJa6LIV16S+OgoBwGgM89
	QgECzIRHzdg==
X-Received: from oacql20.prod.google.com ([2002:a05:6871:e914:b0:4f3:8144:a13d])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:6712:b0:4a7:1d66:1461
 with SMTP id 586e51a60fabf-508c62545f5mr1919394fac.40.1797397080725; Tue, 15
 Dec 2026 20:58:00 -0800 (PST)
Date: Tue, 15 Dec 2026 20:57:47 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216045751.4034164-1-irogers@google.com>
Subject: [PATCH v4 0/4] perf tool_pmu: Add procfs memory, network and
 schedstat events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	Thomas Richter <tmricht@linux.ibm.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Cc: Andi Kleen <ak@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"

Add tool PMU events for memory usage, network activity, and scheduler
runqueue statistics based on procfs data in /proc/<pid>/statm,
/proc/<pid>/smaps_rollup, /proc/net/dev, and /proc/schedstat:

- Patch 1 adds 26 memory_* events (such as memory_rss, memory_pss,
  memory_uss, memory_size, memory_swap) aggregated across processes in
  system-wide mode or read per-process. Per-process mode holds a
  /proc/<pid> directory descriptor and opens statm/smaps_rollup on each
  read (observing post-exec address spaces without PID-reuse races),
  deduplicates sibling threads sharing a Tgid, and handles vanished
  threads via -ESRCH / ignore_missing_thread.
- Patch 2 adds 16 system-wide net_rx_* and net_tx_* events from
  /proc/net/dev, tracking deltas across enable/disable transitions and
  handling mixed CPU-map event groups safely. Per-process and cgroup
  modes are rejected with -EINVAL since /proc/<pid>/net/dev reports
  statistics for the entire network namespace rather than an individual
  process.
- Patch 3 adds 8 per-CPU schedstat_* events from /proc/schedstat,
  tracking per-CPU deltas across enable/disable transitions.
- Patch 4 extends the 'Tool PMU' unit test suite with tests for memory,
  network and schedstat events, and mixed CPU-map tool groups.

Because these events are exposed on tool_pmu with JSON descriptions,
they can be used in metrics, listed via 'perf list', and inspected in
the Python ilist application.

This series was developed and reviewed with assistance from an AI coding
agent (Gemini 3.1 Pro) and reviewed with Sashiko.

v4: Address the Sashiko v3 review findings and switch from global batch
    caches to counter-group reads:
  - Memory events:
    * Replace the global memory caches and batch begin/end hooks with
      counter-group reads (PERF_FORMAT_GROUP + perf_counts__set_loaded())
      so grouped memory events share a single statm or smaps_rollup pass
      per group read and per group disable snapshot with no global state.
    * Drop the wait4() ru_maxrss fallback for memory_rss, as fork() +
      execve() floors ru_maxrss at perf's own pre-exec RSS.
    * Report the mean, rather than the sum, of instantaneous memory
      gauges in perf stat -I --summary.
    * Suppress /proc reads while memory events are disabled (-D,
      --control), capturing a single snapshot on disable.
    * Move the sample_period check into evsel__tool_pmu_open_one() so the
      incremental open unwind test exercises the error path.
    * Only switch from a thread to /proc/<tgid> when the thread-group
      leader still has a live mm.
    * Drop redundant lseek() calls, check procfs__mountpoint() for NULL,
      open procfs files with O_CLOEXEC, and saturate system-wide sums.
  - Network events:
    * Parse all /proc/net/dev columns in one pass and share the snapshot
      across counter-group reads (PERF_FORMAT_GROUP +
      perf_counts__set_loaded()) and group enable/disable transitions.
    * Fold deltas into the accumulated count on each live read so removing
      an interface (e.g. a container veth) can't underflow interval
      counts.
    * Avoid an O(C^2) CPU-map comparison in
      evsel__group_member_cpu_action().
  - Schedstat events:
    * Document the kernel.sched_schedstats=1 requirement of the yield,
      schedule, schedule_idle, wake and wake_local events and warn once
      at open if the sysctl is 0.
    * Validate the /proc/schedstat version header (v15-v17) at open time
      (including initially disabled opens) and fix a line resync bug that
      could skip the next cpuN line.
    * Replace the global snapshot cache with single-pass per-open,
      enable/disable, and read snapshots that pre-load remaining CPUs and
      compatible counter-group siblings via perf_counts__set_loaded().
    * Fold deltas into the accumulated count on each live read so 32-bit
      counter wraparound stays monotonic in long perf stat -I runs.
    * Tolerate hot-unplugged CPUs without poisoning the counts of online
      CPUs, resuming counting when the CPU returns.
  - Add regression tests for counter-group memory/network/schedstat reads
    and enable/disable, --summary averaging, disabled memory groups,
    duration_time mixed groups, interface removal, multi-interval 32-bit
    wraparound, CPU hot-unplug/re-online, malformed schedstat lines and
    unsupported schedstat versions.

v3: https://lore.kernel.org/r/20261214235702.2992429-1-irogers@google.com
  - Rebase onto perf-tools-next (regenerating empty-pmu-events.c for the
    updated jevents.py format).
  - Guard the wait4 rusage fallback with target__none(&target).
  - Return -ESRCH when a task vanishes during open and prune vanished
    threads via evsel__ignore_missing_thread().
  - Address additional Sashiko v2 review findings across the series and
    add regression tests.

v2: https://lore.kernel.org/lkml/20261113233739.3626499-1-irogers@google.com/
  - Rebase onto perf-tools-next (adapting to reads_only_on_cpu_idx0 and
    tool_pmu enable/disable support).
  - Restrict net_* events to system-wide mode (-EINVAL on per-process or
    cgroup open) and report deltas over the enabled interval rather than
    cumulative boot totals (Namhyung Kim).
  - Fix unpadded /proc/net/dev column parsing after ':' and fix memory
    unit scaling and statm field offsets.
  - Open /proc/<pid> with O_DIRECTORY for per-process memory_* events so
    post-exec mm_struct changes are observed, deduplicate threads sharing
    a Tgid, and refine the wait4 ru_maxrss fallback for memory_rss.
  - Handle non-leader attr.disabled and mismatched CPU maps when single-
    CPU and per-CPU tool events are grouped.
  - Add per-CPU schedstat_* tool PMU events and 'Tool PMU' unit tests.

v1: https://lore.kernel.org/linux-perf-users/20260104011738.475680-1-irogers@google.com/

Ian Rogers (4):
  perf tool_pmu: Add memory events
  perf tool_pmu: Add network events
  perf tool_pmu: Add schedstat events
  perf test tool_pmu: Add memory, network and schedstat tests

 tools/perf/builtin-stat.c                     |    8 +
 .../pmu-events/arch/common/common/tool.json   |  300 +++
 tools/perf/pmu-events/empty-pmu-events.c      |  754 +++---
 tools/perf/tests/tool_pmu.c                   | 1418 ++++++++++++
 tools/perf/util/evlist.c                      |   46 +-
 tools/perf/util/evsel.c                       |  103 +-
 tools/perf/util/evsel.h                       |    9 +
 tools/perf/util/pmu.c                         |    4 +-
 tools/perf/util/stat-display.c                |    8 +-
 tools/perf/util/stat.c                        |   13 +-
 tools/perf/util/tool_pmu.c                    | 2031 ++++++++++++++++-
 tools/perf/util/tool_pmu.h                    |   53 +
 12 files changed, 4373 insertions(+), 374 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

