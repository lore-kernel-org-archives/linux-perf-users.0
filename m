Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268735;
	b=B43Y6voBAS16sxBeygm9dZ3armjRef/OPEnv3VzgGVChfFUIcn0p+O4eTu7C9K7vZaYX
	 nnp+RNyvYgIPiD67GSfiPwTwKuzCY/PoHrWJxdviq2H7knwj1sJBJszK76rs3YYI3tWsi
	 PfWC+NeDYMppamlGdPcY02yewB5L4HHlSM56tpwP492tqGmx4mV5JeU2BGDWfgOkB60ud
	 guh36Iz6jbBpK91K8sXdi36yuhccxSTi/W3HlIREi76ILSoFnLYemSy021W6U9xT/9j5U
	 dy6S8Mdx0BKUJTXHqrT/uxouUWPltHQocwPvjBRd0I8gawHDo+CNqKKZvi6q8E+HqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eOmL11NmxEOXe1Tk+aoD/SH6vvHg/BVoxynqHZFdL44=;
	b=aXV/bHLI224k5mbWrxZbJXm2UH8/pAEX6o9yqT7uFeCz3Lh3eXH69cpTHwKhv8GVdlGR
	 Z+/YFUU5X/+V5FOX7Yr3GeFOYCDswT7c51VsgdV2C0cewaiATrcM6YmpiTdmuwmI8/Gue
	 1kTT3pgWQfLkoBnLdN/abNjzDPUkwC6lEvRMZoWhxvN9kU1BqT1ArXZJz8cVcxX+XN1yA
	 vP4gBtCtxuROLFoviE1RwO7q5kVLLqTwFm2lr0nw0wjKh9qVtQscHKYmW856lzgNRuRJu
	 fZtOifHr2uXEuJQA7S5qcO28/cY8x+wUN8jTn8f+RKTNQZbVOL4L+RGp/jsW9WZa4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FpaBhSX9;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A628606A336
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 17:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A628606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FpaBhSX9
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so8494279eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 09:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797268734; x=1797873534; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eOmL11NmxEOXe1Tk+aoD/SH6vvHg/BVoxynqHZFdL44=;
        b=FpaBhSX9v1Vi4/Eo18mD+8dTO9J/VuUzk5XcIqpVwKA6X0MVU6izXliM80QJmIC3V1
         gO3xY/I9a82kZ30Swg48VCaI807dyV3vAn5I/NTCYSf8uQjte3ACAUO5j2RfkfWVnrSC
         nyMLUIC+IKxlty1EwM0lGf1EkXqFFQbhHpQPYMPX+HBIoWJcF5lDBATzMwRy1yFVhwHe
         JOozh5SOcRTItrkiBOekDX9JCybCzTTxYZbtWR3c5biV/n2VhqiZYOQ4Mj2uzTQXl/fp
         BTciqU9qq8vKQ8KZx+JmRwNe3zDSDLzZgFry9Cat3hGEXUldhzDBQiChGNE2KrRcsnQ+
         MTig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268734; x=1797873534;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOmL11NmxEOXe1Tk+aoD/SH6vvHg/BVoxynqHZFdL44=;
        b=qimVjWk9qpNxcUbupoxAMWn2Mocr2o1AQ0O5DgRHWkxGGHYOrx0hfU3e3z2OUyy/bK
         HHZx5syPbkc294U3QEE8IRzcIT4M68CGQs7UFbvVKjW/TUk8ldH83rL3xtPrafLF9//O
         kQ2zNZckfKdZo+GPkkrOc8PeVpM35N/m75FRmhYMkecf2FwJewgHdxH80kqfO0lUKcUD
         cziR89BOv9Y8MOePke8n58gZ+Y35jemyMpwB2tbD77D9NGJfJ5Ka6YWnJqtKK2fhQWvi
         SM5RfelwcOs5yCSYJov9IuEB8Ao+XVe9u14otNw3gGzFPORlnkjDNz6QBF/PqA7SZneD
         Du1A==
X-Forwarded-Encrypted: i=1; AL+hErG9hP//KkQO0AXTDYLRDMlNapN9DP8xe+PHRtwOtzkxclCnYW+Ilwvqo8Yp55WsbHNyb+ppGspNo0RAyIu0vsxW@vger.kernel.org
X-Gm-Message-State: AB4q+uFEWVBgdVQDZ8+du9em+SzNa/L7dZ3sYTGHZtUjiC0qLlN0iCaL
	8/cT67P2ux2l37ypfjEytH6D+3GS77hf0JGrWZDq/1p7EdHvvJcZ3GFqqzjOFk93nCI1CJ5DsVt
	+LSdq3Xy9tw==
