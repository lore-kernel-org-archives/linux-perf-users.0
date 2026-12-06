Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523116;
	b=BYmHwbwmoc893PxfD48E5/3LNnumuCptAe7hTKEJyTxTTer7oG7TWHEE4X48mU//JtdE
	 LZ6kv661P6B0wJY6HrASQQ1P8jstDpsLOlJPV9TDdCqTiv3mxNsvyV+i2V5PH/Xhx6+yX
	 xlher7FPvk+isazZEudcU7kQugrG9vBUYRCWlGgWamJiR/mS1Zt/gxd3vn3gy+0mYWOQA
	 yBo/6gKRgg+7t0n9aOgSNv597dqzXm3etMhgMEAxofiyp+bO4KF1IDTWfKXhQFPDVObjc
	 kbjp+oe3bf347VSP+X/7kW3l3/S9/95+nEzzPBP6XO1z5i2AMHNzrtajSpvkqwAd95A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rX3q8JDIirqRHPlCeg/iQ2F3DkNcZNfHCON3S6UQ3vM=;
	b=YhILwgl/2gjvmhyv5bgKb2FXwzHZ9mIhzMhT1o09p5IhztBDOgXYuNQxeGLY0qPIlL2+
	 eBTILvlkXV3IYU4MJ9K1Uzhqk26CiU19eXirVV+1ByaAOFGpkyy9s2Uiygdmv771ecutw
	 2yp9wwRJO5WULflGptp8q1Fuj/cray9Ykk1ufkH/PBQbgbHNHbtwqInvn4rgYZ7Uid6bp
	 M94VlbGpu7BX4SMaxmZEuvLAbJZ1XQa1/B9SP6VSOG0Sz9sfTexjMl3qQPDnk1f1bde0r
	 x+TGN/Xu2U3fkir7OR5BVPX4o11a6ZxxeBUkQX7F+xxwFkxlb5mSdcO33znJbc+cjJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLNNj+TW;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55CA606A699
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 02:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55CA606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cLNNj+TW
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so2555826eec.1
        for <linux-perf-users@vger.kernel.org>; Sat, 05 Dec 2026 18:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796523115; x=1797127915; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rX3q8JDIirqRHPlCeg/iQ2F3DkNcZNfHCON3S6UQ3vM=;
        b=cLNNj+TWIQrrMAmc22x5aCVPE6ZvIy/lTcdWb1z6aREwrc26diK95UD6oPLwyguWSp
         9VTezArVwH4Fxf9P/vUzPigqeWojPdMUyIGtyIPvvGVosIdZhzIGOQu+67A0QTwpR4rk
         lWlFPeFuCcb4JcihPuaLdgWv+yNqDIIXkUssrRxQ42ms2DWVA6I3yjCh+AcKgQ+k3oHP
         Wg5Gj5FkkVVt6ty8e6a5auLQbgDy2T4FAwpi1S2T6kDTLz+ccRDLo2ik1FzgAFt5Z3mE
         2pmHBfVm24iz8xRGSTFJUXm+zrNkANzT9q1ejkXeWT30aJbplj4+KA0D/1qDs4o+PYgP
         03XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523115; x=1797127915;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rX3q8JDIirqRHPlCeg/iQ2F3DkNcZNfHCON3S6UQ3vM=;
        b=qDot+o8yGHNaoZQ0JPuGattWDtw5nxmSQgYqBmuQnNni9BbT8s/NoKiRPP9cWFudJP
         ynxi6PxEj9yDSyboagMMG1hNblVJptYgIMMT2DhCx81Y0RrIMdRrNdxv7jPQLF/V4U8y
         d3Q1sz6Y3eX7aee1kTjXMxOeZORtMyxYWXpCedHO0+5zvzW1Ac67MW+dGROyauVfeY2B
         1tXT7bU+HtP2aowxWQ48L2An5Fuapz7yBWBv6X2I+0Fmh6y5ekHbbcPrQBv7JvhoZYoP
         OeDVDtG8Nt4FUmPh3NJ5kETCs3Qa6WWJv+7mbrynNlzHk5VoKS6jaj4kQ2frBVn2hsM3
         Xssw==
X-Forwarded-Encrypted: i=1; AL+hErECe86HTcwF7b2L2HvHgmGjZN6gONr2Opbm5MUZw4UavYQm7GieI2kGPeLGOtQpGwDOHbDDBXotLmLCrq3tgYTM@vger.kernel.org
X-Gm-Message-State: AB4q+uEemLOU4xAdRZ0zM1vj6+qunmoUIe1OwoqtENWY1bQKxpABs9iG
	0dafL9zOCXn+IC3MZZqrbX4Rqj1MrNnbvH8Jm1MuES8JDe3h7ZCRWCRidB3MgZbD54YlOoS7ahx
	R0Z7J9VUWlw==
