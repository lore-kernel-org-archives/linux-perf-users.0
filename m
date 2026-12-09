Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788786;
	b=kFkzW6Fe8xP+LWlPWNRUdnQrYG/CjuRtmleWg6HikV3OfrHgvcePqxcEfEqyD4Kbh6d4
	 l6PRDUupEvfn6LxpA+G40lXWt3JT63IWjSOxpzXQ3g66hYuILDXkM9h6KrWscsIyx32J2
	 O8cENFJpr8DK4UBH6TeTdEHsOaGaYWFFsfmmA4NN3XlAOhyF1oG4Fpcc3sazVR9Xi2/be
	 b+hPzmvnHHSQ2UTDxQTp9VjpSM6QeOVf7Q+Bz/INjJLdHQp/D5LsNHvU7YAbhvtVZ6q0A
	 wOcgui9p3IKh216smZy6HyxmhuuM+cP3KaQpypLAfhwopdPu3YSOvs+Vytd+q/rc8zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EilngKESfLpe9PHaXHVxWeSW08EjLTMXSsUSybnu/mQ=;
	b=FJZkuaF7w8gwKAhShAfJwcSV5FHuiXre/gQFsSzFGunugqEN8cuH6JjstVjloXlzM1+Z
	 /vLpLv9Kkl0VeeienaR2ujjXQF76GmnQgs3SnZ/PaKrzlSew5CfHiOJbN9eDUcniJ9kqH
	 kR7XpUtqQnn1NiJvQWwmKWxRJTx4BOp8MVO39jh0vAm8AhZ3VtsFIXPHKq8X0IejeAVqx
	 p1oBriq1o0QeyBA1iixRA/xX1jm697gDLdXaHEct64iq1hgUKdl6gPKIAA2QvFKOyn9Y9
	 wNvOZrwmDT8W9kds7Nia52YHk/yh4N9Grrdme7S/FPirYTDnEwnk1AvvuXxXUGkJ6BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cNPC9xqr;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4868B606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 03:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4868B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cNPC9xqr
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so589016eec.1
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 19:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796788785; x=1797393585; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EilngKESfLpe9PHaXHVxWeSW08EjLTMXSsUSybnu/mQ=;
        b=cNPC9xqrRm0GNfyi5zW/dFY4/EANkj6dFWqUhN4vD6LXzuX9Yfa2qUJ1y47wJMud+E
         /rlF2QTnAS6wg2VGN+Bv8cWaPho27Xp22e4YZXNljZpkxgLUGrFWyWT7ysyCrFV/ubNq
         silHaGzwil3eicsVm+YOfWXL4PvDkCdPUEpfoMJFfXdZpx87lYLzAu+8mCzt6JYmAG4D
         ZXmJRJi3X83yjPejcprXHxEmnpczC0U6Ekg64AWBowmUFDl5TU+RKaxfEc7pfEHNOufa
         Vk00AYpHX6zKVPab+cgHL7O3Sz7gGFp7cO5dvEUOfwgbzJE57PNTNqoDjYVLVYWoKZIi
         gRzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788785; x=1797393585;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EilngKESfLpe9PHaXHVxWeSW08EjLTMXSsUSybnu/mQ=;
        b=KYBuD+N6xP4cZ90zd9gwF7zve/imCX4/88Oed3VP/MNqsdv5XzMGyEUyVXGhQGNI0t
         X4l2HkSnOvjdyxkS/HcXSZ/5DadprIoTSyZ6YzpukG7P+9CytMdrz9gezZ47NicQJ21+
         nFLlNePnU+UhKZeXU5PZ9ZEFWQqBnyKyEXLmVtSDkKQS6Ny5uMdr+5Sk5KgPRBxoGIyI
         ttEcoUYzwuJV31oId4ZO60qUt0siGi+pzqXKnryYekHqeNB9Ry6LERPiROjgLEKoCa2F
         pqNy/LCUk4xV2LiAHVLpoegbkA+3aSJjxNibDpOwtkHmN1Qp89P/TEhr3tKZtqvOXuuh
         pSmA==
X-Forwarded-Encrypted: i=1; AL+hErGmQXv/waDxTA3n0i9YQ9g+QkLdj98TeZBTLkZWVYOCgzZj/2GFZrydJCScoxMXsMb5VNZHPlw9pFa4YmhkslEr@vger.kernel.org
X-Gm-Message-State: APuU4Z8i9in+MecRWshvm4wQxsfqguigCJy0fFsVqyG6GVi8JM1W9UzZ
	v1RmO49UNZcIJRPmpWSzd/TKHFcx1dk640NCZ1/TAtUWF19nDYsohFhvDVtykedPsxxpHSjf1gt
	aYN0m+iNewg==
