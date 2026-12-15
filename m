Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378520;
	b=pPgdb9iyL9erWxh7KkCImUTcJm0p615D92MFHL4DZ5TALg1FasOnnZw+Ng+IMRwPx3rJ
	 94jiARcVPu1tG/AuWqtX/y2uR+dSPgQe0r6/zRSHnaB1wKQBlaMieGbU14UrVo3sxgyZF
	 tA3eO2EulgnWbwaJslWLOYVnhWjQrrUo1byU3WMEYEEzKe04seQwBZyK6XuYXXL2A1d1w
	 IFik+7rq3Ork59FVo4PstqOPB94AufhrGWA1RIQROJV6g6xhkNRTj9iMAp06F/Z2HLEnM
	 JG1DX8DYYnX2RXagM0T5VF9YmiSoj3Mgag4pyVRoSiIs4jeO7/U5sieJEsSQvKn7z7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9cY7O0zUhiqY+dkKT5wIeQS/JG1fBxdVOS8V/vauEKQ=;
	b=Q1s118vjHBvGqZoxZX0rmrpiiex5fAUeSNj8RzJcBg3KOmlCRazEvL8i4XYSz9U9Kj9n
	 5EQAmGNFEeZYxCXIGYMvrr1/wR6tbMstckHqSwc7liTXZpzC955VnlptUnB/zswXwFMWZ
	 NUdGFtS8yCxT7jm2aF1hzrHfJ0Bbzc7/WH5Z3LUclllX8c1Ts/NMsngqvPgC36xdK4RgE
	 tpjDuA2t5JJyxNrxo1eGZAfhO1rkDzLS91kxEq2uDjeV/HS2gUdWRF2RFOWOUnJUIcEDG
	 +YGzwhjzlhzf2XDzINRPuoiYinycmbWOnTWScPbDxQsLQ8V+jkJF3wFRPRoyi+1w1+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dJnnulRH;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D014606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D014606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dJnnulRH
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1586898eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 15:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378519; x=1797983319; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9cY7O0zUhiqY+dkKT5wIeQS/JG1fBxdVOS8V/vauEKQ=;
        b=dJnnulRHSk5RnQR9scyTBu5RcRnvS4mawCLff7gWp2U/p0/iy7Tmv59fFor538wHB5
         VgEHbVH8lpj/gfXuBhqewjNg/v1CWpt/w7viOXw5ZeSvUdVhmhzk6JGmLitXIOIlbQYp
         6e/eU3dzndQIxATWSybNwe/rvjvPEhjtSdP3DVdl3c8v12l/jYded1jLfZ7nD3kIG8Ec
         QNo/Aju0FKqX2+b9blOR7Ucu/pWlANvOhwRPCDF5HicmK43s1shkykHcgKUI0kEny3Hp
         6jQ1T8ro7dbBhvs2tpt6ihEhA4dm/oJkKQh3dtXUJKDi4k6KjbN632bhQVYJE/HtZmyo
         B3hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378519; x=1797983319;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9cY7O0zUhiqY+dkKT5wIeQS/JG1fBxdVOS8V/vauEKQ=;
        b=xpjmEh1NFwo5e8VDV/1rOVGDZBfURYqwYi5BmZklhc2pHYjwbwDI+1uSIUt4gyHS+d
         WYClyvE1Z4x/8TXIGhy4g3Urplg/EOLKkKQsd3fPbYGoQdga+/u9isb8vF/CEYX1VsmW
         fVLlB/ZuET/jHePNfx4cCb1+9M8ywxTdJssoznWws4wtnFCkxoFygHAxUIAVAriAYRuf
         ChlexyIiqA60pQZgAahPRlsbnfxeE/gOHR4W4mfdfHpfdmqvfxdhG0RgUnV+c0elr67s
         cGwarfwL9Se7DaeTw8J+V7o6m0Aqmw2UAXQfhnLeGjx5yohnSoYzChBS93+nUZhxf/n2
         TTeQ==
