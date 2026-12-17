Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549434;
	b=NfJb/JZyCbhB+5u11hRALJEhzYDlqXHcuXSS0hYH2K8gtLA62CGNSK/UpxElSDvLEr42
	 uYrctwmy9uZfe+oXrJYx5L+bflq8mRn0AjQOMZmAPNuZAxTsbizY4oNkVCpaM7oYHZ81/
	 PxIQuW1JgErp6LOs6Z+Bljch/sDist64Lp5C8RtJDjiuqADGGYU8UABSEtmNKQNtd5+vV
	 C7zGUT07JBQpjHvH00AVcEQr3p3j/jbU/bisVy4OWneZ2XPO1QQcCpYrOopxPFXxZzHww
	 mUmYZLbYMBsurRk/SKL1gC2QonE3zgECFeNztP0QSDPGVZB/1QJaD3bA2E9sdxpjUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E5FvIbmLQ9bl1rsfIlr/25rQDXFkQtdTLJGT/9ze2Mg=;
	b=OAgscfG6zwblJ1npmBNQN/uaHAp9i0T0KXmVTdQ3AZsNuus9UEPz3IAM5lzHH2Btj5Tm
	 EFjrb7vBWsm/A735CfKT8NZKfl6NFMLmkyjUeETKMgYJtOUW1W+zL/NCTYlIi4tlsnYm1
	 cv5C8//ZRtp+fWu5ty2KHYX6pIn9mVpNKWDkH02kFnnDntJvqpzPqjaRwe8jmcTwJt0AJ
	 UtwNz5oM3oFps12Kmr7vYMbxN81uP4Pxnoi1Awnugtf28+GYL57N2SuJvmSFzxadAH/lV
	 3dvvbkyfyBHb/LXGdgq0KkIbsUj4PhzS13F+3eQozzD9GS9y+nGWqu3I0Op1XnFxZ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1QEvaLe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC26606A6AB;
	Thu, 17 Dec 2026 23:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1QEvaLe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B01E91F000DB;
	Thu, 17 Dec 2026 23:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549434;
	bh=E5FvIbmLQ9bl1rsfIlr/25rQDXFkQtdTLJGT/9ze2Mg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R1QEvaLeQL16RIe5jFt17hKHeGymqjyWp2tumAof8tFlMmTath5tna9heha++0sMG
	 gfPEiWIFL12WAYBgamMGF+C3bOuZTOtvtezwo+LROsgIct2h+XqYzJyfqEPf8uvsdz
	 pO5cmFx9ntl3d0tJYrubrh9L6b1BASqlHC19byfLt7QXq2ETeCxfPTioD7tSx2wawV
	 iR3z0Sg38OX/7u00CIt7wzhl9JM8gQTOua2M76QUqEkeF6A8wuxMDdjsSOKBsE4ozx
	 WTPzKg5Qb0/XY76b2adDTfqqM79lg3IPxvToLcp4ERZfU0yA0gBVxtfXZZZgppH52l
	 BLHY5neIpjtPw==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: [PATCH v8 09/19] perf test: Add tests for multiple binary types in DSO data cache
Date: Thu, 17 Dec 2026 15:16:53 -0800
Message-ID: <20261217231703.1736290-10-namhyung@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261217231703.1736290-1-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add unit tests in tests/dso-data.c verifying that a single DSO can
maintain separate file sizes, file descriptors, data caches, and error
statuses per binary type, that dso__data_close() closes all open binary
types, and that evicting a DSO at the open file descriptor limit closes
and reopens all associated binary types cleanly.

Tested-by: Alireza Haghdoost <haghdoost@uber.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/dso-data.c | 437 +++++++++++++++++++++++++++++++++++-
 1 file changed, 435 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
index 5f1f379abc144255..e454f2d06bfa02c7 100644
--- a/tools/perf/tests/dso-data.c
+++ b/tools/perf/tests/dso-data.c
@@ -1,11 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <dirent.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
 #include <linux/kernel.h>
 #include <linux/types.h>
 #include <sys/stat.h>
-#include <fcntl.h>
-#include <string.h>
 #include <sys/time.h>
 #include <sys/resource.h>
 #include <api/fs/fs.h>
@@ -13,6 +17,7 @@
 #include "dsos.h"
 #include "machine.h"
 #include "symbol.h"
