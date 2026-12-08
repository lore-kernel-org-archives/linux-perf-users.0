Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763099;
	b=XV99pzSQK1n7z3TdaIzWREJ1g9RvC/QxaG/9rHGTbY4LzkED87ElKsa26wx7QgKGo5XH
	 45Eap25A9FzBo2c9yiMTwfR6ZI/Su4zJjwGxMw2Omc+flVjjFboLtoQbVsDWDnFW/wZZt
	 DthT7xtNe3e6WmvWulxGMOrN61ZbINPBIL0KxGwP/ddSDY+dWnmlAhp7C6HwBmJyNdsRr
	 niCXI5Tgubx2R6hqDgm6TyJxYaoqdbEcn7goNQBm3d7TuablQcdRS9mxvkvCFnxzdye5m
	 +JWjuT2D208WW/nqgXifkOwzCkr0FUzy+MUOCUT6Izrcle+726T7CFqEubLMcI76uVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pk0LVCP6ZisCogO2vvt1BZhXyK9kZ+OmQXJFNwph8/4=;
	b=I5bHr55C/1WcP6OxTZ9uGJKO5arqpKBiNTWyhS1yPA04A/Qu+frHLjkK8TGX+WAj2sQx
	 gl87//RaCt/9smnvLl7DH2bsBfCOIMBjI7PSqH6pZPfAZt79IKzGkz+F1O3saL+eisJki
	 tVo6499YSa9U4GeHH8fT445nvT3uq50AyMBblDzUkZeJXyfErjiC0owO45qwoER2gn+xi
	 jJW5GNkYk40hlJ1fERIhNDRBOy5/sQMAw0tLpP/nSAAFX2ZtrtNQE2mDjqaVdnp//vSXT
	 oysZhn7a7CXp3Pp11Cs/73Gdp5LLjAarhmaxH3giApP0nhUuQPB4qGKhMVWHBqmrmTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i5zI81VI;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B35606A333
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3B35606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i5zI81VI
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862a543c4bcso356668a34.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796763098; x=1797367898; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pk0LVCP6ZisCogO2vvt1BZhXyK9kZ+OmQXJFNwph8/4=;
        b=i5zI81VIlZHk2OeESrew8g3cw2PzB0LTKpozT6y27r1cl0Gz8yjiuHGTCi1UHAnRJg
         2NqI8UkQ6dO/MYOnKbN5iDhsew0aLEdxT6LrQ8GRpE/vuof+wNqNVIw1ZdTNTeUaGKzS
         /09iez13906hGsaaxAOX2oMfqsaR9f5kTeCvbQOG+jp/BxbWB3Kc0jCrwfzc0xprmnee
         cxz9AbBSrbRU2CXYR5CrnJZewcKpSnC89nVV0Rp7RbZDqt9SppEIXtlsC1PXAA3MFWGT
         xdFRg8/joukzzVAAtugqJpOsavKPNKj6AKt5oFMTseWZkxYy3onvXDXA240j/aZ6BxSp
         BzWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763098; x=1797367898;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pk0LVCP6ZisCogO2vvt1BZhXyK9kZ+OmQXJFNwph8/4=;
        b=LzdNEmFj6ygHnvl1p9UzGdowAe1KAC3vwKWf7HyBqOXkshRTl/Wud4Hogy+074q7T1
         Mdyb2+u9KYtsASoohEwNi4Ws5vnJHOmc4swPjqQFVp67eCuwTGVyNQ2po9AHFrSqPlAZ
         FMz7VPuzCloPdGDIz91ZHu9V7WbZIO0OWOyLL25ZL/u/CTe+g7iu19NlDg0P6h0Kcz5s
         wlctZmyttQ53wtMF6EcqiiGdM2agOy17hfDoaWrgCI54Cyiw3LKv7SFnC3m22zojapki
         YLyWdTw9HW+40CZXOYSFeINjnvPsQELQQgI1Ven+FMuD9Q97ZvVinprgIuPTfVyfk2cU
         sLvQ==
