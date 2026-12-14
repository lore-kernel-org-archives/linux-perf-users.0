Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292071;
	b=hNAPsZRBiNu7TnPusyI432cCrRd7rGMaOhRZ5gEQrgIrYcrYY5TjbJymtf0Z+QcZ+uz6
	 PFjl5pdv5mAt9uGym32wp0KsVHlc53eM+xvqr8+VSLdvLaklG8Qj3AGw+lfPL2CxFofn0
	 QLTXCJsc6NhYHIKr1Iib6EOOdx5LQfGaT0NJf/gZsuKMMLPD5RdIFYI0Y9LoXQGVOTQhE
	 5kVK9LlEtSNQ1Rirr/QVusX/pWtpWax+WQPdUcrBHHEu/cdueYSoibMzJdvLy4DEsbYkQ
	 uLsXXQcEpf7aUsxZywi1WvO6xgXdJ0Feh1DnVV+/vwLgqdRM67LglERE32xMYX/HBsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=xsqtw79nNfNxAohtZSZTe636I6/HGGXihBKJzuNZwbE=;
	b=hLIs3XaIXM6Hp4oqfay43PWEA1yxxpzZew/wSlV8I/o4Mk4P7OIt26mgv9CDzF4gJ9ba
	 HQBL4WmiujXsMU7mpQLmSxKE5vP2v/27usfxUjmsRFKZj1E5qWzE7BP06ZqmL8QKDNOpp
	 9I+9iDv8mF0cz5pJ8VqHZWVBHpIZl2C267VEW3eOsODnk1zGwFlcjskB/QuCcozLsHee5
	 NDFMTVhekFFOczTXjvNsL6J52OOUTGcVL3EaPiuKO6vbGlkjDHLFJgai1GKrP1ktFuG5w
	 l1IvjLnIgmhxS8SSSxKNatkc14rfIMduogfxZW2ugPe/Fas2UZ1bmqIVUMP9hN6XzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z+g3R7Fe;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0ABB606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0ABB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z+g3R7Fe
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd000so404900c88.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797292070; x=1797896870; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xsqtw79nNfNxAohtZSZTe636I6/HGGXihBKJzuNZwbE=;
        b=Z+g3R7FeZMVbn0PFktCDj0o85AagxDsnrdr+ZU8tWED4vcVShxxXyUeIW+BWAF2Lha
         wUj6si8exn+kFzSpYI2wpjYeqpUNmPv1NXz5EdneXGqXZegLrqOjX2cFSFB93QvPP7B9
         Z0/wxz5+eFjhdNjuZyBC/0GkQY8fK6FMz43v4lXkyTreqwA22EAUDNVPGZfu7mpoGaXD
         aswZLe6Q5qTPNwW1yAN6Q0u3oZ6eInB3vI/kQazwCQWEkgGz3rO/fgVixFf5nZ0cAir5
         BhFTwmyC2V+QaGPmEjq6EKjLrqrVYtl1RtbBkgU8B8YX1NTdlCK2j0zXdYoQebhG0WF9
         fbaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292070; x=1797896870;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xsqtw79nNfNxAohtZSZTe636I6/HGGXihBKJzuNZwbE=;
        b=f1OPixn+iJ5SEBARmH++4iuPoEwsxmGnGBnngclBcRdaElmzYBHu3Tkac5EcoFo1ZM
         d42gG2dmjlKDL+FGal/Q22x+CZaLx3DMAfdEIPpZp7uZqwA7qbvbEOPWYKvCOoAF6Fgp
         uwkt86gl3O22DjuFwmJrH6oa2L5WULVcj3KBDj5eVIgRkTPwfy1bXEI/napUIW/rfICu
         VIV37w/5OaQErTRlTFRjLIFIP6/6Cv2hzLdmt/8N0h5TojjpM+FEK+H7iFI0rigVI5/W
         L/lMcnRb4J9to0Pc9uflSoFYHs3zA90qJoBDGbpVVQG03LYXLHGZD1ZGDW4pliodCxWl
         YEng==
