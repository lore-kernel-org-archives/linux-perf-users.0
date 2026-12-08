Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763105;
	b=htzvAj62LmQJzt2B4KSiQ6KXP1Ku8f9/K7boAA1w6mS/Q0RV+sPj1QL980dJLCGvcGS8
	 Iqgm8kXLJTtZIg/eG6n//5IgLkYjZ/EMsj8n5yZvM42dVxpmb5XzzjE3VH6MUdzldLrTP
	 /03O7W5UMhvO0If9xwBEknQjYsjI0JoYnY00Bb6YEog5hT8eteFJ6Ebq//Yg6gTq+ggbS
	 EtSOApyydAsvgP/c7zahS7ZbV4hv1f0ycyXtkMeu8Y/VAxxIee6QqfD1l/gXGGY2PP9fq
	 DybJGhgDOeQ2Q+W0ntcMzbf2Zn2nqfNeI9I/yg8JJnfy9AkRBjibU1RCz6vPvSnvhPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vvAa/ilYrbz9Yc3r29aJDE5b0HHqOaYrvidded1CJGQ=;
	b=vmnQrwB63lTcZHcB6H2hDxRAo0NohYNy2S9fKEfXrHn19r73TfuHoTcu4X9n5FxMa++n
	 JfOQBisLd1X38J8CWVHX+EvgAuAgaueypQu28VaoQGCmd5w+s6bWHsTXqC1+8fNFpsHRq
	 to5LR9i6yRaffXYBlQ9aGdUTI8nGr0Cw1QeW7XipA70RtQLXDMtDpAuH8mIY/owGAdXmA
	 DUnNCC9oVZ9GE3Cju2zfroFfd5JEcfG5mOMtq2pq3Xn6IJegsk01rwdKfRLwkfVlbspkM
	 /agFMrf6ikQvz+uoKC9D8rHGKoh6W3eoVeZFr/7pkMX6frWtwmAoX5zwYHppLgoMrMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c+irqRGb;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A8E606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A8E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c+irqRGb
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c734afb8deso217851b6e.1
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796763103; x=1797367903; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vvAa/ilYrbz9Yc3r29aJDE5b0HHqOaYrvidded1CJGQ=;
        b=c+irqRGbZDlF9VG2nY9GQLi/B4hrCweOGNsp8AKLavpv3+nfK3zG7F9puE5KexaNth
         p6rIbUGCj9OaTBHgtKErGwQCVPJ9L6S+qBeG5Dwme33n3lfDjWTYbYJkLohqH4OQGMV2
         fei2T/HSrWSQpWkDZWYdiJIcNogV+CzIE119R9PEZTkZOCYayEAJS/vmyAcABUTwpiWN
         Ddn/fUjZZLcZ64iqBD/ybTtFLG1LLnaNoHO+DD79PiQCAKEcMsJ6UbBe+OV2e/umgrH5
         z/W1sQojDp4BW/OdJG36v5UCZdJmDx4vRcu1g+qhE1PpUsg9oc3u6isqGsTCHgroOk/Z
         QXUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763103; x=1797367903;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vvAa/ilYrbz9Yc3r29aJDE5b0HHqOaYrvidded1CJGQ=;
        b=DTfaHhTemSwIbHjDl8bjDVTnK++4NEp8qa63zN6FvriEnFxa7atp6rToqy7mBIkdXc
         NWLg9+KL4Eq57NtbingHt5onIC5/I8NgfUIPJHopacTb4HWIe3wEHgO/PwI9E/KNFc0t
         v78xC32Jl8asnLSzZjKp9/v2chnwarDh6U8cgogr9lfVyYsrqvWvd7QkdK8dznEeaXmk
         iAH+u0qeZzOadTOimOWbXdUqRkD4DHJ1Mb2S4ml9cJbKVyCfjHMUR2o2rAw4LSq2TVzj
         Mf3g9PoU9m/Kjk3xmsyc0N0CTRMGXnKYnXi/dg1jHSI9D19JKyjC7fqxt5c3bO8/bTZd
         4oew==
X-Forwarded-Encrypted: i=1; AL+hErGz00Y/vWcdKu8F+i03zOMSDNGt88G5zZnPsjau2baDliL2xUCz9BIIQzreUJOrqTDYyZP+Rh2C3LV95PcfD+Dr@vger.kernel.org
X-Gm-Message-State: APuU4Z9lcnMYPjvCEyax2jgaOyHxqA6KMEGfVERQTHphKx+sQqy42nkg
	TLWkh5geqgdK3l3XQl00cow7NPbhDo2bynA+hzpRcdKqOtN3AajBweesmCsmxWwaJhUmhdLRy2p
	Fz/aLIjkkig==
X-Received: from oikt9-n2.prod.google.com ([2002:a05:6808:c009:20b0:53a:12cc:6464])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:13c7:b0:576:1161:cfeb
 with SMTP id 5614622812f47-57f93f4b214mr441069b6e.66.1796763102760; Tue, 08
 Dec 2026 12:51:42 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:56 -0800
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
Message-ID: <20261208204900.2063768-8-irogers@google.com>
Subject: [PATCH v3 07/11] perf pmu-events: Add --output-dir batch mode to
 metric generators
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
process, requiring 136 separate Python invocations during a full build.

Add _atomic_write_text() and WriteMetricsOutput() to
tools/perf/pmu-events/metric.py to atomically write both
extra-metrics.json and extra-metricgroups.json for a model in one pass
via per-PID sibling temporary files and os.replace().

Extend amd_metrics.py, arm64_metrics.py, and intel_metrics.py with an
--output-dir option accepting a comma-separated list of models,
preloading vendor-scoped events once via LoadAllModelEvents() while
preserving the existing single-model stdout CLI unchanged.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/amd_metrics.py   | 71 +++++++++++++--------
 tools/perf/pmu-events/arm64_metrics.py | 46 ++++++++++----
 tools/perf/pmu-events/intel_metrics.py | 88 ++++++++++++++++----------
 tools/perf/pmu-events/metric.py        | 24 +++++++
 4 files changed, 157 insertions(+), 72 deletions(-)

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
index 7b66d8468eb4..2994d968bd5a 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -843,6 +843,30 @@ def JsonEncodeMetricGroupDescriptions(x: MetricGroup):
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
 
-- 
2.56.1.987.g2ec0ab4260-goog

