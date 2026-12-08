Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763084;
	b=lxnmJc+rlUrGZzLPnzWEH9Gb47aU2NV5g051xVoReWUKkAF65N4m1fOeeoQtxauipYQ6
	 YVUHitspeIam/ejv4hl5YrxInHuVu5jOPdRmks4FcNLMvB8cXc4McS0Xk4LnclsX3WPYv
	 6P7464xd5CF46Uu/KXk/mPtn5eStpVAW+haXeVr0VWkvVjd4dwWBp9gLLtGLgkvn3hWvQ
	 wtws5lgPoZ/cS4vmSugGNWsNiFGi2JdvMfhlJTrda2MuN+fpO1P3TgMti+diblBBapJzO
	 CaNyH+QTSBO5omMFqCU5wxz7wgxxXjHeGfC2afm5n3SXwVGOIp05NpTpvWIKSCZsSyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=z4zznYnWZmg5imGyiAo54o+JL/+ELC0YqHIYE7cGckk=;
	b=CM1XRm3WjEcZ7tYq8POgUUUCAhbYlHIoXjt0o0JyyP065S5uMVhM3WypfVws5pV6dIN8
	 hp/83SqwBJv4toAgoRsv+lGt2zLAGaQKBF3ymbWSVn5bX1L7nq5ZYwP/2oWF2gpMGBhnB
	 +l0gynR3wwHa4tBljtYnhaSP/qg4JP/h57wj8AT7vi1JEsvQjw5UsSP0XyZHMqzmI5ymA
	 JKPuQx45wFkyQfgu2uT8sLqIuwtpoXRD0KhlA/BetcbIk/X2NhS6/TXwI9FrjxoBoEPH1
	 gDnx4/kSZCNxOpiqnVC6RbPlhk2IgYXqFPdgpCdcHxcEPFgJjm0COOv34IHoqjPjrkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cbyNqUdh;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DC9606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22DC9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cbyNqUdh
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b588e4bd7fso347937c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796763082; x=1797367882; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z4zznYnWZmg5imGyiAo54o+JL/+ELC0YqHIYE7cGckk=;
        b=cbyNqUdhBjgqq/TvPuDsQGTf+TeWIE8EyIDbBTcapKewCMmfybDmZ8gQlKRcO9LmYN
         qgBmem6SgsxIRdAOQXTI1i7F0HaaiAnPN47KLHGnCVL/rQc6cp4I1eyBDovEBWW5xw2l
         At1Cn3egpekuy8qAQ5bbh68xJNDhpYhp/UvY1YpDfc7pZFVjPnIzE8PmkQYh/4iO+qrt
         JsgGs51dXHU+2BPvPZrJ1N3za/Li1fgvKKmCyOZSwl9GqFY0IVrGUZfSyZy/XWd0GEkK
         KV09a/GNPB9ZPuuh0CFIIRkTHRay6la6a3vP7rXT3suCCpq6FWJHmE5NCr8zMRT30NhB
         d5IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763082; x=1797367882;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z4zznYnWZmg5imGyiAo54o+JL/+ELC0YqHIYE7cGckk=;
        b=c7XLneVc9cyJG+rUPpPWBuyltn9SFCYCEfUgnvz32R7+84plR7jDOvWYbMYqfntduq
         F6kaJojPwdlWopmH/6mpHJnScwRdpASMSgxWPEb6s0bchWFtTQioG43RIEywmoo1Sw9Q
         IQ1OLsyGQAUo0OPvyOBRQkenjSVqKFa5aPfCKLLTFO34mhwxcFxzAZdt6L8GJM3q/6c+
         tF/szDMfgzPERePDgxY9ZnFqhhsW1RnvZ1sBWmtFRSHvkL1ok3tNsg2G+EOkA12iPi6f
         m/hMdzdgcGfX0ARr8ps6HXpwLTia5qtbvZ6YaWO84r2UWYzP+8Fgoe2DAKgwaVgx9wJ4
         4byQ==
