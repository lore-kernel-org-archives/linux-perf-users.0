Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020255;
	b=bCcQZqwYDh7eHTanjcDxTKT12GdS/fqsNcpkdbqYMKJpYxE0ZWsuG59Og/OGXcbWLUnO
	 98LHRY70UFYu5tpXBR2zWbKoMSDkMqrOe4iwRak2d22X/VbuuCQnkvtS0jJXdGW3MmM+z
	 FPIJ9igsPrGrz8vA/odmzG0aRf8bVfv8TA5AzTQAmmtusO36gRe/mWMDXsda3mo1ckxHV
	 hvnxJJAb+paAZCfFbzRXNH2Q6F+GslhBwE2tbk/Nsh48AYepldpGUq9oEpcxjAjr3Ix0k
	 l+5usCG8OmHtmX4A0122rtKQYM1zsAf3fMkKaQHWDfjPoAYhqa0TJjZ6K8asyEMVSMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=UOe5ockXLTvjDECLfa5gytvt6WaEeHsnasJrobpJavs=;
	b=MWZnlIZzV1ojy9zNEF8lmNZc+o6/SIFF/joUtAqvkFBs/Q12CebgYAdTVT/pToaB5xEd
	 cpQxAWaB1NM2/JnnpBWG4aQcnc0Ot6ZZr//UACqm8lQNazt1Ia0EoORykhQTPqrN8Hr+2
	 Y9IwEfMx9ZK0zRWrM2ykmCEZB/vLwT8yk0nEav9+OT9PmahZo3Cuq6dXsWlXRlVQwJI7C
	 PUTWZ3ffgOB2NRuNM+gPNYOaqcNVHOqViN139tPH09e4abNMnfhQUCOHKBVqAc2Kg9ygf
	 fHtl0o2625NFQ0tctKqRV5J2/N1eQEvcf13pQJTLzhqNLRDGXQ+s7wL6q/wPAd3H/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PuU/PdEu";
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1160B606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 20:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1160B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PuU/PdEu
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71c3a6df7e9so1065766eaf.0
        for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 12:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020254; x=1797625054; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOe5ockXLTvjDECLfa5gytvt6WaEeHsnasJrobpJavs=;
        b=PuU/PdEuIA3sv/P8obMGD5lke1Ib7aQB375jkkd8ZIqYOO7/eHp98ldyjZGHjVHRs1
         hRrT+VERoWFGv9vP4upY69XG0UeHZELF/isKCRT0clMbqyLrmPk0/pbhEn5jHopa/XY+
         fOyi3WuAPGzI7EM4cQHL43oRLdTIQmmr7i0gvcklCx1Uy7igB66O6SEHRny9w1My1oYH
         ieE5rdGtQaLdfGzxViql4Rqaz7A6RP+u/RLNFpUXGawpaO/ZBnnsKPgSsyueF4rSO5kr
         StoHN9Cc+8cPdnogWMOlhSOgLeQY+VGqPbSqh3xDqbEkzQurvzakG+PvRZGg3ppawqZF
         FpJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020254; x=1797625054;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOe5ockXLTvjDECLfa5gytvt6WaEeHsnasJrobpJavs=;
        b=Kz07HgTtq3TjrbjtEYVyG8AHeaaeU3sGPsRfCdDb3DQt2M/ov6Qz7YvUmbFUpKyyPP
         5qLzs3rpQjFNmpHDiilQhryfxmCulT/i/FUB9QPaEee6arG6KXmZ0IA/n3J3Yvnc6ddK
         wwlVo5Vw79lU0s9aHOLQHGsD2GIe+wdUqBp8t22UGfouQ4PbIttHqlNG5SIf+VwYBr5P
         8+Z1ESUrd+1/viM7Dblcu1fhHWGjqHtrqqZculdIJABqcv2V5l3pw/6SCmsoA+lEVV12
         6gsiETK5bgg/Reb2gp7wt9Rao2CtoXpf/oEddIIWOBNi6vzSOUljHKzreIrX2jG8Rzvd
         Ycqw==
X-Forwarded-Encrypted: i=1; AL+hErGp82pUx6SEpOuMhxDha56H29PrD7fyhar6MY8tmeVzFTQvE/pRryRcCHyVKSNSrddFGmN9aUAJKKL3rbvcC3L2@vger.kernel.org
X-Gm-Message-State: APuU4Z/6tAbN9U7AOt3c3gquWjsaRsYxE3yaTIvHrlyzOWEp7cdM8kDK
	1ZlIhP2L9hp/XqOpPCW4isGbhAfHMlGqhDsAMRYtSq+q2QhrY8aetNg1qmVIEg5DWewaBw8d0+4
	cSBMnfVFhIQ==