X-Forwarded-Encrypted: i=1; AL+hErH9scabJ9jXjoykZX7cKifyA0ubyllv7UXjYzaYb3heEO/7MdqE4lfIaeCESREImgDUZk/OsWRMIvwEkMDzGvOt@vger.kernel.org
X-Gm-Message-State: APuU4Z9re6p5cDsJW2Td8JBOCzfZxHXgE3NiSb5XI7x6vVbf5bgWoCrb
	n9h3cyNFpsvFGngIkxEke6jT+nBl5/bkXJ5tqHliTFl6fON3LULihsnkGPcMqiErgWyWpttOUSx
	Ic03tPIaWOw==
X-Received: from othp7.prod.google.com ([2002:a05:6830:1d47:b0:863:176:f38])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:4407:b0:862:c685:849a
 with SMTP id 46e09a7af769-8643bed59a1mr483377a34.0.1796763097392; Tue, 08 Dec
 2026 12:51:37 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:55 -0800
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
Message-ID: <20261208204900.2063768-7-irogers@google.com>
Subject: [PATCH v3 06/11] perf pmu-events: Scope LoadEvents() via mapfile.csv
 and reset state
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

metric.LoadEvents() previously walked the entire parent directory
("..") on every invocation to populate all_events_all_models, causing
every AMD model on x86 to parse all Intel event JSONs and every Intel
model to parse all AMD JSONs. It also never cleared all_pmus or
experimental_events across repeated calls in the same process.

Add mapfile.csv vendor scoping helpers to tools/perf/pmu-events/metric.py:
- MapfileVendorModels() reads arch_dir/mapfile.csv and returns only
  models belonging to the same vendor (by vendor subdirectory prefix
  such as "arm/" on arm64, or by CPUID prefix such as "AuthenticAMD" /
  "GenuineIntel" on x86).
- LoadAllModelEvents() collects EventName/ArchStdEvent names across
  those vendor-scoped model directories so AMD and Intel no longer load
  each other's event tables.
- LoadEvents() clears all_pmus and experimental_events before loading a
  model so repeated calls in one process do not leak state, accepts an
  optional preloaded_all_events set, and automatically applies
  mapfile.csv vendor scoping when called standalone.

Add unit tests for mapfile vendor scoping and LoadEvents() state
isolation in tools/perf/pmu-events/metric_test.py.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/metric.py      | 102 ++++++++++++++++++++++++---
 tools/perf/pmu-events/metric_test.py |  65 +++++++++++++++++
 2 files changed, 157 insertions(+), 10 deletions(-)

diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index ed720e6453b0..7b66d8468eb4 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
 """Parse or generate representations of perf metrics."""
 import ast
+import csv
 import decimal
 import json
 import os
@@ -70,10 +71,86 @@ def _iter_event_dicts(directory: str, filename: str) -> Iterator[Dict[str, Any]]
       yield x
 
 
-def LoadEvents(directory: str) -> None:
+def _read_mapfile_rows(arch_dir: str) -> List[Tuple[str, str]]:
+  """Return (cpuid, model_relpath) pairs from arch_dir/mapfile.csv."""
+  mapfile = os.path.join(arch_dir, "mapfile.csv")
+  if not os.path.isfile(mapfile):
+    return []
+  rows: List[Tuple[str, str]] = []
+  with open(mapfile, encoding="utf-8") as f:
+    reader = csv.reader(f)
+    first = True
+    for row in reader:
+      if first:
+        first = False
+        continue
+      if not row or row[0].startswith("#") or len(row) < 3:
+        continue
+      rows.append((row[0], row[2]))
+  return rows
+
+
+def MapfileVendorModels(arch_dir: str, model_rel: str) -> List[str]:
+  """Return model paths in arch_dir/mapfile.csv sharing model_rel's vendor.
+
+  For vendor-subdirectory architectures (e.g. arm64 "arm/neoverse-n1"),
+  matches models under the same vendor directory prefix. For flat
+  architectures (e.g. x86 "skylake" or "amdzen4"), matches models whose
+  CPUID prefix (e.g. "GenuineIntel" or "AuthenticAMD") matches model_rel.
+  """
+  rows = _read_mapfile_rows(arch_dir)
+  if not rows:
+    return []
+  if "/" in model_rel:
+    vendor_prefix = model_rel.split("/", 1)[0] + "/"
+    return sorted({m for _, m in rows if m.startswith(vendor_prefix)})
+  vendors = {cpuid.split("-", 1)[0] for cpuid, m in rows if m == model_rel}
+  if not vendors:
+    return []
+  return sorted({m for cpuid, m in rows if cpuid.split("-", 1)[0] in vendors})
+
+
+def _load_event_names_in_dir(path_root: str) -> Set[str]:
+  """Collect EventName/ArchStdEvent entries from valid JSON files under path_root."""
+  events: Set[str] = set()
+  for root, dirs, files in os.walk(path_root):
+    dirs[:] = [d for d in dirs if IsValidDirName(d)]
+    for filename in files:
+      for x in _iter_event_dicts(root, filename):
+        if "EventName" in x:
+          events.add(x["EventName"])
+        elif "ArchStdEvent" in x:
+          events.add(x["ArchStdEvent"])
+  return events
+
+
+def LoadAllModelEvents(arch_dir: str,
+                       model_rel: Optional[str] = None) -> Set[str]:
+  """Collect all event names across relevant models under arch_dir.
+
+  When model_rel is given and arch_dir/mapfile.csv lists models for that
+  vendor, only those vendor model directories are scanned (avoiding loading
+  AMD models on Intel and vice versa). Otherwise scans all of arch_dir.
+  """
+  if model_rel:
+    models = MapfileVendorModels(arch_dir, model_rel)
+    if models:
+      events: Set[str] = set()
+      for model in models:
+        model_dir = os.path.join(arch_dir, model)
+        if os.path.isdir(model_dir):
+          events |= _load_event_names_in_dir(model_dir)
+      return events
+  return _load_event_names_in_dir(arch_dir)
+
+
+def LoadEvents(directory: str,
+               preloaded_all_events: Optional[Set[str]] = None) -> None:
   """Populate a global set of all known events for the purpose of validating Event names"""
   global all_events
   global all_events_all_models
