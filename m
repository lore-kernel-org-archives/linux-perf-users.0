Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234620;
	b=nTKbc1kBOZvUYnGF9VC3apcZkavWhOS6/mkoC1RAy3cjM/V2RElw2PbsGwICgQyK8dhD
	 VhZpj+tz0IMzAf9HiTT50kEsvDu901jLiKqUeTJf/255PhU8L118Mxr92G9GBMinrVw7n
	 qQswohz4zMPK7/UQqj8o2TWZ+yoxZ9qrIEiBetfEfaUmHKsZ1lp9x9/Bv0uV1ErW+z7K8
	 6nULtH/Nx1lztrYvVX7f2c/TCQXnaGEB7ufguRrfVBBHTUgU3OVnH5s4XlfPM4wrP49/C
	 xlisrNGTUT6dHICeJR3AG4vWwsGFjjlcymIVrxgcYEQIGVRAJ5V2IhWXbnMAuF3T/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X7EgagR+pylY98wxh3i3sgYOnHnvzm/8k+oxw0+tEnU=;
	b=U2t99cHB/w25y0RMllhd87xheL0R2vJzimIgvGd5h0ytAaNajBCKMbMXDgLtc4fQkuuF
	 GiQwi/9zceZoIj+pqxfuBU3aubvZnX5VuTKU4SZ0c5TIiZwgtwEn+oFuQrdUQSNDsG5Et
	 1jzdESj7arej/VoihEXfiIZ/Udd058S3ogQH5eJRK5ErHxvafFsdn4jCjBftMnVPOAhBX
	 DdLVWb2gn4bYeXK7tbzCkfzohZrdDyZ2ksdOmSmDEuU+ruDIGAlaxQiQUuHeRcdNi2Da1
	 xYkwHyqESwG/RA+JJ3KgZFXUL2I3Fx9ypZkZLreE0zJKSqHX5SjWfz8Q4qUlObT+Ccw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+tS2xeR;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABB5606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+tS2xeR
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so319186a12.1
        for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 23:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234620; x=1797839420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X7EgagR+pylY98wxh3i3sgYOnHnvzm/8k+oxw0+tEnU=;
        b=G+tS2xeRg9116M6BRJqFpOT92T8mBBEJj4qVioIpFabAdkE0GRiQFhnRVjB1mFCHYY
         axZCgmd+ikifTcbu5RNdkrpWZMJXYBmH+1I9McdVfWpd3CSJB0uwc7apYRzhg2eMGdiv
         sdEEKW3Kd3FYvz1V7MuyXi7hdmdsOdtW3SWbqWWz8Jc3Tq74k5iNj7OIjQ4WodMU3WG6
         xQv+DPDRd9tkWCKg/jDLovhJW3HxWBmVxH04W/wurjPM4iJKVxleu75rNtjrZghV7YOq
         1FUZaXvXpt+iyEvVMIR98WD4TePxjmHaOLTbOEEj6prXwvjwQMRbY5JePAvquffbkuCE
         t8eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234620; x=1797839420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X7EgagR+pylY98wxh3i3sgYOnHnvzm/8k+oxw0+tEnU=;
        b=TEAorsI8nr6X3mgs67ncPb+AY4gIHX6QcH65I5Gyb2JvjaqrfxDucFvdHpp1vNJB1h
         qzrp+MtjdGY9v39KuX2Ild6cfHgOmhNlhtc90OWOOC+QE8b+wogACQpkq1zVWoxnTR85
         8DwMwb0sxsZMg2P5SUVlY5iGNdo0tKxhYqSx1qvWtBij9aaYkiJEsdcgDJxHeEfbe81b
         YBK6KWddY+aiyhnTNdy/t7MVy8jJZnKvZ5MXYFyPUeojz1xF03fQmU0udrv2goHX3aaK
         eADB2b2Kgtys683c/cCBCukCSvkMx8HyRzRtpICtNkte19kClRCFVXv8eXJN07QkO6FD
         jK6w==
X-Gm-Message-State: AB4q+uHYRhu0muSk9Hj5cWGyqy0cHt89Bqsh12izaWq1vYS1ru16JiUE
	R5Oa0xCgzA+9PDl3o9baf/4zjqkL4UBOZkO9U5U7J/pL3M/96wUH2wFyfZEDNQ==
