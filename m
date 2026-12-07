Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612355;
	b=x3cI6C2c2KLu+A4UA/oFEWuzmskRGQBADDsbCtF5kdqFUyFmkIK0XhyuO4tGt26lvojz
	 gwwnhn8l0Hy1Gdu2DEu7O4OA0lMrCSL6v7RGchPCVccsc990uMfJjgnXLZDbese4p2nOR
	 RlBSJODpjo5xoIWT/VPIstxJGkGWS0AocztOlt1zM12GnVvuMdk8/Rjb7NwgzRLyzmkPL
	 SFZejqZfJWTlXEJSnMqkiKX+Yptf3uO3oT41WnlWc9vozgGkq9TTJtw0xuaD7c+WT9WcO
	 /0JmameeEUWr6Ik3HrthPX3QAUSiF94vwYAEb0aQrduR4sQJoxuCuWRduELQSHw/k+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3/I2aSS2AQCVcJnkzV+H+UrHuMmtXDOZ/6El1OZ379I=;
	b=5oPZsaNDQxX2Y6crH8eNjL5u2dSAij6NSWroz4Qzbl70157W4jrloewHC/z9A94Bc8iI
	 oJ0nS1hm8aV5xJBLs3Zcbrzs331nYmCUamOU2K2155Cc8eN3APE2a/6mRanxFoZApe2k5
	 4fEGwuZTgCqKKa/Ms9aXyL/UjUmHHbOIBCGbMX0I35qtjEKavryJUL4JQgXcrJK6qfX9N
	 glyBlto+LLXT5mrnOzDUwdr/F3zmCrvQr1SPaRUoOSKrJbmQI8ExjYIQgfay8bkr5BxDA
	 vRWx3oRDm8jZgn8V6CS+iLCh0PXdaKvEZkwoMAqq2vv6JXi+XZMe17otcBwTQ+bfmRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MjN5z8cA;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178CE606A335
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 02:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 178CE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MjN5z8cA
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so8095636eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 18:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612354; x=1797217154; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3/I2aSS2AQCVcJnkzV+H+UrHuMmtXDOZ/6El1OZ379I=;
        b=MjN5z8cASJth7HjDxmDhULZmPXggBcePSLVK3wsvFRjZ993JrabhUvA9vIJ1q6GjBg
         EGtkYM3qkXA02P9Kp8Tli4wVxhYgOxl/Tr0rL/zl8RjRDtPpCdHIqlSMuKoR4yF1htmp
         hZwuJiQJJ3zf3THtyj+yp0TtHi4DyA8cHASIepywhSeG7TyajcFqfrXw6o+iDLFMwkMj
         SmiKaSCaG6KuqxMj0C4R7ZgEVdxe4YIxi4HXfjv8KqlMxFg+501yXp8qz1P71eVcdf2x
         0Wc+Hx/2Edz3u+WKKpFn/ttLJ6/NsseN8FAAsykYrrqCoMgzjovmSqxnTO+ELls5Izuk
         Y+aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612354; x=1797217154;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/I2aSS2AQCVcJnkzV+H+UrHuMmtXDOZ/6El1OZ379I=;
        b=tSo9lJLiZsRsy2LhJTWZS2wykAuxAZzKMOUV0q4R7QikTE7XHs6RoumLchSudIYh4Y
         ZST7cjBNCp15ZD85Vvv4oLdwB9JetXOTj9yGfd2AcJmY8GEEdssvaS1ObLzXfKlQBlcQ
         wIfNJ6fMxiJkJj4SUZ/vNP0X1RWmWAn4hY7UMrFQcEw+7uBTWZa2OW01pQcLIQcJWKi8
         A/3jMKPtDZjrvpb2Ip9F9ej1cvh2b/1ZhuS5gb2EJYW6OFFmqBv6ieAitsKmStyVl1p2
         jOOjomRsWffOduEktBZRTHqfANQvWETtT80Rqm+GS6H+gaIa0TiYKBtBwZ4oZ4T7dpgZ
         3SKg==
