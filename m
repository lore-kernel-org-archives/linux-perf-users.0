Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643993;
	b=ic09mtRXkJwt4pe6/MTlCAE5yIXIC7XyW/EoiDC3fRgmmDl6D+OAZVstK5NolSZKERkD
	 Td8u3qv2y6+2yA4/mdFrUbNqwIcvH9P3+goZGhru7MnlXxbv+kPGN5y1T9+7aHLm1lCmL
	 TcvEauvp74pNrm6BsgjY/XLCJzyE9UOktQM6VRBMov7rBsEceZDam78kfzdreFW52KsOH
	 RIOnSnuTXBvmH2slsOJXbedHCssXkojRPUf/Zl7bu6NLJ+qhCSsHbhxYIKGaZv0fZVn4L
	 fbqzXqpaJQ6p+04NccOdnBX0mFbEbyfhAXilEODGG98oEalTGy9q3bhpZoy2qHj5Aug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643993;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=FbW/+KM5m/MuTFK0M+8YlQ1OhR8WzkJHZ9mzAuqcYV0=;
	b=o7YwZdvcS5dAiv26x9D6EjbHw8EHRkaXLCJU2vhd9yh9v17+eVsar+DbShdSkvJUIFF4
	 QE51HL9WtfmDiC9/9SX/Pil6rCOl4n5PF2Cvp/q4Ll0mTiXPA0SYgYB4d9FhR1T4xEIzt
	 8TSujnPvgCZ1t6Ijcc9oBhisZPdwyinRzRS3uerA1VyfFcj7PhtKiIT/C0zv/1qQBnR8+
	 Gsj27Q/5Hb3f/vmoAJD3nfKkMkQa+rT67SmgYqWCnSYWlAzueCuLZmil7/Q7YOz77F70O
	 hsDGMnbCzxbrEuqzeURVTzK0iEkuWIrLra6TpuQXLcdZcfk7AONsFPX4sWAlgsBprog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=erwTQ9yA;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF70B606A68D;
	Mon,  7 Dec 2026 11:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF70B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=erwTQ9yA
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8E0B71476;
	Mon,  7 Dec 2026 03:46:29 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BD5393F632;
	Mon,  7 Dec 2026 03:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796643992; bh=7VnvXe3S5tYeZyx/NQmi8pwn1qsYjQR5v12/0HcNHR8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=erwTQ9yACwgS1pgIG7YhOVlctuz2FgnwPO8ibZve1R7wNBs6wSIdMiN3u1+TXL/QH
	 JSn4UDMgCwtyNCGwlAits1g/5dEAGZtjyl6p3+PLzoIOGzhiLm/ppq3JjJWir1Evcy
	 O5N/bRtWzPLLDXynD42UffydmE6TBquzf3EKgCRA=
From: Leo Yan <leo.yan@arm.com>
Date: Mon, 07 Dec 2026 11:46:16 +0000
Subject: [PATCH v3 7/8] perf test: Cover multi-record thread map synthesis
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-perf_fix_large_threads-v3-7-7d7f40389d0d@arm.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
In-Reply-To: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Suyash Mahar <smahar@meta.com>, 
 Amir Ayupov <aaupov@fb.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796643977; l=5941;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=7VnvXe3S5tYeZyx/NQmi8pwn1qsYjQR5v12/0HcNHR8=;
 b=wy6mz6Tew25tX4AE0U8zWkD0e21UX+k9s1jFaXFub4H+PzVBt9QzMtyDkz3Sc9huOy+pMxH6r
 sz9SfRal1FsBndZveRs/vyBb6eqlzLu6/7e3rMY5vuoSy+0A+AfXLOu
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

Extend the thread-map synthesis test with empty maps and sizes around
the one-record and two-record limits. Derive the per-record capacity
from the wire layout so the tests still exercise both split points if
the size of a thread-map entry changes.

Check record sizes, entry counts, continuation flags and entry order.
Reassemble each map and verify PIDs and command names, including missing
names and full-width names without a terminating NUL.

Include <stdbool.h> for bool and <stdio.h> for snprintf() so the test
keeps building if perf's internal headers drop either include.

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 tools/perf/tests/thread-map.c | 120 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 120 insertions(+)

diff --git a/tools/perf/tests/thread-map.c b/tools/perf/tests/thread-map.c
index 877868107455e87e526e2b336ca1ca3c7314033e..4bb10c4cdf0246a9469404e25f4df7ba50f40079 100644
--- a/tools/perf/tests/thread-map.c
+++ b/tools/perf/tests/thread-map.c
@@ -1,6 +1,12 @@
 // SPDX-License-Identifier: GPL-2.0
+#include <stdbool.h>
+#include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <errno.h>
+#include <stdint.h>
+#include <linux/kernel.h>
+#include <linux/math.h>
 #include <sys/types.h>
 #include <unistd.h>
 #include <sys/prctl.h>
@@ -8,6 +14,7 @@
 #include "thread_map.h"
 #include "debug.h"
 #include "event.h"
+#include "tool.h"
 #include "util/synthetic-events.h"
 #include <perf/event.h>
 #include <internal/threadmap.h>
@@ -86,9 +93,116 @@ static int process_event(const struct perf_tool *tool __maybe_unused,
 	return 0;
 }
 
