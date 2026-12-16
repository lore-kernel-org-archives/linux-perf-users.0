Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409027;
	b=R2zJ8G6UKReWSSPUayb88Dku8ugIZIEqDi2w/+6q60TeeumkzRIvXPr29X4pEg3nv5VT
	 fpSd18e3eEllghbqSOmbr26XukColAyOkiRCUjmnyHL5OVTqpfdjJS8zkRBf/MHpTSMk+
	 ChxzAWijFQP4nNiR1uT1Q116LNdxKbt7FDXLmSpStkcogEqzW+FXbO4UG1ObwjVqv7rw5
	 ZclDUU91on1RP8CXtT85No8b+d0aEqWnZwSszw0FQeObZBniDdZFdZDW4NvwJ1lhViOsp
	 bMMcQaU3CG3yNnHTVKbpwZSUU20DLBe7xIR41vn94Y+R+RMuPDVArDY3ClhhCa5GO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Fcarr+14KRLwNW3bu37ndrQFMOb0KExjFp76wZz1Mmg=;
	b=i+MgGyzNY/spwnY/43SfmbOUf173mDMJX9+RXpSxIExD4pZxMzSyMrRj3KRREQWUEmoU
	 v162vfEKerGEXjkp0vqq9I5aiBOa5DH4erHRWgTWAMaCDdrYFHecp3ZoXKA3ANrhRb8xy
	 jpmAKE1BxGjrnthk2Bk7mjHRgCPNa4iWHwngjdBs4xobdpM/ywL4BES/ZfJ7pWrixBamT
	 ZlLZlVk2m4Ow7KWT1btPmYZLcVaVJ14VisJuC+XXI3PpGw66ivDI2ke3vG0STDHdpTOZ/
	 gNsyDhYLA783WYAFiaWMS8Nq/viiTx+x4iECrsWlaq/53LgBXijMf/atVJB4Iwx6dVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E6JARcua;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9C3606A320
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E9C3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E6JARcua
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so1094690eec.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 00:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797409027; x=1798013827; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fcarr+14KRLwNW3bu37ndrQFMOb0KExjFp76wZz1Mmg=;
        b=E6JARcua3qopeauXfsstVPhS+hYV/uHcOfBu6imN3IJ7+PxF0/8+FoIW95bBscuPS3
         yl12Vo2ePkf+W3NrZNq3YlAu/ijzGH6XszcuanTTkcTrnshvIASZxp0knItBUGI3oISA
         CBHJJ8cOmsrRHBYvHUwcrHrC/O9JHBLMc09Z1XksGtrmO4okVlsDDEduoTrYAchdvTAj
         OBYly3a3fysacRQFm/Ug6ZXjBFg6CpKHiBUf5iMCa5GvG3bfmwO+C4J6Os7unPR4DeFE
         CcXHbdTVrk/HLDMSXl7hCoMplODPaN8QyZM+hObKJjt24oguG4LTA0sFYhx46ouMGX19
         uPhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409027; x=1798013827;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fcarr+14KRLwNW3bu37ndrQFMOb0KExjFp76wZz1Mmg=;
        b=b4HLFPuMCfYRc0QI/6c8bJQoP8WEnqj9Xt/nvQ9eXiVOA/Bb3QSCrgHO053N/7yJHd
         Up270NPrMA7jAxXxz8APi0YCtV0u+hcbOna8KMpU4PLhTj238hcG0BuEbB6rBOfiyRhl
         l5f7NpbOQJc7xv8MQ4zCM5Sng1PYInEIzzJS8YlK4wG6FnaSv/YW+qinDPzf1I59EcLT
         Lh73S29EaHTITCGNWio3t0sppc7DHmdBIWNmAXA3y8HfY9qnHhwgyHejoNfZAEdbyweS
         OKXyB/BHgiwXB5UeZBkqwmW798I5iidphr+bHWYS7zJcKf6JcbML6gzq2zzndUCg+xJq
         4ODg==
X-Forwarded-Encrypted: i=1; AL+hErFHJKXlBWbNcnH1Y5fCHXXFGXv4GrYAKGMh0n7sgFHSx0h3+m8mivwjIYK41KHiTnBhDfVDDaeEfiEFAENGhSdp@vger.kernel.org
X-Gm-Message-State: AB4q+uHQdN4eOVo9JSJGzdGkuFPf6PRde9tUwJP8CzRaiENFkKzVMIgS
	S+X7DOgVVyQj/28mfZAJgxYGpoVcHnnTVPcakA3LMBJ37Yq4OsmXzDSyfJA+DtfmHBHf1PnE5rp
	pFMdWysIW0w==
