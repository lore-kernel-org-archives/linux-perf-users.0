Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583103;
	b=YT7XL2BRXDyOwhAmTNZ2MkpZXmvH5WgQDnD9ogs6OLo7Sxv29TmWCdRGtKPcRLXA0fwn
	 rtQEDDKOB2WWswbKebrHnqkzhQbrwhumB70sfZUlVspYWy/hACVPLfEQUVhPBg+tr7xxV
	 AclhqBAUeWfOSMlOgXoYc7HlrGqqjr5sJTPWAcYduDL7wCHqgIk9pFhkDjaBOOTU5du9v
	 8c6Q9jjVa0GNFwi0Ec262fGAOcGcY55/LHRYQvh/7fZxcgF4ma6dMCQGPgPK09VAoHGOm
	 0MNM+HvVNmQFMbWcyurQTdc6Rt8pVbK0ZRuF/65ojQyEy/MEc4zyG6T5GeJ0ZFDvkAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Rf1MNMERKaOgSOhrwWaiYbVZ3pOeJKS1RL4zFaXJ13E=;
	b=yoPwmPAmnUwrLI4ZuqssxtwMA/RFUEdC2F54WfQfBFA3IJwfnmHV0/nr+BullqROIxqc
	 HzJmbVK/vZEbZ9TfPQq17xhxY8fpAgNoB80DFbZQ1czLgAy2Hwo8G2ySvCPBgllT1UhIz
	 eC67WdgJu/TR+i2Ioa7BHiCig+PBRu2VrN9mGxpCk8J0lh4hys8sBxHq2hJBUl4Daf/5b
	 wOxOvBfpxwOvm1AFbDwDJ6nAp3zonioRQylWXQPshujMJR5nYSg3dsi0gFdlpotuPeFu/
	 8KppZn9AvuKhIGF8uElFiIPXPP4xPpBnumqI/UV2ZSZFrcncR1ID+ZOLh9eqwG2QNGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lVz8m+Mu;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D60606A337
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 18:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D60606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lVz8m+Mu
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4fb73e868aaso3107161b6e.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 10:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583102; x=1797187902; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rf1MNMERKaOgSOhrwWaiYbVZ3pOeJKS1RL4zFaXJ13E=;
        b=lVz8m+Muo0uOKp0si04/cq01ewJbTdi0CDXi/3ZQUWddN0vi4YlVuqf2hVN0l4Jjdo
         dbCGpFWYpNm1SvM/6jdvwPEctIestJEu94kOuFClEUv1pVMTJ5C0ux8zf6Pmmeyty85K
         xIwPqAVNukiB5eDzhzCSlDUk5MwX4OnUtD3CX1HwA20SvjS8xRTwURxqfT3n7nY6whk6
         D5GjkKDFitQ5AJDcTAkB6zKMylwkCI2HgWu1f0tuF6PyZW4S7WlHf/pCJmGb8ktaPabC
         7nG4EWN4NSX+Uel01eLse1u1YRZAiMZQ7CyvJkwkPpw//YNK9Etlc6doTtx2PFknKvEW
         wX4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583102; x=1797187902;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rf1MNMERKaOgSOhrwWaiYbVZ3pOeJKS1RL4zFaXJ13E=;
        b=CAYDoQN3+Z9YUkyVJdnIeR/fivduF6agXRMeAaR+BzYY4pqxtkzyo9PojtmSr/t8AB
         AYaqnKjEYagwgZS7GueEdhgvFYYRukXv/tGhFvhmWXH/bQ+j5rxVq1DRniVJNjkMLJ6p
         3eQPeHSJeVa7M8Q+YpayPyQnPzywf6V7TcszU88ckLk5F7AztxY2TYjIkRzMIVT5xlTm
         JytC5qwq2SDfSxYLlS6l1MfIrz/qhvPOEyV3F8OggrDA69KrngDOaxbyLq/fvjRWjc+7
         SmUFSDi0tvrWgMg3HmVsdl6sF9CDGjfye9+MZHuUdDvTw3y/0m9IYJeJheR4AxQotA5p
         jzOw==
X-Forwarded-Encrypted: i=1; AL+hErEJ5pK6GE/Un0GUKwp5UiWq9twFE0QMT4kgmwgwpunbrusOHEjSt5gAHzjvqtdUKmG/2YFBlawP3J4dvauU3dpb@vger.kernel.org
X-Gm-Message-State: APuU4Z8FJ0bANdZc6HCOZneg036DW4nXXBmHJ8yN4IH0+Q6L1GJEAL3R
	80OWrA2TP+U40TJYtl6J6K2t1z8AEZwsSfVi9aU9S/Zr8dr/FBdx9UPOP+4hW/utv/Yig3qX7MU
	Sn+A6yoCNxw==
