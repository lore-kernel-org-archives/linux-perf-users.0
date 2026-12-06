Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583100;
	b=nB7Kn058cJEuoY4qlhPARJlRIAsvTujWCdNBaCuOCFM8FwJABACor8/S8v2o/CJ0n23t
	 LRkduSn3q2k3I3dG5u/gLF3MD8jhcEh6nvXTWbPWsHGGWkAI8KPPweOigquTiD577Gjz8
	 Bk2j4glJAnNAJp5kiCwAYsK1GFxVqy7nbaZ/DbVbEufJOkj8/Knw/iZ7ea3Zif2cwChqG
	 ZEcxWT90U2IMWe9tkv06zEh/uUWe+kg8J0kEaUt1IZAvkXMuJcljhZy2GfabUgTIy+BDZ
	 7YcDTMq5GgK4GUMNSCJEYA8xLvF4ZV8aVSbUur6cQz3Ef9eiOqCMmB/RH0hrw5Pu9UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=SQJLmaymMKtbnTqFyCVLLLqIdgRcwwUpju2QAZmwr+8=;
	b=qv5bSkom5B/Oaal3pNtrKFEcCEkF8YjPKVz8kiwgDcOPw5XVFl/g3oOJUiu1s1PtmuOh
	 stKOxuG7caoHX8LNvbhuh9fnp+Novoh6GU1eb2SxH+6Nh5XFOJCeB7y0ioNhJdR72xC60
	 hQ5JmxJptjQ9KtBLOufU+r9Py/H7BOT1rjDKhuPdKtgXgXoWQwLQXxFcxQKhfAeLqLWbo
	 ice6rK+Xj8hVm87i5eZ0dasE52BX6juXmZCQ61Cf05GWM3HezhDS70Wa27rPLvAAH8e+g
	 SnVxdgZdHMOGJmaCGrg+NG25mTsoNacNDsvDmpgOqBosFlazgggqsaLPULlopK2zpMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bzsqVFZc;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096FB606A336
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 18:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096FB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bzsqVFZc
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso3321442eec.0
        for <linux-perf-users@vger.kernel.org>; Sun, 06 Dec 2026 10:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796583099; x=1797187899; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQJLmaymMKtbnTqFyCVLLLqIdgRcwwUpju2QAZmwr+8=;
        b=bzsqVFZc0KK9/b0QwTR18wnRdSsW/xa1820HILchx8/ai+FJ0ggtXgIDri8u08jcD2
         4TNvrtqi37O/H+WM3rLa5n7cowEyfNzltanwwKpl+rqDNpyzNYV1r+ABdcPd2l/1aLgn
         cUZh5XwHmdSa+de49wRjkUHiqpbdj65I6GLbpHpbkFOJga+/wDdJrJzcHMhl8jEN/4sB
         2dscZV25zeXiqDWiCWxzHiBaWZkp397NlIOcCEgvz+UWjNVTtzEMcXqJGYULVKPLTsr7
         J/dcfKueQldOPhRVgVbCaOMML0ouuMj9c/C11JV0QjDAeX4bVSSNvTLFYbFjgBVGSN6Y
         NSSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796583099; x=1797187899;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQJLmaymMKtbnTqFyCVLLLqIdgRcwwUpju2QAZmwr+8=;
        b=y43l8UtBuTmELH11gISio0XJGC4gzzO8HTaoUSrBEq3k7l3QyDKK6+AYoMQiAxbivO
         S/vTXLBAZUkMbo9vHgERH8i/F0Ehjx3mOWzPrx5SBV2FHJ7OmAhr5F2kvVtb64xCpaqD
         9ryINzTbPl3jp4jezgRpOUkQlDQsMVEY8FtkXglP2sBXAl24ZV7olyAj4NgxdiIgGxrX
         rI5VMYj1kKM67zXYAiA1I0owDncPFog7mJYUnNuKeEvOuoexj7brlSMnQbJLiHmN3IRY
         5uHoHvuZYQQ1VFOMxTjJsazST9pcYXjV4TyEkey4rdKDfKox5P3CJQfQxwUvlsZD32xh
         Te5w==
X-Forwarded-Encrypted: i=1; AL+hErHEAyzSWFodeYCQqOtQgc6ZSbuSz/NVzuesFJkX+CYACZyxn3HkKAUOi6iFprr7Fib2IjGmaXwwZjs4XwtHWKEa@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ox9Y5ovJDXJS3fs//KZYCDa1cKHb2EhYmJM2kb0KyxmqZgtIc
	tQfohLOhDZUaSzQRVlIhBdGGJ18LYMdEtcJI4iYCC3SuX0DTk9pVXtrZaUYZJCXIUr6i5LKZvhx
	13agNjUprRA==
X-Received: from dlgp28-n1.prod.google.com ([2002:a05:7022:b15c:10b0:1b5:d4a9:9c68])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:f315:b0:1b5:b713:73c6
 with SMTP id a92af1059eb24-1b5d70d7649mr6965357c88.17.1796583098741; Sun, 06
 Dec 2026 10:51:38 -0800 (PST)
Date: Sun,  6 Dec 2026 10:51:16 -0800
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
Message-ID: <20261206185123.4143797-3-irogers@google.com>
Subject: [PATCH v2 2/9] perf pmu-events: Ignore backup and non-event JSON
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
event keys, and prune dotted/hidden subdirectories during os.walk().

Fixes: 6bd6c5ef6c7a ("perf jevents: Add load event JSON to verify and allow fallbacks")
Fixes: e205952db771 ("perf jevents: Validate that all names given an Event")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/metric.py | 105 ++++++++++++++++++++++----------
 1 file changed, 74 insertions(+), 31 deletions(-)

diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index f5d81eccd5c3..2d8d1b9dbf41 100644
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
+  return '.' not in name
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
2.56.1.915.g69d5ec7298-goog

