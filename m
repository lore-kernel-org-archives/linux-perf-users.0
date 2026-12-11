Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956196;
	b=jwsWiETMtn9NATSG7VSjqvmy9aTxy1vsqEXzu15S+SPaQdnxF17Qbin6Vwv9rhMV/aOb
	 WPcWQS+J4UpEpcl2gMn1Cva9wszGA4nQuY9x4KP+jl/k5LNMwk7T7iQjN1k8W56jgfoUx
	 RTTn5qayG1qWpsH5XuJn8o7V0OS+hSNi3oxNYTW5pWiYz3gxoNeSyR+EUvZoqLjg1su49
	 rPXRcNamQ4uMJkvja47onwpwS2D7HV/pvutkFZVAKAFGVTD1rehD7ECKy8PYW0wh5t6O1
	 BfDrK/bJvRtAY0TR+WGP4PFZtBO5Fgv1fuiZcM8F5Vmq1g5I9cW9HUCqzzDHJ5oCzwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FPUojflz1w72pDTxGPCoc6Llv+X5DdHrCrZnIXqKzfw=;
	b=16CSgBgGlq1eueO3q+KnisrkqHx3s5Y9eXsD2xrR7P3UC+0AtEftbxIyPgxciuGQTII4
	 geLSIhhuS8cSEZgbsdZB533xxSyZzvNjw47R94YvNsz6OSkPCNNqjcxT9n9QyjF3UUWDU
	 OAfKTRFWNP31RNVuZVFmB1VETJDN8AUb9Lj/BgU+6o6D33Zy85h/Rm9o9IbtaUiMJ3cpA
	 lOrAGXMUfJPdc7lrX5eDNwqsYTFDBoQMOU9UKcngUeeGX8l6d0pYkWhN4ET3d/qs7OM9T
	 fptDTK783ejRv0NYxvzqJ9DDwVrrpneJbWo3TkDxcQvY2vLgjjU1uYO6fAMAihS4Bmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UDb91WBo;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E24B606A33E
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 02:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E24B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UDb91WBo
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso445386c88.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 18:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796956194; x=1797560994; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FPUojflz1w72pDTxGPCoc6Llv+X5DdHrCrZnIXqKzfw=;
        b=UDb91WBoTpms7PEPWKH66sBU5Ywh3EI3LGe3offp4/YaBKw6yI//nsQTo8LmHBKv5C
         /JlLP5sl+OgTwcQsQ6ND8c9Qg3P7domBOnrqjlV8JhBOYXzxTdnttvqUMooa+kaHq3mW
         jKue6+4XGUSYBQYbW1UpdqZmyYoS7eIxvv8/KIVYT+UyYObdaXcT/9uJYxh9h/2u6j0r
         hZZ/mMdb4Uz21lGh0ZfUq/QifJm/FFDPNtrLHlSCb/smXoHcFF2KBqZF1lPwwewDs3ap
         yKwEI5JzDEQpiE5bfho2FGOcRMESk7Zq265EF4gpf9JlA5pA6OrTthOuPsNhKCjicM2r
         lNvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956194; x=1797560994;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FPUojflz1w72pDTxGPCoc6Llv+X5DdHrCrZnIXqKzfw=;
        b=rEPnK2FT4x6ExggwcDXrfMKPZexeLnpMIwQspwEJxsI4LJ6a/hpsSQOriZU6iVlSgi
         1b3mtkLjpCoF6lg2CTYG3qS1nHDsSsgWBGqlApVO6QK3wWEXjG06QPJJoV5g/77IY1Qq
         sTCXKa4txKgGL+NAcBkorfNtgt06ba1G57tAx5Y3wkCJN6zrkPA4NNTD9aiIW4vo3/tC
         klgvz1YAApn+mvluJRv87HTUq24hceE60pK1mSTWQukEX5ik9+JYGnryHmtQfLqs8xNb
         wxg3U8wmyDjYMsYmyyEyYiQngXB2wjSI+Cq8+c8rgV3mFuDG5AByDZI6VltxxCLAVx5b
         da7Q==
X-Forwarded-Encrypted: i=1; AL+hErG1YFs/XU0qLAbRAxdi650Bhd5ci7FWWNEdha8WGgqL2LXDiLirz2nDRbqlIHJ5mi3t82ZbbENKwYGxT4MvCji1@vger.kernel.org
X-Gm-Message-State: APuU4Z8SpRoiIqdhJcQVl2fDCYi8P2PLq13X7USwfKu8kvCW2v7AXh9E
	BNUeV8kx9SKkdHXgUAr4nBsrUJ2aJMe1Lig6l7+0UFrEQ9fbyygQD0Je1KvS7WZtuuP4BINaHfx
	ZfpwIzkXV8w==
X-Received: from dlah8.prod.google.com ([2002:a05:701b:2608:b0:1a0:8cef:34d5])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:cdb:20b0:1b5:1a41:f3b6
 with SMTP id a92af1059eb24-1b614d06416mr1065558c88.4.1796956194040; Thu, 10
 Dec 2026 18:29:54 -0800 (PST)
Date: Thu, 10 Dec 2026 18:29:36 -0800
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
Message-ID: <20261211022943.4144106-5-irogers@google.com>
Subject: [PATCH v4 04/11] perf jevents: Support --gen-dir/--gen-manifest overlay
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Previously jevents.py required all checked-in and generated JSON files
to live under a single starting_dir, forcing out-of-tree builds to copy
over a thousand checked-in JSON and CSV files into $(OUTPUT) before
generating pmu-events.c and pmu-events-string.c.

Add optional --gen-dir, --gen-manifest, and repeatable --gen-file CLI
options so generated JSON files can be overlaid directly from a
separate output directory without copying checked-in sources:
- Ignore leftover generated filenames (legacy-cache.json,
  extra-metrics.json, extra-metricgroups.json) in starting_dir when
  --gen-dir is supplied.
