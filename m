Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612315;
	b=0DOjzRbowCOULje6O/xKECi1pGw9TDXlPh2iXWPSEq4XXWqeJ330Rx3Ni5K/Hue79r7P
	 R+JFoeD4PzsZiClW60XTxzjBPEV2aykutJ+BdTwtRyxzDSt+s84HjW4S/pwEsaGkU0doi
	 RH1YAJ9yYjmccfb/hcRgtVPWBD9UvHJcy+YjPNSil0x1gUNhA4bTFgZn9pMK2jBI9lLHH
	 PJWuiq4dau/L3EFfy8q/7pjvTXixnMuzbTZD+2tcgjDh88uQcEDKOUgqO0YAAX/65zaZ8
	 SGhE7b1RfAn5U57lQie4K4H6mPsFMqQ8SXzUgqEVgapYYlbzFso480adWONBJLTXtyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kIK6/9+gOxcNzHNHdMO05ndNp2aMJJyNvc6e8nzFQKU=;
	b=ttYsuZX1VeNoXI8+6UFhB52t1xPLVbYrXz6MP9SsJv7kADwO4TRw6MwheiiQXRaZw6MB
	 HafLvUP3INlYsD/kmv2msU1zA/KB2ODl2xyDXhvH/BZtwdWNFORzfa5a25VdHgjBxfn0W
	 4BvGVXz/fU8iyc2/1DVznHyUvwedg1xKnk5fzg5ogJPb/byjsyqtXnFovTJqIhD6q4HpJ
	 OanoXT/YNP1DYN0HLIBBR7aSjpnp7Ukjo2eZiv4IknUJALwP2WAkmVb4AvUKwI8sjTWIZ
	 WVzeLjbzhf/5TjQNZbY7R+4l+sf/VDj46npvpJxW7TosJGlvk0xgOPaWBd+cdgqRqUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iP97r767;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CCA606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CCA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iP97r767
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869accaac2so2578817eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612314; x=1797217114; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIK6/9+gOxcNzHNHdMO05ndNp2aMJJyNvc6e8nzFQKU=;
        b=iP97r767DKo5VNmkuFPL8m8/0Il+fj5M7ur2grDW+31dTvbXdoWO+JVVCAeH8tHcWk
         A9Hvi/asBbCh1jYVuexe1Oz0KrU82gzNi0cBTD5V5pDx+2T5ezQGsP4nrSlV2Q131dpq
         kkxi7ahHc23nwpteQRnWO5zK8uYPasKIom0XhF6E06aZIozguP1zzcwdzPfrA7Gxazrv
         tg6vsxlmLhts0E0wHiUm0gku1YSqa1B7WGBjQ/G7fCejZIqaY0sLcr9gCaGlrUWkdgHE
         rCFHBCEAcH9b0b42FuyZ747W1tl7f4nmlogFqo0Gqmt8NE13zWw0oh+XwiI/13d+G/SK
         JetA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612314; x=1797217114;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kIK6/9+gOxcNzHNHdMO05ndNp2aMJJyNvc6e8nzFQKU=;
        b=eo34f3NplfWoRaq72bfwWv20zOjewGt+nbB6rFKAFVDvks3a9VyrfdBQOfxWdHvZlZ
         L0itrWkCsUWoSRFWrOeyprOWw8xE9BSOw+CppybiUk35yXG/7WFjW9fCm8GPnkTdiLVI
         PhYTGxNPd5Zkozu5+am3oKyErhBJxSP8TfK3zX6MS81GlQTA73V7F9ThGB4zNiHZzvQp
         6CNDyMqvVmBbj6uCPDG7a5wEdK5XyUmHPnn4kCIF10CSELeafvaJdfQbxCy1k2toc8iz
         8uz2UiNrrYyzator/vGpQfebOYqfFO0DqByigzG6M8TS2E/hwXm3ZIlihB1Iy44i2ROM
         8RNg==
X-Forwarded-Encrypted: i=1; AL+hErFDIgbYif0SHHhsrz9tkWvBO9cxeP4jW71Z9fML0iDOb3oWBx5sZk0si4WjDDN36bz3FUDNxkxiYw1VA3OLF8BD@vger.kernel.org
X-Gm-Message-State: AB4q+uEhHvIfW/0XwvsYt+vyVMseDdXwJ4k7Ixpivj8u7s2fJuzWlfBN
	dubgMeClxvP4NOsbpdf9vXYvd9iDQDaaOIcyVa5wYRsnNJ6JfKsX55kwuBi9zpgtOJBf93xMVJ4
	Q5TEz4OGBUA==
X-Received: from dyx23.prod.google.com ([2002:a05:693c:8217:b0:387:1741:8d77])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:63c4:b0:36d:be15:2dd6
 with SMTP id 5a478bee46e88-38752142073mr9000573eec.11.1796612313369; Sun, 06
 Dec 2026 18:58:33 -0800 (PST)
Date: Sun,  6 Dec 2026 18:57:56 -0800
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
Message-ID: <20261207025812.925633-1-irogers@google.com>
Subject: [PATCH v2 00/16] perf test: Structure shell test suites and remove
 perftool-testsuite drivers
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

