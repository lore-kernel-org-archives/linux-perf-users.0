Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292632;
	b=izziVw2dV/Ss3wOtGX6T5nK3vh6yR+8RRYvYQECjcWoq0WnDmqYINDLxreooWqAgR7sK
	 A9jq2Pla7u7kfOgewR7ip+cUGpz8CyeBEqCNSxnyKW7RUf+9SqkUbAHPea54N00EDsG8K
	 7+hsSuYkKAMm5s0bpiLEQ4vxxpKkDLboZSeO/m0e6CVgDNP4m13ypxCEB/kbcKoCOA30R
	 laF/z+wu9e2dczHDEQ83UOCAM4lQrmpSNh4tnVi9lv67fEmjtIL2JxuFtpCbFWRQkzHSG
	 TsALlHvrG0vr5NqqEEFprcknAQ9n9zrjqcdbbYWJrPTOElegygAuCR2zKvUZVM6yudg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZGLAqrnrnngvc62Ya7l3phxZTKobt8gVvBEIB+puKBA=;
	b=kCHPOp/d6QQCY3zRE9fj4tkAd8ku7BLGRmy2WeiQjpjFHCK57Oz+xTasNy6SIr2dus0Z
	 UVXdEqh91MDqUscHQgNvg20+rbHO2ZxnCD8KWe3q86/b5KJxNscmlrGeCkMghZKhOpprD
	 TqfEWI1AsnlIXdWkidh5pXcxEqFT98liDidiWLm/TbXGHnsThKA7fD4u1GdhojcfUh2tQ
	 h2L89mbAAe6jTRALZX6VewPXE7Rw+a20JUNBH4qlsOJK23e9YkEBA3Oc7rU4QavMI+NYf
	 d0DCjL+Az8YezrHlVTtQZq3gIUeVqE4o08CCA1tADHQer4ajwv/hKFT6bJg9AUNnVvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U8p0X01O;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C721E606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C721E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=U8p0X01O
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f3fd180b58so2921245ad.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292631; x=1797897431; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZGLAqrnrnngvc62Ya7l3phxZTKobt8gVvBEIB+puKBA=;
        b=U8p0X01OPRNgb6gDHQe45+CRM1OLhpnqt8lK5lH2U7EfPDss3dCIzLSsGRsNGvkSfH
         GiPOGMJmeyar7tcPvbM2HKIWTZSAIMR50Msv/9UaA0J+OfjfhphJfnArN2yKOMFL4BaK
         YSAG2A4PrBBMZLslkk8de+5Hiw5gDOhu3y66KrrN6wLf17dxn0GLq/SKDlnelpdfbNdi
         0ejYMYht9/gkL5NoOq1pY8rk/DqyrUlQSbFnGZul1gDR2pRImplWzK0oXf82F6imH4xe
         s0IufoudprGGE6ShAfcnKr20dmj5XB3hgdUkiBU8hl126Bw8BeorP8tbyrPEJdOncfIB
         LUZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292631; x=1797897431;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGLAqrnrnngvc62Ya7l3phxZTKobt8gVvBEIB+puKBA=;
        b=qtmjgDC9rF7rCABqK4t3stb119qm4ioUZntAzs4Y1dppX6ALWW9nRscB8ZcAo8ZYNF
         CKV0UsbB9OS+FnGPnla5sidCV58d5P38rCf2VQYnfpg/1S2pVy3huBaejcOzRQYeSDH5
         diL/T2RtxPiROj9PG2itVLw2HEdfMQcZG+XONgyIZzBuOB7WtRA5jDjcG6S4aJqtvAZZ
         Sr8KdUnHAyn4iKR/sE/yY6Z/N42IiUK8E3gMRbtfoknIXW0t7x+Cd7+NeRQPzRgfhim+
         y5UoK3Lemo++8rgtj2Z+VjNs3oPjhKJcpGHVGWxeBJN/vw27vJ+mbaI0Z4RIi2XcwLIx
         M2dg==
X-Forwarded-Encrypted: i=1; AL+hErHOJQhyD7mWbNLSMLde/sR7BwdwC1mJoyuKeWk9phgBTwOeSsXVeNgn98kRWsnYg7B6YzfiidHW2mRxClnHSWNS@vger.kernel.org
X-Gm-Message-State: AB4q+uG5Sha9zUaavXKVFpJUBxk142dkZRywJgubGGZoK7IRU5o/CzRZ
	QHXFWmsC9OEsFmEdLZGjPxZu2vu73q6+ahbIFv6wdxWhGz9o2SOvrv8NI8s2tO6tVnj+Pf2p6yR
	6t7XgoclmyA==
X-Received: from plev19.prod.google.com ([2002:a17:903:31d3:b0:2eb:337a:cac])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:ccc8:b0:2ed:1b02:f6f2
 with SMTP id d9443c01a7336-2f4a91f553fmr61702965ad.6.1797292630963; Mon, 14
 Dec 2026 15:57:10 -0800 (PST)
