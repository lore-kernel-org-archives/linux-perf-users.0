Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583109;
	b=njJqi1/T7TcAhBs5dYQdG8Tp1YYQZwp2SIY5nyAtjideiM/iZ5QvVXE/ZwmXoTvODVb5
	 jvr5PikMpl3tPlGWGZef8+YD05J76XCQGswkfsFL/AFcg3YzNwY+YAlUYn276VjDKQeBg
	 AuEZNjL0PuijthZICnE5ij2hVu77521F52JJMpVVsfO+0W2Wdfob/rY/zrUZp5qITNPud
	 cVKmfsNwjejPL507q7ZEkbZUE4qtd2WehSBh1qTnKuwzcZZeEp1HJrapQ/tVpZMuBUS10
	 Odjqw35S9JWN1TYbdB1FVEl7Qbj8cy9Ry8HTsj6JMvdyHNSneDgtTk7HnG0eEOejdxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wkvaCX3Jcji4nodj6ka6T1p6mzs9mO6NdGkE5exczBo=;
	b=FiWZP8YoUSxQYTw2UXGx6dUX+gbyWQuHpe3bKTcI9jm0HtKK5QSQmchOGeH52vv+mHGI
	 0Iri3uNOMfKbKW3/PHkm9YvCCGPstDsR6DEYuwbq5urspkzcY6GhfWtZDwHWfzhib3nO2
	 XHzreq8AOpMIcpckvmjZ+bEd5hNRjfrnzGZKFbnm0N4kV3FQ6yi0H+gUP/13ZbfZ7BcVA
	 9P8xKiZmT4IdnRExiAYCpBSGZMVwg17YPvwRrWcNBQoBsf9XEsUjOd76KN1thSh8Vh/Cv
	 EoF3OzXGELV9dEXUB6xy/vbuFkLIZ+9Mnhs70gq7InxtWhXjhlTAaRHkwfAi8kGHv9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWQXOmmF;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB388606A33E
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 18:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB388606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWQXOmmF
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so4450329eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 10:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583107; x=1797187907; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wkvaCX3Jcji4nodj6ka6T1p6mzs9mO6NdGkE5exczBo=;
        b=OWQXOmmFhwuos5lU7MWli3BkLi2BNyKABuTRZYiMQvtBiqwC8rQ492YuD4hJJUsJQh
         M7Og6dqgt0KGf5lvvg8PRvGRSk8i5orDqCIBzv+6Vwpsvc9xpDLFaHnqvbtz1brUaUU3
         IIpGzzchve4MNiyYEXp9yIBt5O/Cm/c6D8+D6Vf6AX8OE761aoXSpnw6J8LYSTNMRzNp
         1x79zAY6VDhpm6yXq5843NJd9TSFD5XtEOq+jQLs3MZiqHJ0tvgOoZ3pv8yg9cU3mdjn
         qkmMsAL/FFwcRdrwjw2ENrpw1dpza+I20FbUJFzWrNOqK5lFRoXhkGd48kxS1QrqXXgX
         u98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583107; x=1797187907;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkvaCX3Jcji4nodj6ka6T1p6mzs9mO6NdGkE5exczBo=;
        b=vZinHyaXzOUVLEtimJRgwujsY2RnbUbEG1sNaZhu3SZGMQ5PB69W6Ei9u6JVVEfb02
         QJRmfcL61iLgutryRY98JfZgtulkZEA8P8npGPVdbk7ccvowcq59o9lJKn9j6PNg5msx
         O44qxSjjvSMOYQ8lYsth1YG0Xm0ykZvcAPqCpDQe5fmFslR/dS/WWEp8ARNrS6Dmw0+v
         gx+sYsgHYqIPLer4gGX1lNDawOwqF3gXgoN920amtcb5v4X9qUOOdpIrfEJIj4eVZJbX
         Y62Xud2Vro+i5RWW4OLkrbjykNpxNtp+BZJKdvXyqcxNbvYDfD8vi7zLhkccdTRa8Dun
         HU8w==
