Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396406;
	b=FvssV9W0b5IHGODQ/pNqK+DkgNMoLblvt4GQd34DNsJ+YHwk6jz3nHlZwmMRtdFTPoYA
	 XIqUjEdjAXCD7eB40GbKvfPC5vCbz65KYkC3XpEVZVWnYV3F3LBewmTX6uSDa+eV9n8eT
	 2DbXse5hI4kP/4nBCWgb0VRG1WpXyBkGWoOTVuTZIc+LXgCL8qrLaxLZRGbaaBG6rmiOT
	 kIIhlrlVURc3LjYGPrxvM6AFEPePyzzxbOQ79vZgqjoidCg9Jpb4Ta/PyoyKML3xuwVQu
	 eef0kAoEI/FozRAF77mgoP26f+pTH/E+TZuGI2KFhsq4xtc5Cfa8IJVJCuY/Iuf6ffA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H4pf2EQKBMoD1HrfIm7rSEQ4cmeIHYaJ0CqBjo1Z6Kk=;
	b=Lo9x0W/yMyscYSjK0zfp+1DwS1lXJr2iKF7+RWt2BauRjVjzdO23ublUaHfpzHyGV+HI
	 RZ87n2dJDhdNWb/23Envftc4qCP1j4LwDZkpn/W3l1Xbj5n/x24MdgOM9/p6uU4r7UB8n
	 IBOypu/ZtjgFnP332MjpKAtBAQP4Sa2mzEra82kf6Tmce8bY92rG8FmSDcb55NZoIP1yU
	 Bs/heCf1A58jMqbnKR5FxCqRdzT963ICEDEKZZCbX9MkhWm9tNTkGaQwcHPR58pGcTy70
	 G55a5j+f+I+yHhtKDV36vcSAV5zjJJSg9hIdRZ+cp2wy1Fr34bIjH5ov9axDIrD6XBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZD7EzLe;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB79606A334
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB79606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZD7EzLe
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-68095563e82so1240782d50.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 20:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797396405; x=1798001205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4pf2EQKBMoD1HrfIm7rSEQ4cmeIHYaJ0CqBjo1Z6Kk=;
        b=CZD7EzLeUnAw5jg4yHwIqocCjqK5rHWw5vhIQ9duvzeoDUFt4qA0vLt1OYBZg4w8M0
         kBQM7waE3SEOMolewhdoThdzckAHo7mS68Jgb/d/A6G69rPoqU5E02oyf7z6h/ndVNYP
         yaebIxtbBn/gtSAevhZTvp2JoJhlTrKtosVP+kTyNa0iNqdPV2W51/4TnN4ZJxIYQ4gz
         6yjuKmwFXe02MY9o93gckB6sPbjvwNqR8nKl+UzLbz0SpHOwY+QsvMsCmjuSLd1g1/0V
         y2sTxva6ZLWJuB2TaBoEUwccIN7Rg5Ub0D0vsmJznPU2YY7pi/yK3KpxRbgF8Z+UVUAI
         SLhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396405; x=1798001205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4pf2EQKBMoD1HrfIm7rSEQ4cmeIHYaJ0CqBjo1Z6Kk=;
        b=EdyXqw8vpsWwq38NbmMdXEocHlYy68pgUZF+ZIgVV7DAABaPgWd8duXSRCXQG1ZTNL
         FZW1PSllSqpubYY3HCHEGuses1q+qPIrLT8bUBn/MYILwIXMHLj8y9/3+KHvoNIsh4WW
         otDnkGG6fZE9KrDQs5QP8nLpKtCr7pKqE1+GE+bb1EOakwVzfHiz2/HEDVoaycnJw72J
         IZFLCxqLSrGDQJBiZSAc2WuVloQNX9CdZgwFl9+5pmNRkB0kDPXTv/yU5icfI+FxFOEf
         33AXQbQKJgG4lIOJLEFY/zx7212DjXXxq4KKip+YlhVJDetYnn5UBXky6T9L7CsstjQr
         yhow==
X-Forwarded-Encrypted: i=1; AL+hErEW6xvQ5MARRs2WkfOCTLDZoIXlOfQFJKa/UeO88NMqM8VhsBKImnLKSMnxwr0m5uR0AGqfood6Ktn3qZZard3k@vger.kernel.org
X-Gm-Message-State: AB4q+uHQB260kFiXLHNrhu1HxOaapri8uKbiB9QUgD1b++LpOdITGkuV
	kiVVr0sraepivBTIumbVQsuoY1lrxK0kU26q5J6mI5O9TZr5lmlqXukF/wXgFUwBWgs=