X-Gm-Gg: AZFdTZd946nkOmVQwlpAZj9MwkiWwpXe55Ht4niuLmQ4EHX61ViG5nXgSsb44YyMkeY
	GOZAwy8VGZThH/l2rspaw8Cz7ZjWyFRNXbhpWzkf/tuohs3pJh7LMxsLPBfKXgwKFxdZaSSxW0T
	kHkeO+8oDhqJ6ys5fg6cTKOeaAgdfLWH0Jf3F5irX7mQhnjLEdv5I0JxDcDcgBvAol8JNqXaTYv
	yLL9Wc619+oE76AOTXUqk61ZzeTjJXWKG2AipM2/y/BWNWcZ+12Kg44J2kLZixahvD0QR4SIXc2
	DnIDE0ET1HfHq+rWYpkvp2yT3k3e+bXylw/o/APw8BsZuy+nQyKeIRPOsOoCZK745nfBVlsY6CX
	LmYy7wM28JFJkbLHK8ID2YsTjZCXiY6JGVTci/vTGLOBRTGUlGKfASXGXlx4nRPUa0voXDFfLJB
	ydaZtyI/VVsJ9Xzddu8lILa6JxC8cHmQA5aauUwUrpEYaE7A+JAMR/BnzRqh3vieb7NYwsuFLaJ
	5yLPsKQ9/sdL+k6m+OdjxfISsidjOdjI0xhwkqx0LK8DdjGNk2FJcpxfccwJZXf6G2M842Aj17e
	B+Rm8gAEW7Ioc0pQjCvvsxk+WMZ84zLi2ys7hXvKZg==
X-Received: by 2002:a17:903:196d:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f4a92d6975mr45303355ad.39.1797234619590;
        Sun, 13 Dec 2026 23:50:19 -0800 (PST)
Received: from dong-hd.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b72bsm35450305ad.19.2026.12.13.23.50.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:50:19 -0800 (PST)
From: "dong.hd" <sakamotopika@gmail.com>
X-Google-Original-From: "dong.hd" <dong.hd@alibaba-inc.com>
To: linux-perf-users@vger.kernel.org
Cc: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com,
	"dong . hd" <sakamotopika@gmail.com>
Subject: [PATCH 2/2] perf tests: Cover session reader mmap cleanup
Date: Mon, 14 Dec 2026 15:47:34 +0800
Message-ID: <20261214074734.3343156-3-dong.hd@alibaba-inc.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214074734.3343156-1-dong.hd@alibaba-inc.com>
References: <20261214074734.3343156-1-dong.hd@alibaba-inc.com>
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

From: dong.hd <sakamotopika@gmail.com>

Generate a regular perf.data file and a version 1 directory with two
data shards. Check /proc/self/maps after a successful scan and an
injected event callback error, before deleting the session. Match
mappings against the input files' device and inode numbers so the test
works even when /tmp is a symlink.

In a Linux 6.6.74 QEMU guest, all four subtests reported leftover
mappings with the fix reverted and passed with the fix applied. Both
runs also gave the same results with /tmp symlinked to /scratch.
---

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
index 000000000..0477bea16
--- /dev/null
+++ b/tools/perf/tests/session-mmap.c
@@ -0,0 +1,184 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <errno.h>
+#include <inttypes.h>
+#include <linux/err.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/stat.h>
+#include <sys/sysmacros.h>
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
+	evlist = evlist__new();
+	if (!evlist)
+		goto out;
+	session->evlist = evlist;
+	session->header.data_size = sizeof(event);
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
+static int files_are_mapped(struct perf_data *data)
+{
+	struct stat files[1 + TEST_SHARDS];
+	char *line = NULL;
+	size_t len = 0;
+	int i, ret = 0;
+	FILE *maps;
+
+	if (data->dir.nr > TEST_SHARDS)
+		return -EINVAL;
+	if (fstat(perf_data__fd(data), &files[0]))
+		return -errno;
+	for (i = 0; i < data->dir.nr; i++) {
+		if (fstat(perf_data_file__fd(&data->dir.files[i]), &files[i + 1]))
+			return -errno;
+	}
+
+	maps = fopen("/proc/self/maps", "r");
+	if (!maps)
+		return -errno;
+	while (getline(&line, &len, maps) >= 0) {
+		unsigned int maj, min;
+		uintmax_t ino;
+
+		if (sscanf(line, "%*s %*s %*s %x:%x %" SCNuMAX, &maj, &min, &ino) != 3) {
+			ret = -EIO;
+			break;
+		}
+		for (i = 0; i <= data->dir.nr; i++) {
+			if (ino == (uintmax_t)files[i].st_ino &&
+			    maj == major(files[i].st_dev) && min == minor(files[i].st_dev)) {
+				ret = 1;
+				goto out;
+			}
+		}
+	}
+	if (ferror(maps))
+		ret = -EIO;
+out:
+	free(line);
+	fclose(maps);
+	return ret;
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
+	struct perf_tool tool;
+	struct perf_session *session;
+	int err, mapped, nr_shards;
+
+	perf_tool__init(&tool, /*ordered_events=*/false);
+	/* Fail during event processing, after the reader has mapped the file. */
+	if (fail)
+		tool.finished_init = fail_event;
+	session = perf_session__new(&data, &tool);
+	TEST_ASSERT_VAL("open test session", !IS_ERR(session));
+	nr_shards = data.dir.nr;
+	err = perf_session__process_events(session);
+	/* Check before deleting the session: record reuses it across switches. */
+	mapped = files_are_mapped(&data);
+	perf_session__delete(session);
+	TEST_ASSERT_VAL("number of directory shards", nr_shards == (dir ? TEST_SHARDS : 0));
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