X-Received: from oacag6-n2.prod.google.com ([2002:a05:6871:9006:20b0:4a9:5262:cb18])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:6708:b0:568:1649:9c3a
 with SMTP id 5614622812f47-57f20830426mr7184812b6e.43.1796583101548; Sun, 06
 Dec 2026 10:51:41 -0800 (PST)
Date: Sun,  6 Dec 2026 10:51:17 -0800
In-Reply-To: <20261206185123.4143797-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206185123.4143797-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206185123.4143797-4-irogers@google.com>
Subject: [PATCH v2 3/9] perf jevents: Support --gen-dir/--gen-manifest overlay
 and ignore backups
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously jevents.py required all checked-in and generated JSON files
to live under a single starting_dir, forcing out-of-tree builds to copy
over a thousand checked-in JSON and CSV files into $(OUTPUT) before
generating pmu-events.c and pmu-events-string.c.

Refactor the repeated os.scandir()/ftw() passes and the stateful
is_leaf_dir_ignoring_sys() helper into a single in-memory map of
(arch, parents) -> {filename: path} populated by scan_arch_tree() and
emitted by process_model_files(). Grouping directly by parent directory
also avoids misfiling JSON files that sort alphabetically after a
sibling "sys" subdirectory.

Add optional --gen-dir, --gen-manifest, and repeatable --gen-file CLI
options so generated JSON files can be overlaid directly from a
separate output directory without copying checked-in sources. When
--gen-manifest or --gen-file is given, only listed files are read from
--gen-dir so stale files left over from earlier builds are ignored.
Standalone invocations without --gen-dir remain unchanged.

Harden directory and file discovery against backup and stray JSON files
that previously broke builds by reusing metric.IsValidDirName() and
metric.IsValidJsonFilename():
- Skip hidden entries (including Emacs ".#*.json" lockfiles) and
  directories containing dots (e.g. "skylake.bak/").
- Skip multi-dot backup JSONs (e.g. "cache.bak.json", "cache.orig.json")
  and git mergetool backups ("*_{BACKUP,BASE,LOCAL,REMOTE}_<pid>.json");
  no checked-in file under pmu-events/arch/ matches these patterns.
- Ignore leftover generated filenames (legacy-cache.json,
  extra-metrics.json, extra-metricgroups.json) in starting_dir when
  --gen-dir is supplied.
- Record JsonEvent.source_path so duplicate-event assertions report
  both conflicting file paths.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/jevents.py | 253 +++++++++++++++++++------------
 1 file changed, 157 insertions(+), 96 deletions(-)

diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 50bfce7d07d4..c80eb676bbc7 100755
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
+def process_model_files(parents: Sequence[str], files: Dict[str, str]) -> None:
+  """Emit event and metric tables for one model (or sys) directory."""
+  global _pending_events_tblname
+  global _pending_metrics_tblname
+  _pending_events_tblname = file_name_to_table_name('pmu_events_', parents[:-1], parents[-1])
+  _pending_metrics_tblname = file_name_to_table_name('pmu_metrics_', parents[:-1], parents[-1])
+  if parents[-1] == 'sys':
+    _sys_event_table_to_metric_table_mapping[_pending_events_tblname] = _pending_metrics_tblname
 
-  # base dir or too deep
-  level = len(parents)
-  if level == 0 or level > 4:
-    return
-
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
@@ -2218,6 +2186,34 @@ def main() -> None:
           'blocks indexed by (block_id << 16) | sub_offset (e.g. zlib,none)'
       ),
   )
