Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481737;
	b=jth/kX49Sd+ZKlosRMSxEoDEIJqt9GQA9+iQdnE8uUaZJ8gm4IsGMQP5/oaX/6J7EBSS
	 69aSeI+caqzNt3KHu11ZIF+cJcqafAUEzVia8CSBgxawdilPFkVYbEso5g3DZ98qXbWST
	 M7v2ss7SamuQdwLarelQQKbXrbalxxCfMaC6xYIRT17O6WucOzoYwzsXtjyNz+X1ebx9h
	 7Kie18PFRgiNPfkH+OgvLCwbg7jUn+l+WtD93dUsxb6SvnPjanvhrCxDBXKBSeEEoTNVv
	 S+2vDyaUdhpRCl4dYzx0UOI1rgzti3jUOB6vR8QjEIF6jWm7YdhkLaZkNcfd/tLrm/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cEfdQvwn2sJogPTsQF5JFga7ZPB4QttsN+wxqLA/Dp0=;
	b=kBh56O11YdGl3lHbEfJVhKHZ65V1tIFAgu2/jegJ/TWDZsplM+e5LeplFE7BXpi0Fe4i
	 9dnD+wiQKmAmQKKadiPal5tgfMXkQgQ1i0r5Nl7sMEvImd6s8OjVmedjsINsPb2RG2lBd
	 BkX2pjgAGthrGu27bgKnwOg7Tq1Fsg6nlgHfWYV+dgWkks9JcZy0yE6TcfP7e1HH2HGqX
	 U+sM55s867u/8+AFJr/yzplqb+dspxZ35/QhDWzOJp2eREsHOs1Ob2vJ8D+YWsGQLkwJh
	 0tHeGIrJtUa8FsYXrNLiiqzHPsHgbmS3mXzr7a2HukjoQELwBFz7JVODAlXfmDYMA0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baVhU+kT;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C45606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 04:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baVhU+kT
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso170445b3a.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 20:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797481736; x=1798086536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cEfdQvwn2sJogPTsQF5JFga7ZPB4QttsN+wxqLA/Dp0=;
        b=baVhU+kTT6kfgh+SIV6B0twmMWUc0WTqCO5s5+2psawmZkpEP7Gk5lSjg2Mx/o9swi
         WNw+UqbKYa1Qswck/Hw6NhCYrqptkGTJPlKKR9qQ1fwyQ6GhsMHg0t0QJteifkyj8RrA
         d5BiwiRegS0t7BKIBn27odMN5QLhS++qSaLz/9wVJQrF/vopDg1Py6qVF16n4aHbS0ct
         8MN35pk114XF0KddWPWpaImDybjsxB8aBqsm0mcV8RInRsfdG58PTc1NOXLBDTiaZRCq
         p1p6zVFxG5XhChfOoraCyDt6f0EY3LUa0Tn687i87ENgksW1PdiSJzSzddH1ZECpt4It
         2fOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797481736; x=1798086536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cEfdQvwn2sJogPTsQF5JFga7ZPB4QttsN+wxqLA/Dp0=;
        b=pxMUxu0npnCwHOjGY7guxwlmXUeD3sFZ2i44oPitu8liJhyKACbXx/n3sxBgtMEfEk
         qNUYfPyyx39nOfU46BNzJPZ9o4mCN2AbyeTWzDXh9S3rC6Ew9LU2BzV49VEFqGh4W/1Q
         KzfpAuGmWo5MnEe9SbvEo6xF0GZ/JBnHernS1YZz/nebiGlXpm78AWZf6Als0XaLOpWr
         APkymDtk1A6i0gcm0TrrOlDKaQKGckP6d0cOVlx6NGIZH4OU/dwZldXTHuAriT7l55Qb
         1tPEvZqE5hlnAm7JID/paSafzFTOE6OVOKkGNUF6PzQTfEfW9g/UYG7Wxz4pzGA4NHR1
         dGeQ==
X-Gm-Message-State: AB4q+uHGnzkOFK+hGQWf9Lk3Jc9+mJLwvOX1NY50AF4G/osGlDfgcL4s
	vuzWZmP9fgSkkYqQjuiTmGBQVno0W1d8k18vkuW8vJCwwg5zSOvv8H5G0I51Lg==
