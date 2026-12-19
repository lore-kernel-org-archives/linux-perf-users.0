Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649384;
	b=MUtZjhcFMXrIRRHysWBOVciY0X4EPIA0L/QtFT6olwu4rxgS2xMUlbQ+zdzonD88spZB
	 xIZMPrWP00qxgG6iuFLRPV6DKnNegCRKyLo5DxMSxgNsPebRl92iNGpPWNGzZfOa2SCTG
	 iMYHwYF9U7XJfWAaxIXqRmu20ryv1FRrqxxKKhKGk1kFqoVk/OHe4G6LCltuSZJCFIE2D
	 u89RJ396sLcMPI+tBdq73OXPRgunK1uoCgDneVhvAiiJH41vdG3cflOOyK1ApvMWzS9Jk
	 QP6O5dJPHE+OA17GMeok66XEfYqGi/oY0GalwMFBIIR6cN9V7AmUM1aja8H5O1t8FJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3gPP8Xt6w7rKlc4l9diNph4fYwt75ADICEpTCP2v9BM=;
	b=Kpl8oKgbKdEwGzjuKK9LrbzDoVLRcmfbP6Dm4iCGXY6mPGsFJMwd6GKTkcTo/TXqTjsj
	 tmlWXpghl6A2wXlhpesw+M9w22KjvIO2FQ54FkRMcEWd0AjC20ne6FqIDoSvgxDJYQY5F
	 x+x+FZMl+ZTH7q1svfFd6QWCNXJsuM4A016GB7Ku8OmuPDm+dhp6yKnJsDsdVoHOR+XlM
	 sQ6h9/JiMwyLOKx0MzM/Vblq7k6E3jJ/FGw24tMHNWxPkcjzCtYSV+v0hXN+1iQUikPvK
	 LBwshxkiVpmKTrOAGJvi6ff9xsbuv2XRCH3sIkZ9/8EwyKhhmaEEH35eIV61lGXDFiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nN72Ln6t;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D2D606A6A5
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 03:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76D2D606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nN72Ln6t
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4efdc8c20so19439037b3.1
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 19:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797649382; x=1798254182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3gPP8Xt6w7rKlc4l9diNph4fYwt75ADICEpTCP2v9BM=;
        b=nN72Ln6tlTtf2hKXvLYut8y7QYUxVOcYEv7z50yzkAZboL/0MRpviSl+bpY0a/rNGJ
         BmmMEbmwFl3gIhhcWFijXFQEkAW4Eni1CwbMnwn32sFSsIMKy+QMxm2Hl+N07UCWEBX0
         859J/Fz4y0ICVFk0UzyqSyD9kMzjojVS7gEETQqkoMmzmVitR28FKAS5RsTu6JxiI4K2
         kNl4YU26BB13CDIXevvwrk3Bag60yKUe/7pbs8t3BUAX13qVQqS/4ltkqQLXDukfK8I+
         aBk+vZ9Mljdu3wLHYEsiINsBIDRAt+fJAutudOJdtK/anzNVpvGvI4arueDbkRwZWCmr
         37MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797649382; x=1798254182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3gPP8Xt6w7rKlc4l9diNph4fYwt75ADICEpTCP2v9BM=;
        b=ZIki2AuANnYg6q8LV+RV8tQx9laFi093s541e9uN+KN+LGp7+ZVoqsRPGui2ejCycp
         xUcCMcphGZaDAzKUT9LtH3G4OxOZyFLj0nEjfERIebnhIyhPEgk2XO8MIBT4n4v7alpN
         ZNgyFc66cl3PTfTq/EqglOeRUkLk3opKx/U2EEOTLusliKjmXKdtR3e75B2CVp82Ebtc
         nb+S32MrDFtdPd0akIU0lDHYhDmBjbWWwlZtdl//vGXFOIhJ+3anfKOTkWaGT+DqB6EE
         SXrmJdUxTNkj6ghp/nzX05yP/d/eK7UM/sGIXqzJyQmyTlwq5SSFUsSbJQ1cbcVdZirl
         isQw==
