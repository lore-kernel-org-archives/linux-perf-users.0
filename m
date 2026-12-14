Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278191;
	b=b9DzeDOa52M0y+nfb3oKYGZgU1AzL02pcCGP62zGlYG0yJ50/vC4xNF5yH38kXpCP1t9
	 lCixgMsISQgZyHAsL+PGFoVGWOWn7KwURbLPMI9XFM0lDKS7LrFSPTxEcvJE8aaVyU7YG
	 nVKm+w9ZH5UvP8dEBl+v1+dFZaRe7Amu2M146L+BnGlCEdJysUG6xv5Zos5aaCeAWGKDx
	 eBViIPvKI1AiXDbrPTlBVS38Blj8UcWE7e1o0olhkXqTH6OTpCQyi2x+Ue0EgyXMuV3sI
	 w+u1V9DE1po/9jG7WT8AdaIDfDV1Q9qhqOTdQH4vz/ABsEfc/tAtDxcD64Wccv6Z83A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=j8FIqHqIZb2oD4SBRIMr4B/v8kZ2sPpH9Ov/p0tOaOc=;
	b=VA/+30aX6HWez3IOKFuac1akv7fkZakAWliLGgKjg6bzD9/6im+VSh0TMZGFGtPKYIUN
	 AMZv2zA9n11hfLU6ljfnbs/bZ/R9X2lt1gPwO+U4+SwDHqrkOQe2MQwWj/2cRkaDwNA4C
	 PQarBQv1Z8oQvNaG718jyTOIIzaDUm9anxvTQNATBVkVrTC7hmFFIxKEhXe8g5TzmiuG6
	 rRipy6Bfsd4rc6z2fWd2Ed+V7X6Efbh7x46NmydjmexEDHqFbq72fBfq3rx/dpGmG57t1
	 qK91/u2SpLhIcTRW72pTk+mxgZ/J3FRj9zdqkgHi1GjupK1zNAVFSe3Ij/NAsdVza6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IHEMNwLu;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A5C606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 19:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IHEMNwLu
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4a8eeb3386bso559047fac.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 11:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797278190; x=1797882990; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j8FIqHqIZb2oD4SBRIMr4B/v8kZ2sPpH9Ov/p0tOaOc=;
        b=IHEMNwLu+wCRv2SBA+tyY8bN5dJ105SuDbVmKANzWAUPmlI3YOCGxLPhl/ObVXC317
         ts2asRDLaGaRUT/dYR5g+KqFLqOLpAoRFMHAiWXWO5hiTOCcscEcOg3hvFFy/fASnS3Z
         uvYYxiUXbxMvwVBZ8IoJwXP3O9halE4//oP7plVvfFLoVw0j9itj+xCWqbi0Jb3Dl+rn
         QAWxvi1OoGo9f9QmXlgrWkihEAck4+9pTyqIU1TQYmgekl3GXsA8nqFXXsF+ls6y8TG8
         ecooF1vO52X54XmNr94fJQAZz+OApc0AgZX7eD7HcCd0rttb0PZq0Nyp75Sw3hV84mXP
         CQhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278190; x=1797882990;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j8FIqHqIZb2oD4SBRIMr4B/v8kZ2sPpH9Ov/p0tOaOc=;
        b=RCLJxnRrJhFdp21FBeZaDLeobCloDBPKihNuuz/2nYs3qEr1jEOW9U5HjBBa43DNyA
         bHFWHz4tVlznhuVrWHHWWZRGGMjRGMkYotaZ4KF0K/nOdPQhSDQleHJPjXlX2ZWXfTNP
         jJg3NS9cbdRXQO9mnOyOTQ2IkhWPPgPw6CaNBb+1icJcaf+p/8EGbhXWmo5ZVGJp+WGO
         cqZE4fqbm44JXOt/tsue0LN5eZIwvM44dzRMS5tRQ4sFg29RP6GlUuJKZvT35KGlSP/L
         8iInalkjhJNxQiLu5i05SmpIl9Wc/fX1BKeMW7pr+dtdxie4twwhc+KDgx2bx8ME0i9A
         ZHrA==
