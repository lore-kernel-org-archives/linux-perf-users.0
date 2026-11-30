Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077240;
	b=x1Wvm2zhqtDDuDuH4cVZLtAjO1caMAwK5rtb8gKfvDEmR/KYvJ2qTE/Tzcdc0VYMq6MB
	 /qx/XRPHCcQ+Ew7keeDGluTbRb0ANfe0ogFzighR36oTeJFEhh5kFIbyz6Xa0+Qj0KkF/
	 cU5ArqB4gl4mX0WLUnw3wOnacXGeP6rmRRAjQJEPdg/l46tr2lPA1OJafw/xWKvNLRkXB
	 dS7IyymQBDcfEwfYmcf6+ByPcofOi6JPLQSKyhMzeADQ+axx5pc9bNumHhzcv31ynXCGU
	 zbGWfCP39z9QJJ05BVt6wDLKfsjzN/IwxAHXElNNWkN1T6WhYZjo47Ht4WECvnZ/TYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=AQTId/LJdMJZDaFTdjoigSgfCYfOH5Rk507UYt18G84=;
	b=AE3Isv+nGxUNNKl+Q+fX7MjTuC+izLEIe8e7M61NRcnYghiVQd4OAZHx8NVEi1OVZCAi
	 FiTW9O6GdD6qeH3xGhzhJ/ePqwGCxZATEF+2qEc54+rKm1/u8WzwciKr6VJ5oXhzxaoYf
	 BnxgetZJGIIaHFdNkfB4vx4QMlfjN87vXX+z3XaahbAyTJIEOoyUjhVuvBDQ5LXZ33DZm
	 6XhNVgHQa8Os9RjMrAtOd1smqRMtL0Z/DtmWoLr9qQj0KX5aumqgxKJKCVVorfNVRmo4m
	 FpBfiDuYHqJnrA9wCjZvp3pfJ5F6gjcKSxUzqkxtxvESpcR3bAa8lISRWVI1pp4uqlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eHtnQKqY;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F19F60A2601
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 22:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F19F60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eHtnQKqY
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so12132324eec.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 14:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796077238; x=1796682038; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AQTId/LJdMJZDaFTdjoigSgfCYfOH5Rk507UYt18G84=;
        b=eHtnQKqYl2jpL3kchmrJwmHNgV3votLEoqFCPtuJB+79Ao4jJ31SjEqDQ0w3O14xES
         Quhpw6gVzixiYntYKsj91nsY2GrPV0r5nYE+2znhXRfVpNVuVSqiKC+RjAlBKajGjYl2
         7r7huZSECPGldTi4tkdn5hS6lVx2MB8LMUIWoNTgmDQ9vAdS7VsclYvYvGVwuRGRgsVH
         Z3pRMzsWRhePHNQdLX8WGJPekHs+0uaFaxtApwX3Dzw0t8wSpGkJPAYhQVVDv3pFWhwg
         D5CAbkAjoUZR4ajn8QU+etlKR52L6PKqe5qcql1SHThNHrFIpVCJx4G+RqEV1pl5+wUO
         pZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077238; x=1796682038;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AQTId/LJdMJZDaFTdjoigSgfCYfOH5Rk507UYt18G84=;
        b=UipBUCTPqbCdzb1b+XsoLAUYMh7BbOkEUElFBznVZaf8AMqcBvxPiFRMYO10WY51zA
         k4Pt0zwDgw6bnVe4DpgyTr9hN4cNhr8nhR05JlxS39j4z/PX+vGf0CQhKW8GP8kPJ6JW
         IBqpqRG1Yv0HRk8S0ysEyBNIdRGM4NyC17alJWaqTkZ2t6kI3zy6x7cIa+fB2bw3ng/M
         6vY+lQTRcGXZCtp2O/XfpsWc+ETy9JcpYstgfRBHRQt/oEdHBtNPgUsyje3xBYd+Q5rp
         +F+9UZIfX7P6BAhByYL2S7gtqvgegGUJv4bqHyZ6eT3mA7lM39MtgiHvinvB02DeTFJR
         xqOw==