X-Forwarded-Encrypted: i=1; AL+hErFwc8d2ldVkvrlROP71Z0mqVinwIDPleivWkYasBc9in4O9jkaiq+I3/t6N0lhXIJcOEgBDnBzNGt3g7WMuGTCr@vger.kernel.org
X-Gm-Message-State: APuU4Z9S76r4dTjwl6ltPH8OavzkJCQzPF4KuEPJQtG+GsnOjPANRixt
	MXSN1LUwbRbD661GuLM/W4zZfwKQVKrRkpzEyfTGSniZlmGuOMCNLVaZdmtd4YjQbTxx3d2Uvpt
	rawPm1PfX7Q==
X-Received: from dlfz2-n1.prod.google.com ([2002:a05:701a:8442:10b0:1a7:f7dd:f258])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:ca08:b0:1b3:a22e:b74d
 with SMTP id a92af1059eb24-1b5fe88634bmr315858c88.34.1796763081947; Tue, 08
 Dec 2026 12:51:21 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:52 -0800
In-Reply-To: <20261208204900.2063768-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208204900.2063768-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208204900.2063768-4-irogers@google.com>
Subject: [PATCH v3 03/11] perf jevents: Replace ftw() with in-memory tree map
 and ignore backups
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Refactor the repeated os.scandir()/ftw() passes and the stateful
is_leaf_dir_ignoring_sys() helper in tools/perf/pmu-events/jevents.py
into a single in-memory map of (arch, parents) -> {filename: path}
populated by scan_arch_tree() and emitted by process_model_files().
Grouping directly by parent directory also avoids misfiling JSON files
that sort alphabetically after a sibling "sys" subdirectory.

Harden directory and file discovery against backup and stray JSON files
that previously broke builds by reusing metric.IsValidDirName() and
metric.IsValidJsonFilename():
- Skip hidden entries (including Emacs ".#*.json" lockfiles) and
  directories containing dots (e.g. "skylake.bak/").
- Skip multi-dot backup JSONs (e.g. "cache.bak.json", "cache.orig.json")
  and git mergetool backups ("*_{BACKUP,BASE,LOCAL,REMOTE}_<pid>.json");
  no checked-in file under pmu-events/arch/ matches these patterns.
- Record JsonEvent.source_path so duplicate-event assertions report
  both conflicting file paths.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/jevents.py | 184 +++++++++++++++----------------
 1 file changed, 88 insertions(+), 96 deletions(-)

diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 50bfce7d07d4..9a481d824a30 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -91,6 +91,19 @@ _valid_keys: Set[str] = {
     'ThreadMask', 'UMask', 'Unit',
 }
 
+
+def _parents_match_model(parents: Sequence[str], model_arg: str) -> bool:
+  """Return True if directory components match the --model filter."""
+  if model_arg == 'all':
+    return True
+  models = model_arg.split(',')
+  check_depth = models[0].count('/')
+  if len(parents) <= check_depth:
+    return True
+  prefix = '/'.join(parents[:check_depth + 1])
+  return 'test' in prefix or 'common' in prefix or prefix in models
+
+
 def file_name_to_table_name(prefix: str, parents: Sequence[str],
                             dirname: str) -> str:
   """Generate a C table name from directory names."""
@@ -978,6 +991,7 @@ class JsonEvent:
     legacy_cache_config = int(jd['LegacyCacheCode'], 0) if 'LegacyCacheCode' in jd else None
     self.name = jd['EventName'].lower() if 'EventName' in jd else None
     self.topic = ''
+    self.source_path = ''
     self.compat = jd.get('Compat')
     self.desc = fixdesc(jd.get('BriefDescription'))
     self.long_desc = fixdesc(jd.get('PublicDescription'))
@@ -1118,6 +1132,7 @@ def _read_json_events_impl(path: str, topic: str) -> Sequence[JsonEvent]:
   metrics: list[Tuple[str, str, metric.Expression]] = []
   for event in events:
     event.topic = topic
+    event.source_path = path
     if event.metric_name and '-' not in event.metric_name:
       metrics.append((event.pmu, event.metric_name, event.metric_expr))
   updates = metric.RewriteMetricsInTermsOfOthers(metrics)
@@ -1134,24 +1149,22 @@ def read_json_events(path: str, topic: str) -> Sequence[JsonEvent]:
     _json_cache[key] = _read_json_events_impl(path, topic)
   return _json_cache[key]
 
