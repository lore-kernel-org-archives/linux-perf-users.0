Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800198;
	b=tArGY+uHn9a9EV+ySs2zEbg+D94JaOdlyJX5zIyGHb+ZApMads4+cGHRyPHDXI46J305
	 ed/htHBQPXBrf5+geh2QPmN0a5W8EMsei8Y8GEZijMciWKOVQ9xqk1bU1ocDJE048L3AH
	 qI9ctv+7DisHhGUKvV8Wwg/sCL8KwXEMdKogEb9C2nTdvIXvSIomgInesjEKmGc7ku0GG
	 GaUpnltRqi7yRAVl4zz8Mx3EnWKALY8iuMJ9ssQbMFrPXmZsHemytc9NMJNHZUKlEEEHq
	 TOLFajGWqhkGRPtVdIPQ8b52fM8n8mD/oj+bQZi4JDMYXyb2ialRIIok855U1IdB72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800198;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qk+vMDOiDKlqMt/T+Q/H0RjCr7c2OB3+Da8Iv73e3fg=;
	b=NHu/Xfuaqer8BHdFTzgYlLJeXZwvsE3r6EIN94fAgt97PGM2KXvibH7uZxL5HKMYDYNr
	 +uRD8iHLqljM/7RFXZIQV7vR3xS2c2afnFtDSb2jMKGYfNoR2wQ2BJgzy75ZvYQR+xohW
	 i2G3pv02GdxH+yv6i9pgFsculSf0sW1hssE8ro3JSMvmF0pAnlXP0b3hHHE9hPrCKeJbB
	 bG0MDTeXKux3NhQpdscsbFcFr+Tt2fn/c6c4r3w8RaITZIvXV14mZeptsf+71npy2gHBe
	 /98K6e7FOYUVQTqXfZQcjfQipstInSBOmAI/TZ84x4n6uzcfZThj5vOvvopuXSZYP0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMT1aMXF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEEB606A31D;
	Wed,  9 Dec 2026 07:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMT1aMXF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90161F00A14;
	Wed,  9 Dec 2026 07:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800197;
	bh=qk+vMDOiDKlqMt/T+Q/H0RjCr7c2OB3+Da8Iv73e3fg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WMT1aMXFU5GeR25UPnFU/9SFS/RU+U49PelAvYsbWne4qVTPsvyvTG1WEoKJdX1Z+
	 XJZv1Lp1Vh4bktHc5XIkwoGKp28dakXzxBIdY6AXNTcg1ODzmcrlEYo7+4cytyVMsD
	 +mfCy1iFiiuZPT2H1fHI3eZvKj/nduAWrCLERFFY6IbLJmG8njLVWbuiMEt3AgcIhU
	 bXxXfy76o87lg01MjsSBYTdnTsR6VM8tofzbw0PmrBzmazajzwIInQkU05bsL+PzHy
	 FMA2YFJDoSYQwzhmXk7ICIA8y7WnS82flmFH7aPyP07nB0NN+DzXqFMV7yrtIJ+apR
	 qNNpOr3bKmvJA==
Date: Tue, 8 Dec 2026 23:09:55 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
	Jakub Brnak <jbrnak@redhat.com>,
	Veronika Molnarova <vmolnaro@redhat.com>,
	Michael Petlan <mpetlan@redhat.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/16] perf test: Structure shell test suites and
 remove perftool-testsuite drivers
Message-ID: <axj-w89xvqxgqaXB@google.com>
References: <20261207025812.925633-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207025812.925633-1-irogers@google.com>

Hi Ian,

