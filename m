Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762953;
	b=NwQIY63/tIL2d4ikJHQb9Ogiuj7jpCkf3ll06LRcPx4CA2OrlMCB5euv4260XOAzgwe6
	 skla8Mfbz0FCjk5vk8v2QKEC3SixOvXwSx/cUaOyvTEN2+F2WF2i8QB3Xgp/+IYsL+kK0
	 03RWLf/EHu31XoaWcG032nP2l9eTnkZ8wbeIURnC/r8K6b0jaHO1HApU+FdfQPo68YdCq
	 1qsG+S8x0pN4tzlMtNeSNbsx8AObZQ+ifeswGB1ik5RZQ+JY/+LG9B1WT2eX3V8JveouX
	 YuygMeQIvrYr4uz2Lb5rDnphA6XuCAiXjSWhRIBgQ5NBv5QzA6nNyw3bPnJ9DwIL4Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Ao13sUa6n67CHZQZrVcZitABndFrHCEwX64MxSFJ5+U=;
	b=NBzjoOb4t42qXmZwvVreswRGDWSBqYhaAJdA1lLoAeK2xOAR2MMXY5Yiryn+Tx/oOyX6
	 gpRCUn9IKqqsaG047W4wa97m2ErJzJ55SjfTafMqSuVB/7hg2BGaCEslnLm25KdrZXTCE
	 Vnlfob+ndGqKf27IZcir/olBhoOad1m6bb6nalMhCgqJj4jqrYOLoK5z4t/DT0Pb6e0V/
	 bxGVrESk19QIOhXvCdCTNJSJwrNJMbeKnUa/W5ZrWlt3GJ88z57uWVlC2gI6Ce7pqL2kD
	 RMsjvq4wuWfrP8GefXVUp6fxPkS+hF0duxbx+6Rd+R+Tc/UMsZqcAgxOJFFqDgAPjlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nUYmwcHu;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A6E606A335
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A6E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nUYmwcHu
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57eb946e261so166482b6e.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796762952; x=1797367752; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ao13sUa6n67CHZQZrVcZitABndFrHCEwX64MxSFJ5+U=;
        b=nUYmwcHuaQr/N3M1+Lyw18IucEI6T0AzCL7SjXGk9SkLuIH/K+cQGJ14tiHnXRsn3g
         /56oHO+2UYvnUPm9fwe0w5P13+s+P9Aw+mbu7Q+JPCSAUomWbJuhp2ImBevnm5+GZcY+
         zRPmJkYJfsggvefSbU0kuxCBks5eYgEtJD4TKrZaKfGCK7W8kajmYCD+60BjR6HlJNGN
         L1hv/1VxfPQmTnlEp9lS+WyBpXe2emJTTOYBdsqkU6CW1lWWO9G5YMLIb2Kex3mqh14C
         WQhq2LHxEDwJ3erloAqg3w2TlzuxsT9aQiAjk5wN3O2n+xKj0mXgDT9T/tPh5WA8GpCF
         cZnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796762952; x=1797367752;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ao13sUa6n67CHZQZrVcZitABndFrHCEwX64MxSFJ5+U=;
        b=Csx0oX4sENNBinROZlL5XSO9LYC7H35icLw7ff3oeh14Gd8ekyrAsi1DrCreqYFs7N
         ZAJqhq6oXH4OfjUb9vxA/6RsEmgJe8HtvBdNjtNKz6WrD+mNTdSzl/QnfU52FlbToj14
         0fhWaHtzdZCoYtKsOq0YjLfDmLF3ix5Gy4m0grxCus85hdmWDm0pdfwvGJl9lU8Jn+Ta
         dbmrGIpKhWKMKSwR32QAiVWq4wnyzYO1xmjKdID7Z5X1fdu8Z0ck0kQCaDRN0yhfrkYj
         hjRCJ8cse4uEOUyuzC5wHnbRmMNSOOSnZCPws4R5Q98Ey1aKu4xf3MrjrAPKYWHn40Sd
         FNXA==