X-Forwarded-Encrypted: i=1; AL+hErG7k+5gCBmZNWCJA/VOmzOAIIXpUyatC1pU6E0ni/BtFHAEnYYAGZCtfYrFeSF6qI1KQ8nX/GM/aCg5lh63sL0v@vger.kernel.org
X-Gm-Message-State: AB4q+uFAJ/03wHZkPKPUxgs2N+aofPKrKnCUFj2CDa0h9l+fwG6vowdS
	ePdqJUVYsmM5HSvXgpwx4OiwWkMyBC/i/+siTk9wp8mW3YSCc0nwh1OwfhIoXdE8akPs+0mkroH
	L1hdxCoOKJw==
X-Received: from dyvt2.prod.google.com ([2002:a05:7301:d802:b0:385:6c3c:3ea1])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:60c6:b0:387:428e:611e
 with SMTP id 5a478bee46e88-38752147b1bmr8912663eec.23.1796583106479; Sun, 06
 Dec 2026 10:51:46 -0800 (PST)
Date: Sun,  6 Dec 2026 10:51:19 -0800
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
Message-ID: <20261206185123.4143797-6-irogers@google.com>
Subject: [PATCH v2 5/9] perf pmu-events: Batch metric generation and scope via mapfile.csv
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously, each architectural metric generator (amd_metrics.py,
arm64_metrics.py, intel_metrics.py) generated a single file
(extra-metrics.json or extra-metricgroups.json) for one model per
process, and metric.LoadEvents() walked the entire parent directory
("..") on every invocation to populate all_events_all_models. On x86,
that meant every AMD model parsed all Intel JSONs and every Intel model
parsed all AMD JSONs, repeated across 136 separate Python invocations.

Add mapfile.csv vendor scoping and multi-model batch helpers to
metric.py:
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
- WriteMetricsOutput() atomically writes both extra-metrics.json and
  extra-metricgroups.json for a model in one pass via temporary sibling
  files and os.replace().

Extend amd_metrics.py, arm64_metrics.py, and intel_metrics.py with an
--output-dir option accepting a comma-separated list of models while
preserving the existing single-model stdout CLI unchanged. Add unit
tests for mapfile vendor scoping and LoadEvents() state isolation in
metric_test.py.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/amd_metrics.py   |  71 +++++++++-----
 tools/perf/pmu-events/arm64_metrics.py |  46 ++++++---
 tools/perf/pmu-events/intel_metrics.py |  88 ++++++++++-------
 tools/perf/pmu-events/metric.py        | 126 +++++++++++++++++++++++--
 tools/perf/pmu-events/metric_test.py   |  65 +++++++++++++
 5 files changed, 314 insertions(+), 82 deletions(-)

diff --git a/tools/perf/pmu-events/amd_metrics.py b/tools/perf/pmu-events/amd_metrics.py
index 42569b9153f4..85e21bc3835b 100755
--- a/tools/perf/pmu-events/amd_metrics.py
+++ b/tools/perf/pmu-events/amd_metrics.py
@@ -6,8 +6,9 @@ import os
 from typing import Optional, Union
 from common_metrics import Cycles
 from metric import (d_ratio, has_event, max, Event, JsonEncodeMetric,
-                    JsonEncodeMetricGroupDescriptions, Literal, LoadEvents,
-                    Metric, MetricGroup, Select)
+                    JsonEncodeMetricGroupDescriptions, Literal,
+                    LoadAllModelEvents, LoadEvents, Metric, MetricGroup,
+                    Select, WriteMetricsOutput)
 
 # Global command line arguments.
 _args = None
@@ -496,7 +497,6 @@ def UncoreL3():
 
 def main() -> None:
     global _args
-    global _zen_model
 
     def dir_path(path: str) -> str:
         """Validate path is a directory for argparse."""
@@ -508,37 +508,56 @@ def main() -> None:
     parser = argparse.ArgumentParser(description="AMD perf json generator")
     parser.add_argument(
         "-metricgroups", help="Generate metricgroups data", action='store_true')