X-Forwarded-Encrypted: i=1; AL+hErHHxnvnCXX3KK57HUV8bCnUIRK9OMzq7X2TGubNhfhDAyvO7Eb7c04iXQvr8szRtigv+dCEX/4cp3Psw6e/0Vxl@vger.kernel.org
X-Gm-Message-State: APuU4Z/IUxPo7MO83FHsxfwnLLH0fK23+1J0rmIRjHSKlmnDT0klMlat
	zUOri5b10VHczrhAqjfM2z2yNUYIM7MrHwcsVLoWgcSu5YmG7R3Ui6UtOzdvmpSfuoahQNiKWyg
	jaTYDx56pXw==
X-Received: from dycpp14.prod.google.com ([2002:a05:7301:dd8e:b0:385:7971:db60])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f68e:b0:36d:4560:dd38
 with SMTP id 5a478bee46e88-38571807cecmr31525082eec.37.1796077237968; Mon, 30
 Nov 2026 14:20:37 -0800 (PST)
Date: Mon, 30 Nov 2026 14:20:06 -0800
In-Reply-To: <20261130222008.4189072-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130222008.4189072-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130222008.4189072-10-irogers@google.com>
Subject: [PATCH v3 09/11] perf jevents: Scope metricgroup descriptions to
 struct pmu_metrics_table
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Athira Rajeev <atrajeev@linux.ibm.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Currently jevents.py merges all *metricgroups.json files across every
processed architecture and CPU model into a single global
metricgroups[][2] array searched by describe_metricgroup(). That has
two bugs when multiple models or architectures are compiled in (as with
JEVENTS_ARCH=all):

1. Cross-architecture leakage: a metricgroup on one architecture with
   no description of its own inherits an unrelated architecture's
   description. For example, on PowerPC, nest_metrics.json defines
   Memory_BW without a description, so building with JEVENTS_ARCH=all
   caused 'perf list' on PowerPC to display x86's "Grouping from
   Top-down Microarchitecture Analysis Metrics spreadsheet" description.
