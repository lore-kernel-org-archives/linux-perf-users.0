Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346652;
	b=TwJ4MlvXda5JLMN4BFfzY6kbb4JudrlVKG5X/pQWUJEpx/r43dhH0DDCe744M/wpLB9N
	 v/EYBODFixCkxgqCdavebbkbuyq/XySdGMoPErkTIOhxog83xY0YwhJxUZPajgIQEddie
	 nLCnv505inePmXlPQO9wZHf6RGBaTowBlkc3V0RGue97CYef5R2j4nzoTTCTXKawrSa40
	 nC/62PjLG0ImERsOvblxvQwO95TcFpQi5WGKYhxTd7zKF22NgNjXGKmVYDAUgzg8UIpWM
	 RpOkt3TRNg8OY5QkwYL3AmzsTBzFUrxhs6Rbp29qHsn2yBsFTrjmmh6IbeWx7o6QqLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=APjKTvOV4F1Qa9l/oMwElESRfPi6FVe0F2CWkfIxHwY=;
	b=wL/r+jB3XlvSgh0T7fqnLVoDBESnkxEKm6JFH37btbTs5bZDWp50Ry+lsCcNt82CvWIi
	 A7BExqSwHrezY1fI5Oy2AgsHJw4tAZ4uDlDkpLe87kLQNQKuYF5Bx3+hwP8Ur9s7HMWN2
	 G+KdSC5+HU2DS/e4h9wECmy6NX8Dc5mtjG++sgTBNKkZsVDlNar/jdQ++XulFzs/C4cQ+
	 vxLfwA3K6ITv+L+6i8p5sUhDRe37PNBNUZ2f9FX6OQdJ7fqnuDQ1GKo+1l47hDXLrV4dQ
	 02iE1ehmzI1/rFyR3oXHUVLImhD7GYev4jKHSPrh1gKay4hCWYjldkd9F8Y2gzeTcUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WJI0vvaH;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0B1606A68E
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0B1606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WJI0vvaH
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-375bac6bd21so578868eec.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 17:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796346651; x=1796951451; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=APjKTvOV4F1Qa9l/oMwElESRfPi6FVe0F2CWkfIxHwY=;
        b=WJI0vvaHhvH/mmSPYqcH6FjEsr7Ow2tpKigIbRWup4gmQE94uuj6fF5BM5AGm5tIG5
         GBdXIWOPs7JXl5/HFAQbqz7faKjGhGLoyLBiQI3tVcaClNJeSh9Jij23gHObbw2IvZFS
         0UQvz1DN7ynZBLcwTB6E2qAJYSfxT8gOxKKuUhH+F/f2SFbvJyRmh3f+D7Ydgc506dv2
         ZHrkZ1uRnSV2bUWwPUS7cmUayLay08dioIBPnBPSZIjtbyldTPHXFdXHy9pdhnnT5MAk
         Ya7B6qNnOA4bJq1Wto1Y+XfCTF1CiuIk8TSvQy7I9WdEuYOvUq8c2Q3gxBKMlVE0DLdZ
         eYtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346651; x=1796951451;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APjKTvOV4F1Qa9l/oMwElESRfPi6FVe0F2CWkfIxHwY=;
        b=WVhJ+cS602mtI4LccAm76lh6IbX96QxcYGqFqBrcV8r74p+sqrY/9aSJ+3s9Qg/NlI
         vPG2RjsigO7+4IIGN4PKdZffNlWmctQA73FWIyTPxWMx/eGk8NxeHLyj6zcqz7L7yXPW
         rWHTwAYQ1AmAKSd75i2k1osiB1w2IKpo7zgkCW2dJrVgxwP6CFbhIuNHLzljRzf9aKt0
         MVfHyiD/GcE21YOUK5jZsSDfKKsZTSUZJhMnWj2o68ety6SB1iu6cz708t6QwRMYsAGh
         6yCAYxBarmgZydYnhaTLnGWfwA/y1Iuq+fdbd+EN9W4JngBsqUI+HtvIDrNHguxpyFB1
         zHHw==
X-Gm-Message-State: APuU4Z/40SPfquJcw4dvd1Y1Bka2ZrbUTBxVYaWR/fxdmLAX0dfe8Zlj
	qPdWZ20fCawj7CFwpzPD6qFkwwavGmuDOZ+H+G+S9t8tqns/LmloerQL0yx3ShV4Y7N7k1HGwIC
	+tIn8iFKm8g==