-    parser.add_argument("model", help="e.g. amdzen[123]")
+    parser.add_argument(
+        "--output-dir",
+        default=None,
+        help="Write both extra-metrics.json and extra-metricgroups.json under this root directory")
+    parser.add_argument("model", help="e.g. amdzen[123] (comma-separated with --output-dir)")
     parser.add_argument(
         'events_path',
         type=dir_path,
         help='Root of tree containing architecture directories containing json files'
     )
     _args = parser.parse_args()
+    if _args.output_dir and _args.metricgroups:
+        parser.error("--output-dir cannot be combined with -metricgroups")
+    if not _args.output_dir and "," in _args.model:
+        parser.error("Multiple comma-separated models require --output-dir")
+
+    def generate_model(model: str, preloaded_all_events=None) -> MetricGroup:
+        global _zen_model
+        assert _args is not None
+        _args.model = model
+        directory = f"{_args.events_path}/x86/{model}/"
+        LoadEvents(directory, preloaded_all_events=preloaded_all_events)
+        _zen_model = int(model[6:])
+        return MetricGroup("", [
+            AmdBr(),
+            AmdCtxSw(),
+            AmdDtlb(),
+            AmdIotlb(),
+            AmdItlb(),
+            AmdLdSt(),
+            AmdUpc(),
+            Cycles(),
+            Idle(),
+            Rapl(),
+            UncoreL3(),
+        ])
 
-    directory = f"{_args.events_path}/x86/{_args.model}/"
-    LoadEvents(directory)
-
-    _zen_model = int(_args.model[6:])
-
-    all_metrics = MetricGroup("", [
-        AmdBr(),
-        AmdCtxSw(),
-        AmdDtlb(),
-        AmdIotlb(),
-        AmdItlb(),
-        AmdLdSt(),
-        AmdUpc(),
-        Cycles(),
-        Idle(),
-        Rapl(),
-        UncoreL3(),
-    ])
-
-    if _args.metricgroups:
-        print(JsonEncodeMetricGroupDescriptions(all_metrics))
+    if _args.output_dir:
+        models = [m.strip() for m in _args.model.split(",") if m.strip()]
+        if models:
+            preloaded = LoadAllModelEvents(f"{_args.events_path}/x86", models[0])
+            for model in models:
+                WriteMetricsOutput(_args.output_dir, f"x86/{model}",
+                                   generate_model(model, preloaded))
     else:
-        print(JsonEncodeMetric(all_metrics))
+        all_metrics = generate_model(_args.model)
+        if _args.metricgroups:
+            print(JsonEncodeMetricGroupDescriptions(all_metrics))
+        else:
+            print(JsonEncodeMetric(all_metrics))
 
 
 if __name__ == '__main__':
diff --git a/tools/perf/pmu-events/arm64_metrics.py b/tools/perf/pmu-events/arm64_metrics.py
index 4ecda96d11fa..cd7201b434fb 100755
--- a/tools/perf/pmu-events/arm64_metrics.py
+++ b/tools/perf/pmu-events/arm64_metrics.py
@@ -2,8 +2,9 @@
 # SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
 import argparse
 import os
-from metric import (JsonEncodeMetric, JsonEncodeMetricGroupDescriptions, LoadEvents,
-                    MetricGroup)
+from metric import (JsonEncodeMetric, JsonEncodeMetricGroupDescriptions,
+                    LoadAllModelEvents, LoadEvents, MetricGroup,
+                    WriteMetricsOutput)
 from common_metrics import Cycles
 
 # Global command line arguments.
@@ -23,26 +24,47 @@ def main() -> None:
     parser = argparse.ArgumentParser(description="ARM perf json generator")
     parser.add_argument(
         "-metricgroups", help="Generate metricgroups data", action='store_true')
+    parser.add_argument(
+        "--output-dir",
+        default=None,
+        help="Write both extra-metrics.json and extra-metricgroups.json under this root directory")
     parser.add_argument("vendor", help="e.g. arm")