X-Gm-Gg: AZFdTZfJl6zPw7dDrnojnZkbPvnZMkNybDM1/lXLKLP3qZyrPy4dncPpPghZb6/JDTQ
	baPE4Wxmo1si50OWA5/WZn1zpV6R0W8EdDBFz8dlzfK3b5MptIFWsetyqeRlD/dFa7z17kD0rWV
	pHiCRqHA+B2sqre37Xy/tReYHtW4oPOXjYLvro26UJdZn8N35Jk+v8oP9cwfFK+XV4Ky7ypSlra
	xhwtYTUZCd2QozOQpt1JH3yEId4QeOHA9EnHItT7+gpK7lK0GN/om5HX9hy62qwN3Az4yOOTyd0
	ZQdlQAYu4Sfo+4mFGLeT/YPvGA/TTYZs7Kqqp3dKG6twYgqaYu7G5XSX8TcgeTr0+B9br83yKzd
	6roaWy12gVQMh8q/nFmlPoiYp9ZJqKkSSExRz7nRQhFAaFlIX9A0xZhsyT3zmfNGk8Acr8daIcl
	n0IH4eQcqdWGa069D8P5FgThI0CXvgniqhQA1R3f32mYT9YE0nQrs8Shuq+QWx0g6BlAzv2uo2l
	1GTwxINED9iIjKDyrVcfZXFu4Qhn9+Y8jDYKvNE1qbp48AmCyHou6yfgBf3IE7UqXwXCR6gQOzK
	0Iw4yF6VGJ9/X+TdbEIvaeAYAbgya8el4wmazNqCke4tDAX3yphK6C+tCCfrzC9s2ueimyFRXkg
	c1kgN0U062RDx+lKV1NTPs/SxPDhsR88lv59uzODIkHI2EvXgVc44W46kwi0u/tR8dI7RTlCXz0
	jhSdRdWHGmDw==
X-Received: by 2002:a05:690e:1c1a:b0:67c:1ebe:385e with SMTP id 956f58d0204a3-680a3df1424mr423855d50.7.1797396404297;
        Tue, 15 Dec 2026 20:46:44 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-680aa6071e2sm157184d50.14.2026.12.15.20.46.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:46:43 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Samuel Wu <wusamuel@google.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v3 4/4] perf python: Compress the traces of the perfetto script
Date: Wed, 16 Dec 2026 04:46:32 +0000
Message-ID: <20261216044632.519985-5-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216044632.519985-1-lalitmaganti@gmail.com>
References: <20261216044632.519985-1-lalitmaganti@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Perfetto reads zstd and gzip traces directly, so compress the output by
default. Add a -c/--compression option:
 - auto (default): zstd if Python has compression.zstd (3.14+), else
   gzip, so only the standard library is needed
 - zstd: level 9
 - gzip: level 6, with no time or file name in the header so the output
   is reproducible
 - none

Without -o, the output file gets a matching extension: perf.pftrace.zst,
perf.pftrace.gz or perf.pftrace.

For 4496 samples of a two-thread workload, the trace is 127KB
uncompressed, 37KB with gzip and 30KB with zstd. Compressing takes a few
milliseconds.

The shell test now checks every compression the Python running it
supports, and that the trace has the compression asked for.

Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
---
 tools/perf/python/perfetto.py             | 68 ++++++++++++++++++--
 tools/perf/tests/shell/script_perfetto.sh | 78 ++++++++++++++++++-----
 2 files changed, 122 insertions(+), 24 deletions(-)

diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
index a955213b6f16..12ef67db8e12 100755
--- a/tools/perf/python/perfetto.py
+++ b/tools/perf/python/perfetto.py
@@ -10,12 +10,18 @@ The protobuf wire format is simple enough that the few messages needed are
 encoded by hand below, which avoids a dependency on the protobuf package and
 generated bindings. The field numbers in this file are taken from the .proto
 files under protos/perfetto/trace/ in the Perfetto repository and are stable.