X-Received: from dycez10.prod.google.com ([2002:a05:7301:578a:b0:386:b4f1:dab3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4346:b0:386:9ffb:33b4
 with SMTP id 5a478bee46e88-389fc98c7c6mr8558493eec.33.1797268733163; Mon, 14
 Dec 2026 09:18:53 -0800 (PST)
Date: Mon, 14 Dec 2026 09:18:29 -0800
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
Message-ID: <20261214171845.152676-1-irogers@google.com>
Subject: [PATCH v3 00/16] perf: Per-env PMUs, cross-arch CPUID matching, and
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

Prior versions:
  v2: https://lore.kernel.org/all/20261209035943.18788-1-irogers@google.com/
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
    env->lock and C11 <stdatomic.h> acquire/release fast paths for
    cached fields.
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
  - Patch 12 passes e_machine to strcmp_cpuid_str() and adds
    pmu_metrics_table__find_e_machine() so expr__strcmp_cpuid_str() uses
    the active CPUID map's e_machine (including cross-architecture
    PERF_CPUID overrides).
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

Changes since v2
================
- Rebased onto perf-tools-next (fa2e9e0dc1aa).
- Patch 1: Updated Fixes: trailer to 3241d46f5f54 ("perf pmus:
  Sort/merge/aggregate PMUs like mrvl_ddr_pmu") (Sashiko review).
- Patches 2, 3, and 5: Replaced all new __atomic_load_n() /
  __atomic_store_n() calls with standard C11 <stdatomic.h> (_Atomic
  fields/statics, atomic_init(), atomic_load_explicit(),
  atomic_store_explicit(), and atomic_exchange_explicit()), including
  publishing env.e_machine via atomic_store_explicit() in
  process_e_machine() and loading env->nr_cpus_avail explicitly in
  perf_session__cpu_bitmap().
- Patch 8: Replaced host-sysfs is_pmu_core(pmu) in setup_metric_events()
  with perf_pmus__scan_core(pmus, core_pmu) matching both
  core_pmu->name and core_pmu->alias_name, and filter hybrid evsels
  against the canonical core_pmu->name (Sashiko review).
- Patch 12: Added pmu_metrics_table__find_e_machine() in pmu-events.h,
  jevents.py, and empty-pmu-events.c, and used it in
  expr__strcmp_cpuid_str() instead of hardcoded EM_HOST so
  cross-architecture PERF_CPUID overrides match properly (Sashiko
  review).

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
thread-safety analysis, mypy, pylint, shellcheck, python/perf module,
and empty-pmu-events.log checks). Verified with 'perf test' ("Sysfs PMU
tests", "PMU JSON event tests", "CPUID matching", "Simple expression
parser", "Parse and process metrics", "Session topology", "perf list",
"perf script tests") and cross-architecture
PERF_CPUID=0x00000000410fd490 'perf list --details bad_speculation' on
x86_64.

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
 tools/perf/pmu-events/empty-pmu-events.c      |  67 ++-
 tools/perf/pmu-events/jevents.py              |  78 ++-
 tools/perf/pmu-events/pmu-events.h            |  14 +-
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
 tools/perf/util/env.c                         | 362 ++++++++----
 tools/perf/util/env.h                         |  32 +-
 tools/perf/util/evlist.c                      |  16 +-
 tools/perf/util/evlist.h                      |   2 +
 tools/perf/util/evsel.c                       |  20 +-
 tools/perf/util/evsel_fprintf.c               |   6 +-
 tools/perf/util/evsel_fprintf.h               |   4 +-
 tools/perf/util/expr.c                        |   3 +-
 tools/perf/util/header.c                      | 216 ++++++-
 tools/perf/util/header.h                      |   6 +-
 tools/perf/util/hwmon_pmu.c                   |  20 +-
 tools/perf/util/include/dwarf-regs.h          |  45 ++
 .../util/kvm-stat-arch/kvm-stat-powerpc.c     |   3 +-
 tools/perf/util/machine.c                     |  16 +-
 tools/perf/util/machine.h                     |  28 +-
 tools/perf/util/mem-events.c                  |   5 +-
 tools/perf/util/metricgroup.c                 |  96 +++-
 tools/perf/util/metricgroup.h                 |  18 +-
 tools/perf/util/parse-events.c                |  99 ++--
 tools/perf/util/parse-events.h                |   3 +
 .../perf/util/perf-regs-arch/perf_regs_x86.c  |  11 +-
 tools/perf/util/perf_api_probe.c              |   3 +-
 tools/perf/util/perf_event_attr_fprintf.c     |   7 +-
 tools/perf/util/pfm.c                         |   6 +-
 tools/perf/util/pmu.c                         | 529 +++++++++---------
 tools/perf/util/pmu.h                         |  48 +-
 tools/perf/util/pmus.c                        | 367 +++++++-----
 tools/perf/util/pmus.h                        | 262 ++++++++-
 tools/perf/util/print-events.c                |  10 +-
 tools/perf/util/probe-event.c                 |   5 +-
 tools/perf/util/python.c                      |   4 +-
 tools/perf/util/rwsem.h                       |   6 +
 tools/perf/util/s390-sample-raw.c             |  16 +-
 tools/perf/util/session.c                     |  42 +-
 tools/perf/util/session.h                     |  22 +-
 tools/perf/util/stat-display.c                |   4 +-
 tools/perf/util/stat-shadow.c                 |   3 +-
 tools/perf/util/tool_pmu.c                    |   5 +-
 101 files changed, 2151 insertions(+), 1106 deletions(-)
 delete mode 100644 tools/perf/arch/arm64/tests/cpuid-match.c
 create mode 100644 tools/perf/tests/cpuid-match.c


base-commit: fa2e9e0dc1aa2df3815889cea0307bf73abc50a7
-- 
2.56.1.987.g2ec0ab4260-goog