+#include "symbol_conf.h"
 #include "tests.h"
 #include "debug.h"
 
@@ -413,10 +418,438 @@ static int test__dso_data_reopen(struct test_suite *test __maybe_unused, int sub
 }
 
 
+static int write_test_file(const char *path, size_t size, u8 seed)
+{
+	u8 *buf;
+	int fd;
+	ssize_t n;
+
+	fd = open(path, O_WRONLY | O_CREAT | O_TRUNC, 0600);
+	if (fd < 0)
+		return -1;
+
+	buf = malloc(size);
+	if (!buf) {
+		close(fd);
+		return -1;
+	}
+
+	for (size_t i = 0; i < size; i++)
+		buf[i] = (u8)((i + seed) % 251);
+
+	n = write(fd, buf, size);
+	free(buf);
+	close(fd);
+	return n == (ssize_t)size ? 0 : -1;
+}
+
+static int create_symfs_dirs(const char *symfs)
+{
+	char path[PATH_MAX];
+	const char *const subdirs[] = {
+		"bin",
+		"usr",
+		"usr/lib",
+		"usr/lib/debug",
+		"usr/lib/debug/bin",
+	};
+
+	for (size_t i = 0; i < ARRAY_SIZE(subdirs); i++) {
+		scnprintf(path, sizeof(path), "%s/%s", symfs, subdirs[i]);
+		if (mkdir(path, 0700) && errno != EEXIST)
+			return -1;
+	}
+	return 0;
+}
+
+static void remove_symfs_dirs(const char *symfs)
+{
+	char path[PATH_MAX];
+	const char *const subdirs[] = {
+		"usr/lib/debug/bin",
+		"usr/lib/debug",
+		"usr/lib",
+		"usr",
+		"bin",
+	};
+
+	for (size_t i = 0; i < ARRAY_SIZE(subdirs); i++) {
+		scnprintf(path, sizeof(path), "%s/%s", symfs, subdirs[i]);
+		rmdir(path);
+	}
+	rmdir(symfs);
+}
+
+static int test__dso_data_multi_type(struct test_suite *test __maybe_unused,
+				     int subtest __maybe_unused)
+{
+	char symfs[] = "/tmp/perf-test-symfs-XXXXXX";
+	char bin_path[PATH_MAX], dbg_path[PATH_MAX];
+	const char *saved_symfs = symbol_conf.symfs;
+	struct machine machine;
+	struct rlimit saved_rlim;
+	struct dso *dso = NULL;
+	long nr_end, nr = open_files_cnt();
+	size_t bin_size = TEST_FILE_SIZE;
+	size_t dbg_size = TEST_FILE_SIZE / 2;
+	rlim_t min_lim;
+	bool rlim_changed = false;
+	int fd1 = -1, fd2 = -1;
+	u8 buf[32];
+	ssize_t n;
+	int ret = TEST_FAIL;
+
+	if (getrlimit(RLIMIT_NOFILE, &saved_rlim))
+		return TEST_FAIL;
+
+	if (!mkdtemp(symfs)) {
+		perror("mkdtemp failed");
+		return TEST_FAIL;
+	}
+
+	min_lim = (rlim_t)(nr + 4) * 2;
+	if (min_lim < 16)
+		min_lim = 16;
+	if (saved_rlim.rlim_cur != RLIM_INFINITY &&
+	    saved_rlim.rlim_cur < min_lim) {
+		struct rlimit rlim = saved_rlim;
+
+		rlim.rlim_cur = saved_rlim.rlim_max == RLIM_INFINITY ||
+				saved_rlim.rlim_max > min_lim ?
+				min_lim : saved_rlim.rlim_max;
+		if (setrlimit(RLIMIT_NOFILE, &rlim)) {
+			rmdir(symfs);
+			return TEST_FAIL;
+		}
+		rlim_changed = true;
+	}
+
+	reset_fd_limit();
+	memset(&machine, 0, sizeof(machine));
+	dsos__init(&machine.dsos);
+
+	scnprintf(bin_path, sizeof(bin_path), "%s/bin/multi_test", symfs);
+	scnprintf(dbg_path, sizeof(dbg_path), "%s/usr/lib/debug/bin/multi_test.debug", symfs);
+
+	if (create_symfs_dirs(symfs))
+		goto out_cleanup;
+
+	if (write_test_file(bin_path, bin_size, 1) ||
+	    write_test_file(dbg_path, dbg_size, 100))
+		goto out_cleanup;
+
+	symbol_conf.symfs = symfs;
+
+	dso = dso__new("/bin/multi_test");
+	if (!dso) {
+		pr_debug("Failed to get dso\n");
+		goto out_cleanup;
+	}
+	dso__set_binary_type(dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO);
+	dso__set_bintype_searched(dso);
+	if (dsos__add(&machine.dsos, dso)) {
+		pr_debug("Failed to add dso\n");
+		goto out_cleanup;
+	}
+
+	/* Check separate sizes per binary type. */
+	if (dso__data_size(dso, &machine, DSO_BINARY_TYPE__SYSTEM_PATH_DSO) !=
+	    (off_t)bin_size) {
+		pr_debug("Wrong binary size\n");
+		goto out_cleanup;
+	}
+	if (dso__data_size(dso, &machine, DSO_BINARY_TYPE__FEDORA_DEBUGINFO) !=
+	    (off_t)dbg_size) {
+		pr_debug("Wrong debuginfo size\n");
+		goto out_cleanup;
+	}
+
+	/* Check separate fds per binary type. */
+	if (!dso__data_get_fd(dso, &machine,
+			      DSO_BINARY_TYPE__SYSTEM_PATH_DSO, &fd1)) {
+		pr_debug("Failed to get binary fd\n");
+		goto out_cleanup;
+	}
+	dso__data_put_fd(dso);
+	if (!dso__data_get_fd(dso, &machine,
+			      DSO_BINARY_TYPE__FEDORA_DEBUGINFO, &fd2)) {
+		pr_debug("Failed to get debuginfo fd\n");
+		goto out_cleanup;
+	}
+	dso__data_put_fd(dso);
+	if (fd1 < 0 || fd2 < 0 || fd1 == fd2) {
+		pr_debug("Expected distinct fds\n");
+		goto out_cleanup;
+	}
+	if (!dso__data_is_open(dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO)) {
+		pr_debug("Binary type should be open\n");
+		goto out_cleanup;
+	}
+	if (!dso__data_is_open(dso, DSO_BINARY_TYPE__FEDORA_DEBUGINFO)) {
+		pr_debug("Debuginfo type should be open\n");
+		goto out_cleanup;
+	}
+
+	/* Read and cache distinct data at the same offset for each type. */
+	for (int iter = 0; iter < 2; iter++) {
+		n = dso__data_read_offset(dso, &machine, DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
+					  0, buf, sizeof(buf));
+		if (n != sizeof(buf)) {
+			pr_debug("Wrong binary read size\n");
+			goto out_cleanup;
+		}
+		for (size_t i = 0; i < sizeof(buf); i++) {
+			if (buf[i] != (u8)((i + 1) % 251)) {
+				pr_debug("Wrong binary data\n");
+				goto out_cleanup;
+			}
+		}
+
+		n = dso__data_read_offset(dso, &machine, DSO_BINARY_TYPE__FEDORA_DEBUGINFO,
+					  0, buf, sizeof(buf));
+		if (n != sizeof(buf)) {
+			pr_debug("Wrong debuginfo read size\n");
+			goto out_cleanup;
+		}
+		for (size_t i = 0; i < sizeof(buf); i++) {
+			if (buf[i] != (u8)((i + 100) % 251)) {
+				pr_debug("Wrong debuginfo data\n");
+				goto out_cleanup;
+			}
+		}
+	}
+
+	/* Error on one binary type must not affect other types on the same DSO. */
+	n = dso__data_read_offset(dso, &machine, DSO_BINARY_TYPE__UBUNTU_DEBUGINFO,
+				  0, buf, sizeof(buf));
+	if (n >= 0) {
+		pr_debug("Missing type should fail\n");
+		goto out_cleanup;
+	}
+	if (dso__data_status(dso, DSO_BINARY_TYPE__UBUNTU_DEBUGINFO) !=
+	    DSO_DATA_STATUS_ERROR) {
+		pr_debug("Missing type should have error status\n");
+		goto out_cleanup;
+	}
+	if (dso__data_status(dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO) !=
+	    DSO_DATA_STATUS_OK) {
+		pr_debug("Binary type status should remain OK\n");
+		goto out_cleanup;
+	}
+	if (dso__data_status(dso, DSO_BINARY_TYPE__FEDORA_DEBUGINFO) !=
+	    DSO_DATA_STATUS_OK) {
+		pr_debug("Debuginfo type status should remain OK\n");
+		goto out_cleanup;
+	}
+
+	/* Closing the DSO closes all open binary types. */
+	dso__data_close(dso);
+	if (dso__data_is_open(dso, DSO_BINARY_TYPE__FEDORA_DEBUGINFO)) {
+		pr_debug("Debuginfo type should be closed\n");
+		goto out_cleanup;
+	}
+	if (dso__data_is_open(dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO)) {
+		pr_debug("Binary type should be closed\n");
+		goto out_cleanup;
+	}
+
+	ret = TEST_OK;
+
+out_cleanup:
+	if (dso) {
+		dso__data_close(dso);
+		dso__put(dso);
+	}
+	symbol_conf.symfs = saved_symfs;
+	dsos__exit(&machine.dsos);
+	unlink(bin_path);
+	unlink(dbg_path);
+	remove_symfs_dirs(symfs);
+	if (rlim_changed) {
+		setrlimit(RLIMIT_NOFILE, &saved_rlim);
+		reset_fd_limit();
+	}
+
+	nr_end = open_files_cnt();
+	pr_debug("nr start %ld, nr stop %ld\n", nr, nr_end);
+	TEST_ASSERT_VAL("failed leaking files", nr == nr_end);
+	return ret;
+}
+
+static int test__dso_data_multi_type_cache(struct test_suite *test __maybe_unused,
+					   int subtest __maybe_unused)
+	__context_unsafe(/* single-threaded test */)
+{
+	char symfs[] = "/tmp/perf-test-symfs-cache-XXXXXX";
+	const char *saved_symfs = symbol_conf.symfs;
+	struct rlimit saved_rlim;
+	struct machine machine;
+	long nr_end, nr = open_files_cnt();
+	int dso_cnt = 0, limit, i, fd;
+	char path[PATH_MAX];
+	int ret = TEST_FAIL;
+
+	if (getrlimit(RLIMIT_NOFILE, &saved_rlim))
+		return TEST_FAIL;
+
+	if (!mkdtemp(symfs)) {
+		perror("mkdtemp failed");
+		return TEST_FAIL;
+	}
+
+	reset_fd_limit();
+	memset(&machine, 0, sizeof(machine));
+	dsos__init(&machine.dsos);
+
+	if (create_symfs_dirs(symfs))
+		goto out_cleanup;
+
+	limit = nr * 4;
+	if (set_fd_limit(limit))
+		goto out_cleanup;
+
+	/* This is our internal dso open FDs limit (limit / 2). */
+	dso_cnt = limit / 2;
+	if (dso_cnt < 4)
+		goto out_cleanup;
+
+	symbol_conf.symfs = symfs;
+
+	for (i = 0; i < dso_cnt; i++) {
+		struct dso *dso;
+		char name[64];
+
+		scnprintf(name, sizeof(name), "/bin/dso_%d", i);
+		scnprintf(path, sizeof(path), "%s%s", symfs, name);
+		if (write_test_file(path, DSO__DATA_CACHE_SIZE, i))
+			goto out_cleanup;
+
+		if (i == 0) {
+			scnprintf(path, sizeof(path), "%s/usr/lib/debug%s.debug", symfs, name);
+			if (write_test_file(path, DSO__DATA_CACHE_SIZE, i + 50))
+				goto out_cleanup;
+		}
+
+		dso = dso__new(name);
+		if (!dso)
+			goto out_cleanup;
+		dso__set_binary_type(dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO);
+		dso__set_bintype_searched(dso);
+		if (dsos__add(&machine.dsos, dso)) {
+			dso__put(dso);
+			goto out_cleanup;
+		}
+		dso__put(dso);
+	}
+
+	/* Open two binary types on dsos[0] (uses 2 fds). */
+	if (!dso__data_get_fd(machine.dsos.dsos[0], &machine,
+			      DSO_BINARY_TYPE__SYSTEM_PATH_DSO, &fd)) {
+		pr_debug("failed to open binary type on dsos[0]\n");
+		goto out_cleanup;
+	}
+	dso__data_put_fd(machine.dsos.dsos[0]);
+	if (!dso__data_get_fd(machine.dsos.dsos[0], &machine,
+			      DSO_BINARY_TYPE__FEDORA_DEBUGINFO, &fd)) {
+		pr_debug("failed to open debuginfo type on dsos[0]\n");
+		goto out_cleanup;
+	}
+	dso__data_put_fd(machine.dsos.dsos[0]);
+
+	/* Open 1 fd each on dsos[1..dso_cnt-3], reaching dso_cnt - 1 open fds total. */
+	for (i = 1; i < dso_cnt - 2; i++) {
+		fd = dso__data_fd(machine.dsos.dsos[i], &machine);
+		if (fd <= 0) {
+			pr_debug("failed to get fd\n");
+			goto out_cleanup;
+		}
+	}
+
+	if (!dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__SYSTEM_PATH_DSO)) {
+		pr_debug("dsos[0] binary should be open\n");
+		goto out_cleanup;
+	}
+	if (!dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__FEDORA_DEBUGINFO)) {
+		pr_debug("dsos[0] debuginfo should be open\n");
+		goto out_cleanup;
+	}
+
+	/* Opening 1 more DSO hits fd_limit and must close BOTH fds on dsos[0]. */
+	fd = dso__data_fd(machine.dsos.dsos[dso_cnt - 2], &machine);
+	if (fd <= 0) {
+		pr_debug("failed to get fd\n");
+		goto out_cleanup;
+	}
+
+	if (dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__SYSTEM_PATH_DSO)) {
+		pr_debug("failed to close dsos[0] binary\n");
+		goto out_cleanup;
+	}
+	if (dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__FEDORA_DEBUGINFO)) {
+		pr_debug("failed to close dsos[0] debuginfo\n");
+		goto out_cleanup;
+	}
+
+	/* Reopening both types on dsos[0] must work cleanly. */
+	{
+		u8 buf[16];
+
+		if (dso__data_read_offset(machine.dsos.dsos[0], &machine,
+					  DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
+					  0, buf, sizeof(buf)) != sizeof(buf)) {
+			pr_debug("failed to reread dsos[0] binary\n");
+			goto out_cleanup;
+		}
+		if (buf[0] != 0) {
+			pr_debug("wrong reopened binary data\n");
+			goto out_cleanup;
+		}
+		if (dso__data_read_offset(machine.dsos.dsos[0], &machine,
+					  DSO_BINARY_TYPE__FEDORA_DEBUGINFO,
+					  0, buf, sizeof(buf)) != sizeof(buf)) {
+			pr_debug("failed to reread dsos[0] debuginfo\n");
+			goto out_cleanup;
+		}
+		if (buf[0] != 50) {
+			pr_debug("wrong reopened debuginfo data\n");
+			goto out_cleanup;
+		}
+	}
+
+	ret = TEST_OK;
+
+out_cleanup:
+	symbol_conf.symfs = saved_symfs;
+	down_write(&machine.dsos.lock);
+	for (unsigned int j = 0; j < machine.dsos.cnt; j++)
+		dso__data_close(machine.dsos.dsos[j]);
+	up_write(&machine.dsos.lock);
+	dsos__exit(&machine.dsos);
+
+	for (i = 0; i < dso_cnt; i++) {
+		scnprintf(path, sizeof(path), "%s/bin/dso_%d", symfs, i);
+		unlink(path);
+		if (i == 0) {
+			scnprintf(path, sizeof(path), "%s/usr/lib/debug/bin/dso_0.debug", symfs);
+			unlink(path);
+		}
+	}
+	remove_symfs_dirs(symfs);
+	setrlimit(RLIMIT_NOFILE, &saved_rlim);
+	reset_fd_limit();
+
+	nr_end = open_files_cnt();
+	pr_debug("nr start %ld, nr stop %ld\n", nr, nr_end);
+	TEST_ASSERT_VAL("failed leaking files", nr == nr_end);
+	return ret;
+}
+
 static struct test_case tests__dso_data[] = {
 	TEST_CASE("read", dso_data),
 	TEST_CASE("cache", dso_data_cache),
 	TEST_CASE("reopen", dso_data_reopen),
+	TEST_CASE("multiple binary types", dso_data_multi_type),
+	TEST_CASE("multiple binary types cache limit", dso_data_multi_type_cache),
 	{	.name = NULL, }
 };
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