+
+Perfetto reads zstd and gzip compressed traces natively, so the trace is
+compressed with whichever the Python standard library has (zstd since 3.14).
 """
 from __future__ import annotations
 
 import argparse
+import gzip
 import http
 import http.server
+import importlib
+import io
 import os
 import shutil
 import sys
@@ -27,10 +33,26 @@ import webbrowser
 from collections.abc import Hashable
 from dataclasses import dataclass, field
 from enum import IntEnum
-from typing import BinaryIO, Dict, Optional, Tuple
+from types import ModuleType
+from typing import Dict, Optional, Tuple
 
 import perf
 
+# zstd in the standard library, available since Python 3.14. Imported by name so
+# that the script also type checks with older versions.
+try:
+    ZSTD: Optional[ModuleType] = importlib.import_module('compression.zstd')
+except ImportError:
+    ZSTD = None
+
+# Levels that compress traces close to the maximum at a fraction of its cost.
+ZSTD_LEVEL = 9
+GZIP_LEVEL = 6
+
+# The default trace file name, extended with the compression's file extension.
+DEFAULT_OUTPUT = 'perf.pftrace'
+COMPRESSION_EXTENSIONS = {'zstd': '.zst', 'gzip': '.gz', 'none': ''}
+
 # The only port that the Content Security Policy of ui.perfetto.dev allows
 # fetching traces from.
 UI_FETCH_PORT = 9001
@@ -392,7 +414,7 @@ class Sequence:
 class PerfettoWriter:
     """Writes perf samples to a Perfetto trace file."""
 
-    def __init__(self, out: BinaryIO) -> None:
+    def __init__(self, out: io.BufferedIOBase) -> None:
         self.out = out
         self.session: Optional[perf.session] = None
         self.sequences: Dict[str, Sequence] = {}
@@ -527,10 +549,24 @@ class PerfettoWriter:
                            varint_field(TracePacketField.TIMESTAMP_CLOCK_ID, clock))
 
 
-def convert(input_path: str, out: BinaryIO) -> Tuple[int, int]:
-    """Converts a perf.data file to a Perfetto trace written to out.
+def open_output(raw: io.BufferedIOBase, compression: str) -> io.BufferedIOBase:
+    """Returns a file that compresses what is written to it into raw."""
+    if compression == 'zstd':
+        assert ZSTD is not None
+        out: io.BufferedIOBase = ZSTD.ZstdFile(raw, mode='wb', level=ZSTD_LEVEL)
+        return out
+    if compression == 'gzip':
+        # No file name or time in the header, so the output is reproducible.
+        return gzip.GzipFile(filename='', mode='wb', fileobj=raw,
+                             compresslevel=GZIP_LEVEL, mtime=0)
+    return raw
+
+
+def convert(input_path: str, raw: io.BufferedIOBase, compression: str) -> Tuple[int, int]:
+    """Converts a perf.data file to a Perfetto trace written to raw.
 
     Returns the number of samples written and the number skipped."""
+    out = open_output(raw, compression)
     writer = PerfettoWriter(out)
     session = perf.session(perf.data(input_path), sample=writer.process_sample)
     writer.session = session
@@ -540,6 +576,9 @@ def convert(input_path: str, out: BinaryIO) -> Tuple[int, int]:
     finally:
         # Break the reference cycle through the bound method callback.
         writer.session = None
+        if out is not raw:
+            # Flushes the compressor, without closing raw.
+            out.close()
     return writer.nr_samples, writer.nr_skipped
 
 
@@ -599,19 +638,34 @@ def main() -> int:
         description='Convert perf.data to a Perfetto trace and open it in the Perfetto UI')
     parser.add_argument('-i', '--input', default='perf.data',
                         help='perf.data file to read (default: perf.data)')
-    parser.add_argument('-o', '--output', default='perf.pftrace',
-                        help='Perfetto trace file to write (default: perf.pftrace)')
+    parser.add_argument('-o', '--output',
+                        help=f'Perfetto trace file to write (default: {DEFAULT_OUTPUT} '
+                        'with the extension of the compression)')
+    parser.add_argument('-c', '--compression', default='auto',
+                        choices=['auto', *COMPRESSION_EXTENSIONS],
+                        help='compression of the trace; auto is zstd if Python has it '
+                        '(3.14 or later), else gzip (default: auto)')
     parser.add_argument('-n', '--no-open', action='store_true',
                         help='only write the trace, do not open it in the Perfetto UI')
     parser.add_argument('--origin', default='https://ui.perfetto.dev',
                         help='Perfetto UI to open the trace in (default: https://ui.perfetto.dev)')
     args = parser.parse_args()
 
+    compression = args.compression
+    if compression == 'auto':
+        compression = 'zstd' if ZSTD is not None else 'gzip'
+    elif compression == 'zstd' and ZSTD is None:
+        print('zstd compression needs Python 3.14 or later, use --compression gzip',
+              file=sys.stderr)
+        return 1
+    if args.output is None:
+        args.output = DEFAULT_OUTPUT + COMPRESSION_EXTENSIONS[compression]
+
     # Convert to a temporary file, so that the output is only written once the
     # conversion has succeeded.
     with tempfile.TemporaryFile() as tmp:
         try:
