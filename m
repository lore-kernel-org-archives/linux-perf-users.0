Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643989;
	b=slb57i+ETEwkBe93MXJsEtxCEGKhjucL+E4v9tMX401vbA4VWO5Zxmgk9bdX01p4GP2w
	 eEvGJx5yGa6eyWVuUGyUaOS1S3irlQxJzmiPt0BMZMAGywF6HtILW0861cc+JcuU5bLZU
	 bJZkfhro8/IGEPmZe0h9yDkyLAN+gr4ZH78OPJsC+C9XhJHyswFOockQspY/mmopiPYaW
	 oqtMM692LLdFRB+Na24aKZ1hqWj2RqOH5fUgW/c2i1AL9ghl5ObnmViioJMkWXklGuQ9Y
	 DkjFHymR3md5F4DprU7ARXbkZ9NWzc8xVYJTodu8kIU/eorEj90TfGC7mIgAJAmiH0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643989;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=UmUpoE+5QXoQueKFh3WnVFbeGeKGnPppYVZxb2I1aXA=;
	b=MIg40O4PzjaCGaLWmanUa1X6DbV9wgNCh5xpckN9QRwnXZhL0Mn3D9wB3IfobQK7tFJS
	 f5v77MrYz9riartPUZFl5YNZ3aAksrucscCMN3wSiMk81ekg4q49CRszrhhXSFrF2B33A
	 xKfrvyj+rxm5Y/A5AARYskALbkYXnRTYqGdhJ7yvvvLt++b4KykxPGtowU/JGHbAf1ejd
	 TntPOgxgHECyGznoW1lbjrGUuI/A0Tw29stu6UlTU4bLBd/M4CZiGF3QfFYmIqqIB4Zvp
	 TZjABA8WNVdRzStn8ttOST76AEyLJKF51AIgEezDysr6xST/kT6PhYhyv8s5p2vyFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YJ7TZk0u;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C9C9606A31F;
	Mon,  7 Dec 2026 11:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YJ7TZk0u
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BB0E51477;
	Mon,  7 Dec 2026 03:46:25 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EB21C3F632;
	Mon,  7 Dec 2026 03:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796643988; bh=Oy0NmRchSsQJFSXo0l8MnG5DjoSa5/guBTJS0Ji1wCs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=YJ7TZk0u31leYGI4r+BxHstLFE2hJON+5LBFBgI7+JAs/zdBN8ZraOY3d/+fp1FK6
	 5WCxI1r02KxlzllOKYlUt2QW/IDrZkEFJyxKOuppg2o9BHIRxCIY9cT2wwLZ2P96Hc
	 n4AjRhdZeHQk+C4KGAdpEYD30tOIzf+FTH/oGeXM=
From: Leo Yan <leo.yan@arm.com>
Date: Mon, 07 Dec 2026 11:46:14 +0000
Subject: [PATCH v3 5/8] perf synthetic-events: Split oversized thread maps
 into records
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
Message-Id: <20261207-perf_fix_large_threads-v3-5-7d7f40389d0d@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796643977; l=4612;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=Oy0NmRchSsQJFSXo0l8MnG5DjoSa5/guBTJS0Ji1wCs=;
 b=5Rt1K8j1NuvrJ+LnNw5L/zoIvE2G3L+jEIzAmaLB9i/bFXRHOcOVbLZvgz++/D85kqLpLa7E3
 pOBEXY+bco/C9T4UTSVMPliawQ2mRV+6bgGd03UEeaPalvPchJkGXKU
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

PERF_RECORD_THREAD_MAP has a 16-bit header.size field. With 16 bytes of
fixed fields and 24 bytes per entry, a record can hold at most 2,729
threads within the 65,535-byte size limit.

For larger maps, header.size overflows and no longer describes the
entries counted by nr, so readers reject the record.

Split larger maps into records that fit the size field. Set
PERF_RECORD_MISC_THREAD_MAP_MORE in header.misc when another record
follows, and clear it in the final record. Preserve entry order and the
existing encoding for maps that fit in one record, including empty maps.

Stop synthesis if allocation or the event callback fails.

Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 tools/lib/perf/include/perf/event.h | 10 ++++++++
 tools/perf/util/synthetic-events.c  | 46 +++++++++++++++++++++++++++++--------
 2 files changed, 46 insertions(+), 10 deletions(-)