On Sun, Dec 06, 2026 at 06:57:56PM -0800, Ian Rogers wrote:
> This series picks up, fixes, and simplifies Red Hat's stalled series
> structuring shell test subdirectories into multi-case perf test suites so
> the perftool-testsuite probe and report tests can be executed directly
> without monolithic wrapper drivers:
> 
>   v1 (Ian Rogers):
>   https://lore.kernel.org/linux-perf-users/20261206192116.139444-1-irogers@google.com/
> 
>   Original v7 (Jakub Brnak):
>   https://lore.kernel.org/linux-perf-users/20260416111419.385010-1-jbrnak@redhat.com/
> 
>   Original v2 (Veronika Molnarova):
>   https://lore.kernel.org/linux-perf-users/20250113182605.130719-1-vmolnaro@redhat.com/
> 
>   Original v4 inclusive terminology feedback:
>   https://lore.kernel.org/linux-perf-users/CAP-5=fWyq9_Dvgz+X1+=e28yBG7wX4LKOf34AXrEBt=5o7tMdA@mail.gmail.com/
> 
> Changes in v2
> -------------
> Addresses the three Sashiko AI review findings on v1 (patches 8 and 13):
> - Patch 8 (new): Update perf_test__list() to match filter arguments
>   against subtest descriptions when the suite description does not match,
>   so 'perf test list' and 'perf test requisites' stay consistent with
>   execution after grouping shell subdirectories (e.g.,
>   'perf test list "abort entry"' and 'perf test requisites "Latency
>   profiling"').
> - Patch 9 (new) & Patch 11: Track needs_mlock per struct test_case (while
>   preserving suite-level needs_mlock as a shorthand for existing C suites)
>   instead of ORing per-script needs_mlock onto test_suite->needs_mlock, so
>   (no_mlock) waivers on sibling scripts in a subdirectory are honored.
> - Patch 10 (new): Track last_suite_printed across finish_tests_parallel(),
>   finish_test(), and -F/--dont-fork instead of printing suite headers only
>   on curr_test_case == 0, and order build_suites() into purely parallel,
>   mixed, and purely exclusive buckets. This preserves parallel execution
>   for non-exclusive subtests in mixed suites (mmap interface tests and
>   base_report) while preventing orphaned pass-2 subtests, missing headers
>   on filtered -S/-F runs, and duplicated headers when pass 2 continues the
>   same suite or repeats with -r.
> 
> Simplifications compared to Red Hat's v7
> ----------------------------------------
> Red Hat's v7 series reimplemented perftool-testsuite's external runner
> conventions inside perf's C test harness (~350 lines of C across
> builtin-test.c, tests-scripts.{c,h}, and tests.h for a setup.sh state
> machine, TEST_SETUP_FAIL/TEST_SETUP_SKIP return codes, global
> shell_log_dirs[] tracking with signal masking around mkdtemp()/rm_rf(),
> and hardcoded PERFSUITE_RUN_DIR/PERFTEST_KEEP_LOGS handling). That forced
> all subtests of a setup.sh suite to run sequentially (exclusive = true),
> coupled subtest 1's timeout to setup.sh, created unused temporary log
> directories for coresight/, and left scripts unable to run standalone.
> 
> This series keeps only the clean, general-purpose subdirectory-to-suite
> grouping in tests-scripts.c (along with replacing system() with
> run_command(), bounds-checking readlink(), symlink-safe directory checks,
> matching single-script subdirectories to their script description, and
> freeing dynamically allocated script suites on exit to resolve the
> pre-existing static suites[] TODO in build_suites()).
> 
> The perftool-testsuite runtime needs are instead handled locally in shell,
> matching the rest of tools/perf/tests/shell/:
> - common/settings.sh auto-creates an isolated temporary directory with
>   mktemp -d when PERFSUITE_RUN_DIR is unset and removes it on
>   EXIT/INT/TERM unless PERFTEST_KEEP_LOGS=y (with
>   base_probe/test_adding_kernel.sh chaining _perftest_cleanup after
>   lib/probe_vfs_getname.sh's EXIT trap), and scopes CURRENT_TEST_DIR per
>   script invocation so concurrent subtests never race even when
>   PERFSUITE_RUN_DIR is exported.
> - base_probe/test_*.sh call a require_root() helper instead of relying on
>   a wrapper driver or setup.sh.
> - base_report/setup.sh is replaced by prepare_report_data() (recording
>   with -F 99 to avoid lost samples and CPU/IO overload) and
>   prepare_latency_data() helpers in common/init.sh, and test_basic.sh is
>   split into 7 standalone subtests. The five system-wide (-a) subtests
>   retain (exclusive) so they do not saturate CPUs during parallel pass 1,
>   while Latency profiling and Parallelism histogram run in parallel in
>   pass 1 and pass even as non-root.
> 
> Additional fixes and ordering
> -----------------------------
> Inclusive terminology and standalone fixes are placed first (patches 1-10)
> for easy cherry-picking and to avoid regressions or non-inclusive terms in
> later patches:
> 1. Replace whitelist/blacklist naming with allowlist/denylist in
>    perftool-testsuite (keeping kernel debugfs/tool ABI strings intact).
> 2. Fix relative path for stderr-allowlist.txt in base_report/test_basic.sh.
> 3. Anchor common/settings.sh parametrization paths to $DIR_PATH instead of
>    the caller's current working directory.
> 4. Normalize non-zero returns in print_overall_results() to 1 so a failure
>    count of 2 does not collide with TEST_SKIP (2) or wrap modulo 256.
> 5. Narrow test_test_junit_output.sh from bare "util" to explicit unit
>    test names ("time utils", "String replacement", "BLAKE2s hash") so
>    "Show CPU utilization" is not accidentally matched under (no_mlock).
> 6. Install tests/shell/common/*.sh and tests/shell/base_report/*.txt with
>    -m 644 in Makefile.perf so installed perf test list does not list
>    init.sh, patterns.sh ("Number"), and settings.sh as runnable tests.
> 7. Lower the "Not taking turns using the perf mlock budget" messages in
>    builtin-test.c from pr_debug() to pr_debug3() to keep -v output clean.
> 8. Match subtest descriptions in perf_test__list() so 'perf test list' and
>    'perf test requisites' stay consistent with test execution.
> 9. Track needs_mlock per struct test_case so multi-case suites preserve
>    per-script (no_mlock) waivers.
> 10. Share last_suite_printed across test passes and order mixed suites at
>     the pass-1 / pass-2 boundary in build_suites().
> 11-12. Group shell subdirectories into test suites and free dynamically
>     allocated script suites on exit (resolving the build_suites() TODO).
> 13-16. Auto-create temp run directories in common/settings.sh, make
>     base_probe and base_report self-contained, split base_report into 7
>     component subtests (avoiding 120s timeouts on large vmlinux debuginfo),
>     and remove the perftool-testsuite_{probe,report}.sh wrapper drivers.
> 
> AI Coding Assistant Disclosure
> ------------------------------
> Per Documentation/process/coding-assistants.rst and
> Documentation/process/generated-content.rst:
> - Tools used: Gemini-based AI coding assistant (Jetski), Sashiko automated
>   patch review, scripts/checkpatch.pl, shellcheck, and
>   AddressSanitizer/LeakSanitizer (EXTRA_CFLAGS="-fsanitize=address").
> - Summary of prompts and assistance: The assistant was prompted to fetch
>   Red Hat's v7 and v2 series, earlier review feedback, and v1 Sashiko
>   reviews from lore via NNTP, rebase onto perf-tools-next, resolve
>   conflicts and inclusive terminology comments, diagnose perf test timeouts
>   and root JUnit XML failures in base_report and
>   test_test_junit_output.sh, reproduce and fix the Makefile.perf
>   install-tests permissions bug, lower the mlock budget pr_debug()
>   messages to pr_debug3(), audit and simplify the C harness by replacing C
>   setup.sh/log-dir management with self-contained shell helpers, resolve
>   the build_suites() leak-sanitizer TODO, fix Sashiko review findings
>   (EXIT trap clobbering in test_adding_kernel.sh, per-script
>   CURRENT_TEST_DIR isolation, perf_test__list() subtest matching,
>   per-test-case needs_mlock, and shared last_suite_printed / mixed-suite
>   ordering in builtin-test.c), and draft commit messages and this cover
>   letter.
> - Affected content: Patches 2, 11, and 16 were rebased and simplified from
>   Red Hat's original patches; patches 1, 3-10, 12-15 and this cover letter
>   were drafted with AI assistance. All patches were reviewed and signed
>   off by Ian Rogers.
> - Testing: Verified with make -C tools/perf (including shellcheck-tests),
>   scripts/checkpatch.pl (0 errors, 0 style warnings), ASAN/LSAN
>   (ASAN_OPTIONS=detect_leaks=1) across perf test list/requisites subtest
>   filtering, parallel mixed-exclusive runs ("mmap interface tests" +
>   base_report), single-suite base_report, filtered -S/-F, -r 2 repeats,
>   and test_test_junit_output.sh (0 ASAN errors, 0 leaks), concurrent
>   exported PERFSUITE_RUN_DIR isolation, EXIT/SIGTERM temp-dir cleanup
>   tests, and a full root perf test run on v2 (all 5 mmap interface
>   subtests, all 7 base_report subtests, all 5 base_probe subtests, and
>   test_test_junit_output.sh passed in 0.6-22s with 0 timeouts and 0 leaked
>   /tmp/perf_test_* directories; all 13 coresight subtests skipped cleanly
>   on x86_64).
> 
> Ian Rogers (13):
>   perf test: Use inclusive terminology in perftool-testsuite
>   perf test: Use absolute paths in common/settings.sh
>   perf test: Normalize non-zero return in print_overall_results()
>   perf test: Narrow test filter in test_test_junit_output.sh
>   perf test: Install shell/common/*.sh and base_report/*.txt
>     non-executable
>   perf test: Lower mlock budget skip messages to pr_debug3
>   perf test: Match subtest descriptions in perf test list
>   perf test: Track needs_mlock per test case
>   perf test: Track last printed suite across test passes
>   perf test: Free dynamically allocated script test suites on exit
>   perf test: Auto-create temporary run directory in common/settings.sh
>   perf test: Check root privileges in base_probe test scripts
>   perf test: Split base_report into self-contained component subtests
> 
> Jakub Brnak (3):
>   perf test: Fix relative path for 'stderr-allowlist.txt'
>   perf tests: Create a structure for shell tests
>   perf test: Remove perftool-testsuite drivers

Nice, now I can see it has subtests.

  $ sudo perf test -S base_probe
  202: base_probe                                                           :
  202.1: perf_probe :: Reject denylisted probes                             : Ok
  202.2: perf_probe :: Add probes, list and remove them                     : Ok
  202.3: perf_probe :: Basic perf probe functionality                       : Ok
  202.4: perf_probe :: Reject invalid options                               : Ok
  202.5: perf_probe :: Check patterns for line semantics                    : Ok
  
  === Test Summary ===
  Passed main tests : 0
  Passed subtests   : 5
  Skipped tests     : 0
  Timed out tests   : 0
  Failed tests      : 0

Thanks,
Namhyung