+  ap.add_argument(
+      '--gen-dir',
+      type=dir_path,
+      default=None,
+      help=(
+          'Optional root directory of generated JSON files laid out in the '
+          'same <arch>/... hierarchy as starting_dir, overlaid without copying '
+          'checked-in source JSON files'
+      ),
+  )
+  ap.add_argument(
+      '--gen-manifest',
+      default=None,
+      help=(
+          'Optional file listing generated JSON paths relative to --gen-dir '
+          '(whitespace-separated); when given, only listed files are read '
+          'from --gen-dir so stale files are ignored'
+      ),
+  )
+  ap.add_argument(
+      '--gen-file',
+      action='append',
+      default=[],
+      help=(
+          'Generated JSON path relative to --gen-dir (may be repeated); '
+          'behaves like entries in --gen-manifest'
+      ),
+  )
   ap.add_argument('arch', help='Architecture name like x86')
   ap.add_argument('model', help='''Select a model such as skylake to
 reduce the code size.  Normally set to "all". For architectures like
@@ -2232,6 +2228,9 @@ such as "arm/cortex-a34".''',
   ap.add_argument('output_file', nargs='?', default=None)
   ap.add_argument('output_string_file', nargs='?', default=None)
   _args = ap.parse_args()
+  if (_args.gen_manifest or _args.gen_file) and not _args.gen_dir:
+    ap.error('--gen-manifest and --gen-file require --gen-dir')
+
   if _args.output_file:
     _args.output_file = open(_args.output_file, 'w', encoding='utf-8')
   else:
@@ -2271,7 +2270,7 @@ struct pmu_table_entry {
 """)
   archs = []
   for item in os.scandir(_args.starting_dir):
-    if not item.is_dir():
+    if not item.is_dir() or not metric.IsValidDirName(item.name):
       continue
     if item.name == _args.arch or _args.arch == 'all' or item.name == 'test' or item.name == 'common':
       archs.append(item.name)
@@ -2280,18 +2279,78 @@ struct pmu_table_entry {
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
+  def scan_arch_tree(arch: str, path: str, parents: Tuple[str, ...],
+                     skip_generated: bool) -> None:
+    """Populate arch_std_files and arch_model_files from a directory tree."""
+    assert _args is not None
+    for item in sorted(os.scandir(path), key=lambda e: e.name):
+      if item.is_dir():
+        if not metric.IsValidDirName(item.name):
+          continue
+        next_parents = parents + (item.name,)
+        if len(next_parents) > 4 or not _parents_match_model(next_parents, _args.model):
+          continue
+        scan_arch_tree(arch, item.path, next_parents, skip_generated)
+      elif item.is_file() and metric.IsValidJsonFilename(
+          item.name, skip_generated=skip_generated):
+        if len(parents) == 0:
+          arch_std_files[arch][item.name] = item.path
+        elif len(parents) <= 4:
+          arch_model_files[arch][parents][item.name] = item.path
+
+  skip_src_generated = bool(_args.gen_dir)
+  for arch in archs:
+    scan_arch_tree(arch, f'{_args.starting_dir}/{arch}', (), skip_src_generated)
+
+  if _args.gen_dir:
+    if _args.gen_manifest or _args.gen_file:
+      gen_rel_paths: list[str] = []
+      if _args.gen_manifest:
+        with open(_args.gen_manifest, encoding='utf-8') as f:
+          gen_rel_paths.extend(f.read().split())
+      gen_rel_paths.extend(_args.gen_file)
+      for raw_rel in gen_rel_paths:
+        rel_path = raw_rel.strip().replace('\\', '/')
+        if not rel_path:
+          continue
+        parts = rel_path.split('/')
+        if len(parts) < 2:
+          raise ValueError(f"Invalid generated JSON relative path '{rel_path}'")
+        arch = parts[0]
+        if arch not in arch_model_files:
+          continue
+        parents = tuple(parts[1:-1])
+        if any(not metric.IsValidDirName(p) for p in parents):
+          raise ValueError(f"Invalid generated JSON directory in '{rel_path}'")
+        filename = parts[-1]
+        if not metric.IsValidJsonFilename(filename):
+          continue
+        full_path = os.path.join(_args.gen_dir, rel_path)
+        if not os.path.isfile(full_path):
+          raise FileNotFoundError(f"Missing generated JSON file '{full_path}'")
+        if len(parents) == 0:
+          arch_std_files[arch][filename] = full_path
+        elif len(parents) <= 4 and _parents_match_model(parents, _args.model):
+          arch_model_files[arch][parents][filename] = full_path
+    else:
+      for arch in archs:
+        gen_arch_path = f'{_args.gen_dir}/{arch}'
+        if os.path.isdir(gen_arch_path):
+          scan_arch_tree(arch, gen_arch_path, (), skip_generated=False)
 
+  import concurrent.futures
+  tasks: list[Tuple[str, str]] = []
   for arch in archs:
-    arch_path = f'{_args.starting_dir}/{arch}'
-    preprocess_arch_std_files(arch_path)
-    ftw(arch_path, [], collect_json)
+    preprocess_arch_std_files(arch_std_files[arch], arch)
+    for parents in sorted(arch_model_files[arch]):
+      for filename, full_path in sorted(arch_model_files[arch][parents].items()):
+        if not filename.endswith('metricgroups.json'):
+          tasks.append((full_path, get_topic(filename)))
 
   with concurrent.futures.ProcessPoolExecutor(max_workers=_parallel_worker_count(len(tasks)),
                                               initializer=_init_worker,
@@ -2300,8 +2359,12 @@ struct pmu_table_entry {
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
@@ -2352,10 +2415,8 @@ struct pmu_table_entry {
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
2.56.1.915.g69d5ec7298-goog

