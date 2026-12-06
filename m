Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584914;
	b=wgSc7yvY1wcquM4FgF/NfHGeuTtrpAfYCdp1G0IBLO6+diE3uJheOrJHWU4sIXLPp8yu
	 tix4YcAPTt+iUNTd4aS+82YMIGbnjUJllBtU1QgGHw+ZjKIvylUOC7vFiBzwMDLYSHuPc
	 +j6y4yu9kt/zdyRje1QDj8bReUPdb2OWOoxhTU6yN7GKy6fyavSmOK8Yw4JERJ6HaA1j3
	 Gwr9IsoVkHxpZKhDhCeqkC2z0MeTwKwXEAgzxOrZmq0X9W+zAmLUDu2Y46nPj7BhJzAWB
	 MvHyGdzVnHqRN77hzGI79dbpYKJmlafrRgeWhHskjJKiEl5IF+yIKVkfWTqdaDLpqLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EEdIqducd2dt+Nn6ozzECFaN5lZwSDV3svG7YneOJ+k=;
	b=u/ePJOdrgU9if6Po+W7KFShaBYDs1qBYCquUHKeMDMnsI1Bi1g17GsSUzG1xkX8HLNi/
	 dQ3f84Uc8ECdSvv8gtdWyeayS6UcJYB+Mv33J9PJTtC2hhXBZHGOmDnFVRiKX56G+fXIy
	 YbOEE7/5Wy7JMvd8Shr1NzfF/KHAa4iPyFdi8xMMSvfP2kaK/pgcOiTTCPScXjamBJQk+
	 0RpnifJ2Oj8nCG5ZYPMJTM6KnOORJFgwUMhSkNWdFILPFtM+aDHmGFdTKoh0gRkQJxtwL
	 zXa33DXKAZflaCuBRlXUIAtJlwWFTewi/2cAJHQfy30xxo2Gy9ufwp6bc4NQMpuoGDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nrIpWarO;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383D0606A33E
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 383D0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nrIpWarO
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso4516724eec.1
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 11:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796584913; x=1797189713; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EEdIqducd2dt+Nn6ozzECFaN5lZwSDV3svG7YneOJ+k=;
        b=nrIpWarO08msoTe1uW2xMRrrPzq+o9xKfdT5XeFiR4t/t287T5k6gpQO1mHCUKQZH/
         KfQHcbDeJ3AjFpX1sKm35WL5qOLWDfFsvJBxX9M1viwgy27QcCgv8+QK1M2Hz7ixMg2c
         FteqI448q/3Vwi6gsOz8ybNNsNGzzgpYKUro16h/IWzIngYnmD8O0dDsvt2nyfjWMp1t
         Dwpps8uepGcAjsf0JEVgpEib+crQ4pGghaEqi5XRSrR+sUwP6kdcZbN6C8CiLvmSIFvO
         2Q7zhiIAVdjszFFVVUEKflhzr074Aw5vABlVauqil+e3soL72K6Czt41Afu26RxrSUCg
         nt3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796584913; x=1797189713;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EEdIqducd2dt+Nn6ozzECFaN5lZwSDV3svG7YneOJ+k=;
        b=1kRbiwiImeLd5JUY+l4dVH8JhdwHIaQKGXvI4Bzm66Tg75d4yn86bOmr4I9SjDjCf4
         AqNBMrMoReFaFUz4G5CLfTReqTZ7PeSuma16bqzO+VMgeyNxL+ibqLkalIOdRV7dhACY
         aFyoGTfSj/054YBMtKpgrJ6AC7OlVsuIvoffowQSoL4V9Pujgm4/oAkvPAtY5dxC8a8L
         r/rJajwlRLfcGORA+09Mc2m8sWNAJAuEr5mRXDars3cGNPAj6LraxIR7IeH8ri5YGBZb
         hqbartnCCQ7YxOTufmTpwv0WjeLPHFbKXdjOd0eHGYjEzqnmDrN6WC8XzyRq8rF4Rcji
         Nxxw==
X-Forwarded-Encrypted: i=1; AL+hErGfRp/gDPNc0iJlqhU4gHh6L2DhTs4jQLhGPOQVvWSTKBPhJ+EcCV8owOyppWGdZE40GcfJUG5XrWMyWAQguZDR@vger.kernel.org
X-Gm-Message-State: AB4q+uEll2YOMoKQL/2JVRsihJMetfM1Yga0M2Cu0AbcZxkBPP8vJTq8
	X1os+swcuMcFLnyc9xzTxKPlhC7EMtyb58gJKooBwuOtqHx40kAYAQdYkplYyUD0qeD2p3KKDSz
	ZbrCM+LgGHA==