X-Forwarded-Encrypted: i=1; AL+hErEjlf+w1Fe5LQVWWz7gAKiQY3N3LS2Keuhpj++CA23Lx5GshVMJSnUYleGSncCmb2/m9edn3g232asTCuROgP8G@vger.kernel.org
X-Gm-Message-State: APuU4Z8r3tRXiNoItEC3XTYTn2bm1NNb6q/qUNPGro5gVsKAAekjAmpg
	ZoRtgGBN/6kCWpc2soa20nyGZsEhBOAvWLJZLoT20DcXOHMvkt0xDSERbD9xcvVwV0BYPxeEBIC
	3sXtcIQy7Sg==
X-Received: from dleg6-n1.prod.google.com ([2002:a05:701b:4306:10b0:1b7:79d2:9a01])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:a47:10b0:184:5f2e:aa52
 with SMTP id a92af1059eb24-1b62530b755mr5740662c88.16.1797292069465; Mon, 14
 Dec 2026 15:47:49 -0800 (PST)
Date: Mon, 14 Dec 2026 15:47:31 -0800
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
Message-ID: <20261214234747.2858617-1-irogers@google.com>
Subject: [PATCH v4 00/16] perf: Per-env PMUs, cross-arch CPUID matching, and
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
  v3: https://lore.kernel.org/all/20261214171845.152676-1-irogers@google.com/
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
    EM_AARCH64 distinct, rejecting EM_NONE matches, adding EM_NDS32 and
    EM_RISCV fallbacks for older <elf.h>, and mapping __nds32__ and
    31-bit __s390__ in EM_HOST plus "nds32" in env.c), and uses
    e_machine__same_arch() in is_pmu_core_len().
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

Changes since v3
================
Addressed all 9 findings from upstream Sashiko review of v3 plus 5
additional findings from local Sashiko review:
- Patch 2: Replaced bare _Atomic loads on hot paths with explicit
  atomic_load_explicit() (memory_order_acquire outside env->lock and
  memory_order_relaxed under env->lock) in env.h, env.c, event.c, and
  session.c; rejected out-of-range e_machine > UINT16_MAX in
  process_e_machine() and used a consistent u32 load in
  perf_session__e_machine().
- Patch 4: Initialized sysfs_aliases_loaded and caps_initialized from
  from_env in perf_pmu__init(), guarded sysfs file/format/alias/caps
  helpers on pmu->from_env, used saturating subtraction in
  perf_pmu__num_events(), and rejected from_env PMUs with -EINVAL in
  evsel__tool_pmu_{open,read}().
- Patch 5: Eliminated potential recursive pmus->lock deadlock in
  __perf_pmus__supports_extended_type() by probing directly via
  sys_perf_event_open() instead of is_event_supported()/evsel__open(),
  and hardened perf_pmus__clear()/perf_pmus__exit() for uninitialized
  or re-cleared struct perf_pmus instances.
- Patch 6: Added struct perf_pmus * parameter to
  perf_event__fprintf_attr() and passed the session/host environment's
  PMUs from perf_event__process_attr().
- Patch 7: Added evsel__find_pmu_in() and evsel__is_aux_event_in() in
  parse-events.c so evsel__compute_group_pmu_name() never falls back to
  host_env() on unspliced evsels, and resolved
  perf_env__pmus(env ?: host_env()) before the cross-arch guard in
  is_pmu_core_len() so populated cross-arch env->pmus are still scanned.
- Patch 9: Added explicit <stdbool.h> and <stdint.h> includes in
  dwarf-regs.h, mapped __nds32__ and 31-bit __s390__ in EM_HOST (and
  added "nds32" to prefix_to_e_machine[] in env.c), and made
  e_machine__same_arch() return false when either argument is EM_NONE.
