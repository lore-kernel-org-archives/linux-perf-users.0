Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763082;
	b=BxXpvej1BFLZjoara4TZVzQcq//ui+IdRLN3ioeMDbwK87vunphz871VSLG+Ny+v5ZF9
	 mg70JPnjHWm7QX7c+EY0UoqpPxKZ2ApHSEjCMUhjzX4N6w14su+CNy7sbsG4+/4ti3h+v
	 AprSzyUy//R9G+L6KjyGraAkVtfoNdlsZMCxyh+PTfOccMiRO1yru5OZ+8lHgN6FBO2Ez
	 A5N02psyj4PPQu28lPXXB9tSvxSkhOADmAV6Nc9gpNT7C2uIIrKuoxsW3wn2t5o4k8tfz
	 y9szBSd5irgEXnwurDk4Vgz/nSD6sciUs7lXiPg43bx/sYP5x67ZNWu8L0redNzY19A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BVz2HsxC/7ujc04ele/aOv9Rv9SGDMjspV+BqH6VCb0=;
	b=xHeGDPdNfH/0uyzFvYunVcfBDfNaz9U1yBjAtfblgMQ8LlZAmOZezz12q36JbEyj43Gt
	 9OddQdxb0uitPUNTlKjUZmV+GXa8m1zOR3wbRd8vRxQuC/uWTkIV1cmaK1wNsvTv7g0Om
	 PxTjFfaRYl3+qwzdFaJcPbddTuMCQGB8L5jF+ISsdB3vVVGuHnXSy/T0/qk3NbD8yMMNH
	 Aibk6xJQCcWxz64wMC+/ib8d0CaHCJc36iv2Y+Y/4tFclH5V4gUx7B/ioxzO7wQzBJzyu
	 7kS4hAxQ6OkiIuCdxwBoRFOcN/PtupFm3gA1M2FVaIgxtvakiY6H7xb3def5/goyPmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h0VYwVj8;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E001606A334
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:51:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E001606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h0VYwVj8
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso374580c88.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796763080; x=1797367880; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVz2HsxC/7ujc04ele/aOv9Rv9SGDMjspV+BqH6VCb0=;
        b=h0VYwVj8K8otJtOg3bBjaJSEymR3GsNtofeZ+Os40ZV/IQTZ2TAY1bzY4CoiMss/4Z
         6zmzrmAOPit+H1s3BalIra4I9o6epvw8YlNDuAlMrTlQgrybcVsNHeJVLBbwUtdfYr2U
         HwuxX4ImbDhgze/9bz8yQQnnfrmlX8D9A1anSZ8OCl8Z8iItyJyLKdoB9renOZM4w3I4
         hbyvASIRomZb4HBKn0PPo8uXbmoZ6vSi9HsmCBCt3wvknnxElUw9yeJwOY5nzdZxxc9a
         q1aJ6fW2hHqzSQavnIP1Y4HeIM0G5ruZX1tkzyM0MqiuWyjiIPgoYLKqYjsV67Gmn7Kw
         aJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763080; x=1797367880;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVz2HsxC/7ujc04ele/aOv9Rv9SGDMjspV+BqH6VCb0=;
        b=mNivEFr/7JsgQyNxysO5FBIW24xJVylKCo7tFlGWY4PfSCVVkqkM09ZICHIxR6xlVK
         ZfRGWthAj9e3965rL9Fq9SYp22MtOM7qHxmoiPsVp1lKYJmZy3SLoBdWcUesJCr473NK
         IEYjm/9oKbiSUXP4fbgbyn9MeDPFxVd2UGK4VrlUqsxuvbm29omezyIvoBQUC3d2BmOV
         Yi/0P8o0T2BspxmPySoqiXesirXdnE/pH44K5rT0vZ2zaR7FHwqchIB94bV/7Qlye2fq
         qE4jm8NJamfUIsWdQARwXnXR2DISwC4yeGsrZ/Z56wKapqW1Mvlj/vTqbV/f5FUgacZe
         F2Sg==
X-Forwarded-Encrypted: i=1; AL+hErFV16aTXqdUh45G2SEmiMaB+wXvB3Jv0NbFJxJ1Xq7KWjGvH3wdfKG1+FfcWhkc77ixfrVSIXPV6db+4gbH/vS5@vger.kernel.org
X-Gm-Message-State: APuU4Z8rjhYGDoioxvtgqlxSWQ7qpVdHJPFm4VGqyFsZ6olVt1VbFheR
	Ylzk0RYaShNlA811yFSmMKwnHethGLt75LYi2s2TIIS6BU4tzVnxfEctGb6zhNoY0/ucKJRo7p5
	m/bUjt76krQ==
X-Received: from dlec15-n1.prod.google.com ([2002:a05:701b:428f:10b0:1b3:b4d2:9bba])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:282:10b0:147:8a40:cdf3
 with SMTP id a92af1059eb24-1b5fe845de1mr254942c88.24.1796763080225; Tue, 08
 Dec 2026 12:51:20 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:51 -0800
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
Message-ID: <20261208204900.2063768-3-irogers@google.com>
Subject: [PATCH v3 02/11] perf pmu-events: Ignore backup and non-event JSON
 files in metric.py
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

LoadEvents() in metric.py scans model directories and their parent
architecture tree for any filename ending in ".json". Editor lockfiles
and backup files ending in ".json", such as Emacs dangling symlinks
(".#cache.json"), hidden files (".cache.json"), multi-dot backups
("cache.bak.json"), or git mergetool backups ("cache_BACKUP_*.json"),
can crash LoadEvents() with FileNotFoundError or pollute the loaded
event set. Likewise, metricgroups.json files contain JSON objects
rather than event arrays, and leftover generated files
(extra-metrics.json, extra-metricgroups.json, legacy-cache.json) do not
define raw PMU events.