This series picks up, fixes, and simplifies Red Hat's stalled series
structuring shell test subdirectories into multi-case perf test suites so
the perftool-testsuite probe and report tests can be executed directly
without monolithic wrapper drivers:

  v1 (Ian Rogers):
  https://lore.kernel.org/linux-perf-users/20261206192116.139444-1-irogers@google.com/

  Original v7 (Jakub Brnak):
  https://lore.kernel.org/linux-perf-users/20260416111419.385010-1-jbrnak@redhat.com/

  Original v2 (Veronika Molnarova):
  https://lore.kernel.org/linux-perf-users/20250113182605.130719-1-vmolnaro@redhat.com/

  Original v4 inclusive terminology feedback:
  https://lore.kernel.org/linux-perf-users/CAP-5=fWyq9_Dvgz+X1+=e28yBG7wX4LKOf34AXrEBt=5o7tMdA@mail.gmail.com/

Changes in v2
-------------
Addresses the three Sashiko AI review findings on v1 (patches 8 and 13):
- Patch 8 (new): Update perf_test__list() to match filter arguments
  against subtest descriptions when the suite description does not match,
  so 'perf test list' and 'perf test requisites' stay consistent with
  execution after grouping shell subdirectories (e.g.,
  'perf test list "abort entry"' and 'perf test requisites "Latency
  profiling"').
- Patch 9 (new) & Patch 11: Track needs_mlock per struct test_case (while
  preserving suite-level needs_mlock as a shorthand for existing C suites)
  instead of ORing per-script needs_mlock onto test_suite->needs_mlock, so
  (no_mlock) waivers on sibling scripts in a subdirectory are honored.
- Patch 10 (new): Track last_suite_printed across finish_tests_parallel(),
  finish_test(), and -F/--dont-fork instead of printing suite headers only
  on curr_test_case == 0, and order build_suites() into purely parallel,
  mixed, and purely exclusive buckets. This preserves parallel execution
  for non-exclusive subtests in mixed suites (mmap interface tests and
  base_report) while preventing orphaned pass-2 subtests, missing headers
  on filtered -S/-F runs, and duplicated headers when pass 2 continues the
  same suite or repeats with -r.

Simplifications compared to Red Hat's v7
----------------------------------------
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
Inclusive terminology and standalone fixes are placed first (patches 1-10)
for easy cherry-picking and to avoid regressions or non-inclusive terms in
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
8. Match subtest descriptions in perf_test__list() so 'perf test list' and
   'perf test requisites' stay consistent with test execution.
9. Track needs_mlock per struct test_case so multi-case suites preserve
   per-script (no_mlock) waivers.
10. Share last_suite_printed across test passes and order mixed suites at
    the pass-1 / pass-2 boundary in build_suites().
11-12. Group shell subdirectories into test suites and free dynamically
    allocated script suites on exit (resolving the build_suites() TODO).
13-16. Auto-create temp run directories in common/settings.sh, make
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
  Red Hat's v7 and v2 series, earlier review feedback, and v1 Sashiko
  reviews from lore via NNTP, rebase onto perf-tools-next, resolve
  conflicts and inclusive terminology comments, diagnose perf test timeouts
  and root JUnit XML failures in base_report and
  test_test_junit_output.sh, reproduce and fix the Makefile.perf
  install-tests permissions bug, lower the mlock budget pr_debug()
  messages to pr_debug3(), audit and simplify the C harness by replacing C
  setup.sh/log-dir management with self-contained shell helpers, resolve
  the build_suites() leak-sanitizer TODO, fix Sashiko review findings
  (EXIT trap clobbering in test_adding_kernel.sh, per-script
  CURRENT_TEST_DIR isolation, perf_test__list() subtest matching,
  per-test-case needs_mlock, and shared last_suite_printed / mixed-suite
  ordering in builtin-test.c), and draft commit messages and this cover
  letter.
- Affected content: Patches 2, 11, and 16 were rebased and simplified from
  Red Hat's original patches; patches 1, 3-10, 12-15 and this cover letter
  were drafted with AI assistance. All patches were reviewed and signed
  off by Ian Rogers.
- Testing: Verified with make -C tools/perf (including shellcheck-tests),
  scripts/checkpatch.pl (0 errors, 0 style warnings), ASAN/LSAN
  (ASAN_OPTIONS=detect_leaks=1) across perf test list/requisites subtest
  filtering, parallel mixed-exclusive runs ("mmap interface tests" +
  base_report), single-suite base_report, filtered -S/-F, -r 2 repeats,
  and test_test_junit_output.sh (0 ASAN errors, 0 leaks), concurrent
  exported PERFSUITE_RUN_DIR isolation, EXIT/SIGTERM temp-dir cleanup
  tests, and a full root perf test run on v2 (all 5 mmap interface
  subtests, all 7 base_report subtests, all 5 base_probe subtests, and
  test_test_junit_output.sh passed in 0.6-22s with 0 timeouts and 0 leaked
  /tmp/perf_test_* directories; all 13 coresight subtests skipped cleanly
  on x86_64).

Ian Rogers (13):
  perf test: Use inclusive terminology in perftool-testsuite
  perf test: Use absolute paths in common/settings.sh
  perf test: Normalize non-zero return in print_overall_results()
  perf test: Narrow test filter in test_test_junit_output.sh
  perf test: Install shell/common/*.sh and base_report/*.txt
    non-executable
  perf test: Lower mlock budget skip messages to pr_debug3
  perf test: Match subtest descriptions in perf test list
  perf test: Track needs_mlock per test case
  perf test: Track last printed suite across test passes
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
 tools/perf/tests/builtin-test.c               | 184 +++++++---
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
 tools/perf/tests/tests-scripts.c              | 329 ++++++++++++++----
 tools/perf/tests/tests-scripts.h              |   2 +
 tools/perf/tests/tests.h                      |   8 +-
 26 files changed, 919 insertions(+), 451 deletions(-)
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