- Patch 10: Updated pmu_events_map__e_machine_matches() in jevents.py
  and empty-pmu-events.c to match e_machine == EM_NONE explicitly for
  the architecture-independent "testcpu" and "common" tables.
- Patch 12: Added explicit <stdint.h> include in util/header.h for
  uint16_t.
- Patch 16: Aligned the perf_pmu_alias -> perf_pmu_event rename with
  the Patch 4 sysfs_events_loaded initialization and guard.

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
and empty-pmu-events.log checks). Verified with local Sashiko review
(0 findings across all 16 patches), 'perf test' as root (including
"Sysfs PMU tests", all 193 "PMU JSON event tests", "CPUID matching",
"Simple expression parser", "Parse and process metrics", "Event
expansion for cgroups", "Hybrid event merging", "x86 hybrid", "x86
topdown", "Session topology", "perf all PMU/metrics/metricgroups test",
"perf list", "perf script tests"), and cross-architecture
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
 tools/perf/arch/x86/util/header.c             |  64 --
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
 tools/perf/pmu-events/empty-pmu-events.c      |  69 ++-
 tools/perf/pmu-events/jevents.py              |  80 ++-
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
 tools/perf/util/env.c                         | 369 ++++++++----
 tools/perf/util/env.h                         |  35 +-
 tools/perf/util/event.c                       |   3 +-
 tools/perf/util/evlist.c                      |  16 +-
 tools/perf/util/evlist.h                      |   2 +
 tools/perf/util/evsel.c                       |  20 +-
 tools/perf/util/evsel_fprintf.c               |   6 +-
 tools/perf/util/evsel_fprintf.h               |   4 +-
 tools/perf/util/expr.c                        |   3 +-
 tools/perf/util/header.c                      | 222 ++++++-
 tools/perf/util/header.h                      |   9 +-
 tools/perf/util/hwmon_pmu.c                   |  20 +-
 tools/perf/util/include/dwarf-regs.h          |  54 +-
 .../util/kvm-stat-arch/kvm-stat-powerpc.c     |   3 +-
 tools/perf/util/machine.c                     |  16 +-
 tools/perf/util/machine.h                     |  28 +-
 tools/perf/util/mem-events.c                  |   5 +-
 tools/perf/util/metricgroup.c                 |  96 ++-
 tools/perf/util/metricgroup.h                 |  18 +-
 tools/perf/util/parse-events.c                | 126 ++--
 tools/perf/util/parse-events.h                |   3 +
 .../perf/util/perf-regs-arch/perf_regs_x86.c  |  11 +-
 tools/perf/util/perf_api_probe.c              |   3 +-
 tools/perf/util/perf_event_attr_fprintf.c     |   7 +-
 tools/perf/util/pfm.c                         |   6 +-
 tools/perf/util/pmu.c                         | 563 +++++++++---------
 tools/perf/util/pmu.h                         |  48 +-
 tools/perf/util/pmus.c                        | 394 +++++++-----
 tools/perf/util/pmus.h                        | 262 +++++++-
 tools/perf/util/print-events.c                |  10 +-
 tools/perf/util/probe-event.c                 |   5 +-
 tools/perf/util/python.c                      |   4 +-
 tools/perf/util/rwsem.h                       |   6 +
 tools/perf/util/s390-sample-raw.c             |  16 +-
 tools/perf/util/session.c                     |  45 +-
 tools/perf/util/session.h                     |  22 +-
 tools/perf/util/stat-display.c                |   4 +-
 tools/perf/util/stat-shadow.c                 |   3 +-
 tools/perf/util/tool_pmu.c                    |  11 +-
 102 files changed, 2266 insertions(+), 1123 deletions(-)
 delete mode 100644 tools/perf/arch/arm64/tests/cpuid-match.c
 create mode 100644 tools/perf/tests/cpuid-match.c


base-commit: fa2e9e0dc1aa2df3815889cea0307bf73abc50a7
-- 
2.56.1.987.g2ec0ab4260-goog