X-Forwarded-Encrypted: i=1; AL+hErETAyJHHyQsB/RmfTtwKZqQMpiuBPn20QjJmp+NahKM2gXUD/1St5ylb+laIxX/r0YoZclGfFyOwFksZcuXtpdi@vger.kernel.org
X-Gm-Message-State: AB4q+uFpJe9TlTVu2vlm7h9gNa6vPc09LPZ+uw1ighE229pV6Vmf18N6
	fzoQebU1Mwg3TYcBbSecGMxz4j0sD1zbl7zKTcMS/gvWI5Xjb0CQloSsuNO0AAwdIZNHoozQ8Dd
	I9pzzUqrRBg==
X-Received: from dyp10.prod.google.com ([2002:a05:693c:65ca:b0:38a:45f3:4911])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:3241:b0:386:b745:ac60
 with SMTP id 5a478bee46e88-38a542d93c5mr1449852eec.18.1797378518831; Tue, 15
 Dec 2026 15:48:38 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:17 -0800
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
Message-ID: <20261215234834.2625121-1-irogers@google.com>
Subject: [PATCH v5 00/16] perf: Per-env PMUs, cross-arch CPUID matching, and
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
  v4: https://lore.kernel.org/all/20261214234747.2858617-1-irogers@google.com/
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
    via perf_env__pmus(), host_pmus(), and evlist__pmus()) and pass
    struct perf_pmus explicitly to PMU find helpers, PMU scan helpers,
    and metricgroup__for_each_metric() / pmu_metrics_table__find().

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
    s390, and non-hex/malformed arm64, x86, and PowerPC CPUIDs.

4. PMU event naming cleanup (Patch 16)
======================================

  - Patch 16 renames struct perf_pmu_alias to struct perf_pmu_event and
    associated fields/helpers (aliases, sysfs_aliases, cpu_json_aliases,
    pmu_aliases_parse(), etc.) to their *_events* equivalents, keeping
    PMU alias_name and external *_pmu__check_alias() intact. No
    functional change.

Changes since v4
================
Addressed review feedback from James Clark, Namhyung Kim, and Sashiko
(carried James's Reviewed-by on the 5 unchanged patches: 1, 10, 11, 12,
and 14):
- Patch 2 (Namhyung, Sashiko):
  - Made lazy env->cpuid initialization in perf_env__read_cpuid() and
    perf_env__cpuid() write-once under env->lock so concurrent readers
    cannot observe freed strings, and switched perf_env__is_x86_*_cpu()
    to acquire loads (while allowing single-threaded pipe-mode
    process_cpuid() to replace earlier host fallback under env->lock).
  - Made perf_env__read_pmu_mappings() static and published
    pmu_mappings and nr_pmu_mappings together under env->lock in
    process_pmu_mappings().
  - Dropped unnecessary env->lock from perf_env__e_machine_nocache()
    and the !env->arch path of perf_env__e_machine(); made env->e_flags
    _Atomic u32, read into locals before storing under env->lock in
    process_e_machine(), avoided caching e_machine in print_pmu_caps(),
    and adopted the winning cached (e_machine, e_flags) on lock loss in
    perf_session__e_machine().
  - Used explicit atomic loads in print_cpuid(), print_e_machine(), and
    print_nrcpus().
- Patch 3 (James Clark):
  - Fixed GCC 9.5 -Werror=missing-field-initializers on __host_env by
    lazily initializing __host_env via DO_ONCE(perf_env__init,
    &__host_env) in host_env(), removing __PERF_RWSEM_INITIALIZER (and
    PERF_PMUS_INIT in Patch 5).
  - Initialized env->cgroups in perf_env__init() and added matching
    exit_rwsem() calls for bpf_progs.lock and cgroups.lock in
    perf_env__exit().
- Patch 4 (Namhyung, Sashiko):
  - Made perf_pmu__is_hwmon(), perf_pmu__is_drm(), and
    perf_pmu__is_tracepoint() return false when pmu->from_env is set,
    removing the opt-out ternaries in pmu.c so new callers cannot
    perform unsafe container_of() casts or host probes on from_env PMUs.
  - Skipped live is_event_supported() probes on from_env PMUs in
    perf_pmu_alias__check_deprecated() / perf_pmu_event__check_deprecated().
  - Added central from_env guards at entry of evsel__open_cpu() and
    evsel__read_counter(), and guarded evsel__tool_pmu_{prepare_open,
    enable,disable,enable_cpu,disable_cpu}().