X-Gm-Gg: AZFdTZdqBLILcRJ/cvbYuU/wSvmKhpu+8HAkd0dLrkE9X+far3QZLI1ONbEXUcYKNc2
	Aitml4I8bHPXypM2gqp2/JjtVR0kyOfdP6rjKsljh8R9blYxNzU17tZc9GzQ8Sz21OSAD/jogYf
	rLb0jS/AhqjqKdmHzrqWt/AXvGiF0fbZoNoQUHdmgJuJ5m/TsHujmoLVe5J6J9pTRDh0HxFKnFL
	+BMvgT9b+0ksKASixTfm8OaJoAiZnoA/O4zyYzMfSJ6zUpfolqNis2bl7pFlDH/iWBwigdDwxMt
	xUtukoIECL/oabmpxBS5qjdtc4Vo2GNn1g2t/AtCrdEz7Ie3+rvSkSuXq2Y3d5LtGad1l73fDoT
	etG+Rjse1FNIEQy+zsXYaVL1dg16XD5Gx+7zEUbYRYbuVzqSo2Nt7uz9nO2T01kaGBrUzJ3R6r8
	QGvkdwh/cTkKUW4BENNwJIC8g1m59yqxS7Ue+7nBj05hmr52SoVKclqvMDwDoHxGNehaBXGzvQS
	SzwnFIgtkFg/lSkLk9fSFdLEg/ZEdnIpdWlaVdApt6TE2cmimNrcm3RTdVlWMxLNM2ZEobA4sdU
	oe+hBC2JALEsdynVjL/pSGGAO3PvGPaeWRb5w6FWyvI1xvH7P7TXSITVj5Vv6Q==
X-Received: by 2002:a05:6a00:1413:b0:8e0:d480:80a with SMTP id d2e1a72fcca58-8f2124b10f8mr276758b3a.28.1797481736272;
        Wed, 16 Dec 2026 20:28:56 -0800 (PST)
Received: from dong-hd.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703cd4sm6782317b3a.14.2026.12.16.20.28.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:28:55 -0800 (PST)
From: "dong.hd" <sakamotopika@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Subject: [PATCH v3 3/3] perf tests: Cover session reader mmap cleanup
Date: Thu, 17 Dec 2026 12:28:18 +0800
Message-ID: <20261217042818.923959-4-sakamotopika@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217042818.923959-1-sakamotopika@gmail.com>
References: <20261217042818.923959-1-sakamotopika@gmail.com>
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

Generate a regular perf.data file and a version 1 directory with two
shards. Include a dummy event attribute and the CPU count in the header.
For each input, exercise both a successful scan and a finished_init
callback returning -EIO after the readers have mapped their files.

Probe each input file with a temporary mapping and read its device and
inode from /proc/self/maps at the probe address. Drop the probe before
processing events, then use the same procfs identity to check for
leftover mappings before deleting the session. This avoids comparing
against a device number that stat may report differently on Btrfs or
OverlayFS. If the probe cannot be found, fail the test explicitly.

All four subtests detected the leak before the fix and passed after it
on ext4, Btrfs, and OverlayFS with xino disabled. The same results were
observed in a QEMU guest with /tmp symlinked to /scratch.

Signed-off-by: dong.hd <sakamotopika@gmail.com>
---
 tools/perf/tests/Build          |   1 +
 tools/perf/tests/builtin-test.c |   1 +
 tools/perf/tests/session-mmap.c | 217 ++++++++++++++++++++++++++++++
 tools/perf/tests/tests.h        |   1 +
 4 files changed, 220 insertions(+)
 create mode 100644 tools/perf/tests/session-mmap.c

diff --git a/tools/perf/tests/Build b/tools/perf/tests/Build
index 58858f3d2..aceaee1ab 100644
--- a/tools/perf/tests/Build
+++ b/tools/perf/tests/Build
@@ -38,6 +38,7 @@ perf-test-y += parse-no-sample-id-all.o
 perf-test-y += kmod-path.o
 perf-test-y += thread-map.o
 perf-test-y += topology.o
+perf-test-y += session-mmap.o
 perf-test-y += mem.o
 perf-test-y += cpumap.o
 perf-test-y += stat.o
