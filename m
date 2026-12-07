Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660174;
	b=CtrpGNMLBTaJ4SBvdEseeMJodwmmJzipJkTcQ1d7HcsP637gv5m6rJiY3cpJ37Z+AUqP
	 LmOL8iR13OOp4Hxigo0haRIS+GImcb8ipFwYFeSfb7RTDfganm0clKkeKV9cGQ/nFNi9p
	 utErgbHSiyT8l2YqCqcMM7N5OJ77k18rnJB6JcHrT/leZoQg9g3xywQoZRR07bttCHLp1
	 gJGLo5h5De9wq9R7UlR8+ze0rSuSweboYrK86ANJ7kHH/33sRBgHWJpJNori9SDSPlJmt
	 rzWH32ygBJQqRPXZMoUuGK3PGidf1GutNu7NpgmBp4SdXDBi+uQqkn92sGi9w9jzwew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q6DdRA0GB1vAgzbzvDWiFtx3ja72HrscWXI9DCtkOWU=;
	b=xgRbo0sX1EglfafGPkhX5qXBMv0wvlM8WYR4S9zAONaWa9ImW4imkllruf3dYwNxw0F1
	 dPre2ULO6LS7dt79Ribh0KZqrYPIvtveAc4kagJ3cFQ+dtcv/LnYfwGgqsqrNKj+VO3PQ
	 8KVC9yAuoCa0M9B6utArdIv+eqY/xW5FhN4LuCCSN77oby/N/nKtIBmIbxYoUorfcFtas
	 jbq570sEv5uzazbBdC7m/vb6N55THF4IX8X541I6jZkO5JAmMDys0jpy851Guwydpt2tS
	 KgkdgrxC4idW2RigYOgHwQXkTLZ6iYtHohdzh+Sz/dBXMk0lXPM23LwPOVxbRB+HWkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMfsZbxN;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D828606A330
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 16:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D828606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMfsZbxN
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so3713456d50.2
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 08:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660173; x=1797264973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6DdRA0GB1vAgzbzvDWiFtx3ja72HrscWXI9DCtkOWU=;
        b=jMfsZbxNIWL6OVlhhrkDMV/iSUUt8zsAvYfu73O347TwHoru5KWe0u8an/osM/HwcC
         Gry+uk0PwmqpQJsUoeccSAI0RxjxnG5bmCSiF8+HdTchMUHTo19vd70UBp86s40k1Q1D
         pim160nA/48FF1IVRvGGs7NOeuSbQ2CMW0lIqlx7xT+8qnrIzMYINaCh3CKYI17wnF+e
         MOYJl25db567jcRfLmlLoMZFKpFi1c9Dpc9+ZPIaWfRJNnjUM4LSILDTf2c5hcPnjjVM
         FMgUjV/scfia9Khi8DFSimgakr+spN0NufvpEXjXJCx0WXjZ4rK26Qh9IyTjNryawgUq
         mmrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660173; x=1797264973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q6DdRA0GB1vAgzbzvDWiFtx3ja72HrscWXI9DCtkOWU=;
        b=VQ6BzcZDU1NmhdkZKSAGlqmHM1gWX5XhHQsSp61GzQyEJkcvhRoXNlqy0EkHkr6/HP
         Ev5ILzfbjqSoMfzyQ9xNJ3TKFCLh0HgR7ty9j3kTpTgsKE0u6TS124LhtH42AY+zDqvA
         t3xfwjliWnNJMJjs5pgD/42QTKScklOtqcVW+ggK+6pqRwmJwv4b7R7qq0nTupiZaczn
         /Tkuq4/QjjoFHBYGnU4zfRGz5Ddh8EwZYfsVkBM0tZPziCvwt/txq/1AWTwCgh12VkNb
         9djp+bzWkZ014FG8UoMrTOHMZOlC0MmAtpqblJm+LTi0TboJDT4PfjfLY1cE0UM0sAZw
         DDLA==
X-Forwarded-Encrypted: i=1; AL+hErEu4A4MyjQ/ufn4E3NdNecDcuGPUrQSP8HdYo2sEPWfnX017BBimPhTVF9h9e2soIZdzvMJVur4zXiLuatvc2Jd@vger.kernel.org
X-Gm-Message-State: AB4q+uFhBsNo27x7blxU6A0IcJlf+UK4cdKYuFljj3ekOb+L+6P354CS
	wBIGr88Dz+z4vykukrcYH0bygM+ofoyM5Dj/Dk8A4MV41jXiEVlgueMV
X-Gm-Gg: AZFdTZeJc8QLcWH0v29niWncvaaGzBsr2fNFG7i/Q+nNKPLim42qqipBj9PCA4tt3Ze
	5XuiPWaasHFst4Y6D794XzcYRXOU5/om97V3tKIYFG7LPr7UqAt4LXLQ1QqoKJv9WwOXQ32pBUZ
	+N60FZHAe6Wrf773++q+uwSjx/ySCEc9ELfrEMfwEw/rUxQ+Tjyd+J3kWaOkLsSq3vbidIu73FL
	QU4avB7C0i2ky2eTeH3be4VdxjSmQwVcgYbvN1kU+VCtJ5FS/+5kCiM12kfPomz2tvkQSMg3AYJ
	BhQlqPCRCcIQ/hwv+MKR0acenAQvHCnMReMjuBx2ahD98Kejzjb3Kp05Hwtdk6MXGaqLFJ4EMmY
	iOBxhdNyUAaO1dRQgIl8ynKLCmiud5u91W/jLPYmolE4aJA+wW31doqGHU3rSfxWruZ/VAfftD9
	4YIlmoR9YAFiJ8564k/pwWw+SGyQthNE3mJHrk8p9MukfNrsOrMQbLWxSWWS9ZWCTJ5Jt5pAdKt
	oyk6NjWG6Kv65BreA1FxNKDlZTwsrWFfd4bjE+3nuzXNMZTkgz+6v3jpqGUDU6JIS67dY2qaIYq
	bkfFRSXtZcfQyGxFNekDz/jmyZeph53FVJ6tJ8XPU8s2lQiwr53G32RN0SwPlSJ1aRTju54VWzi
	4nAvVxFqbWIY83APfM3073KqHFpdIz+IpnPzGv7IM++8=
