Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763089;
	b=zq3dQlL3A5wWGIFWNAxgjppBowPMow5xnooYBSoTMHkWgV8+LF8k//3xl8PWDnuTE7m2
	 lyPZv5AeBmEx8AJv2vy1A3t3s6M5y5tIxqXqruYfuVhvAAREDo3xOe9Hs6NFbksAQUS9+
	 mVcZ/Teopgq78TNpo0W2M7nxPH7Il23fl3JH1P+AEURv+oTlSJEs/ZscCUs0ICNqx8myT
	 +53H9Pe3SxqK6a3sr4IBdxC2Zn7kG9u0iCW7SI8J0BETLQJk1kCZp1ZyUPQw9wsp4TGKU
	 drD7daMzS3rVx2RmmxjovYGft4skXAp5WTymj2raN6ooQyfGtFZoAy60V2XFiynpHfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Zf/KMja3GazGm4rfdv4oB0i2dPaIMgPBiaN++z83QoM=;
	b=yQ7vUo0G/z+dlGbqIgypThvrrXPxUXTBQhyJqmQ/cAmtxKSP4f+7QG2FD03SIXpWPaMM
	 xDgkr9Y3X1cQhVldWbM2Cx4zXbyTmhn6syrdobCZCStf3jpLFp9RwIHMFH1qxelAVNuxj
	 vg349PFE5Vd4dv1j5zLoCM1OidXVqYkPEtiLQsEWxLxDoHsX6aQwarPK8buvTbr8/+8Ps
	 xCr6wwraD6lcKowsFp1jH1I1xd/VhvkoZNUbJQx86Nz7fCBmr4L3g8bd9Eu8BPnfAAbfS
	 XcJTjH/IldLXkf62M/gmzDlq2e7TWBIQrSQ01Gs1XeLQHUdifvUJ8nSUO6v2nzGMAWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsLYl4q9;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96668606A330
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 20:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96668606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsLYl4q9
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so355307eec.0
        for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 12:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796763088; x=1797367888; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zf/KMja3GazGm4rfdv4oB0i2dPaIMgPBiaN++z83QoM=;
        b=QsLYl4q9Uu9b38Gu1YpHy4sLXN5vEc34YP9cZm5fyBahblBJLcuOgA02N+oS1+sXmY
         9R7Kf5PsqCDEa8X4wGnoiU5fMFhFL5zfYEVWzQBIB+24YFt2lqN8/t+4GdcXbtiGayFS
         tCVd6pbCPNbqvdXu4tHxFFULcmEHKFJ3ONGsOqsYWfFLRfX8VmhcsYieGBSEYVOiyPvw
         bIW34u1ITbR2FCk0BM9Mv8Y1lerDs6FW7o3zx1AcWSucatB8TJ1Ae98BUgwJ1IqmYahD
         /HISwnfbqOBxTKbxIEghN6KrZv1Ru+DXGwQDegYeLvYvgJt7nQ1Xf8grE0ybFcLC/1QQ
         Oh9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763088; x=1797367888;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zf/KMja3GazGm4rfdv4oB0i2dPaIMgPBiaN++z83QoM=;
        b=cIMGm++Ae8DJKdggDeKlaRK42gMVLFvtDLVOWE0U2wsFyUz1G12z9cgEtSQP6eqmRu
         +l4Rn2ULDwb8l7L7RXp50vArw3pnM8y2+4cP/kMcwvd5M++TvXRTcAIhC5R+PBekiYf0
         cAsbrKBVKh4OSIyBYOQuVMjBdxLoLBepW/X0ij3rrNoaLSR62HfwtKGRI8sjys+z+abG
         CBhZlXlTCCcdbaJxgsuKvvNZ7SlFQo54l9M4wWzJVQpLbQq4ufLL33xylhsP3+glJoDB
         Y4YAGKul+AksrAlsEtrDydvobhqdN67yCpwM7ScV5xciPfhaVeFZlpjSPYodJA7tEOpe
         uAww==
X-Forwarded-Encrypted: i=1; AL+hErHu57l2fAkt1IQjrp56/4m01w2CIBjzrDbuN5al1aJ+SC/kdsb7nr8i2GjdsfNDS8Ewzg2j431tcw7fyAJsIZyW@vger.kernel.org
X-Gm-Message-State: AB4q+uFN4kGcdFfNauca8wgFBZhH2vMQem7WdsKKMTPO0BWWnQ+Lm1io
	3QqZ+9aB/sNnkzYfEelj591Jq9MVbbCA2uql1XmskxsMTRhPxyb9DWMWegA5rR5T0j/it4tamvC
	sAd8UU9hCJw==
X-Received: from dyaw20-n1.prod.google.com ([2002:a05:693c:4154:10b0:381:e4bb:7fb7])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:cf8d:b0:383:f646:9feb
 with SMTP id 5a478bee46e88-389bc23be53mr535211eec.2.1796763087156; Tue, 08
 Dec 2026 12:51:27 -0800 (PST)
Date: Tue,  8 Dec 2026 12:48:53 -0800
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
Message-ID: <20261208204900.2063768-5-irogers@google.com>
Subject: [PATCH v3 04/11] perf jevents: Support --gen-dir/--gen-manifest overlay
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
index 9a481d824a30..2e72f5a8fef9 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -2186,6 +2186,34 @@ def main() -> None:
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
@@ -2200,6 +2228,8 @@ such as "arm/cortex-a34".''',
   ap.add_argument('output_file', nargs='?', default=None)
   ap.add_argument('output_string_file', nargs='?', default=None)
   _args = ap.parse_args()
+  if (_args.gen_manifest or _args.gen_file) and not _args.gen_dir:
+    ap.error('--gen-manifest and --gen-file require --gen-dir')
 
   if _args.output_file:
     _args.output_file = open(_args.output_file, 'w', encoding='utf-8')
@@ -2254,7 +2284,8 @@ struct pmu_table_entry {
       arch: collections.defaultdict(dict) for arch in archs
   }
 
-  def scan_arch_tree(arch: str, path: str, parents: Tuple[str, ...]) -> None:
+  def scan_arch_tree(arch: str, path: str, parents: Tuple[str, ...],
+                     skip_generated: bool) -> None:
     """Populate arch_std_files and arch_model_files from a directory tree."""
     assert _args is not None
     for item in sorted(os.scandir(path), key=lambda e: e.name):
@@ -2264,15 +2295,55 @@ struct pmu_table_entry {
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