- When --gen-manifest or --gen-file is given, read only listed files
  from --gen-dir so stale files left over from earlier builds are
  ignored, validating both architecture and parent directory components
  via metric.IsValidDirName().
- Standalone invocations without --gen-dir remain unchanged.

Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/jevents.py | 79 ++++++++++++++++++++++++++++++--
 1 file changed, 75 insertions(+), 4 deletions(-)

diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 3981c712e536..cd3286779799 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -2187,6 +2187,34 @@ def main() -> None:
           'blocks indexed by (block_id << 16) | sub_offset (e.g. zlib,none)'
       ),
   )
+  ap.add_argument(
+      '--gen-dir',
+      type=dir_path,
+      default=None,
+      help=(
+          'Optional root directory of generated JSON files laid out in the '
+          'same <arch>/... hierarchy as starting_dir, overlaid without copying '
+          'checked-in source JSON files'
+      ),
+  )
+  ap.add_argument(
+      '--gen-manifest',
+      default=None,
+      help=(
+          'Optional file listing generated JSON paths relative to --gen-dir '
+          '(whitespace-separated); when given, only listed files are read '
+          'from --gen-dir so stale files are ignored'
+      ),
+  )
+  ap.add_argument(
+      '--gen-file',
+      action='append',
+      default=[],
+      help=(
+          'Generated JSON path relative to --gen-dir (may be repeated); '
+          'behaves like entries in --gen-manifest'
+      ),
+  )
   ap.add_argument('arch', help='Architecture name like x86')
   ap.add_argument('model', help='''Select a model such as skylake to
 reduce the code size.  Normally set to "all". For architectures like
@@ -2201,6 +2229,8 @@ such as "arm/cortex-a34".''',
   ap.add_argument('output_file', nargs='?', default=None)
   ap.add_argument('output_string_file', nargs='?', default=None)
   _args = ap.parse_args()
+  if (_args.gen_manifest or _args.gen_file) and not _args.gen_dir:
+    ap.error('--gen-manifest and --gen-file require --gen-dir')
 
   if _args.output_file:
     _args.output_file = open(_args.output_file, 'w', encoding='utf-8')
@@ -2255,7 +2285,8 @@ struct pmu_table_entry {
       arch: collections.defaultdict(dict) for arch in archs
   }
 
-  def scan_arch_tree(arch: str, path: str, parents: Tuple[str, ...]) -> None:
+  def scan_arch_tree(arch: str, path: str, parents: Tuple[str, ...],
+                     skip_generated: bool) -> None:
     """Populate arch_std_files and arch_model_files from a directory tree."""
     assert _args is not None
     for item in sorted(os.scandir(path), key=lambda e: e.name):
@@ -2265,15 +2296,55 @@ struct pmu_table_entry {
         next_parents = parents + (item.name,)
         if len(next_parents) > 4 or not _parents_match_model(next_parents, _args.model):
           continue
-        scan_arch_tree(arch, item.path, next_parents)
-      elif item.is_file() and metric.IsValidJsonFilename(item.name):
+        scan_arch_tree(arch, item.path, next_parents, skip_generated)
+      elif item.is_file() and metric.IsValidJsonFilename(
+          item.name, skip_generated=skip_generated):
         if len(parents) == 0:
           arch_std_files[arch][item.name] = item.path
         elif len(parents) <= 4:
           arch_model_files[arch][parents][item.name] = item.path
 
+  skip_src_generated = bool(_args.gen_dir)
   for arch in archs:
-    scan_arch_tree(arch, f'{_args.starting_dir}/{arch}', ())
+    scan_arch_tree(arch, f'{_args.starting_dir}/{arch}', (), skip_src_generated)
+
+  if _args.gen_dir:
+    if _args.gen_manifest or _args.gen_file:
+      gen_rel_paths: list[str] = []
+      if _args.gen_manifest:
+        with open(_args.gen_manifest, encoding='utf-8') as f:
+          gen_rel_paths.extend(f.read().split())
+      gen_rel_paths.extend(_args.gen_file)
+      for raw_rel in gen_rel_paths:
+        rel_path = raw_rel.strip().replace('\\', '/')
+        if not rel_path:
+          continue
+        parts = rel_path.split('/')
+        if len(parts) < 2:
+          raise ValueError(f"Invalid generated JSON relative path '{rel_path}'")
+        arch = parts[0]
+        if not metric.IsValidDirName(arch):
+          raise ValueError(f"Invalid generated JSON architecture in '{rel_path}'")
+        if arch not in arch_model_files:
+          continue
+        parents = tuple(parts[1:-1])
+        if any(not metric.IsValidDirName(p) for p in parents):
+          raise ValueError(f"Invalid generated JSON directory in '{rel_path}'")
+        filename = parts[-1]
+        if not metric.IsValidJsonFilename(filename):
+          continue
+        full_path = os.path.join(_args.gen_dir, rel_path)
+        if not os.path.isfile(full_path):
+          raise FileNotFoundError(f"Missing generated JSON file '{full_path}'")
+        if len(parents) == 0:
+          arch_std_files[arch][filename] = full_path
+        elif len(parents) <= 4 and _parents_match_model(parents, _args.model):
+          arch_model_files[arch][parents][filename] = full_path
+    else:
+      for arch in archs:
+        gen_arch_path = f'{_args.gen_dir}/{arch}'
+        if os.path.isdir(gen_arch_path):
+          scan_arch_tree(arch, gen_arch_path, (), skip_generated=False)
 
   import concurrent.futures
   tasks: list[Tuple[str, str]] = []
-- 
2.56.1.987.g2ec0ab4260-goog