Date: Mon, 14 Dec 2026 15:56:57 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214235702.2992429-1-irogers@google.com>
Subject: [PATCH v3 0/4] perf tool_pmu: Add procfs memory, network and
 schedstat events
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Thomas Falcon <thomas.falcon@intel.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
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
  deduplicates sibling threads sharing a Tgid, handles vanished threads
  via -ESRCH / ignore_missing_thread, and falls back to wait4 rusage
  ru_maxrss for memory_rss when a forked workload has already exited.
- Patch 2 adds 16 system-wide net_rx_* and net_tx_* events from
  /proc/net/dev, tracking deltas across enable/disable transitions and
  handling mixed CPU-map event groups safely. Per-process and cgroup
  modes are rejected with -EINVAL since /proc/<pid>/net/dev reports
  statistics for the entire network namespace rather than an individual
  process.
- Patch 3 adds 8 per-CPU schedstat_* events from /proc/schedstat,
  tracking per-CPU deltas across enable/disable transitions.
- Patch 4 extends the 'Tool PMU' unit test suite with tests for memory
  events (including multi-threaded Tgid deduplication and vanished-thread
  handling), network events, schedstat events, and mixed CPU-map tool
  groups.

Because these events are exposed on tool_pmu with JSON descriptions,
they can be used in metrics, listed via 'perf list', and inspected in
the Python ilist application.

This series was developed and reviewed with assistance from an AI coding
agent (Gemini 3.1 Pro) and reviewed with Sashiko.

v3:
  - Rebase onto perf-tools-next (regenerating empty-pmu-events.c for the
    updated jevents.py format; note commit 0228a8013de2 ("perf stat:
    Start tool events when enable_on_exec is used") also addresses the v2
    Sashiko review comment regarding grouped tool events with
    enable_on_exec).
  - Guard the wait4 rusage fallback in read_single_counter() with
    target__none(&target) so a bounding workload's rusage is never
    substituted for an exited -p/-t target (Sashiko v2 review).
  - Return -ESRCH (instead of -ENOENT/-EINVAL) when a task vanishes
    during open_memory_pid_dir() / read_pid_tgid() and invoke
    evsel__ignore_missing_thread() in evsel__tool_pmu_open() so
    --per-thread and multi-threaded -p runs prune vanished threads
    instead of skipping the memory counter (Sashiko v2 review).
  - Add vanished-thread (-ESRCH and ignore_missing_thread) regression
    tests in tools/perf/tests/tool_pmu.c.
  - Address additional Sashiko review findings across the series:
    * Use WNOHANG in reap_workload() when child_pid == -1 (after
      skip_signal()), bound update_fds() per-evsel by xyarray__max_x(),
      retry -EMFILE with rlimit__increase_nofile() in
      evsel__tool_pmu_open(), open /proc/<tgid> with O(1) hash-set Tgid
      deduplication in open_memory_pid_dir(), route memory_rss through
      O(1) /proc/<pid>/statm, and batch single-pass statm/smaps_rollup
      reads across read_tool_counters() using a dynamically-sized per-PID
      hash cache and race-safe pre-I/O timestamps.
    * Mark group leaders disabled early in create_perf_stat_counter() for
      grouped tool members (avoiding hybrid/high-CPU open-order races),
      toggle orphaned tool members directly in evlist__enable()/disable()
      if their group leader failed to open, enable/disable non-overlapping
      member CPUs in evsel__group_member_cpu_action() for partially
      overlapping groups, and distinguish EOF from 0xff bytes in
      /proc/net/dev parsing.
    * Open a single /proc/schedstat FD per event with lock-serialized
      single-pass per-CPU caching (geometric buffer reuse, offline-CPU
      cache hits, and phase-aware invalidation avoiding duplicate-evsel
      thrashing), and handle 32-bit/unsigned-long wraparound on schedstat
      counters.
    * Harden unit tests (pipe ownership & EINTR retries, smaps_rollup
      availability guard and uss <= pss check) and add regression tests
      for 0xff interface bytes, 32-bit schedstat wraparound, single-FD
      schedstat open, duplicate schedstat evsels, partially overlapping
      tool groups, and orphaned tool group members.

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

 tools/perf/builtin-stat.c                          |   92 +-
 tools/perf/pmu-events/arch/common/common/tool.json |  300 ++++
 tools/perf/pmu-events/empty-pmu-events.c           |  754 ++++++----
 tools/perf/tests/tool_pmu.c                        | 1003 ++++++++++++++
 tools/perf/util/evlist.c                           |   46 +-
 tools/perf/util/evsel.c                            |   93 +-
 tools/perf/util/evsel.h                            |    4 +
 tools/perf/util/pmu.c                              |    4 +-
 tools/perf/util/stat-display.c                     |    8 +-
 tools/perf/util/tool_pmu.c                         | 1441 +++++++++++++++++++-
 tools/perf/util/tool_pmu.h                         |   54 +
 11 files changed, 3400 insertions(+), 399 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