-            nr_samples, nr_skipped = convert(args.input, tmp)
+            nr_samples, nr_skipped = convert(args.input, tmp, compression)
         except (OSError, TypeError, ValueError) as err:
             # The perf module reports events it cannot handle as TypeError or ValueError.
             print(f'Failed to convert {args.input}: {err}', file=sys.stderr)
diff --git a/tools/perf/tests/shell/script_perfetto.sh b/tools/perf/tests/shell/script_perfetto.sh
index 87797b377922..6589bf539035 100755
--- a/tools/perf/tests/shell/script_perfetto.sh
+++ b/tools/perf/tests/shell/script_perfetto.sh
@@ -22,9 +22,10 @@ fi
 
 perfdata=$(mktemp /tmp/__perf_test_script_perfetto.perf.data.XXXXX)
 trace=$(mktemp /tmp/__perf_test_script_perfetto.pftrace.XXXXX)
+decompressed=$(mktemp /tmp/__perf_test_script_perfetto.decompressed.XXXXX)
 
 cleanup() {
-  rm -f "${perfdata}" "${trace}"
+  rm -f "${perfdata}" "${trace}" "${decompressed}"
   trap - EXIT TERM INT
 }
 
@@ -47,25 +48,68 @@ if ! perf record -o "${perfdata}" -e cpu-clock -g -- perf test -w noploop > /dev
 fi
 nr_samples=$(perf script -i "${perfdata}" -F tid | wc -l)
 
-echo "Converting ${nr_samples} samples"
-if ! output=$("${PYTHON}" "${script}" --no-open -i "${perfdata}" -o "${trace}"); then
-  echo "perf script perfetto test [Failed: conversion]"
-  exit 1
-fi
-echo "${output}"
+# Checks that trace $1 has compression $2 and writes it decompressed to $3.
+decompress() {
+  "${PYTHON}" - "$@" <<'PYEOF'
+import gzip, importlib, sys
+path, compression, out = sys.argv[1:]
+try:
+    zstd = importlib.import_module('compression.zstd')
+except ImportError:
+    zstd = None
+if compression == 'auto':
+    compression = 'zstd' if zstd else 'gzip'
+gzip_magic, zstd_magic = b'\x1f\x8b', b'\x28\xb5\x2f\xfd'
+with open(path, 'rb') as f:
+    data = f.read()
+if compression == 'gzip' and data.startswith(gzip_magic):
+    data = gzip.decompress(data)
+elif compression == 'zstd' and zstd and data.startswith(zstd_magic):
+    data = zstd.decompress(data)
+elif compression != 'none' or data.startswith((gzip_magic, zstd_magic)):
+    sys.exit(f'{path} does not have {compression} compression')
+with open(out, 'wb') as f:
+    f.write(data)
+PYEOF
+}
 
-if ! echo "${output}" | grep -q "Wrote ${nr_samples} samples"; then
-  echo "perf script perfetto test [Failed: expected ${nr_samples} samples]"
-  exit 1
-fi
+test_compression() {
+  local compression=$1
+
+  echo "Converting ${nr_samples} samples with ${compression} compression"
+  if ! output=$("${PYTHON}" "${script}" --no-open --compression "${compression}" \
+                -i "${perfdata}" -o "${trace}"); then
+    echo "perf script perfetto test [Failed: ${compression} conversion]"
+    return 1
+  fi
+  echo "${output}"
 
-# Interned strings are stored as is in the trace, so the source of the samples,
-# the event and the symbol of the workload must all be in there.
-for expected in linux.perf cpu-clock noploop; do
-  if ! grep -q "${expected}" "${trace}"; then
-    echo "perf script perfetto test [Failed: no ${expected} in trace]"
-    exit 1
+  if ! echo "${output}" | grep -q "Wrote ${nr_samples} samples"; then
+    echo "perf script perfetto test [Failed: expected ${nr_samples} samples]"
+    return 1
   fi
+
+  if ! decompress "${trace}" "${compression}" "${decompressed}"; then
+    echo "perf script perfetto test [Failed: ${compression} trace]"
+    return 1
+  fi
+
+  # Interned strings are stored as is in the trace, so the source of the
+  # samples, the event and the symbol of the workload must all be in there.
+  for expected in linux.perf cpu-clock noploop; do
+    if ! grep -qa "${expected}" "${decompressed}"; then
+      echo "perf script perfetto test [Failed: no ${expected} in ${compression} trace]"
+      return 1
+    fi
+  done
+}
+
+compressions="none gzip auto"
+if "${PYTHON}" -c "import compression.zstd" 2> /dev/null; then
+  compressions="${compressions} zstd"
+fi
+for compression in ${compressions}; do
+  test_compression "${compression}" || exit 1
 done
 
 echo "perf script perfetto test [Success]"
-- 
2.56.1