-    parser.add_argument("model", help="e.g. neoverse-n1")
+    parser.add_argument("model", help="e.g. neoverse-n1 (comma-separated with --output-dir)")
     parser.add_argument(
         'events_path',
         type=dir_path,
         help='Root of tree containing architecture directories containing json files'
     )
     _args = parser.parse_args()
+    if _args.output_dir and _args.metricgroups:
+        parser.error("--output-dir cannot be combined with -metricgroups")
+    if not _args.output_dir and "," in _args.model:
+        parser.error("Multiple comma-separated models require --output-dir")
 
-    directory = f"{_args.events_path}/arm64/{_args.vendor}/{_args.model}/"
-    LoadEvents(directory)
-
-    all_metrics = MetricGroup("", [
-        Cycles(),
-    ])
+    def generate_model(model: str, preloaded_all_events=None) -> MetricGroup:
+        assert _args is not None
+        _args.model = model
+        directory = f"{_args.events_path}/arm64/{_args.vendor}/{model}/"
+        LoadEvents(directory, preloaded_all_events=preloaded_all_events)
+        return MetricGroup("", [
+            Cycles(),
+        ])
 
-    if _args.metricgroups:
-        print(JsonEncodeMetricGroupDescriptions(all_metrics))
+    if _args.output_dir:
+        models = [m.strip() for m in _args.model.split(",") if m.strip()]
+        if models:
+            preloaded = LoadAllModelEvents(
+                f"{_args.events_path}/arm64",
+                f"{_args.vendor}/{models[0]}")
+            for model in models:
+                WriteMetricsOutput(_args.output_dir, f"arm64/{_args.vendor}/{model}",
+                                   generate_model(model, preloaded))
     else:
-        print(JsonEncodeMetric(all_metrics))
+        all_metrics = generate_model(_args.model)
+        if _args.metricgroups:
+            print(JsonEncodeMetricGroupDescriptions(all_metrics))
+        else:
+            print(JsonEncodeMetric(all_metrics))
 
 
 if __name__ == '__main__':
diff --git a/tools/perf/pmu-events/intel_metrics.py b/tools/perf/pmu-events/intel_metrics.py
index 4fd5c1de4333..b8b6814c9f0b 100755
--- a/tools/perf/pmu-events/intel_metrics.py
+++ b/tools/perf/pmu-events/intel_metrics.py
@@ -9,8 +9,9 @@ from typing import Optional, Union
 from common_metrics import Cycles
 from metric import (d_ratio, has_event, max, aggr_nr, CheckPmu, Constant, Event,
                     Expression, JsonEncodeMetric, JsonEncodeMetricGroupDescriptions,
-                    Literal, LoadEvents, Metric, MetricConstraint, MetricGroup,
-                    MetricRef, Select)
+                    Literal, LoadAllModelEvents, LoadEvents, Metric,
+                    MetricConstraint, MetricGroup, MetricRef, Select,
+                    WriteMetricsOutput)
 
 # Global command line arguments.
 _args = None
@@ -1139,46 +1140,65 @@ def main() -> None:
     parser = argparse.ArgumentParser(description="Intel perf json generator")
     parser.add_argument(
         "-metricgroups", help="Generate metricgroups data", action='store_true')
-    parser.add_argument("model", help="e.g. skylakex")
+    parser.add_argument(
+        "--output-dir",
+        default=None,
+        help="Write both extra-metrics.json and extra-metricgroups.json under this root directory")
+    parser.add_argument("model", help="e.g. skylakex (comma-separated with --output-dir)")
     parser.add_argument(
         'events_path',
         type=dir_path,
         help='Root of tree containing architecture directories containing json files'
     )
     _args = parser.parse_args()