-def preprocess_arch_std_files(archpath: str) -> None:
+def preprocess_arch_std_files(arch_std_files: Dict[str, str], arch: str) -> None:
   """Read in all architecture standard events."""
-  for item in os.scandir(archpath):
-    if not item.is_file() or not item.name.endswith('.json'):
-      continue
+  for filename, full_path in sorted(arch_std_files.items()):
     try:
-      for event in read_json_events(item.path, topic=''):
+      for event in read_json_events(full_path, topic=''):
         if event.name:
           _arch_std_events[event.name.lower()] = event
         if event.metric_name:
           _arch_std_events[event.metric_name.lower()] = event
     except Exception as e:
-        raise RuntimeError(f'Failure processing \'{item.name}\' in \'{archpath}\'') from e
+      raise RuntimeError(f"Failure processing '{filename}' in arch '{arch}'") from e
 
 
-def add_events_table_entries(item: os.DirEntry, topic: str) -> None:
+def add_events_table_entries(path: str, topic: str) -> None:
   """Add contents of file to _pending_events table."""
-  for e in read_json_events(item.path, topic):
+  for e in read_json_events(path, topic):
     if e.name:
       _pending_events.append(e)
     if e.metric_name and not any(e.metric_name == x.metric_name and
@@ -1184,11 +1197,15 @@ def print_pending_events() -> None:
   first = True
   last_pmu = None
   last_name = None
+  last_path = None
   pmus: Set[Tuple[str, str]] = set()
   assert _args is not None
   for event in sorted(_pending_events, key=event_cmp_key):
     if last_pmu and last_pmu == event.pmu:
-      assert event.name != last_name, f"Duplicate event: {last_pmu}/{last_name}/ in {_pending_events_tblname}"
+      assert event.name != last_name, (
+          f"Duplicate event: {last_pmu}/{last_name}/ in {_pending_events_tblname} "
+          f"(from '{last_path}' and '{event.source_path}')"
+      )
     if event.pmu != last_pmu:
       if not first:
         _args.output_file.write('};\n')
@@ -1201,6 +1218,7 @@ def print_pending_events() -> None:
 
     _args.output_file.write(event.to_c_string(is_metric=False))
     last_name = event.name
+    last_path = event.source_path
   _pending_events = []
 
   _args.output_file.write(f"""
@@ -1279,24 +1297,12 @@ def get_topic(topic: str) -> str:
     return 'metrics'
   return topic.removesuffix('.json').replace('-', ' ')
 
-def preprocess_one_file(parents: Sequence[str], item: os.DirEntry) -> None:
-  if item.is_dir():
-    return
-
-  # base dir or too deep
-  level = len(parents)
-  if level == 0 or level > 4:
-    return
-
-  # Ignore other directories. If the file name does not have a .json
-  # extension, ignore it. It could be a readme.txt for instance.
-  if not item.is_file() or not item.name.endswith('.json'):
-    return
-
+def preprocess_one_file(parents: Sequence[str], filename: str, path: str) -> None:
+  """Add strings and metricgroup descriptions from a JSON file to BigCString."""
   assert _bcs is not None
-  if item.name.endswith('metricgroups.json'):
+  if filename.endswith('metricgroups.json'):
     metric_tblname = file_name_to_table_name('pmu_metrics_', parents[:-1], parents[-1])
-    with open(item.path, encoding='utf-8') as f:
+    with open(path, encoding='utf-8') as f:
       metricgroup_descriptions = json.load(f)
     for mgroup in metricgroup_descriptions:
       assert len(mgroup) > 1, parents
@@ -1307,49 +1313,30 @@ def preprocess_one_file(parents: Sequence[str], item: os.DirEntry) -> None:
       _metricgroups[metric_tblname][mgroup_bytes] = description
     return
 
-  topic = get_topic(item.name)
-  for event in read_json_events(item.path, topic):
+  topic = get_topic(filename)
+  for event in read_json_events(path, topic):
     if event.name:
       _bcs.add(event.build_bytes(is_metric=False), is_metric=False)
     if event.metric_name:
       _bcs.add(event.build_bytes(is_metric=True), is_metric=True)
 
-def process_one_file(parents: Sequence[str], item: os.DirEntry) -> None:
-  """Process a JSON file during the main walk."""
-  def is_leaf_dir_ignoring_sys(path: str) -> bool:
-    for item in os.scandir(path):
-      if item.is_dir() and item.name != 'sys':
-        return False
-    return True
-
-  # Model directories are leaves (ignoring possible sys
-  # directories). The FTW will walk into the directory next. Flush
-  # pending events and metrics and update the table names for the new
-  # model directory.
-  if item.is_dir() and is_leaf_dir_ignoring_sys(item.path):
-    print_pending_events()
-    print_pending_metrics()
-
-    global _pending_events_tblname
-    _pending_events_tblname = file_name_to_table_name('pmu_events_', parents, item.name)
-    global _pending_metrics_tblname
-    _pending_metrics_tblname = file_name_to_table_name('pmu_metrics_', parents, item.name)
-
-    if item.name == 'sys':
-      _sys_event_table_to_metric_table_mapping[_pending_events_tblname] = _pending_metrics_tblname
-    return
 
-  # base dir or too deep
-  level = len(parents)
-  if level == 0 or level > 4:
-    return
+def process_model_files(parents: Sequence[str], files: Dict[str, str]) -> None:
+  """Emit event and metric tables for one model (or sys) directory."""
+  global _pending_events_tblname
+  global _pending_metrics_tblname
+  _pending_events_tblname = file_name_to_table_name('pmu_events_', parents[:-1], parents[-1])
+  _pending_metrics_tblname = file_name_to_table_name('pmu_metrics_', parents[:-1], parents[-1])
+  if parents[-1] == 'sys':
+    _sys_event_table_to_metric_table_mapping[_pending_events_tblname] = _pending_metrics_tblname
 
-  # Ignore other directories. If the file name does not have a .json
-  # extension, ignore it. It could be a readme.txt for instance.
-  if not item.is_file() or not item.name.endswith('.json') or item.name.endswith('metricgroups.json'):
-    return
+  for filename, path in sorted(files.items()):
+    if filename.endswith('metricgroups.json'):
+      continue
+    add_events_table_entries(path, get_topic(filename))
 
-  add_events_table_entries(item, get_topic(item.name))
+  print_pending_events()
+  print_pending_metrics()
 
 
 def _metricgroup_table_fields(metric_tblname: str) -> Tuple[str, str]:
@@ -2188,25 +2175,6 @@ def main() -> None:
       return path
     raise argparse.ArgumentTypeError(f'\'{path}\' is not a valid directory')
 
-  def ftw(path: str, parents: Sequence[str],
-          action: Callable[[Sequence[str], os.DirEntry], None]) -> None:
-    """Replicate the directory/file walking behavior of C's file tree walk."""
-    assert _args is not None
-    for item in sorted(os.scandir(path), key=lambda e: e.name):
-      if _args.model != 'all' and item.is_dir():
-        # Check if the model matches one in _args.model.
-        if len(parents) == _args.model.split(',')[0].count('/'):
-          # We're testing the correct directory.
-          item_path = '/'.join(parents) + ('/' if len(parents) > 0 else '') + item.name
-          if 'test' not in item_path and 'common' not in item_path and item_path not in _args.model.split(','):
-            continue
-      try:
-        action(parents, item)
-      except Exception as e:
-        raise RuntimeError(f'Action failure for \'{item.name}\' in {parents}') from e
-      if item.is_dir():
-        ftw(item.path, list(parents) + [item.name], action)
-
   ap = argparse.ArgumentParser()
   ap.add_argument(
       '--compress',
@@ -2232,6 +2200,7 @@ such as "arm/cortex-a34".''',
   ap.add_argument('output_file', nargs='?', default=None)
   ap.add_argument('output_string_file', nargs='?', default=None)
   _args = ap.parse_args()
+
   if _args.output_file:
     _args.output_file = open(_args.output_file, 'w', encoding='utf-8')
   else:
@@ -2271,7 +2240,7 @@ struct pmu_table_entry {
 """)
   archs = []
   for item in os.scandir(_args.starting_dir):
-    if not item.is_dir():
+    if not item.is_dir() or not metric.IsValidDirName(item.name):
       continue
     if item.name == _args.arch or _args.arch == 'all' or item.name == 'test' or item.name == 'common':
       archs.append(item.name)
@@ -2280,18 +2249,39 @@ struct pmu_table_entry {
     raise IOError(f'Missing architecture directory \'{_args.arch}\'')
 
   archs.sort()
-  import concurrent.futures
-  tasks = []
-  def collect_json(parents: Sequence[str], item: os.DirEntry) -> None:
-    if len(parents) == 0:
-      return
-    if item.is_file() and item.name.endswith('.json') and not item.name.endswith('metricgroups.json'):
-      tasks.append((item.path, get_topic(item.name)))
+  arch_std_files: Dict[str, Dict[str, str]] = {arch: {} for arch in archs}
+  arch_model_files: Dict[str, Dict[Tuple[str, ...], Dict[str, str]]] = {
+      arch: collections.defaultdict(dict) for arch in archs
+  }
+
+  def scan_arch_tree(arch: str, path: str, parents: Tuple[str, ...]) -> None:
+    """Populate arch_std_files and arch_model_files from a directory tree."""
+    assert _args is not None
+    for item in sorted(os.scandir(path), key=lambda e: e.name):
+      if item.is_dir():
+        if not metric.IsValidDirName(item.name):
+          continue
+        next_parents = parents + (item.name,)
+        if len(next_parents) > 4 or not _parents_match_model(next_parents, _args.model):
+          continue
+        scan_arch_tree(arch, item.path, next_parents)
+      elif item.is_file() and metric.IsValidJsonFilename(item.name):
+        if len(parents) == 0:
+          arch_std_files[arch][item.name] = item.path
+        elif len(parents) <= 4:
+          arch_model_files[arch][parents][item.name] = item.path
 
   for arch in archs:
-    arch_path = f'{_args.starting_dir}/{arch}'
-    preprocess_arch_std_files(arch_path)
-    ftw(arch_path, [], collect_json)
+    scan_arch_tree(arch, f'{_args.starting_dir}/{arch}', ())
+
+  import concurrent.futures
+  tasks: list[Tuple[str, str]] = []
+  for arch in archs:
+    preprocess_arch_std_files(arch_std_files[arch], arch)
+    for parents in sorted(arch_model_files[arch]):
+      for filename, full_path in sorted(arch_model_files[arch][parents].items()):
+        if not filename.endswith('metricgroups.json'):
+          tasks.append((full_path, get_topic(filename)))
 
   with concurrent.futures.ProcessPoolExecutor(max_workers=_parallel_worker_count(len(tasks)),
                                               initializer=_init_worker,
@@ -2300,8 +2290,12 @@ struct pmu_table_entry {
       _json_cache[(path, topic)] = events
 
   for arch in archs:
-    arch_path = f'{_args.starting_dir}/{arch}'
-    ftw(arch_path, [], preprocess_one_file)
+    for parents in sorted(arch_model_files[arch]):
+      for filename, full_path in sorted(arch_model_files[arch][parents].items()):
+        try:
+          preprocess_one_file(parents, filename, full_path)
+        except Exception as e:
+          raise RuntimeError(f"Action failure for '{filename}' in {list(parents)}") from e
 
   assert _bcs is not None
   use_blocks = bool(_args.output_string_file) and _args.compress[0] != 'none'
@@ -2352,10 +2346,8 @@ struct pmu_table_entry {
 """)
     _args.output_file.write('const char *pmu_events__get_string(uint32_t offset);\n\n')
   for arch in archs:
-    arch_path = f'{_args.starting_dir}/{arch}'
-    ftw(arch_path, [], process_one_file)
-    print_pending_events()
-    print_pending_metrics()
+    for parents in sorted(arch_model_files[arch]):
+      process_model_files(parents, arch_model_files[arch][parents])
 
   print_metricgroup_tables()
   print_mapping_table(archs)
-- 
2.56.1.987.g2ec0ab4260-goog