X-Received: from dleb20-n1.prod.google.com ([2002:a05:701b:4254:10b0:1b5:3444:f158])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7c13:b0:386:9618:309c
 with SMTP id 5a478bee46e88-38742dc6dc8mr4731712eec.22.1796346650638; Thu, 03
 Dec 2026 17:10:50 -0800 (PST)
Date: Thu,  3 Dec 2026 17:10:26 -0800
In-Reply-To: <20261204011029.1946921-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204011029.1946921-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204011029.1946921-10-irogers@google.com>
Subject: [PATCH v3 09/11] perf jevents: Add compiled-in model and sys table iterators
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Record canonical model relative paths in struct pmu_events_map and
architecture/model paths in struct pmu_sys_events during jevents.py C
code generation, and expose pmu_events_map__for_each() and
pmu_sys_events__for_each() in pmu-events.h.

This keeps struct pmu_events_map and struct pmu_sys_events private to
pmu-events.c while allowing callers such as 'perf list --export-dir
--export-cpuid' to enumerate compiled-in CPU and system PMU tables
across all architectures without requiring an unbuilt JSON source tree.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/empty-pmu-events.c | 36 +++++++++++++++
 tools/perf/pmu-events/jevents.py         | 57 ++++++++++++++++++++++++
 tools/perf/pmu-events/pmu-events.h       | 51 +++++++++++++++++++++
 3 files changed, 144 insertions(+)

diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-events/empty-pmu-events.c
index e5c39117286e..442901be5314 100644
--- a/tools/perf/pmu-events/empty-pmu-events.c
+++ b/tools/perf/pmu-events/empty-pmu-events.c
@@ -5431,6 +5431,7 @@ struct pmu_metrics_table {
 struct pmu_events_map {
 	const char *arch;
 	const char *cpuid;
+	const char *model;
 	struct pmu_events_table event_table;
 	struct pmu_metrics_table metric_table;
 };
@@ -5443,6 +5444,7 @@ static const struct pmu_events_map pmu_events_map[] = {
 {
 	.arch = "common",
 	.cpuid = "common",
+	.model = "common",
 	.event_table = {
 		.pmus = pmu_events__common,
 		.num_pmus = ARRAY_SIZE(pmu_events__common),
@@ -5458,6 +5460,7 @@ static const struct pmu_events_map pmu_events_map[] = {
 {
 	.arch = "testarch",
 	.cpuid = "testcpu",
+	.model = "test_soc/cpu",
 	.event_table = {
 		.pmus = pmu_events__test_soc_cpu,
 		.num_pmus = ARRAY_SIZE(pmu_events__test_soc_cpu),
@@ -5473,6 +5476,7 @@ static const struct pmu_events_map pmu_events_map[] = {
 {
 	.arch = 0,
 	.cpuid = 0,
+	.model = 0,
 	.event_table = { 0, 0 },
 	.metric_table = { 0 },
 }
@@ -5480,6 +5484,8 @@ static const struct pmu_events_map pmu_events_map[] = {
 
 struct pmu_sys_events {
 	const char *name;
+	const char *arch;
+	const char *model;
 	struct pmu_events_table event_table;
 	struct pmu_metrics_table metric_table;
 };
@@ -5491,6 +5497,8 @@ static const struct pmu_sys_events pmu_sys_event_tables[] = {
 			.num_pmus = ARRAY_SIZE(pmu_events__test_soc_sys)
 		},
 		.name = "pmu_events__test_soc_sys",
+		.arch = "testarch",
+		.model = "test_soc/sys",
 	},
 	{
 		.event_table = { 0, 0 },
@@ -6070,6 +6078,34 @@ int pmu_metrics_table__iterate_tables(pmu_metrics_table_iter_t fn, void *data)
 	return 0;
 }
 
+int pmu_events_map__for_each(pmu_events_map_iter_fn fn, void *data)
+{
+	for (size_t i = 0; pmu_events_map[i].arch; i++) {
+		const struct pmu_events_map *m = &pmu_events_map[i];
+		const struct pmu_events_table *et = m->event_table.pmus ? &m->event_table : NULL;
+		const struct pmu_metrics_table *mt = m->metric_table.pmus ? &m->metric_table : NULL;
+		int ret = fn(m->arch, m->cpuid, m->model, et, mt, data);
+
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
+int pmu_sys_events__for_each(pmu_sys_events_iter_fn fn, void *data)
+{
+	for (size_t i = 0; pmu_sys_event_tables[i].name; i++) {
+		const struct pmu_sys_events *s = &pmu_sys_event_tables[i];
+		const struct pmu_events_table *et = s->event_table.pmus ? &s->event_table : NULL;
+		const struct pmu_metrics_table *mt = s->metric_table.pmus ? &s->metric_table : NULL;
+		int ret = fn(s->arch, s->model, et, mt, data);
+
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
 const char *pmu_metrics_table__describe_metricgroup(const struct pmu_metrics_table *table,
 						    const char *group)
 {
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index ed9b2f90535a..db4c17a72523 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -25,6 +25,10 @@ _metric_tables: list[str] = []
 _sys_metric_tables: list[str] = []
 # Mapping between sys event table names and sys metric table names.
 _sys_event_table_to_metric_table_mapping: Dict[str, str] = {}
+# Mapping from sys event/metric table names to (arch, model_rel_path).
+_sys_table_arch_model: Dict[str, Tuple[str, str]] = {}
+# Architecture directory currently being walked during code generation.
+_cur_arch: str = ''
 # Map from an event name to an architecture standard
 # JsonEvent. Architecture standard events are in json files in the top
 # f'{_args.starting_dir}/{_args.arch}' directory.
@@ -1338,6 +1342,10 @@ def process_one_file(parents: Sequence[str], item: os.DirEntry) -> None:
 
     if item.name == 'sys':
       _sys_event_table_to_metric_table_mapping[_pending_events_tblname] = _pending_metrics_tblname
+      c_arch = 'testarch' if _cur_arch == 'test' else _cur_arch
+      model_rel = '/'.join(list(parents) + [item.name])
+      _sys_table_arch_model[_pending_events_tblname] = (c_arch, model_rel)
+      _sys_table_arch_model[_pending_metrics_tblname] = (c_arch, model_rel)
     return
 
   # base dir or too deep
@@ -1424,6 +1432,7 @@ struct pmu_metrics_table {
 struct pmu_events_map {
 \tconst char *arch;
 \tconst char *cpuid;
+\tconst char *model;
 \tstruct pmu_events_table event_table;
 \tstruct pmu_metrics_table metric_table;
 };
@@ -1440,6 +1449,7 @@ static const struct pmu_events_map pmu_events_map[] = {
       _args.output_file.write(f"""{{
 \t.arch = "testarch",
 \t.cpuid = "testcpu",
+\t.model = "test_soc/cpu",
 \t.event_table = {{
 \t\t.pmus = pmu_events__test_soc_cpu,
 \t\t.num_pmus = ARRAY_SIZE(pmu_events__test_soc_cpu),
@@ -1458,6 +1468,7 @@ static const struct pmu_events_map pmu_events_map[] = {
       _args.output_file.write(f"""{{
 \t.arch = "common",
 \t.cpuid = "common",
+\t.model = "common",
 \t.event_table = {{
 \t\t.pmus = pmu_events__common,
 \t\t.num_pmus = ARRAY_SIZE(pmu_events__common),
@@ -1478,6 +1489,7 @@ static const struct pmu_events_map pmu_events_map[] = {
         for row in table:
           # Skip the first row or any row beginning with #.
           if not first and len(row) > 0 and not row[0].startswith('#'):
+            model_rel = row[2].strip('/')
             event_tblname = file_name_to_table_name('pmu_events_', [], row[2].replace('/', '_'))
             if event_tblname in _event_tables:
               event_size = f'ARRAY_SIZE({event_tblname})'
@@ -1497,9 +1509,11 @@ static const struct pmu_events_map pmu_events_map[] = {
             if event_size == '0' and metric_size == '0' and mg_size == '0':
               continue
             cpuid = row[0].replace('\\', '\\\\')
+            model_c = bytes_to_c_literal(model_rel.encode('utf-8'))
             _args.output_file.write(f"""{{
 \t.arch = "{arch}",
 \t.cpuid = "{cpuid}",
+\t.model = "{model_c}",
 \t.event_table = {{
 \t\t.pmus = {event_tblname},
 \t\t.num_pmus = {event_size}
@@ -1518,6 +1532,7 @@ static const struct pmu_events_map pmu_events_map[] = {
   _args.output_file.write("""{
 \t.arch = 0,
 \t.cpuid = 0,
+\t.model = 0,
 \t.event_table = { 0, 0 },
 \t.metric_table = { 0 },
 }
@@ -1561,6 +1576,34 @@ int pmu_metrics_table__iterate_tables(pmu_metrics_table_iter_t fn, void *data)
 \t\tif (!pmu_sys_event_tables[i].metric_table.pmus)
 \t\t\tcontinue;
 \t\tret = fn(&pmu_sys_event_tables[i].metric_table, data);
+\t\tif (ret)
+\t\t\treturn ret;
+\t}
+\treturn 0;
+}
+
+int pmu_events_map__for_each(pmu_events_map_iter_fn fn, void *data)
+{
+\tfor (size_t i = 0; pmu_events_map[i].arch; i++) {
+\t\tconst struct pmu_events_map *m = &pmu_events_map[i];
+\t\tconst struct pmu_events_table *et = m->event_table.pmus ? &m->event_table : NULL;
+\t\tconst struct pmu_metrics_table *mt = m->metric_table.pmus ? &m->metric_table : NULL;
+\t\tint ret = fn(m->arch, m->cpuid, m->model, et, mt, data);
+
+\t\tif (ret)
+\t\t\treturn ret;
+\t}
+\treturn 0;
+}
+
+int pmu_sys_events__for_each(pmu_sys_events_iter_fn fn, void *data)
+{
+\tfor (size_t i = 0; pmu_sys_event_tables[i].name; i++) {
+\t\tconst struct pmu_sys_events *s = &pmu_sys_event_tables[i];
+\t\tconst struct pmu_events_table *et = s->event_table.pmus ? &s->event_table : NULL;
+\t\tconst struct pmu_metrics_table *mt = s->metric_table.pmus ? &s->metric_table : NULL;
+\t\tint ret = fn(s->arch, s->model, et, mt, data);
+
 \t\tif (ret)
 \t\t\treturn ret;
 \t}
@@ -1575,6 +1618,8 @@ def print_system_mapping_table() -> None:
   _args.output_file.write("""
 struct pmu_sys_events {
 \tconst char *name;
+\tconst char *arch;
+\tconst char *model;
 \tstruct pmu_events_table event_table;
 \tstruct pmu_metrics_table metric_table;
 };
@@ -1583,6 +1628,9 @@ static const struct pmu_sys_events pmu_sys_event_tables[] = {
 """)
   printed_metric_tables = []
   for tblname in _sys_event_tables:
+    sys_arch, sys_model = _sys_table_arch_model.get(tblname, ('', ''))
+    sys_arch_c = bytes_to_c_literal(sys_arch.encode('utf-8'))
+    sys_model_c = bytes_to_c_literal(sys_model.encode('utf-8'))
     _args.output_file.write(f"""\t{{
 \t\t.event_table = {{
 \t\t\t.pmus = {tblname},
@@ -1602,12 +1650,17 @@ static const struct pmu_sys_events pmu_sys_event_tables[] = {
       printed_metric_tables.append(metric_tblname)
     _args.output_file.write(f"""
 \t\t.name = \"{tblname}\",
+\t\t.arch = \"{sys_arch_c}\",
+\t\t.model = \"{sys_model_c}\",
 \t}},
 """)
   for tblname in _sys_metric_tables:
     if tblname in printed_metric_tables:
       continue
     mg_tblname, mg_size = _metricgroup_table_fields(tblname)
+    sys_arch, sys_model = _sys_table_arch_model.get(tblname, ('', ''))
+    sys_arch_c = bytes_to_c_literal(sys_arch.encode('utf-8'))
+    sys_model_c = bytes_to_c_literal(sys_model.encode('utf-8'))
     _args.output_file.write(f"""\t{{
 \t\t.metric_table = {{
 \t\t\t.name = "{tblname.replace('pmu_metrics__', '')}",
@@ -1617,6 +1670,8 @@ static const struct pmu_sys_events pmu_sys_event_tables[] = {
 \t\t\t.num_metricgroups = {mg_size},
 \t\t}},
 \t\t.name = \"{tblname}\",
+\t\t.arch = \"{sys_arch_c}\",
+\t\t.model = \"{sys_model_c}\",
 \t}},
 """)
   _args.output_file.write("""\t{
@@ -2673,7 +2728,9 @@ struct pmu_table_entry {
 }
 """)
     _args.output_file.write('const char *pmu_events__get_string(uint32_t offset);\n\n')
+  global _cur_arch
   for arch in archs:
+    _cur_arch = arch
     arch_path = f'{_args.starting_dir}/{arch}'
     ftw(arch_path, [], process_one_file)
     print_pending_events()
diff --git a/tools/perf/pmu-events/pmu-events.h b/tools/perf/pmu-events/pmu-events.h
index 73fb114e94d0..42d3b8bf1e8f 100644
--- a/tools/perf/pmu-events/pmu-events.h
+++ b/tools/perf/pmu-events/pmu-events.h
@@ -94,6 +94,40 @@ typedef int (*pmu_metric_iter_fn)(const struct pmu_metric *pm,
 typedef int (*pmu_metrics_table_iter_t)(const struct pmu_metrics_table *table,
 					void *data);
 
+/**
+ * typedef pmu_events_map_iter_fn - Callback for compiled-in CPU model map entries.
+ * @arch: Architecture name (e.g. "x86", "arm64", "common").
+ * @cpuid: CPUID match pattern from mapfile.csv.
+ * @model: Relative model path (e.g. "skylake", "arm/neoverse-n2-v2").
+ * @events_table: Compiled-in events table for this model (may be NULL).
+ * @metrics_table: Compiled-in metrics table for this model (may be NULL).
+ * @data: Opaque caller context pointer.
+ *
+ * Return: 0 to continue iteration, or non-zero to stop early.
+ */
+typedef int (*pmu_events_map_iter_fn)(const char *arch,
+				      const char *cpuid,
+				      const char *model,
+				      const struct pmu_events_table *events_table,
+				      const struct pmu_metrics_table *metrics_table,
+				      void *data);
+
+/**
+ * typedef pmu_sys_events_iter_fn - Callback for compiled-in system PMU tables.
+ * @arch: Architecture name (e.g. "arm64").
+ * @model: Relative system PMU model path (e.g. "hisilicon/hip09/sys").
+ * @events_table: Compiled-in system PMU events table (may be NULL).
+ * @metrics_table: Compiled-in system PMU metrics table (may be NULL).
+ * @data: Opaque caller context pointer.
+ *
+ * Return: 0 to continue iteration, or non-zero to stop early.
+ */
+typedef int (*pmu_sys_events_iter_fn)(const char *arch,
+				      const char *model,
+				      const struct pmu_events_table *events_table,
+				      const struct pmu_metrics_table *metrics_table,
+				      void *data);
+
 int pmu_events_table__for_each_event(const struct pmu_events_table *table,
 				    struct perf_pmu *pmu,
 				    pmu_event_iter_fn fn,
@@ -159,6 +193,23 @@ const struct pmu_events_table *find_sys_events_table(const char *name);
 const struct pmu_metrics_table *find_sys_metrics_table(const char *name);
 int pmu_for_each_sys_event(pmu_event_iter_fn fn, void *data);
 int pmu_for_each_sys_metric(pmu_metric_iter_fn fn, void *data);
+/**
+ * pmu_events_map__for_each - Iterate all compiled-in CPU model map entries.
+ * @fn: Callback invoked for each entry in pmu_events_map[].
+ * @data: Opaque caller context passed to @fn.
+ *
+ * Return: 0 on completion, or the first non-zero return value from @fn.
+ */
+int pmu_events_map__for_each(pmu_events_map_iter_fn fn, void *data);
+
+/**
+ * pmu_sys_events__for_each - Iterate all compiled-in system PMU table entries.
+ * @fn: Callback invoked for each entry in pmu_sys_event_tables[].
+ * @data: Opaque caller context passed to @fn.
+ *
+ * Return: 0 on completion, or the first non-zero return value from @fn.
+ */
+int pmu_sys_events__for_each(pmu_sys_events_iter_fn fn, void *data);
 
 const char *describe_metricgroup(const char *group);
 
-- 
2.56.1.915.g69d5ec7298-goog