+    if _args.output_dir and _args.metricgroups:
+        parser.error("--output-dir cannot be combined with -metricgroups")
+    if not _args.output_dir and "," in _args.model:
+        parser.error("Multiple comma-separated models require --output-dir")
+
+    def generate_model(model: str, preloaded_all_events=None) -> MetricGroup:
+        assert _args is not None
+        _args.model = model
+        directory = f"{_args.events_path}/x86/{model}/"
+        LoadEvents(directory, preloaded_all_events=preloaded_all_events)
+        return MetricGroup("", [
+            Cycles(),
+            Idle(),
+            Rapl(),
+            Smi(),
+            Tsx(),
+            IntelBr(),
+            IntelCtxSw(),
+            IntelFpu(),
+            IntelIlp(),
+            IntelIotlb(),
+            IntelL2(),
+            IntelLdSt(),
+            IntelMissLat(),
+            IntelMlp(),
+            IntelPorts(),
+            IntelSwpf(),
+            UncoreCState(),
+            UncoreDir(),
+            UncoreMem(),
+            UncoreMemBw(),
+            UncoreMemSat(),
+            UncoreUpiBw(),
+        ])
 
-    directory = f"{_args.events_path}/x86/{_args.model}/"
-    LoadEvents(directory)
-
-    all_metrics = MetricGroup("", [
-        Cycles(),
-        Idle(),
-        Rapl(),
-        Smi(),
-        Tsx(),
-        IntelBr(),
-        IntelCtxSw(),
-        IntelFpu(),
-        IntelIlp(),
-        IntelIotlb(),
-        IntelL2(),
-        IntelLdSt(),
-        IntelMissLat(),
-        IntelMlp(),
-        IntelPorts(),
-        IntelSwpf(),
-        UncoreCState(),
-        UncoreDir(),
-        UncoreMem(),
-        UncoreMemBw(),
-        UncoreMemSat(),
-        UncoreUpiBw(),
-    ])
-
-    if _args.metricgroups:
-        print(JsonEncodeMetricGroupDescriptions(all_metrics))
+    if _args.output_dir:
+        models = [m.strip() for m in _args.model.split(",") if m.strip()]
+        if models:
+            preloaded = LoadAllModelEvents(f"{_args.events_path}/x86", models[0])
+            for model in models:
+                WriteMetricsOutput(_args.output_dir, f"x86/{model}",
+                                   generate_model(model, preloaded))
     else:
-        print(JsonEncodeMetric(all_metrics))
+        all_metrics = generate_model(_args.model)
+        if _args.metricgroups:
+            print(JsonEncodeMetricGroupDescriptions(all_metrics))
+        else:
+            print(JsonEncodeMetric(all_metrics))
 
 
 if __name__ == '__main__':
diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index 2d8d1b9dbf41..b04932b2bec5 100644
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
@@ -761,6 +843,30 @@ def JsonEncodeMetricGroupDescriptions(x: MetricGroup):
   return json.dumps(x.ToMetricGroupDescriptions(), indent=2)
 
 
+def _atomic_write_text(path: str, content: str) -> None:
+  """Write content to path atomically via a sibling temporary file."""
+  tmp_path = f'{path}.tmp.{os.getpid()}'
+  try:
+    with open(tmp_path, 'w', encoding='utf-8') as f:
+      f.write(content)
+    os.replace(tmp_path, path)
+  except BaseException:
+    if os.path.exists(tmp_path):
+      os.unlink(tmp_path)
+    raise
+
+
+def WriteMetricsOutput(output_dir: str, rel_model_dir: str,
+                       all_metrics: MetricGroup) -> None:
+  """Write extra-metrics.json and extra-metricgroups.json for a model."""
+  model_out = os.path.join(output_dir, rel_model_dir)
+  os.makedirs(model_out, exist_ok=True)
+  _atomic_write_text(os.path.join(model_out, 'extra-metrics.json'),
+                     JsonEncodeMetric(all_metrics) + '\n')
+  _atomic_write_text(os.path.join(model_out, 'extra-metricgroups.json'),
+                     JsonEncodeMetricGroupDescriptions(all_metrics) + '\n')
+
+
 class _RewriteIfExpToSelect(ast.NodeTransformer):
   """Transformer to convert if-else nodes to Select expressions."""
 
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
2.56.1.915.g69d5ec7298-goog

