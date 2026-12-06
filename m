Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597260;
	b=xD9kz8S6iwiNpnYjCALuiQrNN04kOyQEI4363PcFcmusVXbUmebqxEb8uahlGDFpzUwK
	 iEiN+gQvPu4wYyERAWvMb5HzUAOWhrOreTYYPb1/YVuebKr7FytX+6SNi+78OfrZIc4me
	 pW9+ivoWokXSw8dztl9dgvxavKQ4AFdf9ZFjTG9OjlFVHZP6JFokwgzTKOfPC7oP01ojk
	 114o5clKHGTZllcSSdE5vI1/yfFHPBPWUOCsC4AyScnSh0o1f0IzLMC8AdhP/mwP7/b/g
	 e0KmFHki3TGuStu7zpwl+vYaTt5owNHp1oL0rai6Faq6GC+gtSoRQEW47XX9+Vjh+kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C+bTk61E2t14EkxgE14H3qPXm2klqWSanj7I7OEn0go=;
	b=3x339tg9vHKq4b2E0aEnKOOuBog513AeA0HJRaZaVDDz0IWdUV0Qq5me4sc7leyd87FZ
	 bQiZ5GgseVg7VsCED3SSSbXvaMPEnSUlhHrfyvooOm3TcZx0jNnzk9WzsrkEUL3ExrCcr
	 xjMLMOtimMr0JSVYzo4+euQoHJtVUBwmIvC3pzhyc0q+pdI6E//t6K3V03SKiJy3Oj7hh
	 dA7OxsMMtrezUGoQuNCfN2/Zgxxvtcb2frYxmoUctb4Qmv/u+CPWw/UIyPm/TacepldME
	 25PB3m5Pq+cNK5QsNeGW/TRCRVP+v6gSfrlS03BQzxy3oejhINC/V2HA6n5GXX61tlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnCaJl5i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB352606A6B0;
	Sun,  6 Dec 2026 22:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnCaJl5i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14D0E1F00A1B;
	Sun,  6 Dec 2026 22:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597260;
	bh=C+bTk61E2t14EkxgE14H3qPXm2klqWSanj7I7OEn0go=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lnCaJl5i4zbKFUb1RKoxNHJ53s9+0VdMT9HZ9x0BQ3sz8qExHXp2Nr0nOndxnG/PP
	 JA+ArCqjI2KR9wEGKXuBwbLfGxaWxjYB8zz8gylRbuLzhL8EG0x7aRd21JT9VcCMTp
	 aFnDi/vRxiN6v2uJfrOWJZ1J6Q97XDK+4eD1xOh1uvsAcZrQXAAq5TmvW9651G28U2
	 nZey7BxnVg0gPvEJ/LgwsTfx6kkEfZn/fR9PWreM+Bcv0sLF+XQzxFjycrJdQfHpRE
	 p6Z6A4AhOvwhCScf5kXn9nb/rz47aHan80SioJld6hA93EvK7lgk3r9gFsv0Lgq8YV
	 VKKodZ/5AGIuQ==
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
Subject: [PATCH v1 14/21] perf test: Add tests for multiple binary types in DSO data cache
Date: Sun,  6 Dec 2026 14:47:24 -0800
Message-ID: <20261206224731.3306351-15-namhyung@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261206224731.3306351-1-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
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

Add subtests to suite__dso_data verifying:
- Separate file sizes, file descriptors, data caches, and error
  statuses per binary type on the same DSO.
- Calling dso__data_close() closes all open binary types on the DSO.
- Hitting the fd limit closes all associated file descriptors for the
  oldest DSO and allows reopening them afterwards.

Signed-off-by: Namhyung Kim <namhyung@kernel.org>
---
 tools/perf/tests/dso-data.c | 327 +++++++++++++++++++++++++++++++++++-
 1 file changed, 326 insertions(+), 1 deletion(-)

diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
index 5f1f379abc144255..fd449d09d50c759b 100644
--- a/tools/perf/tests/dso-data.c
+++ b/tools/perf/tests/dso-data.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <dirent.h>
+#include <errno.h>
 #include <stdlib.h>
 #include <linux/kernel.h>
 #include <linux/types.h>
@@ -13,6 +14,7 @@
 #include "dsos.h"
 #include "machine.h"
 #include "symbol.h"
+#include "symbol_conf.h"
 #include "tests.h"
 #include "debug.h"
 