Add reusable IsValidDirName() and IsValidJsonFilename() helpers along
with _iter_event_dicts() to filter filenames, check os.path.isfile()
before opening, verify parsed JSON is a list of dicts before reading
event keys, and prune empty or dotted/hidden subdirectories during
os.walk().

Fixes: 6bd6c5ef6c7a ("perf jevents: Add load event JSON to verify and allow fallbacks")
Fixes: e205952db771 ("perf jevents: Validate that all names given an Event")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/metric.py | 105 ++++++++++++++++++++++----------
 1 file changed, 74 insertions(+), 31 deletions(-)

diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index f5d81eccd5c3..ed720e6453b0 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -6,13 +6,70 @@ import json
 import os
 import re
 from enum import Enum
-from typing import Dict, List, Optional, Sequence, Set, Tuple, Union
+from typing import Any, Dict, Iterator, List, Optional, Sequence, Set, Tuple, Union
 
 all_pmus: Set[str] = set()
 all_events: Set[str] = set()
 experimental_events: Set[str] = set()
 all_events_all_models: Set[str] = set()
 
+# Generated JSON filenames written into the output tree rather than checked in.
+GENERATED_JSON_NAMES = frozenset({
+    'legacy-cache.json',
+    'extra-metrics.json',
+    'extra-metricgroups.json',
+})
+
+# Backup files created by git mergetool end in .json and would otherwise look
+# like valid topic tables.
+_MERGETOOL_BACKUP_RE = re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\.json$')
+
+
+def IsValidDirName(name: str) -> bool:
+  """Return True if a directory under arch/ should be traversed."""
+  return bool(name) and '.' not in name
+
+
+def IsValidJsonFilename(name: str, skip_generated: bool = False) -> bool:
+  """Return True if filename looks like a PMU event/metric JSON table.
+
+  Skips hidden dotfiles (including Emacs '.#*' lockfiles), multi-dot backup
+  copies (e.g. 'cache.bak.json', 'cache.orig.json'), git mergetool backups,
+  and optionally generated filenames when scanning checked-in sources.
+  """
+  if name.startswith('.') or not name.endswith('.json'):
+    return False
+  if name.count('.') != 1 or _MERGETOOL_BACKUP_RE.search(name):
+    return False
+  if skip_generated and name in GENERATED_JSON_NAMES:
+    return False
+  return True
+
+
+def _is_valid_event_json(filename: str) -> bool:
+  """Return True if filename is a checked-in PMU event JSON table."""
+  return (IsValidJsonFilename(filename, skip_generated=True) and
+          not filename.endswith('metricgroups.json'))
+
+
+def _iter_event_dicts(directory: str, filename: str) -> Iterator[Dict[str, Any]]:
+  """Yield event dicts from a valid checked-in event JSON file."""
+  path = os.path.join(directory, filename)
+  if not (_is_valid_event_json(filename) and os.path.isfile(path)):
+    return
+  try:
+    with open(path, encoding="utf-8") as f:
+      data = json.load(f)
+  except json.decoder.JSONDecodeError:
+    # Ignore partially written JSON files if present.
+    return
+  if not isinstance(data, list):
+    return
+  for x in data:
+    if isinstance(x, dict):
+      yield x
+
+
 def LoadEvents(directory: str) -> None:
   """Populate a global set of all known events for the purpose of validating Event names"""
   global all_events
@@ -25,38 +82,24 @@ def LoadEvents(directory: str) -> None:
       "instructions",
   }
   for file in os.listdir(os.fsencode(directory)):
-    filename = os.fsdecode(file)
-    if filename.endswith(".json"):
-      try:
-        with open(f"{directory}/{filename}", encoding="utf-8") as f:
-          for x in json.load(f):
-            if "Unit" in x:
-              all_pmus.add(x["Unit"])
-            if "EventName" in x:
-              all_events.add(x["EventName"])
-              if "Experimental" in x and x["Experimental"] == "1":
-                experimental_events.add(x["EventName"])
-            elif "ArchStdEvent" in x:
-              all_events.add(x["ArchStdEvent"])
-      except json.decoder.JSONDecodeError:
-        # The generated directory may be the same as the input, which
-        # causes partial json files. Ignore errors.
-        pass
+    for x in _iter_event_dicts(directory, os.fsdecode(file)):
+      if "Unit" in x:
+        all_pmus.add(x["Unit"])
+      if "EventName" in x:
+        all_events.add(x["EventName"])
+        if "Experimental" in x and x["Experimental"] == "1":
+          experimental_events.add(x["EventName"])
+      elif "ArchStdEvent" in x:
+        all_events.add(x["ArchStdEvent"])
   all_events_all_models = all_events.copy()
-  for root, _, files in os.walk(directory + ".."):
+  for root, dirs, files in os.walk(directory + ".."):
+    dirs[:] = [d for d in dirs if IsValidDirName(d)]
     for filename in files:
-      if filename.endswith(".json"):
-        try:
-          with open(f"{root}/{filename}", encoding="utf-8") as f:
-            for x in json.load(f):
-              if "EventName" in x:
-                all_events_all_models.add(x["EventName"])
-              elif "ArchStdEvent" in x:
-                all_events_all_models.add(x["ArchStdEvent"])
-        except json.decoder.JSONDecodeError:
-          # The generated directory may be the same as the input, which
-          # causes partial json files. Ignore errors.
-          pass
+      for x in _iter_event_dicts(root, filename):
+        if "EventName" in x:
+          all_events_all_models.add(x["EventName"])
+        elif "ArchStdEvent" in x:
+          all_events_all_models.add(x["ArchStdEvent"])
 
 
 def CheckPmu(name: str) -> bool:
-- 
2.56.1.987.g2ec0ab4260-goog

