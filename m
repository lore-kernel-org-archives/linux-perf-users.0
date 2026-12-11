Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956202;
	b=msBSEoFTx/4Pr3SQ6Gje9YW0pGw/2/TUWxi6u017oVYVtym00YIYEH++fO8VoSpo4dFq
	 PWOMv6jm//NjlAkR/9PAA13Lg4PbQiIWiL1M00/MQgUB19E+YGyHEM5HsvUm3yjxPG3Uu
	 6g1PeYHJJdjIrAlGRfcWQux4vAV+cBQMw1c9Bw9NC8XlhH+OmxRU+yoDRF4QsyGZUWSGT
	 yMMZCC9DTlnwvHaEmQRR8+3whab/wS2raOgwdh9Y25fIWVORiEL4LqQSYxCdws3vK/WXs
	 nCzWXMBHU5wt9Q9tFBBO+P8JH6EsrgkLOWW582CwPZ7oCsmqplEY3eleykvVEojd0hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=eJtj9M2fX4Dp5cr0+9j4nKxB9Ckp6n2sOM/+uK+V4Ow=;
	b=sDkB7wwbHHMXsecFxodaVyaDFWafWnj+PwbjysvRrAXMPLnO+u6fPXzwPM9/MtauRC/5
	 ukSrNuCVTH4NAvFIg650N21BAXLHgLCkgBE1Gd/AAg1atzxpqc6Z6OoNdW+qKf9rTBkIk
	 MBB+9UUW2REEL6FD4MfqJQDNPKXpZLYvJgLb/FbAhnYzVyT+ZMx2kAvoXzH1XvjvkVW5Z
	 2FBI8m4hp0oNFzFappPfg6CDt1XlE0ZY4KojIhb9+H8wO7C6NtUhrPYXEBNtI3V0zjCRV
	 xf0c2cbuyvj6ntaRfT1vG43dhD/+viI6DcadgPWH4Wm6q9d4jA1rYN8nyJ9Vr6RKVVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fp7znM4j;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944DC606A33E
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 02:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 944DC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fp7znM4j
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso182715eec.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 18:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796956201; x=1797561001; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eJtj9M2fX4Dp5cr0+9j4nKxB9Ckp6n2sOM/+uK+V4Ow=;
        b=Fp7znM4jwelEqm/btuyon57oMekW2wF9r52fIT5AmI45+kSyxlxMq11h+xh6pgpQeE
         GTe3uYjVQybQpLzXYD4eJwa1tPCjPbnrgxHFErPqmnjLvKyITE3n7QvO3i1Wrs2LIkl1
         lHMW+GZtPBPb8PG3vYa1BL7Sr9PHd6AP5jdjiiTrl0RBX1MLQ/rgqtUgfNBkIwrk9Ure
         i6iRkSnsLaRtOG+XrAWFRXChSo1DHXuaXkfoEFq3RWh4u+v//Cc/fhIwvR3EPLCF5OM3
         w2+ywF8x7qyJHn255qlRJQJX9LC45vb6Okei55BNO2qPlFi1foCZ3geG0349Z3jUPEZn
         nq0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956201; x=1797561001;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eJtj9M2fX4Dp5cr0+9j4nKxB9Ckp6n2sOM/+uK+V4Ow=;
        b=tLHIXXtxcw+PlifGcA/fJ38RNsQRAU5CE6bXKJwZLk4cufoTAOgooh+G5bf1yZBppf
         8cCuaokoQf5Dz0meOAy1XPscTJQLrzwqMegDKki9e/ya6flMroNiQ3Cgi9Va07ieMJcp
         c4fmdECcOpeAhzf48Aowfjm3E+Tagl46xh6xuQBOLe9Oi2Rt+iFg2it4aaJceakGH5yn
         UZ+CRykCvnpHYI/cay6ChZ7aEffeJwrOFuZ+kWYPciBj9jo/Izg5qtwnzZ4ZJ7B/ytYj
         D/sAUnYS5TYIrlrYsfe+bx4Sh8z0h4Jlte+hL0JwIO5uXhQN6YRdvkBTYPdgU4CjVJpf
         ZIyA==
X-Forwarded-Encrypted: i=1; AL+hErGOGpTVtFMHggllX5O+DrpcYket6Mdq407jcOZ8vFKPz0QDMFzdSdtvtwEX+ecEgr7lbAFitf9J1EY3EziwuPLj@vger.kernel.org
X-Gm-Message-State: APuU4Z/uGDVE7sr2YuKWGPFFU9XVFxPZlme9NFH70Q/vqKudufeUpOls
	v+2WCVhyYyYHvElC1x5RIrQi/oWkQ46Y1KBxFANelCdxwnYfB+ZfLEzshT1ia+1DfxvThdxzb/0
	0VYlNDU/uyQ==
X-Received: from dlef5.prod.google.com ([2002:a05:7022:b0c5:b0:1a7:6a69:e56b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:c9c7:20b0:1b2:6d4d:9d8a
 with SMTP id a92af1059eb24-1b618be48c4mr218991c88.2.1796956200380; Thu, 10
 Dec 2026 18:30:00 -0800 (PST)
Date: Thu, 10 Dec 2026 18:29:39 -0800
In-Reply-To: <20261211022943.4144106-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211022943.4144106-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211022943.4144106-8-irogers@google.com>
Subject: [PATCH v4 07/11] perf pmu-events: Add --output-dir batch mode to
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
index c878a8dd67bb..3328675a1fb0 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -870,6 +870,30 @@ def JsonEncodeMetricGroupDescriptions(x: MetricGroup):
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

