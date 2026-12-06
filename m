Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583096;
	b=Nb0Xl4tBlxaUrDaIcIXeD8pw1vfNF+fK1dFxx6rDVTm6sSRGT6JJ+KIBHuRRknTboP8e
	 jm2kDQqJyAOtq/BYsWdzCqeRy2bBSn+BtI8pH+7xC257oKWVaQRSHPLngjQAc7AtEEFfS
	 sRl3H27LmytuLFjD89/I7kYwoBHggnQ6m/RJDqemJyY7YTSw/m9dPGbEAuRNrZmCBWO8Y
	 fNkFuQtIZ4JdzrFTdCS3jXpsC9I/bcuKWW4lkiobb2WXMbyiBoIWBIZkf696MRGEzDOGM
	 K3TLOzTJr2hOD978dIAMO5RO5Zh8vrOhXc+DZf0Lf3ry094jr9KdNWQ25PjeMn6rIEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=HQuU66OK0qE4OItMM4jBEmMDV6+CiFbK/Gt/U4ZeTsg=;
	b=CzcjlpegZ3NX1HDK8U/WX9mx7BUpljw1Q0eljWhB/rgD28taW092gVNx0fLq8yRXiDGp
	 P5JPfnqPes/vi2ZrqYf07hu0rJvL4bVFiGn+jivWK5p9iQKO5QTEymQKOFVh+C7AY0VD5
	 bNwQecHsSi4/7LZst2J1dKXIE2iZmyGjy7qA5cbdvsNBm0fA4BHroinLEoFQbHm39ajev
	 gud3DvBetrH5FDYtzxJxQvGkzKEvEz4U19lPuLs0baT4J1oFQBnEEBZZW9UURRk4UltZs
	 kzRQwoLRfDDI28aMuHdjSI6Gzy4HjCRoAgTtGoJJQeKSr20R6+C7bg7WbRN9X7py0YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CmGfTOqv;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99CE606A321
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 18:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99CE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CmGfTOqv
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so8733706c88.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 10:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583095; x=1797187895; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HQuU66OK0qE4OItMM4jBEmMDV6+CiFbK/Gt/U4ZeTsg=;
        b=CmGfTOqvIeMBAI5m/6gJaHEmvRcFzGPnniYVJg352z4Fdd4nlpCFEWFwNQ3/3yw34U
         7X6OlGjK8otzDVOvQgPqi9TfKZ6WIdKYZc5eNPPKiHSfbl4eCX1XG0p9I9uLmpMWQJEL
         m8MhfsE+FXiIp9oBP8SrDAUP3VBGff1iNNXhGjer7/R3O6oW6QkrS0jn5M1pj4+T0mM5
         wICV54WdFDFHN86xv/80WlqTmLxgHTk6RVdXcD9Df3ejmkuRh8i4ZTOuaFH+OVnhTs/q
         iVDfBVVUsZFuPqjJJtC905bA1/SvqeiyKf8BcaDGCiObSOOJxODhOtJMuZ/RmHkyhte1
         tVoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583095; x=1797187895;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQuU66OK0qE4OItMM4jBEmMDV6+CiFbK/Gt/U4ZeTsg=;
        b=mMQjopCdA5L2t3ql+uA+thbS3j1LJZJJlxpd3y4mL/lKw7wUJu7vK3av3UxTvoF7x4
         gN8yR5Et69imjedudXQKWntCivxjupi7dmbTgwUMv0bfpK1uL5OG0nnj+HW2UBAJ54gM
         Hp43wVQoGglEDXfXk42fsx93Twna7j+2Z0eo9W4r464jYn12LEUL1r0S8auOKpmeUR0g
         f4CPi69NK2CD1pq2c++TOiwq21eWkdjlO2PAN72HFHLvPhbIFKrR8F/1IGAfeKTlui4C
         CRGVIRb9fs5aN/jf6QeoeGLm+9NgubhQD3sovhHJkuwKXaOqWb/cRpmzuyCjG+OqBSIS
         6tYA==
X-Forwarded-Encrypted: i=1; AL+hErF9nI/G4JUqXzQbvBIgSIc2kScgl/PXvG+Tp9Gm16ldSfP7OuHxhxlIrmYI47uETNFKf/PgAUZEZbTr9Lx6H6YT@vger.kernel.org
X-Gm-Message-State: AB4q+uHZbjA+bpaxxdP2xREH0D+mrOEkhb9UZz8wTEqzAr8ej8bR1ZZc
	z6ZscMW6m7JjZzHPJ0tojTnlBmaELtKVRlhYCx1/9G83vApeZSUdz/ht307A2kCsz120B4aQf22
	XRDUPLDUQ6w==