diff --git a/tools/perf/tests/builtin-test.c b/tools/perf/tests/builtin-test.c
index 0b8897fd4..5c9732368 100644
--- a/tools/perf/tests/builtin-test.c
+++ b/tools/perf/tests/builtin-test.c
@@ -142,6 +142,7 @@ static struct test_suite *generic_tests[] = {
 	&suite__kmod_path__parse,
 	&suite__thread_map,
 	&suite__session_topology,
+	&suite__session_mmap,
 	&suite__thread_map_synthesize,
 	&suite__thread_map_remove,
 	&suite__cpu_map,
diff --git a/tools/perf/tests/session-mmap.c b/tools/perf/tests/session-mmap.c
new file mode 100644
index 000000000..dddc4f3d3
--- /dev/null
+++ b/tools/perf/tests/session-mmap.c
@@ -0,0 +1,217 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <errno.h>
+#include <inttypes.h>
+#include <linux/err.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/mman.h>
+#include <unistd.h>
+#include "tests.h"
+#include "evlist.h"
+#include "session.h"
+#include "tool.h"
+#include "util.h"
+
+#define TEST_SHARDS 2
+
+static int write_test_data(const char *path, bool dir)
+{
+	struct perf_data data = { .path = path, .mode = PERF_DATA_MODE_WRITE, .is_dir = dir };
+	/* One event is enough to run the callback without recording samples. */
+	struct perf_event_header event = {
+		.type = PERF_RECORD_FINISHED_INIT,
+		.size = sizeof(event),
+	};
+	struct perf_session *session = perf_session__new(&data, NULL);
+	struct evlist *evlist;
+	int i, ret = -1;
+
+	if (IS_ERR(session))
+		return PTR_ERR(session);
+	evlist = evlist__new_dummy();
+	if (!evlist)
+		goto out;
+	session->evlist = evlist;
+	session->header.data_size = sizeof(event);
+	perf_header__set_feat(&session->header, HEADER_NRCPUS);
+	if (dir) {
+		/* A version 1 directory has events in data and separate data.N files. */
+		if (perf_data__create_dir(&data, TEST_SHARDS))
+			goto out_evlist;
+		perf_header__set_feat(&session->header, HEADER_DIR_FORMAT);
+		for (i = 0; i < data.dir.nr; i++) {
+			if (perf_data_file__write(&data.dir.files[i], &event, sizeof(event)) !=
+			    sizeof(event))
+				goto out_evlist;
+		}
+	}
+	if (perf_session__write_header(session, evlist, perf_data__fd(&data), false) ||
+	    perf_data__write(&data, &event, sizeof(event)) != sizeof(event))
+		goto out_evlist;
+	ret = perf_session__write_header(session, evlist, perf_data__fd(&data), true);
+out_evlist:
+	evlist__put(evlist);
+out:
+	perf_session__delete(session);
+	return ret;
+}
+
+struct map_file_id {
+	unsigned int maj, min;
+	uintmax_t ino;
+};
+
+static int find_file_mapping(struct map_file_id *id, const void *probe)
+{
+	FILE *maps = fopen("/proc/self/maps", "r");
+	char *line = NULL;
+	size_t len = 0;
+	int ret = 0;
+
+	if (!maps)
+		return -errno;
+	while (getline(&line, &len, maps) >= 0) {
+		struct map_file_id entry;
+		uintptr_t start, end;
+
+		if (sscanf(line, "%" SCNxPTR "-%" SCNxPTR " %*s %*s %x:%x %" SCNuMAX,
+			   &start, &end, &entry.maj, &entry.min, &entry.ino) != 5) {
+			ret = -EIO;
+			break;
+		}
+		if (probe) {
+			if ((uintptr_t)probe < start || (uintptr_t)probe >= end)
+				continue;
+			if (!entry.ino) {
+				ret = -EINVAL;
+				break;
+			}
+			*id = entry;
+		} else if (entry.ino != id->ino || entry.maj != id->maj || entry.min != id->min) {
+			continue;
+		}
+		ret = 1;
+		break;
+	}
+	if (ferror(maps) || (!ret && !feof(maps)))
+		ret = -EIO;
+	free(line);
+	fclose(maps);
+	return ret;
+}
+
+/*
+ * On Btrfs and OverlayFS, fstat() and /proc/self/maps can report different
+ * device numbers. Use a temporary mapping to get the identity shown in maps.
+ */
+static int probe_file_mapping(int fd, struct map_file_id *id)
+{
+	void *addr = mmap(NULL, 1, PROT_READ, MAP_SHARED, fd, 0);
+	int ret;
+
+	if (addr == MAP_FAILED)
+		return -errno;
+	ret = find_file_mapping(id, addr);
+	if (munmap(addr, 1))
+		return -errno;
+	if (ret < 0)
+		return ret;
+	return ret ? 0 : -ENOENT;
+}
+
+static int fail_event(const struct perf_tool *tool __maybe_unused,
+		      struct perf_session *session __maybe_unused,
+		      union perf_event *event __maybe_unused)
+{
+	return -EIO;
+}
+
+static int read_test_data(const char *path, bool dir, bool fail)
+{
+	struct perf_data data = { .path = path, .mode = PERF_DATA_MODE_READ };
+	struct map_file_id files[1 + TEST_SHARDS];
+	struct perf_tool tool;
+	struct perf_session *session;
+	int err = 0, mapped = 0, probed = 0;
+	int i, nr_shards;
+
+	perf_tool__init(&tool, /*ordered_events=*/false);
+	/* Fail during event processing, after the reader has mapped the file. */
+	if (fail)
+		tool.finished_init = fail_event;
+	session = perf_session__new(&data, &tool);
+	TEST_ASSERT_VAL("open test session", !IS_ERR(session));
+	nr_shards = data.dir.nr;
+	if (nr_shards != (dir ? TEST_SHARDS : 0))
+		goto out;
+
+	probed = probe_file_mapping(perf_data__fd(&data), &files[0]);
+	for (i = 0; !probed && i < nr_shards; i++)
+		probed = probe_file_mapping(perf_data_file__fd(&data.dir.files[i]), &files[i + 1]);
+	if (probed)
+		goto out;
+
+	err = perf_session__process_events(session);
+	/* Check before deleting the session: record reuses it across switches. */
+	for (i = 0; !mapped && i <= nr_shards; i++)
+		mapped = find_file_mapping(&files[i], NULL);
+out:
+	perf_session__delete(session);
+	TEST_ASSERT_VAL("number of directory shards", nr_shards == (dir ? TEST_SHARDS : 0));
+	TEST_ASSERT_VAL("find known input file mappings", probed == 0);
+	TEST_ASSERT_VAL("event processing result", err == (fail ? -EIO : 0));
+	TEST_ASSERT_VAL("inspect input file mappings", mapped >= 0);
+	TEST_ASSERT_VAL("session left an input file mapped", mapped == 0);
+	return TEST_OK;
+}
+
+static int test_session_mmap(bool dir, bool fail)
+{
+	char tmpdir[] = "/tmp/perf-session-mmap-XXXXXX";
+	char path[sizeof(tmpdir) + sizeof("/perf.data")];
+	int ret = TEST_FAIL;
+
+	TEST_ASSERT_VAL("create temporary directory", mkdtemp(tmpdir) != NULL);
+	snprintf(path, sizeof(path), "%s/perf.data", tmpdir);
+	if (!write_test_data(path, dir))
+		ret = read_test_data(path, dir, fail);
+	rm_rf(tmpdir);
+	return ret;
+}
+
+static int test__session_mmap_success(struct test_suite *test __maybe_unused,
+				     int subtest __maybe_unused)
+{
+	return test_session_mmap(false, false);
+}
+
+static int test__session_mmap_error(struct test_suite *test __maybe_unused,
+				   int subtest __maybe_unused)
+{
+	return test_session_mmap(false, true);
+}
+
+static int test__session_dir_mmap_success(struct test_suite *test __maybe_unused,
+					 int subtest __maybe_unused)
+{
+	return test_session_mmap(true, false);
+}
+
+static int test__session_dir_mmap_error(struct test_suite *test __maybe_unused,
+				       int subtest __maybe_unused)
+{
+	return test_session_mmap(true, true);
+}
+
+static struct test_case tests__session_mmap[] = {
+	TEST_CASE("Successful file scan", session_mmap_success),
+	TEST_CASE("Failed file scan", session_mmap_error),
+	TEST_CASE("Successful directory scan", session_dir_mmap_success),
+	TEST_CASE("Failed directory scan", session_dir_mmap_error),
+	{ .name = NULL, }
+};
+
+struct test_suite suite__session_mmap = {
+	.desc = "Perf session releases file mappings",
+	.test_cases = tests__session_mmap,
+};
diff --git a/tools/perf/tests/tests.h b/tools/perf/tests/tests.h
index 20ae36098..7fb6a80e0 100644
--- a/tools/perf/tests/tests.h
+++ b/tools/perf/tests/tests.h
@@ -165,6 +165,7 @@ DECLARE_SUITE(kmod_path__parse);
 DECLARE_SUITE(thread_map);
 DECLARE_SUITE(bpf);
 DECLARE_SUITE(session_topology);
+DECLARE_SUITE(session_mmap);
 DECLARE_SUITE(thread_map_synthesize);
 DECLARE_SUITE(thread_map_remove);
 DECLARE_SUITE(cpu_map);
