Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584884;
	b=WL3nZToGUihCx+IZ+K/VuZJq2IqbYkMFA/hqYaKQQ6GDCFALz7mUcDWgz//NhiRe/SR8
	 d2U90NTyDEWWImDWuGf79aoyF2uCWB9UvugGAWNRHOFIWyWt29k6YfA/uBfLt06qwc4dx
	 2V4Yf82yt2hyJDBxM0V4JCmo18+OHLLx6MX7sh2aOcUEI2axaaxIii+b6FP/WSa0Trftc
	 R603iE+MJaOjatZNH7LZdHABovAAgy2Mlyq3ZC/6Q6xIoP18VrwFNEevAtOUxoNULsb+5
	 lTwDqrU0AUiWMKkE7/miFvIX7vQSKFLX5hxtpRiXvaPZW/g9cgUCnd8hSGAFooi4R2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=WDRd2PUUxnYqQ+7VMaVex+V1tYqMhsJS7VQLPz/ZGrE=;
	b=EN+IxAVBXWp7iMc7lqLJfoLiUY7rzgBj+rRx8KAeeDGG4XYdpeFnQnV9GxnN/atV8cpb
	 FOsFPj8AIoxMiLUxGn69j+XS/6taQZ+8WmJYn+mQVl//SORnQ8+T2lFArYHiUEPnOi6kt
	 ZoCp7gLwwPvxJZgP1kf2bN93eq9FDnsV/nYb3qkpj5YxxBsYsbG3sboTXP9tkYkkGE1Xa
	 YBpBp/CiRC0SM/+Z/u6KSE4OxwU+fl4JfrkepZRgglvcQjluOCGNcu9zOqiF70kAGu9lu
	 1HkcXRBDIhsbrOf8s2WZYInr1ut5zvMxdvJLFXp/6tzhWOCpkF6PoIsFYXu4W1WMtbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ex1ZjGBI;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F72606A322
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F72606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ex1ZjGBI
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso4516380eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584884; x=1797189684; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WDRd2PUUxnYqQ+7VMaVex+V1tYqMhsJS7VQLPz/ZGrE=;
        b=Ex1ZjGBIQn9UOh1asr4HVWv9nZg6QzRW6zgZoh4/nMj/xADd5fVaT7fv5ESYO89Ny1
         c6QGICiPIe3YP8smO5THClSLjK/F0HHj+3cY8lUJlotOJ06Yjqy4idtmuyBPoFdJswhu
         /U9hchmreGcK0qbuJVljWw2ISxF5M07QwuDSftwW414B3SMUyzge0cKgatxzqmQ2CRak
         J6hZW2byMFWg0yCzDa42dqYv8OE5phaL4mifEuBuv/nrSeOih3/PioAIZKJoNUwt4Idt
         H5DwN7f36KPf9RVxzWCsdvuFqmuLlI0WocK6sakNDJ25UwavphVD3UPBqQ+IHPc7y0PS
         3ESA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584884; x=1797189684;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WDRd2PUUxnYqQ+7VMaVex+V1tYqMhsJS7VQLPz/ZGrE=;
        b=Ng0/jEEbUAXz+6KOe57OPLDxmWWPl9yyeFHqB8pExygeHHEu0XxFmu8QDX74BwlDT+
         bVOw24Ctd+Gw9j1p1c4+ddEZ4wQ8mzZhjX+tGKC+fMm6ZH3+GLXDIGHiGb4obZw6qQuQ
         Ra/1XC4Ofbzq15Zd69xGBIFuwU+WGzr6kki0Qc/WPnCWayvVlVhCpEDQVJzqp/drtz9p
         OrDR7V7NBqYLVNODtf3L/rxWpAolg08e7x63d2cXaJvjAnOrI/L/eo6/Iyg5hy+Enmwh
         /hDlqaKKWGbKGDB9hcQzXqcPhoVTBo2o3OptZ62OR2gYZYEV1bckElQsNL6bvigMlY7b
         Iz4Q==