X-Received: from dycqe20.prod.google.com ([2002:a05:7301:fe94:b0:380:bbc3:41bc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:d817:b0:386:b006:c8
 with SMTP id 5a478bee46e88-389bc5ca085mr1266683eec.35.1796788785015; Tue, 08
 Dec 2026 19:59:45 -0800 (PST)
Date: Tue,  8 Dec 2026 19:59:26 -0800
In-Reply-To: <20261208215047.2349040-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208215047.2349040-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209035943.18788-1-irogers@google.com>
Subject: [PATCH v2 00/16] perf: Per-env PMUs, cross-arch CPUID matching, and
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

Prior version:
  v1: https://lore.kernel.org/all/20261208215047.2349040-1-irogers@google.com/

Earlier history (Patches 1-15 were previously part of v1-v4 of
"perf: Per-env PMUs, metric event sharing, and recorded event metrics"):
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
    host map_for_cpu() lookups to non-EM_NONE tables matching EM_HOST
    via e_machine__same_arch(), and falls back to the remaining
    non-common tables when PERF_CPUID is set in the environment (with
    cache invalidation when PERF_CPUID changes) so PERF_CPUID=testcpu
    and cross-architecture overrides continue to work without rescanning
    host-architecture entries.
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

Changes since v1
================
Addressed all 5 findings from Sashiko review:
- Patch 5: Have perf_env__pmus() return &host_env()->pmus when @env is
  NULL, host_env(), or has no populated PMUs of its own
  (read_pmu_types == 0, paired with an acquire/release store in
  pmu_read_sysfs()), avoiding redundant sysfs scans and split
  evsel->pmu identity on live sessions (such as 'perf top' or recording
  sessions).
- Patch 8: Propagate evlist__session() onto the temporary evlists
  created in script_find_metrics() (with a NULL check) and parse_ids()
  so metric group parsing, event parsing, and metric event setup stay on
  the session's environment instead of falling back to host_env().
- Patch 10: Add pmu_events_map__is_host_arch() checking
  map->e_machine != EM_NONE && pmu_events_map__e_machine_matches(map, EM_HOST)
  in both jevents.py and empty-pmu-events.c, so hosts where EM_HOST
  defaults to EM_NONE do not match the common table in the first pass
  and the PERF_CPUID fallback pass skips host-architecture entries
  already checked in the first pass.

Testing
=======
Built cleanly (0 warnings) with both GCC and Clang (DEBUG=1, including
thread-safety analysis, mypy, pylint, and empty-pmu-events.log checks).
Verified with 'perf test' ("Sysfs PMU tests", "PMU JSON event tests",
"CPUID matching", "Simple expression parser", "Parse and process
metrics", "Synthesize MMAP2 events with PROCMAP_QUERY", "perf script
tests") and manual PERF_CPUID=testcpu, PERF_CPUID=GenuineIntel-6-55,
PERF_CPUID=common, and cross-architecture PERF_CPUID=0x00000000410fd0c0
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
 tools/perf/builtin-script.c                   |  12 +-
 tools/perf/builtin-stat.c                     |  10 +-
 tools/perf/builtin-top.c                      |  17 +-
 tools/perf/builtin-trace.c                    |  18 +-
 tools/perf/perf.c                             |   9 +-
 tools/perf/pmu-events/empty-pmu-events.c      |  59 +-
 tools/perf/pmu-events/jevents.py              |  70 ++-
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
 tools/perf/util/env.c                         | 341 +++++++----
 tools/perf/util/env.h                         |  21 +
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
 tools/perf/util/metricgroup.c                 |  79 ++-
 tools/perf/util/metricgroup.h                 |  18 +-
 tools/perf/util/parse-events.c                |  99 ++--
 tools/perf/util/parse-events.h                |   3 +
 .../perf/util/perf-regs-arch/perf_regs_x86.c  |  11 +-
 tools/perf/util/perf_api_probe.c              |   3 +-
 tools/perf/util/perf_event_attr_fprintf.c     |   7 +-
 tools/perf/util/pfm.c                         |   6 +-
 tools/perf/util/pmu.c                         | 529 +++++++++---------
 tools/perf/util/pmu.h                         |  48 +-
 tools/perf/util/pmus.c                        | 359 +++++++-----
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
 101 files changed, 2075 insertions(+), 1088 deletions(-)
 delete mode 100644 tools/perf/arch/arm64/tests/cpuid-match.c
 create mode 100644 tools/perf/tests/cpuid-match.c


base-commit: a8f12b3d8ab070014eb2908791e52381ddeff077
-- 
2.56.1.987.g2ec0ab4260-goog