2. Cross-model clobbering within an architecture: AMD Zen and Intel
   models define different descriptions for the same metricgroup name
   (for example, lpm_cpu_power is "Processor socket power consumption
   estimates" on AMD Zen vs "Running Average Power Limit (RAPL) power
   consumption estimates" on Intel), so whichever file was processed
   last overwrote the other.

Track metricgroup descriptions per metric table in jevents.py, emit
deduplicated static struct pmu_metricgroup_entry arrays, and attach
.metricgroups and .num_metricgroups to each struct pmu_metrics_table
(covering core, common, test, and sys metric tables). Expose
pmu_metrics_table__describe_metricgroup(table, group) in pmu-events.h
and implement describe_metricgroup(group) by querying the host's
pmu_metrics_table__find() followed by pmu_metrics_table__default().

Regenerate empty-pmu-events.c accordingly.

Fixes: 66c6e0c10027 ("perf jevents: Add support for metricgroup descriptions")
Reported-by: Athira Rajeev <atrajeev@linux.ibm.com>
Closes: https://lore.kernel.org/linux-perf-users/A5B66C3D-C42E-4C9F-9C57-B71941F55A40@linux.ibm.com/
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/empty-pmu-events.c |  45 +++++--
 tools/perf/pmu-events/jevents.py         | 153 ++++++++++++++++-------
 tools/perf/pmu-events/pmu-events.h       |   2 +
 3 files changed, 147 insertions(+), 53 deletions(-)

diff --git a/tools/perf/pmu-events/empty-pmu-events.c b/tools/perf/pmu-events/empty-pmu-events.c
index 46a32a4cb9d6..397e9ccb495a 100644
--- a/tools/perf/pmu-events/empty-pmu-events.c
+++ b/tools/perf/pmu-events/empty-pmu-events.c
@@ -5387,6 +5387,11 @@ static const struct pmu_table_entry pmu_events__test_soc_sys[] = {
 };
 
 
+struct pmu_metricgroup_entry {
+	uint32_t name_offset;
+	uint32_t desc_offset;
+};
+
 /* Struct used to make the PMU event table implementation opaque to callers. */
 struct pmu_events_table {
 	const struct pmu_table_entry *pmus;
@@ -5398,6 +5403,8 @@ struct pmu_metrics_table {
 	const char *name;
 	const struct pmu_table_entry *pmus;
 	uint32_t num_pmus;
+	const struct pmu_metricgroup_entry *metricgroups;
+	uint32_t num_metricgroups;
 };
 
 /*
@@ -5431,6 +5438,8 @@ static const struct pmu_events_map pmu_events_map[] = {
 		.name = "common",
 		.pmus = pmu_metrics__common,
 		.num_pmus = ARRAY_SIZE(pmu_metrics__common),
+		.metricgroups = NULL,
+		.num_metricgroups = 0,
 	},
 },
 {
@@ -5444,6 +5453,8 @@ static const struct pmu_events_map pmu_events_map[] = {
 		.name = "test_soc_cpu",
 		.pmus = pmu_metrics__test_soc_cpu,
 		.num_pmus = ARRAY_SIZE(pmu_metrics__test_soc_cpu),
+		.metricgroups = NULL,
+		.num_metricgroups = 0,
 	}
 },
 {
@@ -6033,17 +6044,18 @@ int pmu_metrics_table__iterate_tables(pmu_metrics_table_iter_t fn, void *data)
 	return 0;
 }
 
-static const uint32_t metricgroups[][2] = {
-
-};
-
-const char *describe_metricgroup(const char *group)
+const char *pmu_metrics_table__describe_metricgroup(const struct pmu_metrics_table *table,
+						    const char *group)
 {
-	int low = 0, high = (int)ARRAY_SIZE(metricgroups) - 1;
+	size_t low = 0, high;
 
-	while (low <= high) {
-		int mid = (low + high) / 2;
-		const char *mgroup = pmu_events__get_string(metricgroups[mid][0]);
+	if (!table || !table->metricgroups || !group)
+		return NULL;
+
+	high = table->num_metricgroups;
+	while (low < high) {
+		size_t mid = low + (high - low) / 2;
+		const char *mgroup = pmu_events__get_string(table->metricgroups[mid].name_offset);
 		int cmp;
 
 		if (!mgroup)
@@ -6052,11 +6064,22 @@ const char *describe_metricgroup(const char *group)
 		cmp = strcmp(mgroup, group);
 
 		if (cmp == 0)
-			return pmu_events__get_string(metricgroups[mid][1]);
+			return pmu_events__get_string(table->metricgroups[mid].desc_offset);
 		else if (cmp < 0)
 			low = mid + 1;
 		else
-			high = mid - 1;
+			high = mid;
 	}
 	return NULL;
 }
+
+const char *describe_metricgroup(const char *group)
+{
+	const char *desc = pmu_metrics_table__describe_metricgroup(pmu_metrics_table__find(),
+								   group);
+
+	if (desc)
+		return desc;
+
+	return pmu_metrics_table__describe_metricgroup(pmu_metrics_table__default(), group);
+}
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 0027d5718dae..50bfce7d07d4 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -38,8 +38,12 @@ _pending_metrics: list["JsonEvent"] = []
 _pending_metrics_tblname: Optional[str] = None
 # Global BigCString shared by all structures.
 _bcs: "BigCString"
-# Map from the name of a metric group to a description of the group.
-_metricgroups: Dict[bytes, bytes] = {}
+# Map from metric table name (e.g. 'pmu_metrics__skylake') to its
+# metric group name -> description map.
+_metricgroups: Dict[str, Dict[bytes, bytes]] = collections.defaultdict(dict)
+# Map from metric table name to the emitted C symbol name of its
+# deduplicated metricgroup array.
+_metricgroup_tables: Dict[str, str] = {}
 # Order specific JsonEvent attributes will be visited.
 _json_event_attributes = [
     # cmp_sevent related attributes.
@@ -1291,6 +1295,7 @@ def preprocess_one_file(parents: Sequence[str], item: os.DirEntry) -> None:
 
   assert _bcs is not None
   if item.name.endswith('metricgroups.json'):
+    metric_tblname = file_name_to_table_name('pmu_metrics_', parents[:-1], parents[-1])
     with open(item.path, encoding='utf-8') as f:
       metricgroup_descriptions = json.load(f)
     for mgroup in metricgroup_descriptions:
@@ -1299,7 +1304,7 @@ def preprocess_one_file(parents: Sequence[str], item: os.DirEntry) -> None:
       mgroup_bytes = (mgroup + '\0').encode('utf-8')
       _bcs.add(mgroup_bytes, is_metric=True)
       _bcs.add(description, is_metric=True)
-      _metricgroups[mgroup_bytes] = description
+      _metricgroups[metric_tblname][mgroup_bytes] = description
     return
 
   topic = get_topic(item.name)
@@ -1347,6 +1352,47 @@ def process_one_file(parents: Sequence[str], item: os.DirEntry) -> None:
   add_events_table_entries(item, get_topic(item.name))
 
 
+def _metricgroup_table_fields(metric_tblname: str) -> Tuple[str, str]:
+  """Return (symbol, size_expr) for a metric table's metricgroup descriptions."""
+  sym = _metricgroup_tables.get(metric_tblname)
+  if sym:
+    return sym, f'ARRAY_SIZE({sym})'
+  return 'NULL', '0'
+
+
+def print_metricgroup_tables() -> None:
+  """Emit deduplicated per-table metricgroup description arrays."""
+  assert _args is not None
+  _args.output_file.write("""
+struct pmu_metricgroup_entry {
+\tuint32_t name_offset;
+\tuint32_t desc_offset;
+};
+""")
+  seen_tables: Dict[Tuple[Tuple[bytes, bytes], ...], str] = {}
+  for metric_tblname in sorted(_metricgroups):
+    mgroups = _metricgroups[metric_tblname]
+    if not mgroups:
+      continue
+    entries = tuple(sorted(mgroups.items()))
+    if entries in seen_tables:
+      _metricgroup_tables[metric_tblname] = seen_tables[entries]
+      continue
+    sym_name = metric_tblname.replace('pmu_metrics__', 'pmu_metricgroups__', 1)
+    seen_tables[entries] = sym_name
+    _metricgroup_tables[metric_tblname] = sym_name
+    _args.output_file.write(f"""
+static const struct pmu_metricgroup_entry {sym_name}[] = {{
+""")
+    for mgroup, description in entries:
+      mgroup_comment = bytes_to_c_literal(mgroup).replace('*/', r'\*\/')
+      desc_comment = bytes_to_c_literal(description).replace('*/', r'\*\/')
+      _args.output_file.write(
+          f'\t{{ {_bcs.offsets[mgroup]}, {_bcs.offsets[description]} }}, /* {mgroup_comment} => {desc_comment} */\n'
+      )
+    _args.output_file.write('};\n')
+
+
 def print_mapping_table(archs: Sequence[str]) -> None:
   """Read the mapfile and generate the struct from cpuid string to event table."""
   assert _args is not None
@@ -1362,6 +1408,8 @@ struct pmu_metrics_table {
 \tconst char *name;
 \tconst struct pmu_table_entry *pmus;
 \tuint32_t num_pmus;
+\tconst struct pmu_metricgroup_entry *metricgroups;
+\tuint32_t num_metricgroups;
 };
 
 /*
@@ -1387,34 +1435,40 @@ static const struct pmu_events_map pmu_events_map[] = {
 """)
   for arch in archs:
     if arch == 'test':
-      _args.output_file.write("""{
+      mg_tblname, mg_size = _metricgroup_table_fields('pmu_metrics__test_soc_cpu')
+      _args.output_file.write(f"""{{
 \t.arch = "testarch",
 \t.cpuid = "testcpu",
-\t.event_table = {
+\t.event_table = {{
 \t\t.pmus = pmu_events__test_soc_cpu,
 \t\t.num_pmus = ARRAY_SIZE(pmu_events__test_soc_cpu),
-\t},
-\t.metric_table = {
+\t}},
+\t.metric_table = {{
 \t\t.name = "test_soc_cpu",
 \t\t.pmus = pmu_metrics__test_soc_cpu,
 \t\t.num_pmus = ARRAY_SIZE(pmu_metrics__test_soc_cpu),
-\t}
-},
+\t\t.metricgroups = {mg_tblname},
+\t\t.num_metricgroups = {mg_size},
+\t}}
+}},
 """)
     elif arch == 'common':
-      _args.output_file.write("""{
+      mg_tblname, mg_size = _metricgroup_table_fields('pmu_metrics__common')
+      _args.output_file.write(f"""{{
 \t.arch = "common",
 \t.cpuid = "common",
-\t.event_table = {
+\t.event_table = {{
 \t\t.pmus = pmu_events__common,
 \t\t.num_pmus = ARRAY_SIZE(pmu_events__common),
-\t},
-\t.metric_table = {
+\t}},
+\t.metric_table = {{
 \t\t.name = "common",
 \t\t.pmus = pmu_metrics__common,
 \t\t.num_pmus = ARRAY_SIZE(pmu_metrics__common),
-\t},
-},
+\t\t.metricgroups = {mg_tblname},
+\t\t.num_metricgroups = {mg_size},
+\t}},
+}},
 """)
     else:
       with open(f'{_args.starting_dir}/{arch}/mapfile.csv', encoding='utf-8') as csvfile:
@@ -1429,15 +1483,17 @@ static const struct pmu_events_map pmu_events_map[] = {
             else:
               event_tblname = 'NULL'
               event_size = '0'
-            metric_tblname = file_name_to_table_name('pmu_metrics_', [], row[2].replace('/', '_'))
-            if metric_tblname in _metric_tables:
-              metric_name = f'"{metric_tblname.replace("pmu_metrics__", "")}"'
-              metric_size = f'ARRAY_SIZE({metric_tblname})'
+            metric_tblname_raw = file_name_to_table_name('pmu_metrics_', [], row[2].replace('/', '_'))
+            mg_tblname, mg_size = _metricgroup_table_fields(metric_tblname_raw)
+            if metric_tblname_raw in _metric_tables:
+              metric_name = f'"{metric_tblname_raw.replace("pmu_metrics__", "")}"'
+              metric_tblname = metric_tblname_raw
+              metric_size = f'ARRAY_SIZE({metric_tblname_raw})'
             else:
               metric_name = 'NULL'
               metric_tblname = 'NULL'
               metric_size = '0'
-            if event_size == '0' and metric_size == '0':
+            if event_size == '0' and metric_size == '0' and mg_size == '0':
               continue
             cpuid = row[0].replace('\\', '\\\\')
             _args.output_file.write(f"""{{
@@ -1450,7 +1506,9 @@ static const struct pmu_events_map pmu_events_map[] = {
 \t.metric_table = {{
 \t\t.name = {metric_name},
 \t\t.pmus = {metric_tblname},
-\t\t.num_pmus = {metric_size}
+\t\t.num_pmus = {metric_size},
+\t\t.metricgroups = {mg_tblname},
+\t\t.num_metricgroups = {mg_size},
 \t}}
 }},
 """)
@@ -1531,11 +1589,14 @@ static const struct pmu_sys_events pmu_sys_event_tables[] = {
 \t\t}},""")
     metric_tblname = _sys_event_table_to_metric_table_mapping[tblname]
     if metric_tblname in _sys_metric_tables:
+      mg_tblname, mg_size = _metricgroup_table_fields(metric_tblname)
       _args.output_file.write(f"""
 \t\t.metric_table = {{
 \t\t\t.name = "{metric_tblname.replace('pmu_metrics__', '')}",
 \t\t\t.pmus = {metric_tblname},
-\t\t\t.num_pmus = ARRAY_SIZE({metric_tblname})
+\t\t\t.num_pmus = ARRAY_SIZE({metric_tblname}),
+\t\t\t.metricgroups = {mg_tblname},
+\t\t\t.num_metricgroups = {mg_size},
 \t\t}},""")
       printed_metric_tables.append(metric_tblname)
     _args.output_file.write(f"""
@@ -1545,11 +1606,14 @@ static const struct pmu_sys_events pmu_sys_event_tables[] = {
   for tblname in _sys_metric_tables:
     if tblname in printed_metric_tables:
       continue
+    mg_tblname, mg_size = _metricgroup_table_fields(tblname)
     _args.output_file.write(f"""\t{{
 \t\t.metric_table = {{
 \t\t\t.name = "{tblname.replace('pmu_metrics__', '')}",
 \t\t\t.pmus = {tblname},
-\t\t\t.num_pmus = ARRAY_SIZE({tblname})
+\t\t\t.num_pmus = ARRAY_SIZE({tblname}),
+\t\t\t.metricgroups = {mg_tblname},
+\t\t\t.num_metricgroups = {mg_size},
 \t\t}},
 \t\t.name = \"{tblname}\",
 \t}},
@@ -2059,25 +2123,18 @@ int pmu_for_each_sys_metric(pmu_metric_iter_fn fn, void *data)
 def print_metricgroups() -> None:
   assert _args is not None
   _args.output_file.write("""
-static const uint32_t metricgroups[][2] = {
-""")
-  for mgroup in sorted(_metricgroups):
-    description = _metricgroups[mgroup]
-    mgroup_comment = bytes_to_c_literal(mgroup).replace('*/', r'\*\/')
-    desc_comment = bytes_to_c_literal(description).replace('*/', r'\*\/')
-    _args.output_file.write(
-        f'\t{{ {_bcs.offsets[mgroup]}, {_bcs.offsets[description]} }}, /* {mgroup_comment} => {desc_comment} */\n'
-    )
-  _args.output_file.write("""
-};
-
-const char *describe_metricgroup(const char *group)
+const char *pmu_metrics_table__describe_metricgroup(const struct pmu_metrics_table *table,
+\t\t\t\t\t\t    const char *group)
 {
-\tint low = 0, high = (int)ARRAY_SIZE(metricgroups) - 1;
+\tsize_t low = 0, high;
 
-\twhile (low <= high) {
-\t\tint mid = (low + high) / 2;
-\t\tconst char *mgroup = pmu_events__get_string(metricgroups[mid][0]);
+\tif (!table || !table->metricgroups || !group)
+\t\treturn NULL;
+
+\thigh = table->num_metricgroups;
+\twhile (low < high) {
+\t\tsize_t mid = low + (high - low) / 2;
+\t\tconst char *mgroup = pmu_events__get_string(table->metricgroups[mid].name_offset);
 \t\tint cmp;
 
 \t\tif (!mgroup)
@@ -2086,14 +2143,25 @@ const char *describe_metricgroup(const char *group)
 \t\tcmp = strcmp(mgroup, group);
 
 \t\tif (cmp == 0)
-\t\t\treturn pmu_events__get_string(metricgroups[mid][1]);
+\t\t\treturn pmu_events__get_string(table->metricgroups[mid].desc_offset);
 \t\telse if (cmp < 0)
 \t\t\tlow = mid + 1;
 \t\telse
-\t\t\thigh = mid - 1;
+\t\t\thigh = mid;
 \t}
 \treturn NULL;
 }
+
+const char *describe_metricgroup(const char *group)
+{
+\tconst char *desc = pmu_metrics_table__describe_metricgroup(pmu_metrics_table__find(),
+\t\t\t\t\t\t\t\t   group);
+
+\tif (desc)
+\t\treturn desc;
+
+\treturn pmu_metrics_table__describe_metricgroup(pmu_metrics_table__default(), group);
+}
 """)
 
 # Upper bound on the number of workers reading JSON files in parallel.
@@ -2289,6 +2357,7 @@ struct pmu_table_entry {
     print_pending_events()
     print_pending_metrics()
 
+  print_metricgroup_tables()
   print_mapping_table(archs)
   print_system_mapping_table()
   _args.output_file.write('/* clang-format on */\n')
diff --git a/tools/perf/pmu-events/pmu-events.h b/tools/perf/pmu-events/pmu-events.h
index cb55c9fbca43..3d1b2090f67f 100644
--- a/tools/perf/pmu-events/pmu-events.h
+++ b/tools/perf/pmu-events/pmu-events.h
@@ -129,6 +129,8 @@ int pmu_metrics_table__find_metric(const struct pmu_metrics_table *table,
 				   const char *metric,
 				   pmu_metric_iter_fn fn,
 				   void *data);
+const char *pmu_metrics_table__describe_metricgroup(const struct pmu_metrics_table *table,
+						    const char *group);
 
 const struct pmu_events_table *perf_pmu__find_events_table(struct perf_pmu *pmu);
 const struct pmu_events_table *perf_pmu__default_core_events_table(void);
-- 
2.56.1.839.g22a8290db9-goog

