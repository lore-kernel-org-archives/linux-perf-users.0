Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766651;
	b=xKDYZF1M/bkuTPzfvhc1P/KdsMoN9auq23bIIbOW1mesOTBw/jy2pBfeAPlSjQScdWXH
	 RYkgCrKkN/GPSjW/l+Rc1rRyrmgqPxqDz0RweEBP2FLajntQleFPe5uGYSVi1edecZYlZ
	 QEy3GLbF1VVw5/ta6CBhc6CsDifY5GeSnCUKl8rcf+hjt9yJHtcVkVcIX1eL56r7PhNQQ
	 iNGPQCG+qmJDnJXgm3VeId37iSeG9twJ0dxcdgD6qVPREvcliZC1K8WqdhzSdHhGFtrZ1
	 RNAsb+1iTld4xo6hPIKoASB+LIX3iSfcPWLLZx8oWsAnK1NpNdYMJOSR582RhaocSMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lhvi3N4K9c2KCa2NR4SjFZTjBNq3pIwJ4KvRH7wPMVw=;
	b=ovXrl7FkJqcWfMZ9rFGQAEqs8GsE0BNRsxmWtHCtzLPIPs7i9xjJoiB5HEi77XtdFvya
	 H+Sl5pKPPjoQWTH2GZZUjLwKJdkF1NzfCOaSVO9QhfTGf/+Vpc0R+9cBT9aDqY1RXYuL+
	 25A1gov+opkqONf43SEqsiHen1sAHe0RpE1Bj6dEYDqXeuQP9henfhOYP0wBWma22gzs+
	 qIQRIA5VoUSsxjm9mXkue21pam60a5Z6ufke8VoYXxjwo4N3yT15uI1/GfPkd1pAIckIu
	 GdvbXDp9VKrIeINRwGIdLH5TT0HqYvzOfKs3pjdv14oujiCIGw6PKSTgDvpNXf9u9VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QXV1dLB5;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F38606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:50:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81F38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QXV1dLB5
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so514760c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 13:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796766650; x=1797371450; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lhvi3N4K9c2KCa2NR4SjFZTjBNq3pIwJ4KvRH7wPMVw=;
        b=QXV1dLB5q97bUxxO8Cgd24DVrgXV+Pti3ReGsaaR2R9Vsflwi4OF5XA4kXzEIqyy8N
         qeFf8v21yS5dXD5PdahH9F5NmvzMywwcYXCGDFPUUkFA7SCmO5d3fan3+lBgZsmez96G
         vLN0zL4h20ihpA3qrwiMcwHW8Gvma8SrUyiGrzSAnABNLkJLw/1wDadmghUW7BEIZgv8
         VSdkkXa/92xB99bVxy0F0YSkappZVzt8uc+m4Z3HWN3hz3HxZekMzpWbppCIeLexH+WW
         nognVsw/+AhOee6Z3QKXitkXF9/7DiPrfZ9FfY5JdzUzzQQHHrEJlklcEVUx4KRFjLjX
         SKRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796766650; x=1797371450;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhvi3N4K9c2KCa2NR4SjFZTjBNq3pIwJ4KvRH7wPMVw=;
        b=BmhEaK7VhJSANVl03losif1jGmrO9SnvyLkapQ83UBgIpMYci16rR/1C6tmVJqWSmo
         +wWtF0a8UwJRHxueYMKsH/pjH1gZRomrmTiTW1Q62RvnZE4x7+0p8Cx0gsgvmWz1HMhK
         QzOU9XGfk1ZyXwhZBJ0tGRPzHsOvFs1P5arN32QifkX545aIumOjObD5fD47hDm8efgb
         NuDehogPxonyfUGzXHMA79Pqnzu6oPQwJ3LaVA3OughMbT71z74ksxBmXO2xTyl/unKk
         lu3Jdc835YGmvh8OwlyRqqXwz3RF+RZJ4wU7+5LjEihReMGAbHAaRP8xy7Z8WFFe2K6z
         RRxQ==