X-Forwarded-Encrypted: i=1; AL+hErEpQXnj3LxoBrkh/6SD0JjA4yEFfF78ENMBYF/imuOYxbZRs+/EEtcFCxOmSZnx6a8VMLfQRpBNBrMh+1vZsgVQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHXga3AHyD3XnsDi35tVNVQixgrzFu9NNS8C4xQXtFF1mK1yTLQ
	wCnMU0xKmYUM4O5zc/f+MfqDrPGQwc9quZu9XvknM55wa1r8woOTou3A
X-Gm-Gg: AZFdTZe/HORfpDtUgHrLsA6fvyeu6cUbQsyapePI73Xcoyocvp5QQhpYGbveg9JqPIL
	guHb9DwBgqYEtIpah7K9v0ECFpfUTHiVk46bnP4WCjXCnu6GX9A3V5k+9DJZHChWpkjcRPUn6N2
	XHreP2GSL11I3Goc4jxFDxpgxS5saI35h6ZNj/F+A+4duWmqI+87Rfi8Sqrv3Z59VUSBpnFFhvW
	rnvHhdGS0C1Mmbm/itv4xF9MFyvk/vVs1mqwvJH1pjvLgm/UqsgTd/NBC2d44JCaflbJOuoWArR
	qc6DoSGq/hwcx0u1SqSgiPcsIQl+Wn9sSoalXWoOv0zCTD87M/MfTQpK1FQ7Akv6ocSjJO9uaJU
	jPIpvuqmCmZD1lphZzlXmM/3eNZ07x3Ug53bL0DCnG5HA3cBbp0Elp5ZU94ikM1nTyowBzJShlX
	UskjOOSFrVqG7xBhOgVL0yPdL1Hfay05oOU49mss96t9gTy1DcOAdtoq5Rhp0e4MLnNbCWHt4+B
	rgpIWN+qPaxnQXW0ET92FNDXl0leonKT0fC1VdzcPfr3gZP8IYcvSyGSCEQPC+FQLcY5PL2iEp0
	QPnwFasty8bxt/6Cf7cIbzplwvIoRQZxwCtzaUfmWfpWLwnvz7iY19DKq4BBmJGB6EijycKjEeF
	qZoFqiknPxEIeMqPmlOPcmdJ9Zt4sRpSAIHi4I/uNe/tMT+HsmsruZ6xFraz6Y6LQ
X-Received: by 2002:a05:690c:6884:b0:8b3:2250:aed1 with SMTP id 00721157ae682-8b8e338c802mr2682927b3.26.1797649382160;
        Fri, 18 Dec 2026 19:03:02 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecb6f3sm3559587b3.29.2026.12.18.19.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:03:01 -0800 (PST)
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
Subject: [PATCH v4 4/4] perf python: Compress the traces of the perfetto script
Date: Sat, 19 Dec 2026 03:02:50 +0000
Message-ID: <20261219030250.741496-5-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219030250.741496-1-lalitmaganti@gmail.com>
References: <20261219030250.741496-1-lalitmaganti@gmail.com>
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
 tools/perf/python/perfetto.py             | 91 +++++++++++++++++++----
 tools/perf/tests/shell/script_perfetto.sh | 78 ++++++++++++++-----
 2 files changed, 136 insertions(+), 33 deletions(-)

diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
index c4065f19fde5..bd240c544b2f 100755
--- a/tools/perf/python/perfetto.py
+++ b/tools/perf/python/perfetto.py
@@ -10,13 +10,19 @@ The protobuf wire format is simple enough that the few messages needed are
 encoded by hand below, which avoids a dependency on the protobuf package and
 generated bindings. The field numbers in this file are taken from the .proto
 files under protos/perfetto/trace/ in the Perfetto repository and are stable.