+  all_pmus.clear()
+  experimental_events.clear()
   all_events = {
       "context\\-switches",
       "cpu\\-cycles",
@@ -91,15 +168,20 @@ def LoadEvents(directory: str) -> None:
           experimental_events.add(x["EventName"])
       elif "ArchStdEvent" in x:
         all_events.add(x["ArchStdEvent"])
-  all_events_all_models = all_events.copy()
-  for root, dirs, files in os.walk(directory + ".."):
-    dirs[:] = [d for d in dirs if IsValidDirName(d)]
-    for filename in files:
-      for x in _iter_event_dicts(root, filename):
-        if "EventName" in x:
-          all_events_all_models.add(x["EventName"])
-        elif "ArchStdEvent" in x:
-          all_events_all_models.add(x["ArchStdEvent"])
+  if preloaded_all_events is not None:
+    all_events_all_models = all_events | preloaded_all_events
+  else:
+    norm_dir = os.path.normpath(directory)
+    parent = os.path.dirname(norm_dir)
+    grandparent = os.path.dirname(parent)
+    if os.path.isfile(os.path.join(parent, "mapfile.csv")):
+      model_rel = os.path.basename(norm_dir)
+      all_events_all_models = all_events | LoadAllModelEvents(parent, model_rel)
+    elif os.path.isfile(os.path.join(grandparent, "mapfile.csv")):
+      model_rel = f"{os.path.basename(parent)}/{os.path.basename(norm_dir)}"
+      all_events_all_models = all_events | LoadAllModelEvents(grandparent, model_rel)
+    else:
+      all_events_all_models = all_events | LoadAllModelEvents(parent)
 
 
 def CheckPmu(name: str) -> bool:
diff --git a/tools/perf/pmu-events/metric_test.py b/tools/perf/pmu-events/metric_test.py
index 8acfe4652b55..6fe53a9dc824 100755
--- a/tools/perf/pmu-events/metric_test.py
+++ b/tools/perf/pmu-events/metric_test.py
@@ -1,9 +1,15 @@
 #!/usr/bin/env python3
 # SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+import os
+import tempfile
 import unittest
+import metric
 from metric import Constant
 from metric import Event
 from metric import Expression
+from metric import LoadAllModelEvents
+from metric import LoadEvents
+from metric import MapfileVendorModels
 from metric import ParsePerfJson
 from metric import RewriteMetricsInTermsOfOthers
 
@@ -168,5 +174,64 @@ class TestMetricExpressions(unittest.TestCase):
     self.assertEqual(RewriteMetricsInTermsOfOthers(before), after)
     Expression.__eq__ = None
 
+  def test_MapfileVendorScoping(self):
+    with tempfile.TemporaryDirectory() as tmp:
+      x86 = os.path.join(tmp, 'x86')
+      for d in ('amdzen1', 'amdzen2', 'skylake', 'icelake'):
+        os.makedirs(os.path.join(x86, d))
+      with open(os.path.join(x86, 'mapfile.csv'), 'w', encoding='utf-8') as f:
+        f.write('Family-model,Version,Filename,EventType\n')
+        f.write('AuthenticAMD-23-01,v1,amdzen1,core\n')
+        f.write('AuthenticAMD-23-31,v1,amdzen2,core\n')
+        f.write('GenuineIntel-6-4E,v1,skylake,core\n')
+        f.write('GenuineIntel-6-6A,v1,icelake,core\n')
+      with open(os.path.join(x86, 'amdzen1', 'core.json'), 'w', encoding='utf-8') as f:
+        f.write('[{"EventName": "AMD_EVT_1", "Unit": "amd_pmu", "Experimental": "1"}]\n')
+      with open(os.path.join(x86, 'amdzen2', 'core.json'), 'w', encoding='utf-8') as f:
+        f.write('[{"EventName": "AMD_EVT_2"}]\n')
+      with open(os.path.join(x86, 'skylake', 'core.json'), 'w', encoding='utf-8') as f:
+        f.write('[{"EventName": "INTEL_EVT_1", "Unit": "intel_pmu"}]\n')
+      with open(os.path.join(x86, 'icelake', 'core.json'), 'w', encoding='utf-8') as f:
+        f.write('[{"EventName": "INTEL_EVT_2"}]\n')
+
+      self.assertEqual(MapfileVendorModels(x86, 'amdzen1'), ['amdzen1', 'amdzen2'])
+      self.assertEqual(MapfileVendorModels(x86, 'skylake'), ['icelake', 'skylake'])
+      self.assertEqual(LoadAllModelEvents(x86, 'amdzen1'), {'AMD_EVT_1', 'AMD_EVT_2'})
+      self.assertEqual(LoadAllModelEvents(x86, 'skylake'), {'INTEL_EVT_1', 'INTEL_EVT_2'})
+
+      arm64 = os.path.join(tmp, 'arm64')
+      for d in ('arm/neoverse-n1', 'arm/neoverse-v1', 'ampere/ampereone'):
+        os.makedirs(os.path.join(arm64, d))
+      with open(os.path.join(arm64, 'mapfile.csv'), 'w', encoding='utf-8') as f:
+        f.write('MIDR,Version,JSON/file/pathname,Type\n')
+        f.write('0x410fd0c0,v1,arm/neoverse-n1,core\n')
+        f.write('0x410fd400,v1,arm/neoverse-v1,core\n')
+        f.write('0xc00fac30,v1,ampere/ampereone,core\n')
+      self.assertEqual(
+          MapfileVendorModels(arm64, 'arm/neoverse-n1'),
+          ['arm/neoverse-n1', 'arm/neoverse-v1'])
+
+      saved = (metric.all_events, metric.all_events_all_models,
+               set(metric.all_pmus), set(metric.experimental_events))
+      try:
+        LoadEvents(os.path.join(x86, 'amdzen1'))
+        self.assertIn('AMD_EVT_2', metric.all_events_all_models)
+        self.assertNotIn('INTEL_EVT_1', metric.all_events_all_models)
+        self.assertIn('amd_pmu', metric.all_pmus)
+        self.assertIn('AMD_EVT_1', metric.experimental_events)
+
+        LoadEvents(os.path.join(x86, 'skylake'))
+        self.assertIn('INTEL_EVT_2', metric.all_events_all_models)
+        self.assertNotIn('AMD_EVT_1', metric.all_events_all_models)
+        self.assertNotIn('amd_pmu', metric.all_pmus)
+        self.assertIn('intel_pmu', metric.all_pmus)
+        self.assertEqual(metric.experimental_events, set())
+      finally:
+        metric.all_events, metric.all_events_all_models = saved[0], saved[1]
+        metric.all_pmus.clear()
+        metric.all_pmus.update(saved[2])
+        metric.experimental_events.clear()
+        metric.experimental_events.update(saved[3])
+
 if __name__ == '__main__':
   unittest.main()
-- 
2.56.1.987.g2ec0ab4260-goog

