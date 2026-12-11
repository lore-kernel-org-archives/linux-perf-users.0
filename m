Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956191;
	b=DuSkXdFEyt/cOz7/6rDTQNUuLeB7x3FiIAg7uVVUGFnPSCCKu9hHeENBpl93evt7nkTw
	 +FEZvc5h4CXp2Y1b78UhkkgjObQO14MAzuL0n6/5TEPuipP8ay0UAEk0IQUwaWxoWCF4t
	 iuyHgHdpbYwmi+AgzmMcBBu9mNzZo8qj6T753ZLUh0ExbY3IHrbuDEi+2fBfjV7ZKRGnD
	 JIcS8QPFDL+PZjy7+7t3Qo5+etpti030udrQdtylJE4o+6P5gzgf7lm63uCi3fIMWnAgR
	 ryJUjBaUbYWF/UnGgFn1h1Nv/RoA01RORRxYDzFw2eSpHiOFmj2rgzr549IJU5TQLTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9RPr/efhKDvPNcPOMuGE6nI/OAV29UsUtqyTveGMkqo=;
	b=Z7ryweEzorX5/I/q0ekA9L1J8O9Wi8M4xYmSdVwzT/WMS7FOJTsz6SHDW2ATV2pXwmIJ
	 IRnIUvHGZQyvFGcQCJoJ0XrbdiCKqgoKf+WlMUYeb32abwmGqPyt3bLRzwix4zglSIVTn
	 ie7DipZcX8IDU0kFiO5HaI/5PcfdnIFpvdCiiAXFFqH30+l7FoOFoebNRnnciD8HsNIH4
	 r4XMoQamVZQpvRQASStpIyy2CzlG8paojh1JLI3/3z9et1CB0MrqiXrGaH5rRM+vH6h/S
	 vXC4P9t4s8cOhU34M3+7W54C6CpVsLeRaZNoAgjPR3+2YG5lq//fDzDBmq4ru9/M1lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hj5UbAos;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587E8606A68B
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 02:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587E8606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hj5UbAos
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso423319eec.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 18:29:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796956190; x=1797560990; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9RPr/efhKDvPNcPOMuGE6nI/OAV29UsUtqyTveGMkqo=;
        b=hj5UbAosoKYMoBcMjKzXWSQlxJGma6u5mMOucdzcnV74wiUyFkv2CqKx1P0fEEaPik
         IoMygeYr59XI0mkWyVkSoRPRyx5+/DBEz3leCr6o93G+z2/dHdD+cLURijjpCMjq/Jbg
         bRzte883+0UZ4UrV3U6BsFWscH/+qMmtKr0K5Jpwt+ESUVuZeXDkKE28FvkoK9smqV9j
         4hGLJgsF5u8pPbHHFVfnlnbNxkxKAvDFnevjPNCcwSz1UtovL1DsIrEO/tcSBfF5o9ZZ
         mt1V3RqKCYaqTcTcq4z5glQO5ZGo2FQPpPV8hXijxcVfuW3/urlo36rnrlXjmSTb2LAi
         5IlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956190; x=1797560990;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9RPr/efhKDvPNcPOMuGE6nI/OAV29UsUtqyTveGMkqo=;
        b=NX2ufRqFz9oQekGBLLAQtWn1YNjbgqMH9NX7M7C3U82sT2XPJa8i8/VyAkvbk6vVR9
         tAtVAyhFm+FLEp0ppXbBpPstoZVAQg+rffQaLQ/UCWnnM7mSEql9PUjOupAu6acTtuEz
         v++HSsnywJznCkH2pk1i60LGWOHwR4X4iXMsxxQqdu1JJZn0LqJsx/i3enisQiTHb9j+
         /i9OJ2bHkvMuTs1B1n/4GrDOd3W777CHdVAX6LmX+4wK0ObbzWrK8XKzVpFfw5sStAXu
         6jn2KN8GIPaq1Sci6sL3nVSoWM5qWee3Hf9Z5tGMBfKgROiLUyx49Tx9x+EcU+T453A/
         9mJw==
X-Forwarded-Encrypted: i=1; AL+hErF/dXvYseaz43l5iCcwWI4eIGlpdTMwZnh6EsqyCSS28UafWCX2t78T73+WSppRFqujOByymWb0rYfjb19T8yz4@vger.kernel.org
X-Gm-Message-State: APuU4Z9VJ6zc5MXVEilfZhnWK63Y+r3QmRG9pwlUx2DLqR4xBiPf9K7j
	kUq6yrZjRl/FDxZtcpMiJKr7p6AurAAxibB7BoFhxvzstAF05sWgvJhpkKTc+lPK5BXeApNt1ad
	Vka43lubC9w==
X-Received: from dlbtu8.prod.google.com ([2002:a05:7022:3c08:b0:1b2:3bcd:9068])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:5f13:b0:1b3:ad63:b9c2
 with SMTP id a92af1059eb24-1b614db3bf5mr1032716c88.22.1796956190065; Thu, 10
 Dec 2026 18:29:50 -0800 (PST)
Date: Thu, 10 Dec 2026 18:29:34 -0800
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
Message-ID: <20261211022943.4144106-3-irogers@google.com>
Subject: [PATCH v4 02/11] perf pmu-events: Ignore backup and non-event JSON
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
index 5a8418347fcb..c62d0f10948f 100644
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