+struct thread_map_synthesize {
+	struct perf_tool tool;
+	struct perf_thread_map *source;
+	struct perf_thread_map *threads;
+	int offset;
+	int calls;
+};
+
+#define MAX_ENTRIES_PER_RECORD \
+	((int)((UINT16_MAX - sizeof(struct perf_record_thread_map)) / \
+	       sizeof(struct perf_record_thread_map_entry)))
+
+static int process_thread_map_chunk(const struct perf_tool *tool,
+				    union perf_event *event,
+				    struct perf_sample *sample __maybe_unused,
+				    struct machine *machine __maybe_unused)
+{
+	struct thread_map_synthesize *data = container_of(tool, struct thread_map_synthesize, tool);
+	struct perf_record_thread_map *map = &event->thread_map;
+	int nr = min(data->source->nr - data->offset, MAX_ENTRIES_PER_RECORD);
+	bool more = data->offset + nr < data->source->nr;
+	int ret;
+
+	data->calls++;
+	TEST_ASSERT_VAL("wrong chunk type", event->header.type == PERF_RECORD_THREAD_MAP);
+	TEST_ASSERT_VAL("wrong chunk nr", map->nr == (u64)nr);
+	TEST_ASSERT_VAL("wrong chunk size",
+			event->header.size == sizeof(*map) + nr * sizeof(map->entries[0]));
+	TEST_ASSERT_VAL("wrong continuation marker",
+			event->header.misc == (more ? PERF_RECORD_MISC_THREAD_MAP_MORE : 0));
+
+	ret = thread_map__append_event(&data->threads, map);
+	if (ret)
+		return ret;
+	data->offset += nr;
+	return 0;
+}
+
+static int check_thread_map_chunks(struct thread_map_synthesize *data)
+{
+	const int nr_chunks = DIV_ROUND_UP(data->source->nr, MAX_ENTRIES_PER_RECORD);
+	int ret;
+
+	ret = perf_event__synthesize_thread_map2(&data->tool, data->source,
+					       process_thread_map_chunk, NULL);
+	TEST_ASSERT_VAL("failed to synthesize chunks", !ret);
+	TEST_ASSERT_VAL("wrong chunk count", data->calls == max(1, nr_chunks));
+	TEST_ASSERT_VAL("incomplete thread map", data->offset == data->source->nr);
+	TEST_ASSERT_VAL("failed to assemble thread map", data->threads);
+	TEST_ASSERT_VAL("wrong assembled nr", data->threads->nr == data->source->nr);
+	TEST_ASSERT_VAL("wrong assembled refcnt", refcount_read(&data->threads->refcnt) == 1);
+
+	for (int i = 0; i < data->source->nr; i++) {
+		const char *expected = perf_thread_map__comm(data->source, i);
+		const char *comm = perf_thread_map__comm(data->threads, i);
+
+		if (!expected)
+			expected = "";
+		TEST_ASSERT_VAL("wrong assembled pid",
+				perf_thread_map__pid(data->threads, i) ==
+				perf_thread_map__pid(data->source, i));
+		TEST_ASSERT_VAL("wrong assembled comm", comm && !strncmp(comm, expected, 16));
+		TEST_ASSERT_VAL("assembled comm not terminated",
+				strlen(comm) == strnlen(expected, 16));
+	}
+	return 0;
+}
+
+static int test_thread_map_chunks(int nr)
+{
+	struct thread_map_synthesize data = { 0 };
+	int ret = -ENOMEM;
+
+	data.source = perf_thread_map__new_array(nr, NULL);
+	if (!data.source)
+		return ret;
+
+	for (int i = 0; i < nr; i++) {
+		char comm[32];
+
+		/* Include missing comms and full-width, non-NUL-terminated wire comms. */
+		perf_thread_map__set_pid(data.source, i, nr - i);
+		if (i % 3 == 0)
+			continue;
+		if (i % 3 == 1)
+			snprintf(comm, sizeof(comm), "thread-%d", i);
+		else
+			strcpy(comm, "1234567890123456");
+		data.source->map[i].comm = strdup(comm);
+		if (!data.source->map[i].comm)
+			goto out;
+	}
+
+	ret = check_thread_map_chunks(&data);
+out:
+	perf_thread_map__put(data.threads);
+	perf_thread_map__put(data.source);
+	return ret;
+}
+
 static int test__thread_map_synthesize(struct test_suite *test __maybe_unused, int subtest __maybe_unused)
 {
 	struct perf_thread_map *threads;
+	static const int sizes[] = {
+		0, 1,
+		MAX_ENTRIES_PER_RECORD, MAX_ENTRIES_PER_RECORD + 1,
+		3000,
+		2 * MAX_ENTRIES_PER_RECORD, 2 * MAX_ENTRIES_PER_RECORD + 1,
+	};
+	int ret;
 
 	TEST_ASSERT_VAL("failed to set process name",
 			!prctl(PR_SET_NAME, NAMEUL, 0, 0, 0));
@@ -103,6 +217,12 @@ static int test__thread_map_synthesize(struct test_suite *test __maybe_unused, i
 		!perf_event__synthesize_thread_map2(NULL, threads, process_event, NULL));
 
 	perf_thread_map__put(threads);
+	for (unsigned int i = 0; i < ARRAY_SIZE(sizes); i++) {
+		ret = test_thread_map_chunks(sizes[i]);
+		if (ret)
+			return ret;
+	}
+
 	return 0;
 }
 

-- 
2.34.1