X-Forwarded-Encrypted: i=1; AL+hErFyFUhllD3g/XU9RXQI2iX/7Gcxw6Evgh5IzGsIpWX4OUftrCI5hzryytO1ie4gWOduCZzerKDYdQVTf8ObX8Fa@vger.kernel.org
X-Gm-Message-State: AB4q+uExul+ShS+ZGKllc8NdOVvM5WGB704qz08/E7/hRN1IGn1nJ/DA
	nwqV0ZOUX+WfZy3bdlkwH9UjYMDoJgWP/ALFF68/tWzCofP+aAcbYVBVnqOgw18LwYD0wpUySeU
	x9RnnDTXlEg==
X-Received: from oacs15.prod.google.com ([2002:a05:6870:318f:b0:4ad:6687:8fcc])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:2ea9:b0:4b6:e043:589a
 with SMTP id 586e51a60fabf-5064557aeccmr56668fac.1.1797278190220; Mon, 14 Dec
 2026 11:56:30 -0800 (PST)
Date: Mon, 14 Dec 2026 11:56:26 -0800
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
Message-ID: <20261214195626.1243825-1-irogers@google.com>
Subject: [PATCH v4] perf pmu-events: Replace backup filename filters with git warning
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit 16660006a740 ("perf pmu-events: Ignore backup and non-event JSON
files in metric.py"), commit 2937df2a860c ("perf jevents: Replace ftw()
with in-memory tree map and ignore backups"), and commit 112d990b7c28
("perf build: Avoid copying pmu-events JSON files into OUTPUT") added
hardcoded filename heuristics to skip multi-dot backup copies and git
mergetool backup files ("*_{BACKUP,BASE,LOCAL,REMOTE}_<pid>.json").

As James Clark pointed out during review, hardcoded backup-filename
patterns are fragile and incomplete compared to letting git report
untracked files in a dirty worktree. Simplify the filtering and replace
those heuristics with a git worktree warning:
- Drop _MERGETOOL_BACKUP_RE and the multi-dot filename check from
  metric.IsValidJsonFilename(), keeping only the minimal structural and
  bisect guards (hidden dotfiles, os.path.isfile(), isinstance(data,
  list), metricgroups.json, GENERATED_JSON_NAMES for leftover in-tree
  generated files, and IsValidDirName()'s dot check so directory names
  stay valid C identifiers in file_name_to_table_name()).
- Drop the matching backup-filename -not -name clauses from
  FIND_SRC_EXPR in tools/perf/pmu-events/Build.
- Add _warn_untracked_files() in tools/perf/pmu-events/jevents.py to
  query tracked files from the git index via "git ls-files -z -- <archs>"
  when starting_dir is inside a git worktree (silently doing nothing
  outside git or when no files are tracked), and diff the exact set of
  source JSON files collected by scan_arch_tree() (plus existing
  mapfile.csv files) against that index set. Diffing against tracked
  paths avoids a second working-tree walk, catches gitignored files and
  untracked directory symlinks that scan_arch_tree() still compiles in,
  matches os.scandir()'s os.fsdecode() encoding, and also warns during
  arch="none" runs (such as test-empty-pmu-events.c) if stray files are
  present under common/ or test/.

For example, if an untracked backup file is left in the tree, jevents.py
emits on stderr (truncating with "(and N more)" past five files):

  Warning: untracked files in pmu-events/arch included in pmu-events.c:
    x86/skylake/cache.bak.json
    Remove stray/backup files or 'git add' new ones.

Suggested-by: James Clark <james.clark@linaro.org>
Link: https://lore.kernel.org/linux-perf-users/039d27d9-4385-43eb-ae07-3e903770b198@linaro.org/
Signed-off-by: Ian Rogers <irogers@google.com>
---
Changes in v4 (addressing Sashiko AI review on v3):
https://lore.kernel.org/linux-perf-users/20261214183601.638975-1-irogers@google.com/
- Add the missing Signed-off-by trailer directly in the commit message
  (v3 used git send-email --signoff which placed it after the diff).
- Drop the arch != "none" guard so stray untracked files under common/
  or test/ also warn during test-empty-pmu-events.c and direct
  "jevents.py none none" runs, and include the actual output filename
  basename in the warning.

Changes in v3 (addressing Sashiko AI review on v2):
https://lore.kernel.org/linux-perf-users/20261211223254.4134887-1-irogers@google.com/
- Query tracked paths from the git index via "git ls-files -z -- *archs"
  (returning early if empty) and diff included_files against tracked
  rather than running "git ls-files --others --exclude-standard". This
  avoids re-walking the working tree, catches gitignored files (e.g.
  *.spdx.json, compile_commands.json, or global *.bak.json excludes) and
  files reached through untracked directory symlinks, and uses
  os.fsdecode() for exact matching with os.scandir() (converting via
  errors='replace' only when formatting stderr).
- Check os.path.isfile() before adding {arch}/mapfile.csv to
  included_src_files.

Changes in v2 (addressing Sashiko AI review on v1):
https://lore.kernel.org/linux-perf-users/20261211201727.3622792-1-irogers@google.com/
- Collect the exact relative paths selected by scan_arch_tree() (plus
  {arch}/mapfile.csv) so _warn_untracked_files() stays consistent with
  depth, --model, os.path.isfile(), and --gen-dir filtering.
- Keep metric.IsValidDirName()'s '.' check (and FIND_SRC_EXPR's
  -not -path '$(SRC_DIR)/*.*/*') so dotted directory names cannot
  produce invalid C identifiers in file_name_to_table_name().