X-Received: from dyvs10.prod.google.com ([2002:a05:693c:42ca:b0:386:c377:5335])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:65ca:b0:36c:b138:651e
 with SMTP id 5a478bee46e88-3875212d2a9mr8185083eec.22.1796583094570; Sun, 06
 Dec 2026 10:51:34 -0800 (PST)
Date: Sun,  6 Dec 2026 10:51:14 -0800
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
Message-ID: <20261206185123.4143797-1-irogers@google.com>
Subject: [PATCH v2 0/9] perf build: Avoid pmu-events copies and improve build parallelism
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

- Patches 2-4 (Fixes & no-copy pmu-events overlay & hardening):
  * Ignore hidden, backup, non-list, and generated JSON files in
    metric.py and jevents.py via shared helpers (Patch 2 carries Fixes
    tags and sits right after Patch 1 for easy cherry-picking).
  * Refactor jevents.py directory scanning and add --gen-dir,
    --gen-manifest, and --gen-file overlay options so generated JSONs
    live in $(OUTPUT)pmu-events/gen/ for both in-tree and out-of-tree
    builds without copying checked-in sources or polluting the source
    tree.
  * Track input file lists with write-if-changed manifests via GNU
    Make's $(file ...) built-in, derive model lists from mapfile.csv,
    and drop the 1,013 per-file COPY rules and orphan-pruning logic.
  * Preserves byte-for-byte identical pmu-events.c and
    pmu-events-string.c outputs (and Python-free NO_JEVENTS=1 builds).

- Patches 5-7 (pmu-events generation & test parallelism):
  * Scope LoadAllModelEvents() via mapfile.csv so AMD models do not
    parse Intel event JSONs and vice versa (and ARM stays scoped to its
    vendor), add --output-dir batch mode to amd_metrics.py,
    arm64_metrics.py, and intel_metrics.py, and add unit tests in
    metric_test.py.
  * Replace 136 per-model/per-file metric generation rules in
    pmu-events/Build with 3 parallel stamp-gated batch invocations
    (~0.5 s wall time for all 136 JSONs: 87 ms AMD, 121 ms ARM64,
    503 ms Intel).
  * Move EMPTY_PMU_EVENTS_TEST_LOG and METRIC_TEST_LOG off pmu-events.c
    onto pmu-events-in.o so tests run in parallel with jevents.py and C
    compilation.

- Patch 8 (header-only prepare dependencies):
  * Split phony lib{api,bpf,perf,subcmd,symbol}-headers targets running
    only install_headers out of the full archive rules in Makefile.perf
    (updating bpf_skel.mak to depend on bpf_helper_defs.h instead of
    libbpf.a).
  * Use those header targets in prepare and libperf-headers in
    LIBPMU_EVENTS_IN so library archive builds run in parallel with perf
    object compilation and pmu-events.

- Patch 9 (build-test linter deduplication):
  * Pass NO_SHELLCHECK=1 NO_MYPY=1 NO_PYLINT=1 to all targets in
    tools/perf/tests/make except make_pure and make_pure_O so static
    checks run once per suite instead of repeating ~291 linter
    invocations on every build configuration, and chain '&&' in
    $(run)/$(run_O) so linter failures fail the test cleanly.

Changes in v2
-------------
Address all Sashiko review findings from v1 and add Patch 1:
https://lore.kernel.org/linux-perf-users/20261206021147.3036701-1-irogers@google.com/

- Patch 1 (new): Replace FORCE on dlfilter rules with write-if-changed
  .dlfilters-cc.cmd / .dlfilters-ld.cmd flag tracking (placed first
  alongside Patch 2 so Fixes commits can be cherry-picked cleanly).
- Patch 2 (was 1): Add Fixes tags (6bd6c5ef6c7a, e205952db771), extract
  shared IsValidDirName(), IsValidJsonFilename(), and
  _iter_event_dicts() helpers in metric.py, and drop redundant
  dot/filename checks.
- Patch 3 (was 2): Reuse metric.IsValidDirName() and
  metric.IsValidJsonFilename() in jevents.py instead of duplicating the
  filter logic.