diff --git a/tools/lib/perf/include/perf/event.h b/tools/lib/perf/include/perf/event.h
index fdced574c889e503bda3cf2f8457a14026140025..f0bad9f3dbafb7669e982e3507a92b8a46cce70d 100644
--- a/tools/lib/perf/include/perf/event.h
+++ b/tools/lib/perf/include/perf/event.h
@@ -406,6 +406,16 @@ struct perf_record_thread_map_entry {
 	char			 comm[16];
 };
 
+/*
+ * PERF_RECORD_MISC_THREAD_MAP_MORE means another THREAD_MAP record follows
+ * for the same map. A clear bit marks the final record. Each nr counts only
+ * that record's entries; concatenate records in order.
+ *
+ * Follow the <linux/perf_event.h> convention of reusing header.misc bit 13
+ * for record-specific flags such as PERF_RECORD_MISC_MMAP_DATA.
+ */
+#define PERF_RECORD_MISC_THREAD_MAP_MORE (1U << 13)
+
 struct perf_record_thread_map {
 	struct perf_event_header		 header;
 	__u64					 nr;
diff --git a/tools/perf/util/synthetic-events.c b/tools/perf/util/synthetic-events.c
index 3c8d29f27fd91a2cb5ddcf3a20664024edf697c7..938fb63473c479bda167acfe432e7a2d623c6ef0 100644
--- a/tools/perf/util/synthetic-events.c
+++ b/tools/perf/util/synthetic-events.c
@@ -1332,16 +1332,18 @@ int perf_event__synthesize_kernel_mmap(const struct perf_tool *tool,
 	return perf_event__synthesize_extra_kmaps(tool, process, machine);
 }
 
-int perf_event__synthesize_thread_map2(const struct perf_tool *tool,
-				      struct perf_thread_map *threads,
-				      perf_event__handler_t process,
-				      struct machine *machine)
+static int __perf_event__synthesize_thread_map2(const struct perf_tool *tool,
+					       struct perf_thread_map *threads,
+					       perf_event__handler_t process,
+					       struct machine *machine,
+					       int offset, int nr)
 {
 	union perf_event *event;
-	int i, err, size;
+	int i, err;
+	size_t size;
 
 	size  = sizeof(event->thread_map);
-	size +=	threads->nr * sizeof(event->thread_map.entries[0]);
+	size += nr * sizeof(event->thread_map.entries[0]);
 
 	event = zalloc(size);
 	if (!event)
@@ -1349,16 +1351,18 @@ int perf_event__synthesize_thread_map2(const struct perf_tool *tool,
 
 	event->header.type = PERF_RECORD_THREAD_MAP;
 	event->header.size = size;
-	event->thread_map.nr = threads->nr;
+	event->header.misc = offset + nr < threads->nr ?
+			     PERF_RECORD_MISC_THREAD_MAP_MORE : 0;
+	event->thread_map.nr = nr;
 
-	for (i = 0; i < threads->nr; i++) {
+	for (i = 0; i < nr; i++) {
 		struct perf_record_thread_map_entry *entry = &event->thread_map.entries[i];
-		char *comm = perf_thread_map__comm(threads, i);
+		char *comm = perf_thread_map__comm(threads, offset + i);
 
 		if (!comm)
 			comm = (char *) "";
 
-		entry->pid = perf_thread_map__pid(threads, i);
+		entry->pid = perf_thread_map__pid(threads, offset + i);
 		strncpy((char *) &entry->comm, comm, sizeof(entry->comm));
 	}
 
@@ -1368,6 +1372,28 @@ int perf_event__synthesize_thread_map2(const struct perf_tool *tool,
 	return err;
 }
 
+int perf_event__synthesize_thread_map2(const struct perf_tool *tool,
+				      struct perf_thread_map *threads,
+				      perf_event__handler_t process,
+				      struct machine *machine)
+{
+	const int max_nr = (UINT16_MAX - sizeof(struct perf_record_thread_map)) /
+			   sizeof(struct perf_record_thread_map_entry);
+	int offset = 0;
+	int nr, err;
+
+	do {
+		nr = min(threads->nr - offset, max_nr);
+		err = __perf_event__synthesize_thread_map2(tool, threads, process, machine,
+							 offset, nr);
+		if (err)
+			return err;
+		offset += nr;
+	} while (offset < threads->nr);
+
+	return 0;
+}
+
 struct synthesize_cpu_map_data {
 	const struct perf_cpu_map *map;
 	int nr;

-- 
2.34.1