X-Received: from ooga23-n1.prod.google.com ([2002:a05:6820:5717:10b0:70a:f7ba:6055])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1518:b0:71a:e4a8:bebf
 with SMTP id 006d021491bc7-71c4cfcc4c5mr2719990eaf.90.1797020253743; Fri, 11
 Dec 2026 12:17:33 -0800 (PST)
Date: Fri, 11 Dec 2026 12:17:27 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211201727.3622792-1-irogers@google.com>
Subject: [PATCH] perf pmu-events: Replace backup filename filters with git warning
From: Ian Rogers <irogers@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	James Clark <james.clark@linaro.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit 16660006a740 ("perf pmu-events: Ignore backup and non-event JSON
files in metric.py"), commit 2937df2a860c ("perf jevents: Replace ftw()
with in-memory tree map and ignore backups"), and commit 112d990b7c28
("perf build: Avoid copying pmu-events JSON files into OUTPUT") added
hardcoded filename heuristics to skip multi-dot backup copies, dotted
directory names, and git mergetool backup files
("*_{BACKUP,BASE,LOCAL,REMOTE}_<pid>.json").

As James Clark pointed out during review, hardcoded backup-filename
patterns are fragile and incomplete compared to letting git report
untracked files in a dirty worktree. Simplify the filtering and replace
those heuristics with a git worktree warning:
- Drop _MERGETOOL_BACKUP_RE and the multi-dot filename check from
  metric.IsValidJsonFilename(), and simplify metric.IsValidDirName() to
  reject empty or dot-prefixed directory names, while keeping the
  minimal structural and bisect guards (hidden dotfiles,
  os.path.isfile(), isinstance(data, list), metricgroups.json, and
  GENERATED_JSON_NAMES for leftover in-tree generated files).
- Drop the matching backup-filename -not clauses from FIND_SRC_EXPR in
  tools/perf/pmu-events/Build.
- Add _warn_untracked_files() in tools/perf/pmu-events/jevents.py to
  run "git ls-files --others --exclude-standard" on the scanned
  architectures when starting_dir is inside a git worktree (skipped for
  arch="none" to avoid duplicate warnings, and silently doing nothing
  outside git such as tarball builds or standalone tests) and print a
  concise stderr warning if untracked JSON or CSV files are present.

For example, if an untracked backup file is left in the tree, jevents.py
emits on stderr (truncating with "(and N more)" past five files):

  Warning: untracked files in pmu-events/arch included in pmu-events.c:
    x86/skylake/cache.bak.json
    Remove stray/backup files or 'git add' new ones.

Suggested-by: James Clark <james.clark@linaro.org>
Link: https://lore.kernel.org/linux-perf-users/039d27d9-4385-43eb-ae07-3e903770b198@linaro.org/
Signed-off-by: Ian Rogers <irogers@google.com>
---
Notes:
- Per Documentation/process/coding-assistants.rst and
  Documentation/process/generated-content.rst, this follow-on patch was
  drafted with AI assistance from Jetski under the author's direction
  and verified locally (libpmu-events.a, mypy-pmu-events,
  pylint-pmu-events, metric_test.py, jevents_bad_key.sh, checkpatch.pl,
  and untracked-file warning tests covering clean git repos, untracked
  JSON/CSV backups with >5-file truncation, leftover generated JSONs /
  dotfiles / dangling symlinks, arch="none", non-git directories, and
  missing git binary).

 tools/perf/pmu-events/Build      |  3 ---
 tools/perf/pmu-events/jevents.py | 43 ++++++++++++++++++++++++++++++++
 tools/perf/pmu-events/metric.py  | 15 +++--------
 3 files changed, 47 insertions(+), 14 deletions(-)

diff --git a/tools/perf/pmu-events/Build b/tools/perf/pmu-events/Build
index 8bcf7223ed73..7fc4dea4c183 100644
--- a/tools/perf/pmu-events/Build
+++ b/tools/perf/pmu-events/Build
@@ -72,9 +72,6 @@ JEVENTS_FLAGS_STR := $(NO_JEVENTS):$(JEVENTS_ARCH):$(JEVENTS_MODEL):$(JEVENTS_CO
 SRC_DIR		:= pmu-events/arch
 GEN_DIR		:= $(OUTPUT)pmu-events/gen
 FIND_SRC_EXPR	:= \( -type f -o -type l \) -not -name '.*' -not -path '*/.*' \
-		   -not -path '$(SRC_DIR)/*.*/*' -not -name '*.*.json' \
-		   -not -name '*_BACKUP_*.json' -not -name '*_BASE_*.json' \
-		   -not -name '*_LOCAL_*.json' -not -name '*_REMOTE_*.json' \
 		   -not -name 'legacy-cache.json' -not -name 'extra-metrics.json' \
 		   -not -name 'extra-metricgroups.json' \
 		   \( -name '*.json' -o -name '*.csv' \)
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index cd3286779799..5298223c776f 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -8,6 +8,7 @@ import importlib
 import json
 import metric
 import os
+import subprocess
 import sys
 from typing import (Callable, Dict, NamedTuple, Optional, Sequence, Set, TextIO,
                     Tuple)
@@ -92,6 +93,46 @@ _valid_keys: Set[str] = {
 }
 
 
+def _warn_untracked_files(starting_dir: str, archs: Sequence[str]) -> None:
+  """Warn on stderr if starting_dir is in a git worktree with untracked JSON/CSV files."""
+  if not archs:
+    return
+  try:
+    result = subprocess.run(
+        ['git', '-C', os.path.abspath(starting_dir), 'ls-files',
+         '--others', '--exclude-standard', '-z', '--', *archs],
+        stdout=subprocess.PIPE,
+        stderr=subprocess.DEVNULL,
+        check=False,
+    )
+  except OSError:
+    return
+  if result.returncode != 0 or not result.stdout:
+    return
+  untracked = []
+  for raw in result.stdout.split(b'\0'):
+    if not raw:
+      continue
+    rel = raw.decode('utf-8', errors='replace')
+    parts = rel.split('/')
+    if any(not metric.IsValidDirName(p) for p in parts[:-1]):
+      continue
+    filename = parts[-1]
+    if (metric.IsValidJsonFilename(filename, skip_generated=True) or
+        (not filename.startswith('.') and filename.endswith('.csv'))):
+      untracked.append(rel)
+  if untracked:
+    shown = ', '.join(untracked[:5])
+    extra = f' (and {len(untracked) - 5} more)' if len(untracked) > 5 else ''
+    print(
+        f'Warning: untracked files in {starting_dir} included in '
+        f'pmu-events.c:\n'
+        f'  {shown}{extra}\n'
+        f"  Remove stray/backup files or 'git add' new ones.",
+        file=sys.stderr,
+    )
+
+
 def _parents_match_model(parents: Sequence[str], model_arg: str) -> bool:
   """Return True if directory components match the --model filter."""
   if model_arg == 'all':
@@ -2280,6 +2321,8 @@ struct pmu_table_entry {
     raise IOError(f'Missing architecture directory \'{_args.arch}\'')
 
   archs.sort()
+  if _args.arch != 'none':
+    _warn_untracked_files(_args.starting_dir, archs)
   arch_std_files: Dict[str, Dict[str, str]] = {arch: {} for arch in archs}
   arch_model_files: Dict[str, Dict[Tuple[str, ...], Dict[str, str]]] = {
       arch: collections.defaultdict(dict) for arch in archs
diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index 3328675a1fb0..7d6bd437a220 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -21,27 +21,20 @@ GENERATED_JSON_NAMES = frozenset({
     'extra-metricgroups.json',
 })
 
-# Backup files created by git mergetool end in .json and would otherwise look
-# like valid topic tables.
-_MERGETOOL_BACKUP_RE = re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\.json$')
-
 
 def IsValidDirName(name: str) -> bool:
   """Return True if a directory under arch/ should be traversed."""
-  return bool(name) and '.' not in name
+  return bool(name) and not name.startswith('.')
 
 
 def IsValidJsonFilename(name: str, skip_generated: bool = False) -> bool:
-  """Return True if filename looks like a PMU event/metric JSON table.
+  """Return True if filename is a non-hidden PMU event/metric JSON table.
 
-  Skips hidden dotfiles (including Emacs '.#*' lockfiles), multi-dot backup
-  copies (e.g. 'cache.bak.json', 'cache.orig.json'), git mergetool backups,
-  and optionally generated filenames when scanning checked-in sources.
+  Skips hidden dotfiles (including Emacs '.#*' lockfiles) and optionally
+  generated filenames when scanning checked-in sources.
   """
   if name.startswith('.') or not name.endswith('.json'):
     return False
-  if name.count('.') != 1 or _MERGETOOL_BACKUP_RE.search(name):
-    return False
   if skip_generated and name in GENERATED_JSON_NAMES:
     return False
   return True

base-commit: f3ea12f38600e1dd98ccfe764a67241637bed213
-- 
2.56.1.987.g2ec0ab4260-goog