X-Forwarded-Encrypted: i=1; AL+hErGHPp/qQ99zWUJDVNshJ8Wh76m5eVkxq6uuqbl02Ckb0ObdWe56vTJCTaGgReV6kVOjE8u0GI8r4N2sgqsuHqCn@vger.kernel.org
X-Gm-Message-State: APuU4Z/q+MfchOJ8Vz+LFcDcyNKJUwc/vVyQtZkmt3zrlU5Fvkcq1mxo
	HoKcFOWAVwVo1x6iAqUcfX3ZUCQB42O+rqs3oaozSSkKCDdECjQUgxQ/wQbsYZe5kjoW/2SS5es
	gEXxsVU8giw==
X-Received: from dyay16.prod.google.com ([2002:a05:693c:62d0:b0:387:429e:8e56])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6191:10b0:389:9b9e:15e2
 with SMTP id 5a478bee46e88-3899b9e19c4mr2077722eec.13.1796612353750; Sun, 06
 Dec 2026 18:59:13 -0800 (PST)
Date: Sun,  6 Dec 2026 18:58:06 -0800
In-Reply-To: <20261207025812.925633-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207025812.925633-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025812.925633-11-irogers@google.com>
Subject: [PATCH v2 10/16] perf test: Track last printed suite across test passes
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	Jakub Brnak <jbrnak@redhat.com>, Veronika Molnarova <vmolnaro@redhat.com>, 
	Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

finish_test() currently only prints a multi-case suite header when
curr_test_case =3D=3D 0. That worked by accident when suite__basic_mmap was
the only suite mixing parallel (subtest 0) and exclusive (subtests 1..4)
cases and sat first in pass 2, immediately following its own pass 1
output. When a second mixed-exclusive suite exists (or when filtering
skips subtest 0 in sequential/pass 2 mode, e.g. 'perf test -S "User
space counter"'), finish_test() omits the suite header so pass 2 subtests
appear underneath the previous suite's header. Similarly, -F/--dont-fork
omits multi-case suite headers altogether, and -r repeats duplicate the
header when curr_test_case =3D=3D 0.

Share last_suite_printed across finish_tests_parallel(), finish_test(),
and dont_fork within __cmd_test() so a multi-case suite header is always
printed whenever output switches to that suite, and never duplicated when
pass 2 continues the same suite immediately after pass 1.

Also order suites in build_suites() into three groups =E2=80=94 purely para=
llel,
mixed parallel/exclusive, and purely exclusive =E2=80=94 so mixed suites st=
ay
together at the pass 1 / pass 2 boundary instead of jumping over all
purely exclusive suites between passes.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/tests/builtin-test.c | 65 +++++++++++++++++++++++----------
 1 file changed, 45 insertions(+), 20 deletions(-)

diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-tes=
t.c
index d5ca6c8a770b..d084b0e3f1ef 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -1180,7 +1180,7 @@ static int reap_child_test(struct child_test *child)
 }