X-Received: from dybun7.prod.google.com ([2002:a05:7300:f3c7:b0:387:491a:9d74])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6196:20b0:387:174a:3905
 with SMTP id 5a478bee46e88-38a578d0f70mr1323241eec.9.1797409026317; Wed, 16
 Dec 2026 00:17:06 -0800 (PST)
Date: Wed, 16 Dec 2026 00:16:54 -0800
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
Message-ID: <20261216081658.1172967-1-irogers@google.com>
Subject: [PATCH v5 0/4] perf tool_pmu: Add procfs memory, network and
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
  deduplicates sibling threads sharing a Tgid, skips NULL-mm zombie
  thread-group leaders when live siblings exist, and handles vanished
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

v5: Address the Sashiko v4 review findings:
  - Counter-group pre-loading (memory, network, and schedstat):
    * Only pre-load group siblings that appear after the currently read
      evsel so earlier siblings whose loaded flag was already cleared
      (or that hit a missing field / transient error) are never revisited
      or latched a cycle behind.
  - Memory events:
    * Probe for a live mm in open_memory_pid_dir() even when pid == tgid
      and skip NULL-mm zombie thread-group leaders (such as a main thread
      that exited via pthread_exit() while worker threads continue) when
      a live sibling appears later in the thread map, without recording
      the tgid in seen_tgids or scanning single-threaded tasks
      (st_nlink <= 3).
    * Re-verify dir_fd belongs to the same live thread group after
      opening /proc/<tgid> to close the PID-reuse TOCTOU race during
      non-leader thread redirection.
    * Accumulate per-thread memory interval readings in a portable
      128-bit sum so perf stat -I --summary computes an exact
      overflow-free mean even when u64 prev_raw_counts->val wraps.
    * When update_fds() prunes a missing thread across evsels, transfer
      or reopen an earlier memory evsel's deduplicated /proc directory fd
      for a surviving sibling in the same Tgid (closing unused fds,
      clearing trailing fd slots, and shifting memory_stat snapshots)
      rather than leaking the fd and leaving -1.
  - Unit tests:
    * Check evlist__nr_entries() before calling evlist__first() /
      evsel__next() in check_disabled_memory() and other helpers.
    * Set evsel->core.pmu_cpus and evlist->core.has_user_cpus = true
      before perf_evlist__set_maps() in synthetic network and schedstat
      tests so evlist->core.all_cpus stays aligned even if host CPUs 0/1
      are offline.
    * Add regression tests for forward-only group pre-loading,
      u64-wraparound --summary means, zombie thread-group leaders, and
      deduplicated directory fd transfer on missing-thread removal.

v4: https://lore.kernel.org/r/20261216045751.4034164-1-irogers@google.com
  - Switch from global batch caches to counter-group reads
    (PERF_FORMAT_GROUP + perf_counts__set_loaded()) and synchronized
    group enable/disable across memory, network, and schedstat events.
  - Drop wait4() ru_maxrss fallback for memory_rss, report mean memory
    in perf stat -I --summary, suppress /proc reads while disabled with
    single disable snapshots, fold net/schedstat deltas on live reads,
    validate /proc/schedstat version headers, warn once if
    kernel.sched_schedstats is 0, and tolerate hot-unplugged CPUs.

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
 tools/perf/pmu-events/empty-pmu-events.c      |  754 ++++--
 tools/perf/tests/tool_pmu.c                   | 1877 +++++++++++++
 tools/perf/util/evlist.c                      |   46 +-
 tools/perf/util/evsel.c                       |  122 +-
 tools/perf/util/evsel.h                       |    9 +
 tools/perf/util/pmu.c                         |    4 +-
 tools/perf/util/stat-display.c                |    8 +-
 tools/perf/util/stat.c                        |   22 +-
 tools/perf/util/tool_pmu.c                    | 2356 ++++++++++++++++-
 tools/perf/util/tool_pmu.h                    |   61 +
 12 files changed, 5193 insertions(+), 374 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