X-Received: by 2002:a05:690c:61ca:b0:8b4:cff9:9547 with SMTP id 00721157ae682-8b660dffaa9mr37946667b3.103.1796660173123;
        Mon, 07 Dec 2026 08:16:13 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dc3662sm48509567b3.34.2026.12.07.08.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:12 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Cc: adrian.hunter@intel.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	peterz@infradead.org,
	mingo@redhat.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v2 4/4] perf python: Compress the traces of the perfetto script
Date: Mon,  7 Dec 2026 16:16:01 +0000
Message-ID: <20261207161601.1483420-5-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207161601.1483420-1-lalitmaganti@gmail.com>
References: <20261207161601.1483420-1-lalitmaganti@gmail.com>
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
supports.

Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
---
 tools/perf/python/perfetto.py             | 64 ++++++++++++++++++++---
 tools/perf/tests/shell/script_perfetto.sh | 58 ++++++++++++++------
 2 files changed, 99 insertions(+), 23 deletions(-)

diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
index 1fae760ed281..e231e755fabc 100755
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
 import sys
 import time
@@ -24,10 +30,26 @@ import webbrowser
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
@@ -389,7 +411,7 @@ class Sequence:
 class PerfettoWriter:
     """Writes perf samples to a Perfetto trace file."""
 
-    def __init__(self, out: BinaryIO) -> None:
+    def __init__(self, out: io.BufferedIOBase) -> None:
         self.out = out
         self.session: Optional[perf.session] = None
         self.sequences: Dict[str, Sequence] = {}
@@ -524,9 +546,22 @@ class PerfettoWriter:
                            varint_field(TracePacketField.TIMESTAMP_CLOCK_ID, clock))
 
 
-def convert(input_path: str, output_path: str) -> PerfettoWriter:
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
+def convert(input_path: str, output_path: str, compression: str) -> PerfettoWriter:
     """Converts a perf.data file to a Perfetto trace file."""
-    with open(output_path, 'wb') as out:
+    with open(output_path, 'wb') as raw, open_output(raw, compression) as out:
         writer = PerfettoWriter(out)
         session = perf.session(perf.data(input_path), sample=writer.process_sample)
         writer.session = session
@@ -594,16 +629,31 @@ def main() -> int:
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
     try:
-        writer = convert(args.input, args.output)
+        writer = convert(args.input, args.output, compression)
     except (OSError, TypeError, ValueError) as err:
         # The perf module reports events it cannot handle as TypeError or
         # ValueError. Do not leave a truncated trace behind.
diff --git a/tools/perf/tests/shell/script_perfetto.sh b/tools/perf/tests/shell/script_perfetto.sh
index 87797b377922..503563d77982 100755
--- a/tools/perf/tests/shell/script_perfetto.sh
+++ b/tools/perf/tests/shell/script_perfetto.sh
@@ -47,25 +47,51 @@ if ! perf record -o "${perfdata}" -e cpu-clock -g -- perf test -w noploop > /dev
 fi
 nr_samples=$(perf script -i "${perfdata}" -F tid | wc -l)
 
-echo "Converting ${nr_samples} samples"
-if ! output=$("${PYTHON}" "${script}" --no-open -i "${perfdata}" -o "${trace}"); then
-  echo "perf script perfetto test [Failed: conversion]"
-  exit 1
-fi
-echo "${output}"
+# Writes a trace of any compression the script supports, decompressed, to stdout.
+decompress() {
+  "${PYTHON}" - "$1" <<'PYEOF'
+import gzip, importlib, sys
+data = open(sys.argv[1], 'rb').read()
+if data[:2] == b'\x1f\x8b':
+    data = gzip.decompress(data)
+elif data[:4] == b'\x28\xb5\x2f\xfd':
+    data = importlib.import_module('compression.zstd').decompress(data)
+sys.stdout.buffer.write(data)
+PYEOF
+}
 
-if ! echo "${output}" | grep -q "Wrote ${nr_samples} samples"; then
-  echo "perf script perfetto test [Failed: expected ${nr_samples} samples]"
-  exit 1
-fi
+test_compression() {
+  local compression=$1
 
-# Interned strings are stored as is in the trace, so the source of the samples,
-# the event and the symbol of the workload must all be in there.
-for expected in linux.perf cpu-clock noploop; do
-  if ! grep -q "${expected}" "${trace}"; then
-    echo "perf script perfetto test [Failed: no ${expected} in trace]"
-    exit 1
+  echo "Converting ${nr_samples} samples with ${compression} compression"
+  if ! output=$("${PYTHON}" "${script}" --no-open --compression "${compression}" \
+                -i "${perfdata}" -o "${trace}"); then
+    echo "perf script perfetto test [Failed: ${compression} conversion]"
+    return 1
   fi
+  echo "${output}"
+
+  if ! echo "${output}" | grep -q "Wrote ${nr_samples} samples"; then
+    echo "perf script perfetto test [Failed: expected ${nr_samples} samples]"
+    return 1
+  fi
+
+  # Interned strings are stored as is in the trace, so the source of the
+  # samples, the event and the symbol of the workload must all be in there.
+  for expected in linux.perf cpu-clock noploop; do
+    if ! decompress "${trace}" | grep -qa "${expected}"; then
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