+
+Perfetto reads zstd and gzip compressed traces natively, so the trace is
+compressed with whichever the Python standard library has (zstd since 3.14).
 """
 from __future__ import annotations
 
 import argparse
 import html
+import gzip
 import http
 import http.server
+import importlib
+import io
 import os
 import pathlib
 import sys
@@ -28,10 +34,29 @@ import webbrowser
 from collections.abc import Hashable
 from dataclasses import dataclass, field
 from enum import IntEnum
-from typing import IO, Dict, Optional, Tuple
+from types import ModuleType
+from typing import IO, Dict, Optional, Tuple, Union
 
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
+# What the trace is written to: the output file, or a compressor writing to it.
+TraceOutput = Union[IO[bytes], io.BufferedIOBase]
+
 # The only port that the Content Security Policy of ui.perfetto.dev allows
 # fetching traces from.
 UI_FETCH_PORT = 9001
@@ -396,7 +421,7 @@ class Sequence:
 class PerfettoWriter:
     """Writes perf samples to a Perfetto trace file."""
 
-    def __init__(self, out: IO[bytes]) -> None:
+    def __init__(self, out: TraceOutput) -> None:
         self.out = out
         self.session: Optional[perf.session] = None
         self.sequences: Dict[str, Sequence] = {}
@@ -531,19 +556,38 @@ class PerfettoWriter:
                            varint_field(TracePacketField.TIMESTAMP_CLOCK_ID, clock))
 
 
-def convert(input_path: str, out: IO[bytes]) -> Tuple[int, int]:
-    """Converts a perf.data file to a Perfetto trace written to out.
+def open_output(raw: IO[bytes], compression: str) -> TraceOutput:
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
+def convert(input_path: str, raw: IO[bytes], compression: str) -> Tuple[int, int]:
+    """Converts a perf.data file to a Perfetto trace written to raw.
 
     Returns the number of samples written and the number skipped."""
-    writer = PerfettoWriter(out)
-    session = perf.session(perf.data(input_path), sample=writer.process_sample)
-    writer.session = session
+    out = open_output(raw, compression)
     try:
-        session.process_events()
-        writer.finish()
+        writer = PerfettoWriter(out)
+        session = perf.session(perf.data(input_path), sample=writer.process_sample)
+        writer.session = session
+        try:
+            session.process_events()
+            writer.finish()
+        finally:
+            # Break the reference cycle through the bound method callback.
+            writer.session = None
     finally:
-        # Break the reference cycle through the bound method callback.
-        writer.session = None
+        if out is not raw:
+            # Flushes the compressor, without closing raw.
+            out.close()
     return writer.nr_samples, writer.nr_skipped
 
 
@@ -610,12 +654,12 @@ def open_in_ui(trace: IO[bytes], trace_path: str, origin: str) -> None:
 
 
 def write_trace(args: argparse.Namespace, trace: IO[bytes],
-                tmp_path: str) -> bool:
+                tmp_path: str, compression: str) -> bool:
     """Converts the input to trace and renames it from tmp_path to the output.
 
     Returns whether that succeeded."""
     try:
-        nr_samples, nr_skipped = convert(args.input, trace)
+        nr_samples, nr_skipped = convert(args.input, trace, compression)
     except (OSError, TypeError, ValueError) as err:
         # The perf module reports events it cannot handle as TypeError or ValueError.
         print(f'Failed to convert {args.input}: {err}', file=sys.stderr)
@@ -640,14 +684,29 @@ def main() -> int:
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
     # Convert to a temporary file next to the output, which replaces the output
     # only once the conversion has succeeded. Like perf.data, only its owner can
     # read it.
@@ -660,7 +719,7 @@ def main() -> int:
     with open(fd, 'w+b') as trace:
         written = False
         try:
-            written = write_trace(args, trace, tmp_path)
+            written = write_trace(args, trace, tmp_path, compression)
         finally:
             if not written:
                 os.unlink(tmp_path)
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