X-Forwarded-Encrypted: i=1; AL+hErFtk2M6QW2YxdgU8pZrLUpjH7tNinItvTR240RIOpMmyMq2IK8JtqkLd80c/5BkCeWCuVrrdQxQS3sCNSx5ctQ7@vger.kernel.org
X-Gm-Message-State: APuU4Z/YiTbLgviiiycgMXBc/zBrN2g908oRvGJwSqtWSc9A1CP6mD2V
	NnpuYW+nIA6JiEKKO8+ntFbVgctimLRcT2Nqabs7iXAc7AuclWqoVpcxCvTue6dbowqeS15iWLu
	/tZjwb6Eyag==
X-Received: from jafm9-n1.prod.google.com ([2002:a05:6638:8c49:10b0:624:4147:11b3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1825:b0:573:a2a3:b747
 with SMTP id 5614622812f47-57f93e0939emr516407b6e.41.1796762951958; Tue, 08
 Dec 2026 12:49:11 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:49 -0800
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
Message-ID: <20261208204900.2063768-1-irogers@google.com>
Subject: [PATCH v3 00/11] perf build: Avoid pmu-events copies and improve
 build parallelism
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

This series fixes unconditional dlfilter rebuilds on incremental
builds, removes the copy of ~1,013 checked-in pmu-events JSON/CSV files
into $(OUTPUT) during out-of-tree builds, hardens pmu-events file
discovery against stray and backup files, and removes several
serialization bottlenecks in the perf build and build-test:

- Patch 1 (Fixes: avoid unconditional dlfilter rebuilds):
  * Replace FORCE on the dlfilters/%.o and dlfilters/%.so rules in
    Makefile.perf with write-if-changed command files
    (.dlfilters-cc.cmd and .dlfilters-ld.cmd) so unchanged incremental
    builds do not recompile and relink all 3 dlfilter shared libraries
    every time, while CC/EXTRA_CFLAGS/LDFLAGS changes still trigger
    rebuilds.

- Patches 2-5 (Fixes & no-copy pmu-events overlay & hardening):
  * Ignore hidden, backup, non-list, and generated JSON files in
    metric.py and jevents.py via shared helpers (Patch 2 carries Fixes
    tags and sits right after Patch 1 for easy cherry-picking).
  * Refactor jevents.py directory scanning into an in-memory map
    (Patch 3) and add --gen-dir, --gen-manifest, and --gen-file overlay
    options (Patch 4) so generated JSONs live in $(OUTPUT)pmu-events/gen/
    for both in-tree and out-of-tree builds without copying checked-in
    sources or polluting the source tree.
  * Track input file lists with write-if-changed manifests via GNU
    Make's $(file ...) built-in, derive model lists from mapfile.csv,
    guard legacy $(OUTPUT)pmu-events/arch cleanup with realpath, and
    drop the 1,013 per-file COPY rules and orphan-pruning logic
    (Patch 5).
  * Preserves byte-for-byte identical pmu-events.c and
    pmu-events-string.c outputs (and Python-free NO_JEVENTS=1 builds).

- Patches 6-9 (pmu-events generation & test parallelism):
  * Scope LoadAllModelEvents() via mapfile.csv so AMD models do not
    parse Intel event JSONs and vice versa (and ARM stays scoped to its
    vendor), reset global state across LoadEvents() calls, and add unit
    tests in metric_test.py (Patch 6).
  * Add atomic WriteMetricsOutput() and --output-dir batch mode to
    amd_metrics.py, arm64_metrics.py, and intel_metrics.py (Patch 7).
  * Replace 136 per-model/per-file metric generation rules in
    pmu-events/Build with 3 parallel stamp-gated batch invocations
    (~0.5 s wall time for all 136 JSONs: 87 ms AMD, 121 ms ARM64,
    503 ms Intel) (Patch 8).
  * Move EMPTY_PMU_EVENTS_TEST_LOG and METRIC_TEST_LOG off pmu-events.c
    onto pmu-events-in.o so tests run in parallel with jevents.py and C
    compilation (Patch 9).

- Patch 10 (header-only prepare dependencies):
  * Split phony lib{api,bpf,perf,subcmd,symbol}-headers targets running
    only install_headers out of the full archive rules in Makefile.perf
    (updating bpf_skel.mak to depend on bpf_helper_defs.h instead of
    libbpf.a).
  * Use those header targets in prepare and libperf-headers in
    LIBPMU_EVENTS_IN so library archive builds run in parallel with perf
    object compilation and pmu-events.

- Patch 11 (build-test linter deduplication):
  * Pass NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1 to all perf build
    targets in tools/perf/tests/make except make_pure and make_pure_O
    (including tarpkg via perf-targz-src-pkg) so static checks run once
    per suite instead of repeating ~291 linter invocations on every
    build configuration, and chain '&&' specifically on make_pure and
    make_pure_O so linter failures fail the test cleanly without
    regressing make_doc / make_doc_O.

Changes in v3
-------------
Address the v2 upstream Sashiko review findings on Patch 11 (was 9) and
additional local Sashiko review findings & split recommendations:
https://lore.kernel.org/linux-perf-users/20261206185123.4143797-1-irogers@google.com/

- Patch 2: Reject empty directory names in metric.IsValidDirName() so
  paths containing "//" cannot slip past directory validation.
- Patches 3-4 (split from v2 Patch 3): Separate the ftw() -> in-memory
  tree map refactor and backup-file hardening (Patch 3) from adding the
  --gen-dir/--gen-manifest/--gen-file overlay CLI options (Patch 4),
  and validate the arch component via metric.IsValidDirName() in
  Patch 4 so leading "./" or "/" paths raise ValueError instead of
  being silently skipped.
- Patch 5 (was v2 Patch 4): Guard legacy $(OUTPUT)pmu-events/arch
  cleanup in pmu-events-clean with realpath so in-tree cleans such as
  "make tools/perf_clean", "make tools/clean", or "make O=. clean"
  (where OUTPUT points at the source tree) never delete the checked-in
  tools/perf/pmu-events/arch directory.
- Patches 6-7 (split from v2 Patch 5): Separate mapfile.csv vendor
  scoping, LoadEvents() state reset, and metric_test.py tests (Patch 6)
  from WriteMetricsOutput() and --output-dir batch CLI support in
  amd_metrics.py, arm64_metrics.py, and intel_metrics.py (Patch 7).
- Patch 11 (was v2 Patch 9):
  * Scope the '&&' exit-status propagation via cmd_sep to make_pure and
    make_pure_O (leaving ';' on make_with_gtk4, make_static, and other
    $(run)/$(run_O) targets) so make_doc and make_doc_O do not fail on
    pre-existing Documentation/Makefile issues while make_pure and
    make_pure_O still fail when a linter fails after perf links.
  * Forward extra make arguments in tools/perf/tests/perf-targz-src-pkg
    and pass NO_LINT_OPT from tarpkg so build-test does not run linters
    a second time.

Changes in v2
-------------
Address all Sashiko review findings from v1 and add Patch 1:
https://lore.kernel.org/linux-perf-users/20261206021147.3036701-1-irogers@google.com/

- Patch 1 (new): Replace FORCE on dlfilter rules with write-if-changed
  .dlfilters-cc.cmd / .dlfilters-ld.cmd flag tracking (placed first
  alongside Patch 2 so Fixes commits can be cherry-picked cleanly).
- Patch 2 (was v1 Patch 1): Add Fixes tags (6bd6c5ef6c7a, e205952db771),
  extract shared IsValidDirName(), IsValidJsonFilename(), and
  _iter_event_dicts() helpers in metric.py, and drop redundant
  dot/filename checks.
- Patches 3-4 (was v1 Patch 2): Reuse metric.IsValidDirName() and
  metric.IsValidJsonFilename() in jevents.py instead of duplicating the
  filter logic.
- Patch 5 (was v1 Patch 3): Escape '#' via $(pound) inside $(shell ...)
  in pmu-events/Build for GNU Make 4.0-4.2 compatibility; guard
  manifest $(file ...) writes against make -q and -t in addition to -n;
  clean jevents-*-files.tmp in pmu-events-clean and .gitignore.
- Patches 6-7 (was v1 Patch 4): Add "assert _args is not None" in
  generate_model() in amd_metrics.py, arm64_metrics.py, and
  intel_metrics.py for stricter mypy versions; use atomic write
  (sibling temp file + os.replace()) in WriteMetricsOutput().
- Patch 8 (was v1 Patch 5): Remove any pre-existing stamp and touch
  $@.tmp before running $(PYTHON), then mv $@.tmp $@ on success
  (removing $@.tmp on failure) so the stamp mtime is never newer than
  the generated JSONs (0 no-op remakes instead of 136) and interrupted
  runs never leave a stale stamp; force stamp regeneration via
  $(wildcard)/$(filter-out) if any individual generated JSON is
  missing.
- Patch 11 (was v1 Patch 8): Chain '&&' from ( eval $$cmd ) through
  echo into $(call test,$@) / $(call test_O,$@) so linter failures
  after perf links fail make_pure / make_pure_O; also pass NO_LINT_OPT
  to python_perf_target, clean, and feature-dump.

Build performance impact
------------------------
Measured on a 28-thread x86_64 host (clean out-of-tree builds from
identical worktrees, default JEVENTS_ARCH=all):
- Full default build (including shellcheck, mypy, pylint):
  * Wall time: 75.98 s -> 65.94 s (-13.2%, -10.04 s)
  * CPU time:  472.3 s -> 396.6 s (-16.0%, -75.8 CPU-s)
  * Log lines: 2,423 -> 1,165 (-51.9%)
- Full build without linters (NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1):
  * Wall time: 57.83 s -> 44.70 s (-22.7%, -13.13 s)
  * CPU time:  222.5 s -> 142.0 s (-36.2%, -80.5 CPU-s)
  * Log lines: 2,125 -> 870 (-59.1%)
- Cold libpmu-events.a build: net wall time (excluding feature
  detection) drops from 9.22 s to 4.96 s (-46.2%; gross 13.95 s to
  8.80 s), COPY rules drop from 1,013 to 0, and build log lines drop
  from 1,330 to 60 (-95.5%).
- Metric JSON generation: 136 separate Python processes drop to 3
  parallel vendor-scoped invocations (~0.5 s wall time total: 87 ms
  AMD, 121 ms ARM64, 503 ms Intel).
- prepare / single-object builds: lib{api,bpf,perf,subcmd,symbol}.a
  no longer serialize perf object compilation or pmu-events (saving
  ~1 s of libperf.a compile latency before pmu-events starts, and
  eliminating all 5 archive builds for single-object targets like
  perf.o or util/symbol.o).
- build-test (tests/make): a single shellcheck + mypy + pylint pass
  (187 shell scripts and 52 Python files, 291 invocations) consumes
  ~272 CPU-seconds (241 s user + 32 s sys); running it once on
  make_pure_O instead of ~43 times across make build-test eliminates
  >11,000 CPU-seconds of redundant static analysis.

Tool-generated content disclosure
---------------------------------
Per Documentation/process/coding-assistants.rst and
Documentation/process/generated-content.rst, this series was developed
with AI assistance from Jetski. Across interactive sessions guided by
the author, Jetski analyzed the pmu-events, prepare, and dlfilter build
dependencies, drafted the Python, Makefile/Build, unit test, commit
message, and cover letter changes (including the v2 and v3 fixes and
splits addressing Sashiko review feedback), and ran the verification
checks listed below.

Testing
-------
Tested on x86_64 Linux (GCC, Clang 21.1.8, bpf-gcc 16.1.0, 28 cores):
- Byte-for-byte comparison of all 137 generated JSONs, pmu-events.c,
  pmu-events-string.c, and standalone single-model CLI invocations of
  amd_metrics.py, arm64_metrics.py, and intel_metrics.py against
  pre-series baselines.
- Split commit boundaries (Patches 2, 3, 4, 6, 7) individually verified
  with metric_test.py, mypy, pylint, jevents.py, and standalone metric
  generators; verified --gen-file rejects "//", "./", "/", and "../"
  paths with ValueError.
- pmu-events-clean realpath guard verified for empty O=, in-tree O=,
  symlinked in-tree O= (preserving checked-in pmu-events/arch/), and
  out-of-tree O= (deleting legacy $(OUTPUT)pmu-events/arch/).
- Incremental no-op rebuild verified via "make -d" (0 extra-metric
  targets remade), missing single-JSON recovery (deleting
  skylake/extra-metrics.json triggers only intel-metrics.stamp and
  restores byte-identical output), make -n/-q/-t dry-runs (0 .tmp
  files created), and pmu-events-clean (.tmp manifest removal).
- dlfilters: verified 0 CC/LINK on unchanged incremental rebuilds, full
  recompile+relink on EXTRA_CFLAGS and CC=clang coverage flag changes,
  relink-only (0 CC) on LDFLAGS-only changes, and clean removal of
  .dlfilters-*.cmd, *.o, and *.so.
- metric_test.py (8/8 tests including test_MapfileVendorScoping),
  mypy-pmu-events, pylint-pmu-events, shellcheck on perf-targz-src-pkg,
  and tools/perf/tests/shell/jevents_bad_key.sh.
- Out-of-tree and in-tree builds, JEVENTS_ARCH={all,x86,arm64,nds32},
  NO_JEVENTS=1 (including without python3 on PATH under NO_JEVENTS=1
  NO_LIBBPF=1), NO_LIBBPF=1, LIBBPF_DYNAMIC=1 (with BPF skeletons),
  single-object builds (perf.o and util/symbol.o confirming no .a
  archives compile during prepare), clean, and tests/make
  (make_minimal_O, make_doc_O, make_pure_O, tarpkg with linters stubbed
  to false passing, and MYPY=false make_pure_O with MAKE_F="make -k"
  confirmed to fail even after perf links).
- scripts/checkpatch.pl across all 11 patches (0 errors; only the
  expected "none none" positional args warning in pmu-events/Build).

Not tested:
- Native builds on non-x86 hosts (arm64, riscv, powerpc, s390),
  cross-compilation builds, and GNU Make 4.0-4.2 binaries directly.
- Full end-to-end "make build-test" on this branch (make_gen_vmlinux_h_O
  hit an unrelated bpf-gcc 16 C23 error on BTF-generated vmlinux.h,
  which is being fixed separately).
- Runtime execution of make_kernelsrc and make_kernelsrc_tools
  (verified by expanded command inspection only).

Ian Rogers (11):
  perf build: Track dlfilter compiler and linker flags instead of FORCE
  perf pmu-events: Ignore backup and non-event JSON files in metric.py
  perf jevents: Replace ftw() with in-memory tree map and ignore backups
  perf jevents: Support --gen-dir/--gen-manifest overlay
  perf build: Avoid copying pmu-events JSON files into OUTPUT
  perf pmu-events: Scope LoadEvents() via mapfile.csv and reset state
  perf pmu-events: Add --output-dir batch mode to metric generators
  perf build: Batch metric JSON generation in pmu-events/Build
  perf build: Run pmu-events tests in parallel with jevents.py
  perf build: Depend on lib*-headers instead of archives in prepare
  perf tests make: Only run shellcheck, mypy and pylint in pure builds

 tools/perf/.gitignore                  |   6 +-
 tools/perf/Makefile.perf               | 109 +++++++----
 tools/perf/bpf_skel.mak                |   2 +-
 tools/perf/pmu-events/Build            | 221 +++++++++++----------
 tools/perf/pmu-events/amd_metrics.py   |  71 ++++---
 tools/perf/pmu-events/arm64_metrics.py |  46 +++--
 tools/perf/pmu-events/intel_metrics.py |  88 +++++----
 tools/perf/pmu-events/jevents.py       | 255 +++++++++++++++----------
 tools/perf/pmu-events/metric.py        | 217 +++++++++++++++++----
 tools/perf/pmu-events/metric_test.py   |  65 +++++++
 tools/perf/tests/make                  |  40 ++--
 tools/perf/tests/perf-targz-src-pkg    |   2 +-
 12 files changed, 762 insertions(+), 360 deletions(-)


base-commit: a8f12b3d8ab070014eb2908791e52381ddeff077
-- 
2.56.1.915.g69d5ec7298-goog