=20
 static void finish_test(struct child_test **child_tests, int running_test,=
 int child_test_num,
-		int width)
+		int width, int *last_suite_printed)
 {
 	struct child_test *child_test =3D child_tests[running_test];
 	struct test_suite *t;
@@ -1205,9 +1205,10 @@ static void finish_test(struct child_test **child_te=
sts, int running_test, int c
 	 * For test suites with subtests, display the suite name ahead of the
 	 * sub test names.
 	 */
-	if (test_suite__num_test_cases(t) > 1 && curr_test_case =3D=3D 0)
+	if (test_suite__num_test_cases(t) > 1 && *last_suite_printed !=3D curr_su=
ite)
 		pr_info("%3d: %-*.*s:\n", curr_suite + 1, width, width,
 			test_description(t, -1));
+	*last_suite_printed =3D curr_suite;
=20
 	/*
 	 * Busy loop reading from the child's stdout/stderr that are set to be
@@ -1419,7 +1420,8 @@ static void handle_child_pipe_activity(struct child_t=
est *child, short revents)
 	}
 }
=20
-static int finish_tests_parallel(struct child_test **child_tests, size_t n=
um_tests, int width)
+static int finish_tests_parallel(struct child_test **child_tests, size_t n=
um_tests, int width,
+				 int *last_suite_printed)
 {
 	size_t next_to_print =3D 0;
 	struct pollfd *pfds;
@@ -1427,7 +1429,6 @@ static int finish_tests_parallel(struct child_test **=
child_tests, size_t num_tes
 	size_t num_pfds =3D 0;
 	int last_running =3D -1;
 	size_t i;
-	int last_suite_printed =3D -1;
 	sigset_t set, oldset;
=20
 	width =3D get_max_desc_width(width);
@@ -1505,13 +1506,13 @@ static int finish_tests_parallel(struct child_test =
**child_tests, size_t num_tes
=20
 			if (next_child) {
 				if (test_suite__num_test_cases(next_child->test) > 1 &&
-				    last_suite_printed !=3D next_child->suite_num) {
+				    *last_suite_printed !=3D next_child->suite_num) {
 					pr_info("%3d: %-*.*s:\n",
 						next_child->suite_num + 1,
 						width, width,
 						test_description(
 							next_child->test, -1));
-					last_suite_printed =3D next_child->suite_num;
+					*last_suite_printed =3D next_child->suite_num;
 				}
 				print_test_result(next_child->test, next_child->suite_num,
 						  next_child->test_case_num, TEST_RUNNING, width,
@@ -1571,12 +1572,12 @@ static int finish_tests_parallel(struct child_test =
**child_tests, size_t num_tes
 			}
=20
 			if (test_suite__num_test_cases(child->test) > 1 &&
-			    last_suite_printed !=3D child->suite_num) {
+			    *last_suite_printed !=3D child->suite_num) {
 				pr_info("%3d: %-*.*s:\n", child->suite_num + 1,
 					width, width,
 					test_description(child->test, -1));
-				last_suite_printed =3D child->suite_num;
 			}
+			*last_suite_printed =3D child->suite_num;
=20
 			if (verbose > 1) {
 				if (test_suite__num_test_cases(child->test) > 1) {
@@ -1619,7 +1620,7 @@ static int finish_tests_parallel(struct child_test **=
child_tests, size_t num_tes
 }
=20
 static int start_test(struct test_suite *test, int curr_suite, int curr_te=
st_case,
-		struct child_test **child, int width, int pass)
+		struct child_test **child, int width, int pass, int *last_suite_printed)
 {
 	int err;
=20
@@ -1629,6 +1630,15 @@ static int start_test(struct test_suite *test, int c=
urr_suite, int curr_test_cas
 			struct timespec start_time, end_time;
 			double elapsed;
=20
+			if (test_suite__num_test_cases(test) > 1 &&
+			    *last_suite_printed !=3D curr_suite) {
+				int hdr_width =3D get_max_desc_width(width);
+
+				pr_info("%3d: %-*.*s:\n", curr_suite + 1,
+					hdr_width, hdr_width,
+					test_description(test, -1));
+			}
+			*last_suite_printed =3D curr_suite;
 			clock_gettime(CLOCK_MONOTONIC, &start_time);
 			pr_debug("--- start ---\n");
 			err =3D test_function(test, curr_test_case)(test, curr_test_case);
@@ -1682,7 +1692,8 @@ static int start_test(struct test_suite *test, int cu=
rr_suite, int curr_test_cas
 	 */
 	setpgid((*child)->process.pid, (*child)->process.pid);
 	if (sequential || pass =3D=3D 2) {
-		finish_test(child, /*running_test=3D*/0, /*child_test_num=3D*/1, width);
+		finish_test(child, /*running_test=3D*/0, /*child_test_num=3D*/1,
+			    width, last_suite_printed);
 		return 0;
 	}
 	return 0;
@@ -1815,6 +1826,7 @@ static int __cmd_test(struct test_suite **suites, int=
 argc, const char *argv[],
 	static int width =3D 0;
 	struct timespec suite_start_time;
 	time_t suite_start_realtime;
+	int last_suite_printed;
 	int err =3D 0;
=20
 	clock_gettime(CLOCK_MONOTONIC, &suite_start_time);
@@ -1868,6 +1880,8 @@ static int __cmd_test(struct test_suite **suites, int=
 argc, const char *argv[],
 	 * runs the exclusive tests sequentially. In other modes all tests are
 	 * run in pass 1.
 	 */
+	last_suite_printed =3D -1;
+
 	for (int pass =3D 1; pass <=3D 2; pass++) {
 		int child_test_num =3D 0;
 		int curr_suite =3D 0;
@@ -1913,6 +1927,7 @@ static int __cmd_test(struct test_suite **suites, int=
 argc, const char *argv[],
 						append_junit_testcase(desc, desc, TEST_SKIP,
 								      "user override", NULL, 0.0);
 					}
+					last_suite_printed =3D -1;
 				}
 				continue;
 			}
@@ -1925,7 +1940,7 @@ static int __cmd_test(struct test_suite **suites, int=
 argc, const char *argv[],
 						continue;
 					err =3D start_test(*t, curr_suite, curr_test_case,
 							 &child_tests[child_test_num++],
-							 width, pass);
+							 width, pass, &last_suite_printed);
 					if (err)
 						goto err_out;
 				}
@@ -1933,7 +1948,8 @@ static int __cmd_test(struct test_suite **suites, int=
 argc, const char *argv[],
 		}
 		if (!sequential) {
 			/* Parallel mode starts tests but doesn't finish them. Do that now. */
-			err =3D finish_tests_parallel(child_tests, num_tests, width);
+			err =3D finish_tests_parallel(child_tests, num_tests, width,
+						    &last_suite_printed);
 			if (err)
 				goto err_out;
 		}
@@ -1942,9 +1958,11 @@ static int __cmd_test(struct test_suite **suites, in=
t argc, const char *argv[],
 	signal(SIGINT, SIG_DFL);
 	signal(SIGTERM, SIG_DFL);
 	if (err) {
+		int err_last_suite =3D -1;
+
 		pr_err("Internal test harness failure. Completing any started tests:\n:"=
);
 		for (size_t x =3D 0; x < num_tests; x++)
-			finish_test(child_tests, x, num_tests, width);
+			finish_test(child_tests, x, num_tests, width, &err_last_suite);
 	}
 	print_tests_summary(&suite_start_time, suite_start_realtime);
 	free(global_pfds);
@@ -2264,18 +2282,25 @@ static struct test_suite **build_suites(void)
 	if (!result)
 		return NULL;
=20
-	for (int pass =3D 1; pass <=3D 2; pass++) {
+	/*
+	 * Order suites as: purely parallel, mixed (both parallel and
+	 * exclusive subtests), and purely exclusive. This keeps suite
+	 * numbering aligned with pass 1 (parallel) and pass 2 (exclusive).
+	 */
+	for (int pass =3D 1; pass <=3D 3; pass++) {
 		for_each_suite(t) {
-			bool exclusive =3D false;
+			bool has_parallel =3D false, has_exclusive =3D false;
 			int curr_test_case;
=20
 			test_suite__for_each_test_case(t, curr_test_case) {
-				if (test_exclusive(t, curr_test_case)) {
-					exclusive =3D true;
-					break;
-				}
+				if (test_exclusive(t, curr_test_case))
+					has_exclusive =3D true;
+				else
+					has_parallel =3D true;
 			}
-			if ((!exclusive && pass =3D=3D 1) || (exclusive && pass =3D=3D 2))
+			if ((pass =3D=3D 1 && !has_exclusive) ||
+			    (pass =3D=3D 2 && has_parallel && has_exclusive) ||
+			    (pass =3D=3D 3 && !has_parallel && has_exclusive))
 				result[n++] =3D t;
 		}
 	}
--=20
2.56.1.915.g69d5ec7298-goog