@@ -262,7 +264,7 @@ static int test__dso_data_cache(struct test_suite *test __maybe_unused, int subt
 {
 	struct machine machine;
 	long nr_end, nr = open_files_cnt();
-	int dso_cnt, limit, i, fd;
+	int dso_cnt = 0, limit, i, fd;
 
 	/* Rest the internal dso open counter limit. */
 	reset_fd_limit();
@@ -413,10 +415,333 @@ static int test__dso_data_reopen(struct test_suite *test __maybe_unused, int sub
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
+	struct dso *dso;
+	long nr_end, nr = open_files_cnt();
+	size_t bin_size = TEST_FILE_SIZE;
+	size_t dbg_size = TEST_FILE_SIZE / 2;
+	int fd1 = -1, fd2 = -1;
+	u8 buf[32];
+	ssize_t n;
+	int ret = TEST_FAIL;
+
+	if (!mkdtemp(symfs)) {
+		perror("mkdtemp failed");
+		return TEST_FAIL;
+	}
+
+	memset(&machine, 0, sizeof(machine));
+	dsos__init(&machine.dsos);
+
+	if (create_symfs_dirs(symfs))
+		goto out_cleanup;
+
+	scnprintf(bin_path, sizeof(bin_path), "%s/bin/multi_test", symfs);
+	scnprintf(dbg_path, sizeof(dbg_path), "%s/usr/lib/debug/bin/multi_test.debug", symfs);
+
+	if (write_test_file(bin_path, bin_size, 1) ||
+	    write_test_file(dbg_path, dbg_size, 100))
+		goto out_cleanup;
+
+	symbol_conf.symfs = symfs;
+
+	dso = dso__new("/bin/multi_test");
+	TEST_ASSERT_VAL("Failed to get dso", dso);
+	dso__set_binary_type(dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO);
+	dso__set_bintype_searched(dso);
+	TEST_ASSERT_VAL("Failed to add dso", !dsos__add(&machine.dsos, dso));
+
+	/* Check separate sizes per binary type. */
+	TEST_ASSERT_VAL("Wrong binary size",
+			dso__data_size(dso, &machine, DSO_BINARY_TYPE__SYSTEM_PATH_DSO) ==
+			(off_t)bin_size);
+	TEST_ASSERT_VAL("Wrong debuginfo size",
+			dso__data_size(dso, &machine, DSO_BINARY_TYPE__FEDORA_DEBUGINFO) ==
+			(off_t)dbg_size);
+
+	/* Check separate fds per binary type. */
+	TEST_ASSERT_VAL("Failed to get binary fd",
+			dso__data_get_fd(dso, &machine,
+					 DSO_BINARY_TYPE__SYSTEM_PATH_DSO, &fd1));
+	dso__data_put_fd(dso);
+	TEST_ASSERT_VAL("Failed to get debuginfo fd",
+			dso__data_get_fd(dso, &machine,
+					 DSO_BINARY_TYPE__FEDORA_DEBUGINFO, &fd2));
+	dso__data_put_fd(dso);
+	TEST_ASSERT_VAL("Expected distinct fds", fd1 >= 0 && fd2 >= 0 && fd1 != fd2);
+	TEST_ASSERT_VAL("Binary type should be open",
+			dso__data_is_open(dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
+	TEST_ASSERT_VAL("Debuginfo type should be open",
+			dso__data_is_open(dso, DSO_BINARY_TYPE__FEDORA_DEBUGINFO));
+
+	/* Read and cache distinct data at the same offset for each type. */
+	for (int iter = 0; iter < 2; iter++) {
+		n = dso__data_read_offset(dso, &machine, DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
+					  0, buf, sizeof(buf));
+		TEST_ASSERT_VAL("Wrong binary read size", n == sizeof(buf));
+		for (size_t i = 0; i < sizeof(buf); i++)
+			TEST_ASSERT_VAL("Wrong binary data", buf[i] == (u8)((i + 1) % 251));
+
+		n = dso__data_read_offset(dso, &machine, DSO_BINARY_TYPE__FEDORA_DEBUGINFO,
+					  0, buf, sizeof(buf));
+		TEST_ASSERT_VAL("Wrong debuginfo read size", n == sizeof(buf));
+		for (size_t i = 0; i < sizeof(buf); i++)
+			TEST_ASSERT_VAL("Wrong debuginfo data", buf[i] == (u8)((i + 100) % 251));
+	}
+
+	/* Error on one binary type must not affect other types on the same DSO. */
+	n = dso__data_read_offset(dso, &machine, DSO_BINARY_TYPE__UBUNTU_DEBUGINFO,
+				  0, buf, sizeof(buf));
+	TEST_ASSERT_VAL("Missing type should fail", n < 0);
+	TEST_ASSERT_VAL("Missing type should have error status",
+			dso__data_status(dso, DSO_BINARY_TYPE__UBUNTU_DEBUGINFO) ==
+			DSO_DATA_STATUS_ERROR);
+	TEST_ASSERT_VAL("Binary type status should remain OK",
+			dso__data_status(dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO) ==
+			DSO_DATA_STATUS_OK);
+	TEST_ASSERT_VAL("Debuginfo type status should remain OK",
+			dso__data_status(dso, DSO_BINARY_TYPE__FEDORA_DEBUGINFO) ==
+			DSO_DATA_STATUS_OK);
+
+	/* Closing the DSO closes all open binary types. */
+	dso__data_close(dso);
+	TEST_ASSERT_VAL("Debuginfo type should be closed",
+			!dso__data_is_open(dso, DSO_BINARY_TYPE__FEDORA_DEBUGINFO));
+	TEST_ASSERT_VAL("Binary type should be closed",
+			!dso__data_is_open(dso, DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
+
+	dso__put(dso);
+	ret = TEST_OK;
+
+out_cleanup:
+	symbol_conf.symfs = saved_symfs;
+	dsos__exit(&machine.dsos);
+	unlink(bin_path);
+	unlink(dbg_path);
+	remove_symfs_dirs(symfs);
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
+	TEST_ASSERT_VAL("failed to open binary type on dsos[0]",
+			dso__data_get_fd(machine.dsos.dsos[0], &machine,
+					 DSO_BINARY_TYPE__SYSTEM_PATH_DSO, &fd));
+	dso__data_put_fd(machine.dsos.dsos[0]);
+	TEST_ASSERT_VAL("failed to open debuginfo type on dsos[0]",
+			dso__data_get_fd(machine.dsos.dsos[0], &machine,
+					 DSO_BINARY_TYPE__FEDORA_DEBUGINFO, &fd));
+	dso__data_put_fd(machine.dsos.dsos[0]);
+
+	/* Open 1 fd each on dsos[1..dso_cnt-3], reaching dso_cnt - 1 open fds total. */
+	for (i = 1; i < dso_cnt - 2; i++) {
+		fd = dso__data_fd(machine.dsos.dsos[i], &machine);
+		TEST_ASSERT_VAL("failed to get fd", fd > 0);
+	}
+
+	TEST_ASSERT_VAL("dsos[0] binary should be open",
+			dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
+	TEST_ASSERT_VAL("dsos[0] debuginfo should be open",
+			dso__data_is_open(machine.dsos.dsos[0], DSO_BINARY_TYPE__FEDORA_DEBUGINFO));
+
+	/* Opening 1 more DSO hits fd_limit and must close BOTH fds on dsos[0]. */
+	fd = dso__data_fd(machine.dsos.dsos[dso_cnt - 2], &machine);
+	TEST_ASSERT_VAL("failed to get fd", fd > 0);
+
+	TEST_ASSERT_VAL("failed to close dsos[0] binary",
+			!dso__data_is_open(machine.dsos.dsos[0],
+					   DSO_BINARY_TYPE__SYSTEM_PATH_DSO));
+	TEST_ASSERT_VAL("failed to close dsos[0] debuginfo",
+			!dso__data_is_open(machine.dsos.dsos[0],
+					   DSO_BINARY_TYPE__FEDORA_DEBUGINFO));
+
+	/* Reopening both types on dsos[0] must work cleanly. */
+	{
+		u8 buf[16];
+
+		TEST_ASSERT_VAL("failed to reread dsos[0] binary",
+				dso__data_read_offset(machine.dsos.dsos[0], &machine,
+						      DSO_BINARY_TYPE__SYSTEM_PATH_DSO,
+						      0, buf, sizeof(buf)) == sizeof(buf));
+		TEST_ASSERT_VAL("wrong reopened binary data", buf[0] == 0);
+		TEST_ASSERT_VAL("failed to reread dsos[0] debuginfo",
+				dso__data_read_offset(machine.dsos.dsos[0], &machine,
+						      DSO_BINARY_TYPE__FEDORA_DEBUGINFO,
+						      0, buf, sizeof(buf)) == sizeof(buf));
+		TEST_ASSERT_VAL("wrong reopened debuginfo data", buf[0] == 50);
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
+
+	nr_end = open_files_cnt();
+	pr_debug("nr start %ld, nr stop %ld\n", nr, nr_end);
+	TEST_ASSERT_VAL("failed leaking files", nr == nr_end);
+	return ret;
+}
+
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
2.56.1.987.g2ec0ab4260-goog