X-Forwarded-Encrypted: i=1; AL+hErFYq7JhaKbSjbcwOnUY/kjE05jEhccMEnpxqXpJrdrtl1g0/l8oUr1S9yCoajzbMFiAeEqeax6r4Zlgy16GeNuZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHnlIaFUqaiHpXscPNYA+uORt2xgqD3GbuEVl83wGRe6gJwEp6m
	mZERUMKkfrLsRhhLjqyj2h3c4OYQJ+oMf1BgTenk7e8rPaKkVJCxmduBv8PTwiP+sYYA+ukx1l2
	fPwndg6CSSA==
X-Received: from dybnj2.prod.google.com ([2002:a05:7300:d082:b0:386:a9a2:8073])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:9f06:b0:387:3dd4:e79
 with SMTP id 5a478bee46e88-3875212fef3mr11808508eec.26.1796584883178; Sun, 06
 Dec 2026 11:21:23 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:02 -0800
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
Message-ID: <20261206192116.139444-1-irogers@google.com>
Subject: [PATCH 00/13] perf test: Structure shell test suites and remove
 perftool-testsuite drivers
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

This series picks up, fixes, and simplifies Red Hat's stalled series
structuring shell test subdirectories into multi-case perf test suites so
the perftool-testsuite probe and report tests can be executed directly
without monolithic wrapper drivers:

  v7 (Jakub Brnak):
  https://lore.kernel.org/linux-perf-users/20260416111419.385010-1-jbrnak@redhat.com/

  v2 (Veronika Molnarova):
  https://lore.kernel.org/linux-perf-users/20250113182605.130719-1-vmolnaro@redhat.com/

  v4 inclusive terminology feedback:
  https://lore.kernel.org/linux-perf-users/CAP-5=fWyq9_Dvgz+X1+=e28yBG7wX4LKOf34AXrEBt=5o7tMdA@mail.gmail.com/

Simplifications compared to v7
------------------------------
Red Hat's v7 series reimplemented perftool-testsuite's external runner
conventions inside perf's C test harness (~350 lines of C across
builtin-test.c, tests-scripts.{c,h}, and tests.h for a setup.sh state
machine, TEST_SETUP_FAIL/TEST_SETUP_SKIP return codes, global
shell_log_dirs[] tracking with signal masking around mkdtemp()/rm_rf(),
and hardcoded PERFSUITE_RUN_DIR/PERFTEST_KEEP_LOGS handling). That forced
all subtests of a setup.sh suite to run sequentially (exclusive = true),
coupled subtest 1's timeout to setup.sh, created unused temporary log
directories for coresight/, and left scripts unable to run standalone.

This series keeps only the clean, general-purpose subdirectory-to-suite
grouping in tests-scripts.c (along with replacing system() with
run_command(), bounds-checking readlink(), symlink-safe directory checks,
matching single-script subdirectories to their script description, and
freeing dynamically allocated script suites on exit to resolve the
pre-existing static suites[] TODO in build_suites()).
tools/perf/tests/tests.h is untouched and builtin-test.c changes only by
free_suites() and lowering the mlock budget skip messages to pr_debug3().