- Patches 5-9 (Namhyung, Sashiko):
  - Added host_pmus() and evlist__pmus() helpers to replace repetitive
    perf_env__pmus(host_env()) and
    perf_env__pmus(evlist__env(...) ?: host_env()) boilerplate across
    Patches 5-9 (dropping unused #include "env.h" lines).
  - Made struct perf_pmus::num_core_pmus _Atomic int published with
    acquire/release ordering in perf_pmus__num_core_pmus() and
    documented the struct perf_pmus thread-safety boundary in pmus.h.
  - Verified all temporary evlists in metricgroup.c (parse_ids()) and
    builtin-script.c (script_find_metrics()) are created and deleted
    synchronously within the same call, so none can outlive
    perf_session__delete().
  - Checked arch_is_topdown_metrics() / arch_is_topdown_slots() before
    evsel__sys_has_perf_metrics() in x86 arch_evsel__must_be_in_group()
    to avoid host_env() fallback during event sorting.
- Patches 13 & 15 (Sashiko):
  - Replaced sscanf("%lu,%lu%c") + & 0xffff in
    strcmp_powerpc_cpuid_str() with strict strchr() + isdigit() +
    strtoul() checking unsigned 16-bit bounds (<= 0xffff), and added
    negative and overflow PVR test cases in tests/cpuid-match.c.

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
(0 findings across all 16 patches), 'perf test' suites ("Sysfs PMU
tests", all 193 "PMU JSON event tests", "CPUID matching", "Simple
expression parser", "Parse and process metrics", "Event expansion for
cgroups", "Hybrid event merging", "x86 hybrid", "x86 topdown", "Session
topology", "Namespace and nsinfo tests", "perf list", "perf script
tests"), and cross-architecture PERF_CPUID=0x00000000410fd490
'perf list --details bad_speculation' on x86_64.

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

 tools/perf/arch/arm/util/auxtrace.c           |   8 +-
 tools/perf/arch/arm/util/cs-etm.c             |   2 +-
 tools/perf/arch/arm64/include/arch-tests.h    |   1 -
 tools/perf/arch/arm64/tests/Build             |   1 -
 tools/perf/arch/arm64/tests/arch-tests.c      |   4 -
 tools/perf/arch/arm64/tests/cpuid-match.c     |  37 --
 tools/perf/arch/arm64/util/header.c           |  48 --
 tools/perf/arch/arm64/util/pmu.c              |   2 +-
 tools/perf/arch/x86/tests/amd-ibs-period.c    |   5 +-
 .../arch/x86/tests/amd-ibs-via-core-pmu.c     |   2 +-
 tools/perf/arch/x86/tests/hybrid.c            |   5 +-
 tools/perf/arch/x86/tests/topdown.c           |   5 +-
 tools/perf/arch/x86/util/auxtrace.c           |   8 +-
 tools/perf/arch/x86/util/evsel.c              |  10 +-
 tools/perf/arch/x86/util/header.c             |  64 ---
 tools/perf/arch/x86/util/intel-bts.c          |   3 +-
 tools/perf/arch/x86/util/intel-pt.c           |   3 +-
 tools/perf/arch/x86/util/pmu.c                |  10 +-
 tools/perf/arch/x86/util/topdown.c            |   2 +-
 tools/perf/bench/maps.c                       |  11 +-
 tools/perf/bench/pmu-scan.c                   |  15 +-
 tools/perf/bench/synthesize.c                 |  29 +-
 tools/perf/builtin-buildid-list.c             |   5 +-
 tools/perf/builtin-inject.c                   |   3 +-
 tools/perf/builtin-kallsyms.c                 |  12 +-
 tools/perf/builtin-kvm.c                      |   8 +-
 tools/perf/builtin-list.c                     |  18 +-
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
 tools/perf/tests/cpuid-match.c                | 153 +++++
 tools/perf/tests/dlfilter-test.c              |   5 +-
 tools/perf/tests/dwarf-unwind.c               |   5 +-
 tools/perf/tests/event_groups.c               |   3 +-
 tools/perf/tests/expand-cgroup.c              |   3 +-
 tools/perf/tests/hwmon_pmu.c                  |   3 +-
 tools/perf/tests/maps.c                       |  21 +-
 tools/perf/tests/mmap-basic.c                 |   5 +-
 tools/perf/tests/mmap-thread-lookup.c         |   5 +-
 tools/perf/tests/namespaces.c                 |   6 +-
 tools/perf/tests/parse-events.c               |  37 +-
 tools/perf/tests/parse-metric.c               |   3 +-
 tools/perf/tests/pmu-events.c                 |  32 +-
 tools/perf/tests/pmu.c                        |   2 +-
 tools/perf/tests/symbol-lazy.c                |   6 +-
 tools/perf/tests/symbols.c                    |   7 +-
 tools/perf/tests/tests.h                      |   1 +
 tools/perf/tests/uncore-event-sorting.c       |   5 +-
 tools/perf/trace/beauty/perf_event_open.c     |   4 +-
 tools/perf/util/aslr.c                        |   7 +-
 tools/perf/util/cputopo.c                     |   5 +-
 tools/perf/util/debug.c                       |   6 +-
 tools/perf/util/drm_pmu.c                     |  19 +-
 tools/perf/util/env.c                         | 372 +++++++++----
 tools/perf/util/env.h                         |  38 +-
 tools/perf/util/event.c                       |   3 +-
 tools/perf/util/evlist.c                      |  20 +-
 tools/perf/util/evlist.h                      |   4 +
 tools/perf/util/evsel.c                       |  25 +-
 tools/perf/util/evsel_fprintf.c               |   6 +-
 tools/perf/util/evsel_fprintf.h               |   4 +-
 tools/perf/util/expr.c                        |   3 +-
 tools/perf/util/header.c                      | 293 +++++++++-
 tools/perf/util/header.h                      |   9 +-
 tools/perf/util/hwmon_pmu.c                   |  23 +-
 tools/perf/util/include/dwarf-regs.h          |  54 +-
 .../util/kvm-stat-arch/kvm-stat-powerpc.c     |   2 +-
 tools/perf/util/machine.c                     |  16 +-
 tools/perf/util/machine.h                     |  28 +-
 tools/perf/util/mem-events.c                  |   4 +-
 tools/perf/util/metricgroup.c                 |  96 +++-
 tools/perf/util/metricgroup.h                 |  18 +-
 tools/perf/util/parse-events.c                | 126 +++--
 tools/perf/util/parse-events.h                |   3 +
 .../perf/util/perf-regs-arch/perf_regs_x86.c  |  10 +-
 tools/perf/util/perf_api_probe.c              |   2 +-
 tools/perf/util/perf_event_attr_fprintf.c     |   7 +-
 tools/perf/util/pfm.c                         |   5 +-
 tools/perf/util/pmu.c                         | 525 +++++++++---------
 tools/perf/util/pmu.h                         |  48 +-
 tools/perf/util/pmus.c                        | 394 ++++++++-----
 tools/perf/util/pmus.h                        | 270 ++++++++-
 tools/perf/util/print-events.c                |   9 +-
 tools/perf/util/probe-event.c                 |   5 +-
 tools/perf/util/python.c                      |   4 +-
 tools/perf/util/s390-sample-raw.c             |  16 +-
 tools/perf/util/session.c                     |  54 +-
 tools/perf/util/session.h                     |  22 +-
 tools/perf/util/stat-display.c                |   2 +-
 tools/perf/util/stat-shadow.c                 |   3 +-
 tools/perf/util/tool_pmu.c                    |  26 +-
 tools/perf/util/tp_pmu.c                      |   2 +-
 102 files changed, 2326 insertions(+), 1133 deletions(-)
 delete mode 100644 tools/perf/arch/arm64/tests/cpuid-match.c
 create mode 100644 tools/perf/tests/cpuid-match.c


base-commit: a62bbc1d27d5a2c0a6814307f55ee82a865c416f
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