- Patch 4 (was 3): Escape '#' via $(pound) inside $(shell ...) in
  pmu-events/Build for GNU Make 4.0-4.2 compatibility; guard manifest
  $(file ...) writes against make -q and -t in addition to -n; clean
  jevents-*-files.tmp in pmu-events-clean and .gitignore.
- Patch 5 (was 4): Add "assert _args is not None" in generate_model()
  in amd_metrics.py, arm64_metrics.py, and intel_metrics.py for
  stricter mypy versions; use atomic write (sibling temp file +
  os.replace()) in WriteMetricsOutput().
- Patch 6 (was 5): Remove any pre-existing stamp and touch $@.tmp
  before running $(PYTHON), then mv $@.tmp $@ on success (removing
  $@.tmp on failure) so the stamp mtime is never newer than the
  generated JSONs (0 no-op remakes instead of 136) and interrupted runs
  never leave a stale stamp; force stamp regeneration via
  $(wildcard)/$(filter-out) if any individual generated JSON is
  missing.
- Patch 9 (was 8): Chain '&&' from ( eval $$cmd ) through echo into
  $(call test,$@) / $(call test_O,$@) in $(run), make_with_gtk4,
  make_static, and $(run_O) so linter failures after perf links fail
  make_pure / make_pure_O; also pass NO_LINT_OPT to python_perf_target,
  clean, and feature-dump.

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
  make_pure_O instead of ~42 times across make build-test eliminates
  >11,000 CPU-seconds of redundant static analysis.

Tool-generated content disclosure
---------------------------------
Per Documentation/process/coding-assistants.rst and
Documentation/process/generated-content.rst, this series was developed
with AI assistance from Jetski. Across interactive sessions guided by
the author, Jetski analyzed the pmu-events, prepare, and dlfilter build
dependencies, drafted the Python, Makefile/Build, unit test, commit
message, and cover letter changes (including the v2 fixes addressing
Sashiko review feedback), and ran the verification checks listed below.

Testing
-------
Tested on x86_64 Linux (GCC, Clang 21.1.8, bpf-gcc 16.1.0, 28 cores):
- Byte-for-byte comparison of all 137 generated JSONs, pmu-events.c,
  pmu-events-string.c, and standalone single-model CLI invocations of
  amd_metrics.py, arm64_metrics.py, and intel_metrics.py against
  pre-series baselines.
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
  mypy-pmu-events, pylint-pmu-events, and
  tools/perf/tests/shell/jevents_bad_key.sh.
- Out-of-tree and in-tree builds, JEVENTS_ARCH={all,x86,arm64,nds32},
  NO_JEVENTS=1 (including without python3 on PATH under NO_JEVENTS=1
  NO_LIBBPF=1), NO_LIBBPF=1, LIBBPF_DYNAMIC=1 (with BPF skeletons),
  single-object builds (perf.o and util/symbol.o confirming no .a
  archives compile during prepare), clean, and tests/make
  (make_minimal_O passing, and MYPY=false make_pure_O confirmed to fail
  even after perf links).
- scripts/checkpatch.pl across all 9 patches (0 errors; only the
  expected "none none" positional args warning in pmu-events/Build).

Not tested:
- Native builds on non-x86 hosts (arm64, riscv, powerpc, s390),
  cross-compilation builds, and GNU Make 4.0-4.2 binaries directly.
- Full end-to-end "make build-test" on this branch (make_gen_vmlinux_h_O
  hit an unrelated bpf-gcc 16 C23 error on BTF-generated vmlinux.h,
  which is being fixed separately).
- Runtime execution of make_kernelsrc and make_kernelsrc_tools
  (verified by expanded command inspection only).

Ian Rogers (9):
  perf build: Track dlfilter compiler and linker flags instead of FORCE
  perf pmu-events: Ignore backup and non-event JSON files in metric.py
  perf jevents: Support --gen-dir/--gen-manifest overlay and ignore
    backups
  perf build: Avoid copying pmu-events JSON files into OUTPUT
  perf pmu-events: Batch metric generation and scope via mapfile.csv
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
 tools/perf/pmu-events/jevents.py       | 253 +++++++++++++++----------
 tools/perf/pmu-events/metric.py        | 217 +++++++++++++++++----
 tools/perf/pmu-events/metric_test.py   |  65 +++++++
 tools/perf/tests/make                  |  43 +++--
 11 files changed, 759 insertions(+), 362 deletions(-)


base-commit: 114463420e8acafacaecc4f8caf15d544c3801c8
-- 
2.56.1.915.g69d5ec7298-goog
