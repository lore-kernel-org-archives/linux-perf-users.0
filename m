Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413375;
	b=LrqNYOfe/0yQnjafs9CCGAs3Y7KjQDjapRI+dAREXJbzYvW9XVGpiDkm2Qf8X8zc51nU
	 EAhAuEPTrqs+JJqNvIPKh8oD/Bm+YcIutaAcBFOXH7gyv9MYOZW92oVsHRiONHF9oiuvo
	 cXZDJAFEZMNDkHUUnRWTQ7X7Vi3JkT2ufa27JdhPUtb6h32Rf/X+5swyLrf5Lam+YNyxV
	 Z/3iZ9Te7QYTsIozIeI+MT/Jbur13hs95w8LPiAP7H4ZpExRCjjQ7ickkJJm+gnf5wfez
	 PT6CgsONHlhTbYtlze8T5jmeu10xK9bWy5L3LWeKuClqAt8HqpJWs2ePbchi1xKrGzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cEfdQvwn2sJogPTsQF5JFga7ZPB4QttsN+wxqLA/Dp0=;
	b=1jCJtHkhApT8iJ+X9N48WI5j0SR5GpvSBBkqhFRiIZHhF9idk5fYb+tiB46aVVBGjeqS
	 iDk1R5E6I5WZFhTcNWXJquUi9BRG3IRz1+xioV7xKXjYo/rMov0icwN9JyKwiQdFSRwca
	 adv+c0qZfW4aT9WuKfFFyJf+CprHcpdOK1Mt3G5inlQLX/qgVgHgPW7xROQN5l005vRd5
	 1dMdL4NYAq2O4rFx8nbTF65CT4Wla8Jf8z5QX5FWUrDT263OeZF/fXi1d+ZHEirc6fAPu
	 Vcj7aMts5ioHQ1x2I+Gr7aKMTDfuxVa2WmTFBmiAjixPN4QEAKZtkoiSNOHsXRVyQdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rXs/uHQo";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0B0606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXs/uHQo
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f05b465cd1so10397115ad.3
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 01:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413374; x=1798018174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cEfdQvwn2sJogPTsQF5JFga7ZPB4QttsN+wxqLA/Dp0=;
        b=rXs/uHQoYqmJzkTHFUr/46dg75fUR94MMdTv3YdO/A6XeBl9ARUsOPuqaxanb2nhSd
         8//AgVGZfnYq9cAugEv1fMh++8XvJo/tK4WhxLBq+BJJ13MJ6lzrcK7l894jMdl4PeQP
         01JtTpn+aSDNYBLPiLMKOD8yg3PDsrEfjrvNbnmpskfhNAvYTn+iFGaXymiTKI53tsUc
         gm6bFiphyUl4J2d1LOnNMPpWRdTAOIkOGbIC91Q70rwKcuxpYZ0LO5wXSwNKYcJe6+KF
         z0sFgHvgFWmel9vVCzZ43bpCLgs4gGHeaZVIYBk8+iHej6LV9dgBZVdmC1onNNPjHmPf
         L20Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413374; x=1798018174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cEfdQvwn2sJogPTsQF5JFga7ZPB4QttsN+wxqLA/Dp0=;
        b=SaHgvyQLNEwsVKiIjif0mtcX8ny1FaHcrE/DMz6vm7+K9dYuItnjxaj/QOchecLtgt
         D/R1a2IGm8XLL6EAegrZIod9ySQK9Gw9OLnLY4VhvWX4y2WqIAs1LOshewcF7i3O5dQz
         AeXl0WjFNzL4Nz5AB4cdm4dM0KqoFYDHSVrM/CgNKhs8mk2U51HTwJWP2bSpRxeWaD9B
         gtklizgJeH2R6AF4wCMcXPLLsCb4Z6+oqaDhr1G6F4P8Z4YKXaOtsHG7A+dJt06jFx4j
         eIPP25JW15EY/VMeNTQs3Hjp3Hosj+XtCUQzmVVIbvJNg2v0iXE6hLhgubM3WKy+eTNK
         EicQ==
X-Gm-Message-State: AB4q+uGyPWgUBgWafFc/cRm7yL7mT2WmbZBhHQesLcYv3UbaoSCgZnZJ
	ncVmv32UqDmLmv6H15d+sbCTo8AXqkreDtiBcUVLzb1LD7+r33Yv32KETarycA==
X-Gm-Gg: AZFdTZcRHDTqXivdXJ7OFt4HOk11EUGiGulV8vgf1l3xFTVtIg91NPVeGZgWHS6Du47
	S8wtloxNAHIjGmSYsRq7l9RGBoaIsxxhfSs4vV4wihLi8elEl7iGGJCCBX71PtJA3dKtfeH6x7v
	zuBa8Cvd90gqZVkIrzOJc7y1RQLk40x8fO0E1GlJm8NFelo27yCQ04Hz36+LRtf0fzDU62o4Eqm
	q3le1pLY0Bevo7Je++z13R810saM6TYAni9qMk94yDms4u+Tt9EjdQZPsEK+L534YHv6bpA2ypr
	ZgIuXSPthKG+UO1xz4Sy1mpT3r7POxNbrH7ajWxhkDxyIVlkR257PExnBGnOILoPQPcqZv8+Hiq
	9npMi2s12sqHk9ZdvrKLO+AY6+OuJO0kWVUyL9qZtV55g5p1C25bNlTMG0JCXjvnZ5WCNbeSy+S
	NJ+P41Ex8JhzSOWJMNZuEaI5hCuuMywhPHiCPHie+B3mFxoOxJDyT7CjH4b4u+xBOtag1g4n5s5
	7pqS83LBiiX27UJ4EiDl/UHdEpOO6hlM4CdlkHy2/czjnocjhieWJMado20027GE10idGz4aSws
	pQqfNU1NSgNyRnsidOYw79XBskuhUtrGi0HeLfAHd9yDZTR17pefnGUeHC7yvgo=
X-Received: by 2002:a17:903:3885:b0:2f3:8acb:6d8c with SMTP id d9443c01a7336-2f51f2555aemr18131675ad.60.1797413374535;
        Wed, 16 Dec 2026 01:29:34 -0800 (PST)
Received: from dong-hd.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b998d3sm41865905ad.41.2026.12.16.01.29.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:29:34 -0800 (PST)
From: "dong.hd" <sakamotopika@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Subject: [PATCH v2 2/2] perf tests: Cover session reader mmap cleanup
Date: Wed, 16 Dec 2026 17:25:27 +0800
Message-ID: <20261216092527.2578238-3-sakamotopika@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216092527.2578238-1-sakamotopika@gmail.com>
References: <20261216092527.2578238-1-sakamotopika@gmail.com>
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