X-Forwarded-Encrypted: i=1; AL+hErEC2aFlkGdUHbsrxMqFomagiYJz4npMF3xXwLemFHD/a+LwGZctmMS08IaLe0D3QTdaltWW22XE8QcmMN6lz8Zm@vger.kernel.org
X-Gm-Message-State: APuU4Z/Kqf6zCgJhiGdf+16iDVq6jTHDt7MadbnsaY7/8/KrkP3Lb4eD
	Y/g5oLJ010D3HAswBaFfro8NftZDmCoM7wY7F1alvJ9AjaU88YNMhorJ/7L/Qfi/6obFyJzY/tX
	0yjA5xgHN6A==
X-Received: from dlev17-n1.prod.google.com ([2002:a05:701b:4651:10b0:1b5:88f8:91d6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2058:10b0:1a7:e1c6:6f33
 with SMTP id a92af1059eb24-1b5fe884bcamr433350c88.30.1796766649350; Tue, 08
 Dec 2026 13:50:49 -0800 (PST)
Date: Tue,  8 Dec 2026 13:50:31 -0800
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
Message-ID: <20261208215047.2349040-1-irogers@google.com>
Subject: [PATCH v1 00/16] perf: Per-env PMUs, cross-arch CPUID matching, and
 perf_pmu_event cleanup
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series collects the shared foundational prerequisites for upcoming
perf work -- including per-env PMU reconstruction for recorded perf.data
metrics / 'perf sysinfo' and layered PMU event/metric support -- into a
self-contained series that can be reviewed and applied independently.

Patches 1-15 were previously part of v1-v4 of "perf: Per-env PMUs,
metric event sharing, and recorded event metrics":
  v4: https://lore.kernel.org/all/20261207043316.1158103-1-irogers@google.com/
  v3: https://lore.kernel.org/all/20261120221332.2245191-1-irogers@google.com/
  v2: https://lore.kernel.org/all/20261113195335.2865725-1-irogers@google.com/
  v1: https://lore.kernel.org/all/20261103234502.1008382-1-irogers@google.com/

Patch 16 is the mechanical perf_pmu_alias -> perf_pmu_event rename split
out from the upcoming layered PMU events/metrics series so both
follow-up series can rebase onto this common base without conflicting on
pmu.[ch], pmus.[ch], jevents.py, and header.c.

The series is structured into four parts:

1. Core PMU deduplication fix (Patch 1)
=======================================

  - Patch 1 stops perf_pmus__scan_skip_duplicates() from skipping core
    PMUs whose names share a prefix and differ by a numeric suffix (such
    as armv8_pmuv3_0 and armv8_pmuv3_1), which previously hid all but
    the first core PMU in 'perf list'.

2. Per-perf_env PMU state (Patches 2-8)
=======================================

Previously, core_pmus, other_pmus, and sysfs scanning state were global
variables in tools/perf/util/pmus.c, preventing perf from maintaining
both the live host's PMUs and a recorded perf.data session's PMUs at the
same time.

  - Patch 2 makes lazy perf_env initialization thread-safe with
    env->lock and acquire/release fast paths for cached fields.
  - Patch 3 introduces the host_env() singleton to represent the live
    host environment explicitly, replacing the global perf_env variable
    and session->header.env fallbacks.
  - Patch 4 adds a from_env parameter to perf_pmu__init() to distinguish
    PMUs reconstructed from perf_env headers from live host PMUs so they
    never query host sysfs or get cast via container_of() to
    struct hwmon_pmu or struct drm_pmu.
  - Patches 5-8 embed struct perf_pmus inside struct perf_env (accessed
    via perf_env__pmus()) and pass struct perf_pmus explicitly to PMU
    find helpers, PMU scan helpers, and metricgroup__for_each_metric() /
    pmu_metrics_table__find().

3. Architecture-independent e_machine & CPUID matching (Patches 9-15)
=====================================================================

Now that JEVENTS_ARCH defaults to all, pmu_events_map[] contains tables
for every architecture. Previously, map_for_cpu() compared the host
CPUID against every architecture's mapfile.csv entries, find_core_*()
matched by architecture directory name strings, and strcmp_cpuid_str()
relied on host-architecture-only __weak overrides in
arch/{arm64,x86}/util/header.c.

  - Patch 9 adds e_machine__64bit() and e_machine__same_arch() in
    dwarf-regs.h (normalizing 32/64-bit pairs such as EM_386/EM_X86_64,
    EM_PPC/EM_PPC64, and EM_SPARC*/EM_SPARCV9 while keeping EM_ARM and
    EM_AARCH64 distinct, plus EM_NDS32/EM_RISCV fallbacks for older
    <elf.h>), and uses e_machine__same_arch() in is_pmu_core_len().
  - Patch 10 records the ELF machine (e_machine) in struct
    pmu_events_map (EM_NONE for test and common tables), limits normal
    host map_for_cpu() lookups to EM_HOST via e_machine__same_arch(),
    and falls back to non-common tables when PERF_CPUID is set in the
    environment (with cache invalidation when PERF_CPUID changes) so
    PERF_CPUID=testcpu and cross-architecture overrides continue to
    work.
  - Patch 11 passes e_machine to find_core_events_table() and
    find_core_metrics_table() instead of an architecture string.
  - Patch 12 passes e_machine to strcmp_cpuid_str().
  - Patch 13 consolidates architecture-specific CPUID matching from
    arch/{arm64,x86}/util/header.c into common util/header.c dispatched
    by e_machine: exact comparison for EM_NONE, strict hex MIDR parsing
    and variant/revision comparison for EM_AARCH64, stepping-aware
    matching for EM_386/EM_X86_64 (limiting the incomplete-CPUID
    pr_info() diagnostic to matching vendor prefixes), regex matching
    for other architectures, and HEADER_CPUID conversion for x86 and
    PowerPC.
  - Patches 14-15 move the arm64 CPUID matching test from
    arch/arm64/tests/ to tests/cpuid-match.c so it runs on every
    architecture, and add test cases for EM_NONE, x86, PowerPC, RISC-V,
    s390, and non-hex/malformed arm64 and x86 CPUIDs.

4. PMU event naming cleanup (Patch 16)
======================================

  - Patch 16 renames struct perf_pmu_alias to struct perf_pmu_event and
    associated fields/helpers (aliases, sysfs_aliases, cpu_json_aliases,
    pmu_aliases_parse(), etc.) to their *_events* equivalents, keeping
    PMU alias_name and external *_pmu__check_alias() intact. No
    functional change.

Changes since v4 (for Patches 1-15)
===================================
- Rebased onto latest perf-tools-next (adapting tools/perf/bench/synthesize.c
  in Patch 3).
- Reordered e_machine__same_arch() ahead of pmu_events_map e_machine
  (Patch 9) so map matching uses e_machine__same_arch() directly, and
  added EM_NDS32 / EM_RISCV fallback guards for older <elf.h>.
- Fixed PERF_CPUID=testcpu and cross-architecture PERF_CPUID overrides
  plus environment-change cache invalidation in map_for_cpu() (Patch 10).
- Added strict hex validation in strcmp_arm64_cpuid_str() so non-hex and
  trailing-garbage strings are rejected rather than parsed as 0, and
  limited x86 incomplete-CPUID pr_info() logging to matching vendor
  prefixes (Patches 13 and 15).
- Addressed v4 Sashiko feedback on these commits: zero env->nr_cmdline
  on error in perf_env__set_cmdline() and check the return value in
  perf.c (Patch 3), clarify perf_pmus__scan_for_event() kernel-doc
  (Patch 5), and bounds-check len in strcmp_x86_cpuid_str() (Patch 13).

Testing
=======
Built cleanly (0 warnings) with both GCC and Clang (DEBUG=1, including
thread-safety analysis, mypy, pylint, and empty-pmu-events.log checks).
Verified with 'perf test' ("Sysfs PMU tests", "PMU JSON event tests",
"CPUID matching", "Simple expression parser", "Parse and process
metrics", "Synthesize MMAP2 events with PROCMAP_QUERY") and manual
PERF_CPUID=testcpu and cross-architecture PERF_CPUID=0x00000000410fd0c0
checks on x86_64.

This patch series was prepared with the assistance of Gemini (code
refactoring, review-feedback fixes, and cover letter drafting).

Ian Rogers (16):
  perf pmus: Don't skip core PMUs as duplicates
  perf env: Make lazy perf_env initialization thread-safe
  perf env: Add host_env() singleton
  perf pmu: Add from_env parameter to perf_pmu__init()
  perf pmus: Introduce struct perf_pmus and perf_env__pmus()
  perf pmus: Pass struct perf_pmus to find helpers
  perf pmus: Pass struct perf_pmus to scan helpers
  perf metricgroup: Pass struct perf_pmus to
    metricgroup__for_each_metric()
  perf dwarf-regs: Add e_machine__same_arch()
  perf pmu-events: Add e_machine to struct pmu_events_map
  perf pmu-events: Pass e_machine to find_core_*_table()
  perf header: Pass e_machine to strcmp_cpuid_str()
  perf header: Support CPUID matching across all architectures
  perf test: Make the CPUID matching test architecture independent
  perf test: Add CPUID matching tests for other architectures
  perf pmu: Rename perf_pmu_alias to perf_pmu_event

 tools/perf/arch/arm/util/auxtrace.c           |   9 +-
 tools/perf/arch/arm/util/cs-etm.c             |   3 +-
 tools/perf/arch/arm64/include/arch-tests.h    |   1 -
 tools/perf/arch/arm64/tests/Build             |   1 -
 tools/perf/arch/arm64/tests/arch-tests.c      |   4 -
 tools/perf/arch/arm64/tests/cpuid-match.c     |  37 --
 tools/perf/arch/arm64/util/header.c           |  48 --
 tools/perf/arch/arm64/util/pmu.c              |   3 +-
 tools/perf/arch/x86/tests/amd-ibs-period.c    |   5 +-
 .../arch/x86/tests/amd-ibs-via-core-pmu.c     |   3 +-
 tools/perf/arch/x86/tests/hybrid.c            |   6 +-
 tools/perf/arch/x86/tests/topdown.c           |   6 +-
 tools/perf/arch/x86/util/auxtrace.c           |   9 +-
 tools/perf/arch/x86/util/evsel.c              |   6 +-
 tools/perf/arch/x86/util/header.c             |  64 ---
 tools/perf/arch/x86/util/intel-bts.c          |   4 +-
 tools/perf/arch/x86/util/intel-pt.c           |   4 +-
 tools/perf/arch/x86/util/pmu.c                |  10 +-
 tools/perf/arch/x86/util/topdown.c            |   3 +-
 tools/perf/bench/maps.c                       |  11 +-
 tools/perf/bench/pmu-scan.c                   |  16 +-
 tools/perf/bench/synthesize.c                 |  29 +-
 tools/perf/builtin-buildid-list.c             |   5 +-
 tools/perf/builtin-inject.c                   |   3 +-
 tools/perf/builtin-kallsyms.c                 |  12 +-
 tools/perf/builtin-kvm.c                      |   8 +-
 tools/perf/builtin-list.c                     |  19 +-
 tools/perf/builtin-lock.c                     |   6 +-
 tools/perf/builtin-record.c                   |   2 +-
 tools/perf/builtin-script.c                   |   4 +-
 tools/perf/builtin-stat.c                     |  10 +-
 tools/perf/builtin-top.c                      |  17 +-
 tools/perf/builtin-trace.c                    |  18 +-
 tools/perf/perf.c                             |   9 +-
 tools/perf/pmu-events/empty-pmu-events.c      |  52 +-
 tools/perf/pmu-events/jevents.py              |  63 ++-
 tools/perf/pmu-events/pmu-events.h            |   9 +-
 tools/perf/tests/Build                        |   1 +
 tools/perf/tests/builtin-test.c               |   1 +
 tools/perf/tests/code-reading.c               |   5 +-
 tools/perf/tests/cpuid-match.c                | 144 +++++
 tools/perf/tests/dlfilter-test.c              |   5 +-
 tools/perf/tests/dwarf-unwind.c               |   5 +-
 tools/perf/tests/event_groups.c               |   4 +-
 tools/perf/tests/expand-cgroup.c              |   3 +-
 tools/perf/tests/hwmon_pmu.c                  |   4 +-
 tools/perf/tests/maps.c                       |  21 +-
 tools/perf/tests/mmap-basic.c                 |   6 +-
 tools/perf/tests/mmap-thread-lookup.c         |   5 +-
 tools/perf/tests/namespaces.c                 |   6 +-
 tools/perf/tests/parse-events.c               |  38 +-
 tools/perf/tests/parse-metric.c               |   3 +-
 tools/perf/tests/pmu-events.c                 |  33 +-
 tools/perf/tests/pmu.c                        |   3 +-
 tools/perf/tests/symbol-lazy.c                |   6 +-
 tools/perf/tests/symbols.c                    |   7 +-
 tools/perf/tests/tests.h                      |   1 +
 tools/perf/tests/uncore-event-sorting.c       |   6 +-
 tools/perf/trace/beauty/perf_event_open.c     |   4 +-
 tools/perf/util/aslr.c                        |   7 +-
 tools/perf/util/cputopo.c                     |   5 +-
 tools/perf/util/debug.c                       |   6 +-
 tools/perf/util/drm_pmu.c                     |  16 +-
 tools/perf/util/env.c                         | 328 +++++++----
 tools/perf/util/env.h                         |  20 +
 tools/perf/util/evlist.c                      |  16 +-
 tools/perf/util/evlist.h                      |   2 +
 tools/perf/util/evsel.c                       |  20 +-
 tools/perf/util/evsel_fprintf.c               |   6 +-
 tools/perf/util/evsel_fprintf.h               |   4 +-
 tools/perf/util/expr.c                        |   3 +-
 tools/perf/util/header.c                      | 206 ++++++-
 tools/perf/util/header.h                      |   6 +-
 tools/perf/util/hwmon_pmu.c                   |  20 +-
 tools/perf/util/include/dwarf-regs.h          |  45 ++
 .../util/kvm-stat-arch/kvm-stat-powerpc.c     |   3 +-
 tools/perf/util/machine.c                     |  16 +-
 tools/perf/util/machine.h                     |  28 +-
 tools/perf/util/mem-events.c                  |   5 +-
 tools/perf/util/metricgroup.c                 |  69 ++-
 tools/perf/util/metricgroup.h                 |  18 +-
 tools/perf/util/parse-events.c                |  99 ++--
 tools/perf/util/parse-events.h                |   3 +
 .../perf/util/perf-regs-arch/perf_regs_x86.c  |  11 +-
 tools/perf/util/perf_api_probe.c              |   3 +-
 tools/perf/util/perf_event_attr_fprintf.c     |   7 +-
 tools/perf/util/pfm.c                         |   6 +-
 tools/perf/util/pmu.c                         | 529 +++++++++---------
 tools/perf/util/pmu.h                         |  48 +-
 tools/perf/util/pmus.c                        | 358 +++++++-----
 tools/perf/util/pmus.h                        | 261 ++++++++-
 tools/perf/util/print-events.c                |  10 +-
 tools/perf/util/probe-event.c                 |   5 +-
 tools/perf/util/python.c                      |   4 +-
 tools/perf/util/rwsem.h                       |   6 +
 tools/perf/util/s390-sample-raw.c             |  16 +-
 tools/perf/util/session.c                     |  37 +-
 tools/perf/util/session.h                     |  22 +-
 tools/perf/util/stat-display.c                |   4 +-
 tools/perf/util/stat-shadow.c                 |   3 +-
 tools/perf/util/tool_pmu.c                    |   5 +-
 101 files changed, 2031 insertions(+), 1085 deletions(-)
 delete mode 100644 tools/perf/arch/arm64/tests/cpuid-match.c
 create mode 100644 tools/perf/tests/cpuid-match.c


base-commit: a8f12b3d8ab070014eb2908791e52381ddeff077
-- 
2.56.1.987.g2ec0ab4260-goog