X-Received: from dybsi14.prod.google.com ([2002:a05:7301:488e:b0:386:cb22:2e5e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:92d:b0:386:b827:de97
 with SMTP id 5a478bee46e88-3875215c56cmr9097394eec.34.1796584912975; Sun, 06
 Dec 2026 11:21:52 -0800 (PST)
Date: Sun,  6 Dec 2026 11:21:10 -0800
In-Reply-To: <20261206192116.139444-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206192116.139444-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206192116.139444-9-irogers@google.com>
Subject: [PATCH 08/13] perf tests: Create a structure for shell tests
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jakub Brnak <jbrnak@redhat.com>, 
	Veronika Molnarova <vmolnaro@redhat.com>, Michael Petlan <mpetlan@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Jakub Brnak <jbrnak@redhat.com>

The general structure of test suites with test cases has been implemented
for C tests for some time, while shell tests were just all put into a list
without any possible structuring.

Provide the same possibility of test suite structure for shell tests. A
suite is created for each subdirectory located in the 'perf/tests/shell'
directory that contains at least one executable test script. All deeper
levels of subdirectories are merged into the top-level suite. When a
subdirectory contains multiple test scripts, the suite name defaults to
the subdirectory name; when it contains a single test script, the suite
name matches the script's description just as for standalone scripts.

Execute shell scripts via run_command() rather than system() so paths
containing spaces or shell metacharacters are handled safely, bounds-check
readlink() path construction, avoid following symlinks in
is_directory_fd(), and document the shell test structure in
tests-scripts.c and perf-test(1).

The new structure of the shell tests for 'perf test list':
    190: coresight
    190.1: CoreSight abort entry and exit
    190.2: CoreSight synthesized callchain
    ...

Signed-off-by: Michael Petlan <mpetlan@redhat.com>
Co-developed-by: Veronika Molnarova <vmolnaro@redhat.com>
Signed-off-by: Veronika Molnarova <vmolnaro@redhat.com>
Signed-off-by: Jakub Brnak <jbrnak@redhat.com>
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/Documentation/perf-test.txt |  15 ++
 tools/perf/tests/tests-scripts.c       | 312 ++++++++++++++++++++-----
 2 files changed, 266 insertions(+), 61 deletions(-)

diff --git a/tools/perf/Documentation/perf-test.txt b/tools/perf/Documentation/perf-test.txt
index b5ad77873807..d64bca6ab18f 100644
--- a/tools/perf/Documentation/perf-test.txt
+++ b/tools/perf/Documentation/perf-test.txt
@@ -127,3 +127,18 @@ OPTIONS
 	Perf test sends 'enable' and 'disable' commands through ctl-fifo to
 	control event recording. If 'ack-fifo' is provided, the workload runner
 	waits for an 'ack' response after each command.
+
+SHELL TESTS
+-----------
+Shell test scripts live under 'tools/perf/tests/shell/' and must be executable
+files with a '.sh' extension. The first non-shebang, non-SPDX comment line in a
+script provides its test description. Scripts exit with 0 for pass, 2 for skip,
+or any other non-zero status for fail.
+
+Scripts placed directly in 'tools/perf/tests/shell/' form single-case test
+suites. A subdirectory containing at least one executable '.sh' test script
+forms a test suite whose test cases are all executable '.sh' scripts inside
+that subdirectory (including deeper nested subdirectories). When a subdirectory
+contains multiple test scripts, the suite name defaults to the subdirectory
+name; when it contains a single test script, the suite name defaults to that
+script's description.
diff --git a/tools/perf/tests/tests-scripts.c b/tools/perf/tests/tests-scripts.c
index a86b5289f09b..7d2cddbb97fd 100644
--- a/tools/perf/tests/tests-scripts.c
+++ b/tools/perf/tests/tests-scripts.c
@@ -1,7 +1,42 @@
 /* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Shell test suite infrastructure for perf test.
+ *
+ * Shell tests live under tools/perf/tests/shell/. The framework supports two
+ * layouts:
+ *
+ * 1) Standalone scripts: A .sh file placed directly in the shell/ directory
+ *    becomes a test suite with a single test case. The suite name is taken
+ *    from the script's description comment.
+ *    Example: shell/record.sh -> "perf record tests"
+ *
+ * 2) Subdirectory suites: A subdirectory under shell/ containing .sh test
+ *    scripts becomes a test suite. All scripts in the subdirectory (and deeper
+ *    levels) are merged into one suite. When a subdirectory has multiple test
+ *    cases, the suite name defaults to the directory name; when it has a
+ *    single test case, the suite name matches that test case's description.
+ *    Example: shell/coresight/ -> suite "coresight" with N test cases
+ *
+ * Script conventions:
+ *    - Scripts must have a .sh extension and be executable.
+ *    - Scripts must start with a #! shebang (typically #!/bin/bash).
+ *    - The first non-shebang, non-SPDX comment line (after leading # and
+ *      whitespace are stripped) is the description shown by 'perf test list'.
+ *    - Appending requisites in parentheses at the end of the description
+ *      (e.g. "(exclusive)" or "(no_mlock)") controls scheduling and resource
+ *      accounting; see shell_test__requisites().
+ *    - Exit code 0 = pass, 2 = skip, anything else = fail.
+ *
+ * Helper libraries:
+ *    shell/common/  - Shared initialization (init.sh), settings (settings.sh),
+ *                     pattern matching helpers, and result reporting functions.
+ *    shell/lib/     - Reusable shell and Python helpers for specific features
+ *                     (coresight, probes, stat output parsing, etc.).
+ */
 #include <dirent.h>
 #include <errno.h>
 #include <fcntl.h>
+#include <limits.h>
 #include <stdio.h>
 #include <linux/ctype.h>
 #include <linux/kernel.h>
@@ -13,7 +48,7 @@
 #include <unistd.h>
 #include <subcmd/exec-cmd.h>
 #include <subcmd/parse-options.h>
-#include <sys/wait.h>
+#include <subcmd/run-command.h>
 #include <sys/stat.h>
 #include <api/io.h>
 #include "builtin.h"
@@ -164,20 +199,74 @@ static char *strdup_check(const char *str)
 	return newstr;
 }
 
-static int shell_test__run(struct test_suite *test, int subtest __maybe_unused)
+/* Check if dirent entry is a directory using file descriptor, handling DT_UNKNOWN case */
+static bool is_directory_fd(int dir_fd, struct dirent *ent)
+{
+	struct stat st;
+
+	if (ent->d_type == DT_DIR)
+		return true;
+
+	if (ent->d_type != DT_UNKNOWN)
+		return false;
+
+	/* Stat without following symlinks to match d_type behavior */
+	if (fstatat(dir_fd, ent->d_name, &st, AT_SYMLINK_NOFOLLOW) != 0)
+		return false;
+
+	return S_ISDIR(st.st_mode);
+}
+
+/* Free the whole structure of test_suite with its test_cases */
+static void free_suite(struct test_suite *suite)
+{
+	if (!suite)
+		return;
+
+	if (suite->test_cases) {
+		int num = 0;
+
+		while (suite->test_cases[num].name) { /* Last case has name set to NULL */
+			free((void *)suite->test_cases[num].name);
+			free((void *)suite->test_cases[num].desc);
+			num++;
+		}
+		free(suite->test_cases);
+	}
+	free((void *)suite->desc);
+	free(suite);
+}
+
+static int run_shell_script(const char *file)
+{
+	const char *argv[3];
+	struct child_process cmd = {
+		.argv = argv,
+	};
+
+	argv[0] = file;
+	argv[1] = verbose ? "-v" : NULL;
+	argv[2] = NULL;
+
+	return run_command(&cmd);
+}
+
+static int shell_test__run(struct test_suite *test, int subtest)
 {
-	const char *file = test->priv;
+	const char *file;
 	int err;
-	char *cmd = NULL;
 
-	if (asprintf(&cmd, "%s%s", file, verbose ? " -v" : "") < 0)
-		return TEST_FAIL;
-	err = system(cmd);
-	free(cmd);
+	/* Get absolute file path */
+	if (subtest >= 0)
+		file = test->test_cases[subtest].name;
+	else	/* Single test case */
+		file = test->test_cases[0].name;
+
+	err = run_shell_script(file);
 	if (!err)
 		return TEST_OK;
 
-	return WEXITSTATUS(err) == 2 ? TEST_SKIP : TEST_FAIL;
+	return err == -2 ? TEST_SKIP : TEST_FAIL;
 }
 
 /*
@@ -253,64 +342,88 @@ static void shell_test__requisites(char *desc, bool *exclusive, bool *needs_mloc
 		*needs_mlock = true;
 }
 
-static void append_script(int dir_fd, const char *name, char *desc,
-			  struct test_suite ***result,
-			  size_t *result_sz)
+static struct test_suite *alloc_test_suite(void)
+{
+	struct test_suite *test_suite = zalloc(sizeof(*test_suite));
+
+	if (!test_suite)
+		pr_err("Out of memory while building script test suite list\n");
+	return test_suite;
+}
+
+static void append_suite(struct test_suite ***result,
+			 size_t *result_sz, struct test_suite *test_suite)
+{
+	struct test_suite **result_tmp;
+
+	/*
+	 * Realloc is good enough, though we could realloc by chunks, not that
+	 * anyone will ever measure performance here.
+	 */
+	result_tmp = realloc(*result, (*result_sz + 1) * sizeof(*result_tmp));
+	if (result_tmp == NULL) {
+		pr_err("Out of memory while building script test suite list\n");
+		free_suite(test_suite);
+		return;
+	}
+
+	/* Add file to end and NULL terminate the struct array */
+	*result = result_tmp;
+	(*result)[*result_sz] = test_suite;
+	(*result_sz)++;
+}
+
+static void append_script_to_suite(int dir_fd, const char *name, char *desc,
+				   struct test_suite *test_suite, size_t *tc_count)
 {
-	char filename[PATH_MAX], link[128];
-	struct test_suite *test_suite, **result_tmp;
+	char file_name[PATH_MAX], link[128];
 	struct test_case *tests;
 	ssize_t len;
+	size_t name_len = strlen(name);
 	/* Shell tests run perf, that maps ring buffers, so they need the budget. */
 	bool exclusive = false, needs_mlock = true;
 
-	snprintf(link, sizeof(link), "/proc/%d/fd/%d", getpid(), dir_fd);
-	len = readlink(link, filename, sizeof(filename) - 1);
-	if (len < 0 || (size_t)len > sizeof(filename) - strlen(name) - 2) {
-		pr_err("Failed to readlink %s or path too long", link);
+	if (!test_suite) {
+		free(desc);
 		return;
 	}
-	filename[len++] = '/';
-	strcpy(&filename[len], name);
 
-	tests = calloc(2, sizeof(*tests));
-	if (!tests) {
-		pr_err("Out of memory while building script test suite list\n");
+	/* Get path to the test script */
+	snprintf(link, sizeof(link), "/proc/%d/fd/%d", getpid(), dir_fd);
+	len = readlink(link, file_name, sizeof(file_name) - 1);
+	if (len < 0 || name_len >= sizeof(file_name) - 1 ||
+	    (size_t)len > sizeof(file_name) - name_len - 2) {
+		pr_err("Failed to readlink %s or path too long\n", link);
+		free(desc);
 		return;
 	}
-	tests[0].name = strdup_check(name);
-	shell_test__requisites(desc, &exclusive, &needs_mlock);
-	tests[0].exclusive = exclusive;
-	tests[0].desc = strdup_check(desc);
-	tests[0].run_case = shell_test__run;
-	test_suite = zalloc(sizeof(*test_suite));
-	if (!test_suite) {
+	file_name[len++] = '/';
+	strcpy(&file_name[len], name);
+
+	/* Requires an empty test case at the end */
+	tests = realloc(test_suite->test_cases, (*tc_count + 2) * sizeof(*tests));
+	if (!tests) {
 		pr_err("Out of memory while building script test suite list\n");
-		free(tests);
+		free(desc);
 		return;
 	}
-	test_suite->desc = desc;
 	test_suite->test_cases = tests;
-	test_suite->priv = strdup_check(filename);
-	test_suite->needs_mlock = needs_mlock;
-	/* Realloc is good enough, though we could realloc by chunks, not that
-	 * anyone will ever measure performance here */
-	result_tmp = realloc(*result, (*result_sz + 1) * sizeof(*result_tmp));
-	if (result_tmp == NULL) {
-		pr_err("Out of memory while building script test suite list\n");
-		free(tests);
-		free(test_suite);
-		return;
-	}
-	/* Add file to end and NULL terminate the struct array */
-	*result = result_tmp;
-	(*result)[*result_sz] = test_suite;
-	(*result_sz)++;
+
+	memset(&tests[*tc_count], 0, 2 * sizeof(*tests));
+	shell_test__requisites(desc, &exclusive, &needs_mlock);
+	tests[*tc_count].name = strdup_check(file_name);
+	tests[*tc_count].exclusive = exclusive;
+	tests[*tc_count].desc = desc;
+	tests[*tc_count].run_case = shell_test__run;
+	if (needs_mlock)
+		test_suite->needs_mlock = true;
+
+	(*tc_count)++;
 }
 
-static void append_scripts_in_dir(int dir_fd,
-				  struct test_suite ***result,
-				  size_t *result_sz)
+static void append_scripts_in_subdir(int dir_fd,
+				     struct test_suite *suite,
+				     size_t *tc_count)
 {
 	struct dirent **entlist;
 	struct dirent *ent;
@@ -329,22 +442,99 @@ static void append_scripts_in_dir(int dir_fd,
 			char *desc = shell_test__description(dir_fd, ent->d_name);
 
 			if (desc) /* It has a desc line - valid script */
-				append_script(dir_fd, ent->d_name, desc, result, result_sz);
+				append_script_to_suite(dir_fd, ent->d_name, desc, suite, tc_count);
 			continue;
 		}
-		if (ent->d_type != DT_DIR) {
-			struct stat st;
-
-			if (ent->d_type != DT_UNKNOWN)
-				continue;
-			fstatat(dir_fd, ent->d_name, &st, 0);
-			if (!S_ISDIR(st.st_mode))
-				continue;
+
+		if (!is_directory_fd(dir_fd, ent))
+			continue;
+
+		fd = openat(dir_fd, ent->d_name, O_PATH);
+		if (fd < 0)
+			continue;
+
+		/* Recurse into the dir */
+		append_scripts_in_subdir(fd, suite, tc_count);
+		close(fd);
+	}
+	for (i = 0; i < n_dirs; i++) /* Clean up */
+		zfree(&entlist[i]);
+	free(entlist);
+}
+
+static void append_suites_in_dir(int dir_fd,
+				 struct test_suite ***result,
+				 size_t *result_sz)
+{
+	struct dirent **entlist;
+	struct dirent *ent;
+	int n_dirs, i;
+
+	/* List files, sorted by alpha */
+	n_dirs = scandirat(dir_fd, ".", &entlist, NULL, alphasort);
+	if (n_dirs == -1)
+		return;
+	for (i = 0; i < n_dirs && (ent = entlist[i]); i++) {
+		int fd;
+		struct test_suite *test_suite;
+		size_t cases_count = 0;
+
+		if (ent->d_name[0] == '.')
+			continue; /* Skip hidden files */
+		if (is_test_script(dir_fd, ent->d_name)) { /* It's a test */
+			char *desc = shell_test__description(dir_fd, ent->d_name);
+
+			if (desc) { /* It has a desc line - valid script */
+				/* Create a test suite with a single test case */
+				test_suite = alloc_test_suite();
+				if (!test_suite) {
+					free(desc);
+					continue;
+				}
+				append_script_to_suite(dir_fd, ent->d_name, desc,
+						       test_suite, &cases_count);
+
+				if (cases_count) {
+					test_suite->desc = strdup_check(
+							test_suite->test_cases[0].desc);
+					append_suite(result, result_sz, test_suite);
+				} else { /* Wasn't able to create the test case */
+					free_suite(test_suite);
+				}
+			}
+			continue;
 		}
+
+		if (!is_directory_fd(dir_fd, ent))
+			continue;
+
 		if (strncmp(ent->d_name, "base_", 5) == 0)
 			continue; /* Skip scripts that have a separate driver. */
+
+		/* Scan subdir for test cases */
 		fd = openat(dir_fd, ent->d_name, O_PATH);
-		append_scripts_in_dir(fd, result, result_sz);
+		if (fd < 0)
+			continue;
+		test_suite = alloc_test_suite();
+		if (!test_suite) {
+			close(fd);
+			continue;
+		}
+
+		append_scripts_in_subdir(fd, test_suite, &cases_count);
+		if (cases_count == 0) {
+			free_suite(test_suite);
+			close(fd);
+			continue;
+		}
+
+		/* Match single-case suite name to its test case description */
+		if (cases_count == 1)
+			test_suite->desc = strdup_check(test_suite->test_cases[0].desc);
+		else
+			test_suite->desc = strdup_check(ent->d_name);
+
+		append_suite(result, result_sz, test_suite);
 		close(fd);
 	}
 	for (i = 0; i < n_dirs; i++) /* Clean up */
@@ -363,7 +553,7 @@ struct test_suite **create_script_test_suites(void)
 	 * length array.
 	 */
 	if (dir_fd >= 0)
-		append_scripts_in_dir(dir_fd, &result, &result_sz);
+		append_suites_in_dir(dir_fd, &result, &result_sz);
 
 	result_tmp = realloc(result, (result_sz + 1) * sizeof(*result_tmp));
 	if (result_tmp == NULL) {
-- 
2.56.1.915.g69d5ec7298-goog