The perftool-testsuite runtime needs are instead handled locally in shell,
matching the rest of tools/perf/tests/shell/:
- common/settings.sh auto-creates an isolated temporary directory with
  mktemp -d when PERFSUITE_RUN_DIR is unset and removes it on
  EXIT/INT/TERM unless PERFTEST_KEEP_LOGS=y (with
  base_probe/test_adding_kernel.sh chaining _perftest_cleanup after
  lib/probe_vfs_getname.sh's EXIT trap), and scopes CURRENT_TEST_DIR per
  script invocation so concurrent subtests never race even when
  PERFSUITE_RUN_DIR is exported.
- base_probe/test_*.sh call a require_root() helper instead of relying on
  a wrapper driver or setup.sh.
- base_report/setup.sh is replaced by prepare_report_data() (recording
  with -F 99 to avoid lost samples and CPU/IO overload) and
  prepare_latency_data() helpers in common/init.sh, and test_basic.sh is
  split into 7 standalone subtests. The five system-wide (-a) subtests
  retain (exclusive) so they do not saturate CPUs during parallel pass 1,
  while Latency profiling and Parallelism histogram run in parallel in
  pass 1 and pass even as non-root.

Additional fixes and ordering
-----------------------------
Inclusive terminology and standalone fixes are placed first (patches 1-7)
for easy cherry-picking and to avoid introducing non-inclusive terms in
later patches:
1. Replace whitelist/blacklist naming with allowlist/denylist in
   perftool-testsuite (keeping kernel debugfs/tool ABI strings intact).
2. Fix relative path for stderr-allowlist.txt in base_report/test_basic.sh.
3. Anchor common/settings.sh parametrization paths to $DIR_PATH instead of
   the caller's current working directory.
4. Normalize non-zero returns in print_overall_results() to 1 so a failure
   count of 2 does not collide with TEST_SKIP (2) or wrap modulo 256.
5. Narrow test_test_junit_output.sh from bare "util" to explicit unit
   test names ("time utils", "String replacement", "BLAKE2s hash") so
   "Show CPU utilization" is not accidentally matched under (no_mlock).
6. Install tests/shell/common/*.sh and tests/shell/base_report/*.txt with
   -m 644 in Makefile.perf so installed perf test list does not list
   init.sh, patterns.sh ("Number"), and settings.sh as runnable tests.
7. Lower the "Not taking turns using the perf mlock budget" messages in
   builtin-test.c from pr_debug() to pr_debug3() to keep -v output clean.
8-9. Group shell subdirectories into test suites and free dynamically
   allocated script suites on exit (resolving the build_suites() TODO).
10-13. Auto-create temp run directories in common/settings.sh, make
   base_probe and base_report self-contained, split base_report into 7
   component subtests (avoiding 120s timeouts on large vmlinux debuginfo),
   and remove the perftool-testsuite_{probe,report}.sh wrapper drivers.

AI Coding Assistant Disclosure
------------------------------
Per Documentation/process/coding-assistants.rst and
Documentation/process/generated-content.rst:
- Tools used: Gemini-based AI coding assistant (Jetski), Sashiko automated
  patch review, scripts/checkpatch.pl, shellcheck, and
  AddressSanitizer/LeakSanitizer (EXTRA_CFLAGS="-fsanitize=address").
- Summary of prompts and assistance: The assistant was prompted to fetch
  Red Hat's v7 and v2 series and earlier review feedback from lore via
  NNTP, rebase onto perf-tools-next, resolve conflicts and inclusive
  terminology comments, diagnose perf test timeouts and root JUnit XML
  failures in base_report and test_test_junit_output.sh, reproduce and fix
  the Makefile.perf install-tests permissions bug, lower the mlock budget
  pr_debug() messages to pr_debug3(), audit and simplify the C harness by
  replacing C setup.sh/log-dir management with self-contained shell
  helpers, resolve the build_suites() leak-sanitizer TODO, fix Sashiko
  review findings (EXIT trap clobbering in test_adding_kernel.sh and
  per-script CURRENT_TEST_DIR isolation), and draft commit messages and
  this cover letter.
- Affected content: Patches 2, 8, and 13 were rebased and simplified from
  Red Hat's original patches; patches 1, 3-7, 9-12 and this cover letter
  were drafted with AI assistance. All patches were reviewed and signed
  off by Ian Rogers.
- Testing: Verified with make -C tools/perf (including shellcheck-tests),
  scripts/checkpatch.pl (0 errors, 0 style warnings), ASAN/LSAN
  (ASAN_OPTIONS=detect_leaks=1) across perf test list, requisites,
  parallel runs, and make install-bin (0 leaks; installed vs source-tree
  perf test list identical), non-root parallel perf test (base_report
  latency and parallelism pass; system-wide subtests and base_probe skip
  cleanly; test_test_junit_output.sh passes), concurrent exported
  PERFSUITE_RUN_DIR isolation, EXIT/SIGTERM temp-dir cleanup tests
  (including probe_vfs_getname.sh trap chaining), and a full root perf
  test run (all 5 base_probe subtests, all 7 base_report subtests, and
  test_test_junit_output.sh passed in 1-18s with 0 timeouts and 0 leaked
  /tmp/perf_test_* directories; all 13 coresight subtests skipped cleanly
  on x86_64).

Ian Rogers (10):
  perf test: Use inclusive terminology in perftool-testsuite
  perf test: Use absolute paths in common/settings.sh
  perf test: Normalize non-zero return in print_overall_results()
  perf test: Narrow test filter in test_test_junit_output.sh
  perf test: Install shell/common/*.sh and base_report/*.txt
    non-executable
  perf test: Lower mlock budget skip messages to pr_debug3
  perf test: Free dynamically allocated script test suites on exit
  perf test: Auto-create temporary run directory in common/settings.sh
  perf test: Check root privileges in base_probe test scripts
  perf test: Split base_report into self-contained component subtests

Jakub Brnak (3):
  perf test: Fix relative path for 'stderr-allowlist.txt'
  perf tests: Create a structure for shell tests
  perf test: Remove perftool-testsuite drivers

 tools/perf/Documentation/perf-test.txt        |  15 +
 tools/perf/Makefile.perf                      |   4 +-
 tools/perf/tests/builtin-test.c               |  40 ++-
 ...acklisted.sh => test_adding_denylisted.sh} |  43 +--
 .../shell/base_probe/test_adding_kernel.sh    |   3 +
 .../perf/tests/shell/base_probe/test_basic.sh |   2 +
 .../shell/base_probe/test_invalid_options.sh  |   2 +
 .../shell/base_probe/test_line_semantics.sh   |   2 +
 tools/perf/tests/shell/base_report/setup.sh   |  52 ---
 ...err-whitelist.txt => stderr-allowlist.txt} |   0
 .../tests/shell/base_report/test_basic.sh     | 186 +---------
 .../shell/base_report/test_cpu_utilization.sh |  48 +++
 .../tests/shell/base_report/test_header.sh    |  77 ++++
 .../tests/shell/base_report/test_latency.sh   |  70 ++++
 .../shell/base_report/test_parallelism.sh     |  46 +++
 .../perf/tests/shell/base_report/test_pid.sh  |  43 +++
 .../tests/shell/base_report/test_symbols.sh   |  63 ++++
 ...elisted.pl => check_errors_allowlisted.pl} |   8 +-
 tools/perf/tests/shell/common/init.sh         |  73 +++-
 tools/perf/tests/shell/common/settings.sh     |  60 ++--
 .../tests/shell/perftool-testsuite_probe.sh   |  24 --
 .../tests/shell/perftool-testsuite_report.sh  |  23 --
 .../tests/shell/test_test_junit_output.sh     |   3 +-
 tools/perf/tests/tests-scripts.c              | 330 ++++++++++++++----
 tools/perf/tests/tests-scripts.h              |   2 +
 25 files changed, 815 insertions(+), 404 deletions(-)
 rename tools/perf/tests/shell/base_probe/{test_adding_blacklisted.sh => test_adding_denylisted.sh} (65%)
 delete mode 100755 tools/perf/tests/shell/base_report/setup.sh
 rename tools/perf/tests/shell/base_report/{stderr-whitelist.txt => stderr-allowlist.txt} (100%)
 create mode 100755 tools/perf/tests/shell/base_report/test_cpu_utilization.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_header.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_latency.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_parallelism.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_pid.sh
 create mode 100755 tools/perf/tests/shell/base_report/test_symbols.sh
 rename tools/perf/tests/shell/common/{check_errors_whitelisted.pl => check_errors_allowlisted.pl} (72%)
 delete mode 100755 tools/perf/tests/shell/perftool-testsuite_probe.sh
 delete mode 100755 tools/perf/tests/shell/perftool-testsuite_report.sh


base-commit: 114463420e8acafacaecc4f8caf15d544c3801c8
-- 
2.56.1.915.g69d5ec7298-goog