Notes:
- Per Documentation/process/coding-assistants.rst and
  Documentation/process/generated-content.rst, this patch was drafted
  with AI assistance from Jetski under the author's direction and
  verified locally (libpmu-events.a, mypy-pmu-events,
  pylint-pmu-events, metric_test.py, jevents_bad_key.sh, checkpatch.pl,
  and untracked-file warning tests covering gitignored files, untracked
  directory symlinks, non-UTF-8 filenames, --model filtering, >4-level
  depth, non-hidden dangling symlinks, dotted directories, --gen-dir
  vs. standalone extra-metrics.json, untracked copy inside a git repo,
  arch="none" with stray common/ vs. x86/ files, >5-file truncation,
  non-git directories, and missing git binary).

 tools/perf/pmu-events/Build      |  4 +--
 tools/perf/pmu-events/jevents.py | 50 ++++++++++++++++++++++++++++++++
 tools/perf/pmu-events/metric.py  | 13 ++-------
 3 files changed, 54 insertions(+), 13 deletions(-)

diff --git a/tools/perf/pmu-events/Build b/tools/perf/pmu-events/Build
index 8bcf7223ed73..1d5668d527b7 100644
--- a/tools/perf/pmu-events/Build
+++ b/tools/perf/pmu-events/Build
@@ -72,9 +72,7 @@ JEVENTS_FLAGS_STR := $(NO_JEVENTS):$(JEVENTS_ARCH):$(JEVENTS_MODEL):$(JEVENTS_CO
 SRC_DIR		:= pmu-events/arch
 GEN_DIR		:= $(OUTPUT)pmu-events/gen
 FIND_SRC_EXPR	:= \( -type f -o -type l \) -not -name '.*' -not -path '*/.*' \
-		   -not -path '$(SRC_DIR)/*.*/*' -not -name '*.*.json' \
-		   -not -name '*_BACKUP_*.json' -not -name '*_BASE_*.json' \
-		   -not -name '*_LOCAL_*.json' -not -name '*_REMOTE_*.json' \
+		   -not -path '$(SRC_DIR)/*.*/*' \
 		   -not -name 'legacy-cache.json' -not -name 'extra-metrics.json' \
 		   -not -name 'extra-metricgroups.json' \
 		   \( -name '*.json' -o -name '*.csv' \)
diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index cd3286779799..96969077d0af 100755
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
@@ -92,6 +93,39 @@ _valid_keys: Set[str] = {
 }
 
 
+def _warn_untracked_files(starting_dir: str, archs: Sequence[str],
+                          included_files: Set[str], output_name: str) -> None:
+  """Warn on stderr if any included files under starting_dir are untracked in git."""
+  if not archs or not included_files:
+    return
+  try:
+    result = subprocess.run(
+        ['git', '-C', os.path.abspath(starting_dir), 'ls-files', '-z',
+         '--', *archs],
+        stdout=subprocess.PIPE,
+        stderr=subprocess.DEVNULL,
+        check=False,
+    )
+  except OSError:
+    return
+  if result.returncode != 0 or not result.stdout:
+    return
+  tracked = {os.fsdecode(raw) for raw in result.stdout.split(b'\0') if raw}
+  untracked = sorted(included_files - tracked)
+  if untracked:
+    shown = ', '.join(
+        os.fsencode(p).decode('utf-8', errors='replace') for p in untracked[:5]
+    )
+    extra = f' (and {len(untracked) - 5} more)' if len(untracked) > 5 else ''
+    print(
+        f'Warning: untracked files in {starting_dir} included in '
+        f'{output_name}:\n'
+        f'  {shown}{extra}\n'
+        f"  Remove stray/backup files or 'git add' new ones.",
+        file=sys.stderr,
+    )
+
+
 def _parents_match_model(parents: Sequence[str], model_arg: str) -> bool:
   """Return True if directory components match the --model filter."""
   if model_arg == 'all':
@@ -2308,6 +2342,22 @@ struct pmu_table_entry {
   for arch in archs:
     scan_arch_tree(arch, f'{_args.starting_dir}/{arch}', (), skip_src_generated)
 
+  included_src_files: Set[str] = set()
+  for arch in archs:
+    for filename in arch_std_files[arch]:
+      included_src_files.add(f'{arch}/{filename}')
+    for parents, files in arch_model_files[arch].items():
+      prefix = '/'.join((arch,) + parents)
+      for filename in files:
+        included_src_files.add(f'{prefix}/{filename}')
+    if (arch not in ('common', 'test') and
+        os.path.isfile(f'{_args.starting_dir}/{arch}/mapfile.csv')):
+      included_src_files.add(f'{arch}/mapfile.csv')
+  output_name = (os.path.basename(_args.output_file.name)
+                 if _args.output_file is not sys.stdout else 'pmu-events.c')
+  _warn_untracked_files(_args.starting_dir, archs, included_src_files,
+                        output_name)
+
   if _args.gen_dir:
     if _args.gen_manifest or _args.gen_file:
       gen_rel_paths: list[str] = []
diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index 3328675a1fb0..e6e5bf506e9b 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -21,10 +21,6 @@ GENERATED_JSON_NAMES = frozenset({
     'extra-metricgroups.json',
 })
 
-# Backup files created by git mergetool end in .json and would otherwise look
-# like valid topic tables.
-_MERGETOOL_BACKUP_RE = re.compile(r'_(?:BACKUP|BASE|LOCAL|REMOTE)_\d+\.json$')
-
 
 def IsValidDirName(name: str) -> bool:
   """Return True if a directory under arch/ should be traversed."""
@@ -32,16 +28,13 @@ def IsValidDirName(name: str) -> bool:
 
 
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

base-commit: fa2e9e0dc1aa2df3815889cea0307bf73abc50a7
-- 
2.56.1.987.g2ec0ab4260-goog