X-Received: from dybsi14.prod.google.com ([2002:a05:7301:488e:b0:386:cb22:2e5e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:4712:b0:385:fa10:ee3d
 with SMTP id 5a478bee46e88-38752157413mr6615164eec.19.1796523114622; Sat, 05
 Dec 2026 18:11:54 -0800 (PST)
Date: Sat,  5 Dec 2026 18:11:40 -0800
In-Reply-To: <20261206021147.3036701-1-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206021147.3036701-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206021147.3036701-2-irogers@google.com>
Subject: [PATCH 1/8] perf pmu-events: Ignore backup and non-event JSON files
 in metric.py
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

Filter filenames via _is_valid_event_json(), check os.path.isfile()
before opening, verify parsed JSON is a list of dicts before reading
event keys, and prune hidden or dotted subdirectories during os.walk().

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/metric.py | 80 ++++++++++++++++++++++-----------
 1 file changed, 55 insertions(+), 25 deletions(-)

diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index f5d81eccd5c3..f7d5ab6143ee 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -13,6 +13,25 @@ all_events: Set[str] = set()
 experimental_events: Set[str] = set()
 all_events_all_models: Set[str] = set()
 
+_MERGETOOL_BACKUP_RE = re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\.json$')
+_SKIP_EVENT_JSON_NAMES = frozenset({
+    'legacy-cache.json',
+    'extra-metrics.json',
+    'extra-metricgroups.json',
+})
+
+
+def _is_valid_event_json(filename: str) -> bool:
+  """Return True if filename is a checked-in PMU event JSON table."""
+  if filename.startswith('.') or not filename.endswith('.json'):
+    return False
+  if filename.count('.') != 1 or _MERGETOOL_BACKUP_RE.search(filename):
+    return False
+  if filename.endswith('metricgroups.json') or filename in _SKIP_EVENT_JSON_NAMES:
+    return False
+  return True
+
+
 def LoadEvents(directory: str) -> None:
   """Populate a global set of all known events for the purpose of validating Event names"""
   global all_events
@@ -26,37 +45,48 @@ def LoadEvents(directory: str) -> None:
   }
   for file in os.listdir(os.fsencode(directory)):
     filename = os.fsdecode(file)
-    if filename.endswith(".json"):
+    path = f"{directory}/{filename}"
+    if _is_valid_event_json(filename) and os.path.isfile(path):
       try:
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
+        with open(path, encoding="utf-8") as f:
+          data = json.load(f)
       except json.decoder.JSONDecodeError:
-        # The generated directory may be the same as the input, which
-        # causes partial json files. Ignore errors.
-        pass
+        # Ignore partially written JSON files if present.
+        continue
+      if not isinstance(data, list):
+        continue
+      for x in data:
+        if not isinstance(x, dict):
+          continue
+        if "Unit" in x:
+          all_pmus.add(x["Unit"])
+        if "EventName" in x:
+          all_events.add(x["EventName"])
+          if "Experimental" in x and x["Experimental"] == "1":
+            experimental_events.add(x["EventName"])
+        elif "ArchStdEvent" in x:
+          all_events.add(x["ArchStdEvent"])
   all_events_all_models = all_events.copy()
-  for root, _, files in os.walk(directory + ".."):
+  for root, dirs, files in os.walk(directory + ".."):
+    dirs[:] = [d for d in dirs if not d.startswith('.') and '.' not in d]
     for filename in files:
-      if filename.endswith(".json"):
+      path = f"{root}/{filename}"
+      if _is_valid_event_json(filename) and os.path.isfile(path):
         try:
-          with open(f"{root}/{filename}", encoding="utf-8") as f:
-            for x in json.load(f):
-              if "EventName" in x:
-                all_events_all_models.add(x["EventName"])
-              elif "ArchStdEvent" in x:
-                all_events_all_models.add(x["ArchStdEvent"])
+          with open(path, encoding="utf-8") as f:
+            data = json.load(f)
         except json.decoder.JSONDecodeError:
-          # The generated directory may be the same as the input, which
-          # causes partial json files. Ignore errors.
-          pass
+          # Ignore partially written JSON files if present.
+          continue
+        if not isinstance(data, list):
+          continue
+        for x in data:
+          if not isinstance(x, dict):
+            continue
+          if "EventName" in x:
+            all_events_all_models.add(x["EventName"])
+          elif "ArchStdEvent" in x:
+            all_events_all_models.add(x["ArchStdEvent"])
 
 
 def CheckPmu(name: str) -> bool:
-- 
2.56.1.915.g69d5ec7298-goog

