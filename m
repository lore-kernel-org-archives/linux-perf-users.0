Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557695;
	b=zr1nZRgh4gzyerB4vQu6lK25YWL2js02CEtHvwVupuLoOsGKHVgxCppeF1dYFyK0WJ87
	 SI/MBb4ulDNOrRF5jPDi5igwf9QlEpTt7XTuDAm9sWmasEO3MY31WJ7KiOyK6EdbMB94a
	 ZnVvbMQX90lOwwrn2UQosYm/gsRlt62Lda85CIbMTMkjHztlEh1qPhAQgy0WDf+Uzd/I3
	 6p+WLw2og+doESETaygfMs4mSt0AXlo2LrAXzZ/XFSjJ4b89p5Wyz6E5k4mhOcYgroa2o
	 /LLFgorbOhqfGzUKwy5ACctQSpVAF0biYwWQZELR3to0Z127nIH6tQRGkHjSDYN0+lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eZivm/JDRkaIQcC+pXGs6IghgKOnwoLQuFRdguHhLD4=;
	b=uzbNQBNy7dwg6udc4luAyyfpojCtAOyfHsRvZUlzzqveLlCd0a7WmAX/0kQvlfV1/GkU
	 eUYJ4+ofRKeOXl5d/znzJ4fQsmMsVOAQeglWtsUbV9gFu8D2jMceGilEkNBAaNQXE86kb
	 MuFOFDeqTkNEk4Gs2cAmGpOdGjsa5mFq3ugFqXhFX8QODc/kb4Tvmb0jmBiEL9Sukc9B1
	 SYQzTotjyZxEvSEC+C3Dh/x7+kmt7wWz+y5jiH6WGp+eSwKUSqK9bKKDufsX7hZlG/mAl
	 ejtE+Io5xGYl7txxNGIeMmJE2MxUHHM2D3Gklv5119eWGlzG7yDJ6u8g2tyDg5V3CpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbhAZx2v;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CED606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 01:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87CED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fbhAZx2v
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso69290b3a.1
        for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 17:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797557694; x=1798162494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eZivm/JDRkaIQcC+pXGs6IghgKOnwoLQuFRdguHhLD4=;
        b=fbhAZx2vAOncozWPsh3i33nbujAVTtVpu0Rh5qxi6DHpGmsq7pADtYwm1mMENIrR59
         NDYg78wvp0nNqhqF3WFVqJjcCeKOeVG2GTaUG6efVXbkPfk2AnNDxVRZmoKCAMTfJ1vK
         s/aLhFT+FAYPYrnRfB7I17X9FaI1soP+DyDnHWISRZ4i1qMs1Z/YqVXxfoWH6LYl5ZAc
         QoDgUJ64M5JU08Y7zEIjamfU/SdLzEK1lxH4qREqHhgmuJ+jMzQ4DtU5hHlh5f79sUjL
         3x1OWO53Y8kq2kaA2YytIRDVbKmE/wDlvVF+FOj7XXB1NICHbZWT+qJtJ4qamAkCYPuB
         oMNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797557694; x=1798162494;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZivm/JDRkaIQcC+pXGs6IghgKOnwoLQuFRdguHhLD4=;
        b=RbujvFxD2eTS2ztTLhVrJLhvRoS+t4PTfAuD7wV3lak22NbZIkmBAf0UY3xTWLRure
         D+cFMW6IARbsOfvmi21sStwaCLpHvZBfPpExmPqmC8zvODnY/731G75sAQrj/oZ8wFOB
         UN5X9atKOfLJzxhbnfVaFoJFgRyYcq0R6XKRR4Eswcq5s8kazoA8m3QNmuPBHiOGusJ9
         ueGg64Z5Z+pK6+TOZeyB0bFqIl70LddrpF0nWtzp6Td0lftqIkqYkQznM4DReB4GXD13
         E4xsBOiHRQus9W1AWI9W0B1JdaJV+1d0EUDZ3kkP6nxj+zfwCGIRjAkc3Y2mtwKbmc5r
         5PMA==
X-Gm-Message-State: AB4q+uGtt+iT/GJloz9TSxGwNOtV++UDefxjynPWp27s6wvD6dnEK1dk
	dy1BlKGc18o6QaOM/Y+xMv/UpRJXe1tZz2mQoXAEmmKTn4KkWE0a6Vxx5ZaP3v68
X-Gm-Gg: AZFdTZc+jdKoF2YUHntljrQu642tATUZphVVispk85hMmvrrEJnqLBD3NBFraKVFc8F
	RBIv49tzG0KJEh1CYu0SPftMZtuxdbGN9vf3jMBhzWEo6K0hkK7VvMfAfVfRpD7LK+3Q7koqBkG
	eBVa0TTax+A0qq/R+iYl908tCikQmWlPqiLQwN7KwabghtVF0ylT/Qx4ai5/0OD55vUqaZdsDNr
	9uQbdWKbMzexAWGs08O34dFvzIxzbtcCkQrkLrg4WWL6Qdr2C6pMIwoVFwvrdZetuqunVXSHaoZ
	PESpT/sMxIk7dz9Ma/0QJaRPSKoKJQkVItBwox+Ig3mrb37oH9vHR/HDGfJtBNk4jTp7mDFiFpY
	R+LWa7hox/okTTeBIlJzkz9BYcZcqZnKhaYy1H/EqAa0mUm0zvcpchUGhi03xjy+qeGTtR9qvd2
	O5na+PAcDiODYKWTVrDkRu/fDqe5LL5OrMLYLB+MRM+jlAhbGWEr32hlxAubtC1c/dLUJDOkx/4
	jc/+EQ8keKVuIgkLJ3btCeRF7I+yk85YQvBu3HeocoDY3bXTudpA1WBvYeEHtveihKdQspKFsHT
	O1aolqB5kboLjrAOHcnoijmgMWQgxVZKvbK4siwanz5g3lS/+1VNgKKgJypHX8NEFRuDmoqhM0e
	XMRBJ/b9glq0rpMp1ydeiTjkjZuVmwq7f4sfS
X-Received: by 2002:a05:6a00:3e23:b0:8df:d313:9f4a with SMTP id d2e1a72fcca58-8f187e1081dmr2974754b3a.11.1797557693568;
        Thu, 17 Dec 2026 17:34:53 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab74110sm9557544b3a.57.2026.12.17.17.34.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 17:34:53 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: namhyung@kernel.org,
	acme@kernel.org,
	irogers@google.com,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: [PATCH v3] perf stat: Escape cgroup names in JSON output
Date: Fri, 18 Dec 2026 09:34:45 +0800
Message-ID: <20261218013445.94382-1-luckilystar08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179750500531.93986.1552729946860004907@gmail.com>
References: <179750500531.93986.1552729946860004907@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Ng Tian Xun <tianxun.ng@bytedance.com>

The cgroup field in perf stat JSON output prints the name with %s.
A systemd-style name with a literal backslash-x escape produces
invalid JSON. A name with a literal backslash-n is valid JSON but
decodes to a different name.

Move the existing JSON string writer out of perf data convert and
use it for the cgroup field. Treat each byte as unsigned so the
shared writer escapes control bytes without changing UTF-8. Write
unescaped runs with fwrite() to avoid issuing one write per byte
on an unbuffered stream such as stderr.

Add a perf test that checks cgroup names round trip through JSON
with counted CPU-clock events. It fails with an invalid escape on
an unmodified build and passes with the fix. The existing stat
JSON tests and JSON data converter tests also pass.

Fixes: df936cadfb58 ("perf stat: Add JSON output option")
Signed-off-by: Ng Tian Xun <tianxun.ng@bytedance.com>
---
Changes in v3:
- Write unescaped byte runs with fwrite() to avoid one syscall per
  ordinary byte on unbuffered streams.
- On x86-64, three perf stat interval rows for a 218-byte escaped
  cgroup name went from 687 to 42 stderr write/writev calls. The
  cgroup regression, stat JSON, and data-conversion tests passed
  on x86-64 cgroup v1 and arm64 cgroup v2.

Changes in v2:
- Read /proc/mounts as bytes and decode only the selected mount path.
- Own and reap the counted workload and perf separately. Capture JSON
  on stdout and clean up on timeout, SIGINT and SIGTERM.

 .../tests/shell/stat+json_output_cgroup.sh    | 163 ++++++++++++++++++
 tools/perf/util/data-convert-json.c           |  43 +----
 tools/perf/util/stat-display.c                |   3 +-
 tools/perf/util/string.c                      |  46 +++++
 tools/perf/util/string2.h                     |   3 +
 5 files changed, 219 insertions(+), 39 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+json_output_cgroup.sh

diff --git a/tools/perf/tests/shell/stat+json_output_cgroup.sh b/tools/perf/tests/shell/stat+json_output_cgroup.sh
new file mode 100755
index 0000000000000000000000000000000000000000..90b96a87d263c23a217f2b39d86d2855d3af1d70
--- /dev/null
+++ b/tools/perf/tests/shell/stat+json_output_cgroup.sh
@@ -0,0 +1,163 @@
+#!/bin/bash
+# SPDX-License-Identifier: (LGPL-2.1 OR BSD-2-Clause)
+# perf stat JSON output preserves cgroup names (no_mlock)
+
+set -e
+
+shelldir=$(dirname "$0")
+# shellcheck source=lib/setup_python.sh
+. "${shelldir}/lib/setup_python.sh"
+
+exec "$PYTHON" - <<'PY'
+import errno
+import json
+import os
+from pathlib import Path
+import select
+import signal
+import subprocess
+import sys
+import tempfile
+import time
+
+
+class Interrupted(Exception):
+    pass
+
+
+interrupted = 0
+
+
+def interrupt(signum, _frame):
+    global interrupted
+    interrupted = signum
+
+
+def check_interrupted():
+    if interrupted:
+        raise Interrupted
+
+
+def skip(reason):
+    print("Skipping: " + reason)
+    sys.exit(2)
+
+
+def perf_cgroup_mount():
+    unified = None
+    with open("/proc/mounts", "rb") as mounts:
+        for line in mounts:
+            _, path, fs_type, options, *_ = line.split()
+            if fs_type == b"cgroup" and b"perf_event" in options.split(b","):
+                return Path(os.fsdecode(path))
+            if fs_type == b"cgroup2":
+                unified = Path(os.fsdecode(path))
+    return unified
+
+
+workload = """
+import os, sys, time
+os.sched_setaffinity(0, {int(sys.argv[1])})
+with open(sys.argv[2], 'w') as procs:
+    procs.write(str(os.getpid()))
+print('ready', flush=True)
+end = time.monotonic() + 5
+while time.monotonic() < end:
+    pass
+"""
+
+
+def run_stat(cpu, group, node):
+    args = ["perf", "stat", "-j", "-C", cpu, "-e", "cpu-clock", "-G", group,
+            "--log-fd", "1", "--timeout", "100"]
+    # Own the counted process and reap it before removing its cgroup.
+    with subprocess.Popen(
+        [sys.executable, "-c", workload, cpu, str(node / "cgroup.procs")],
+        stdout=subprocess.PIPE, text=True,
+    ) as worker:
+        try:
+            ready, _, _ = select.select([worker.stdout], [], [], 5)
+            check_interrupted()
+            if not ready or worker.stdout.readline() != "ready\n":
+                raise RuntimeError("cgroup workload did not start")
+
+            # perf has no workload child. Keep stdout separate from diagnostics.
+            with subprocess.Popen(
+                args, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
+                text=True, env=dict(os.environ, LC_ALL="C"),
+            ) as perf:
+                try:
+                    deadline = time.monotonic() + 10
+                    while True:
+                        check_interrupted()
+                        remaining = deadline - time.monotonic()
+                        if remaining <= 0:
+                            raise subprocess.TimeoutExpired(args, 10)
+                        try:
+                            stdout, stderr = perf.communicate(timeout=min(0.2, remaining))
+                            check_interrupted()
+                            return subprocess.CompletedProcess(args, perf.returncode,
+                                                               stdout, stderr)
+                        except subprocess.TimeoutExpired:
+                            continue
+                finally:
+                    if perf.poll() is None:
+                        perf.kill()
+        finally:
+            if worker.poll() is None:
+                worker.kill()
+
+
+def main():
+    mount = perf_cgroup_mount()
+    if mount is None:
+        skip("no perf_event cgroup mount")
+    cpu = str(min(os.sched_getaffinity(0)))
+    try:
+        root = Path(tempfile.mkdtemp(prefix="perf-stat-json-", dir=mount))
+    except OSError as err:
+        if err.errno not in (errno.EACCES, errno.EPERM, errno.EROFS):
+            raise
+        skip("cannot create a test cgroup: " + str(err))
+
+    try:
+        for name in ("plain", r"test\x2ddata", r"literal\n", 'quote"tab\t', "café"):
+            check_interrupted()
+            node = root / name
+            node.mkdir()
+            group = str(node.relative_to(mount))
+            try:
+                run = run_stat(cpu, group, node)
+                if name == "plain" and run.returncode and any(error in run.stderr for error in (
+                    "No permission to enable", "Permission denied",
+                    "Operation not permitted", "No supported events found",
+                )):
+                    skip("cgroup software events are unavailable")
+                if run.returncode:
+                    sys.stderr.write(run.stderr)
+                    run.check_returncode()
+                rows = [json.loads(line) for line in run.stdout.split("\n") if line.strip()]
+                if name == "plain" and rows and all(
+                    row["counter-value"] in ("<not counted>", "<not supported>") for row in rows
+                ):
+                    skip("cgroup software events could not be counted")
+                assert rows, "no JSON rows"
+                for row in rows:
+                    assert row["event"] == "cpu-clock", row
+                    assert float(row["counter-value"]) > 0, row
+                    assert row["cgroup"] == group, (row["cgroup"], group)
+            finally:
+                node.rmdir()
+            print("Cgroup name round trip: " + repr(name))
+    finally:
+        root.rmdir()
+
+
+signal.signal(signal.SIGINT, interrupt)
+signal.signal(signal.SIGTERM, interrupt)
+try:
+    main()
+    check_interrupted()
+except Interrupted:
+    sys.exit(128 + interrupted)
+PY
diff --git a/tools/perf/util/data-convert-json.c b/tools/perf/util/data-convert-json.c
index 40888b7c446710698d1479021e14daca2dcae54b..d7a2640268dd1436862267df44ea19a97c892e68 100644
--- a/tools/perf/util/data-convert-json.c
+++ b/tools/perf/util/data-convert-json.c
@@ -24,6 +24,7 @@
 #include "util/header.h"
 #include "util/map.h"
 #include "util/session.h"
+#include "util/string2.h"
 #include "util/symbol.h"
 #include "util/thread.h"
 #include "util/time-utils.h"
@@ -45,40 +46,6 @@ struct convert_json {
 	u64 skipped;
 };
 
-// Outputs a JSON-encoded string surrounded by quotes with characters escaped.
-static void output_json_string(FILE *out, const char *s)
-{
-	fputc('"', out);
-	if (!s)
-		goto out;
-
-	while (*s) {
-		switch (*s) {
-
-		// required escapes with special forms as per RFC 8259
-		case '"':  fputs("\\\"", out); break;
-		case '\\': fputs("\\\\", out); break;
-		case '\b': fputs("\\b", out);  break;
-		case '\f': fputs("\\f", out);  break;
-		case '\n': fputs("\\n", out);  break;
-		case '\r': fputs("\\r", out);  break;
-		case '\t': fputs("\\t", out);  break;
-
-		default:
-			// all other control characters must be escaped by hex code
-			if (*s <= 0x1f)
-				fprintf(out, "\\u%04x", *s);
-			else
-				fputc(*s, out);
-			break;
-		}
-
-		++s;
-	}
-out:
-	fputc('"', out);
-}
-
 // Outputs an optional comma, newline and indentation to delimit a new value
 // from the previous one in a JSON object or array.
 static void output_json_delimiters(FILE *out, bool comma, int depth)
@@ -109,9 +76,9 @@ static void output_json_key_string(FILE *out, bool comma, int depth,
 		const char *key, const char *value)
 {
 	output_json_delimiters(out, comma, depth);
-	output_json_string(out, key);
+	fprint_json_string(out, key);
 	fputs(": ", out);
-	output_json_string(out, value);
+	fprint_json_string(out, value);
 }
 
 // Outputs a JSON key-value pair where the value is a printf format string.
@@ -122,7 +89,7 @@ static void output_json_key_format(FILE *out, bool comma, int depth,
 	va_list args;
 
 	output_json_delimiters(out, comma, depth);
-	output_json_string(out, key);
+	fprint_json_string(out, key);
 	fputs(": ", out);
 	va_start(args, format);
 	vfprintf(out,  format, args);
@@ -324,7 +291,7 @@ static void output_headers(struct perf_session *session, struct convert_json *c)
 	output_json_key_format(out, true, 2, "cmdline", "[");
 	for (i = 0; i < env->nr_cmdline; i++) {
 		output_json_delimiters(out, i != 0, 3);
-		output_json_string(c->out, env->cmdline_argv[i]);
+		fprint_json_string(c->out, env->cmdline_argv[i]);
 	}
 	output_json_format(out, false, 2, "]");
 }
diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-display.c
index b337cc23f413185147a3ca62a1027e5fd523c254..e12fe0fce6237625f12dbbf599ce77287a70c3c2 100644
--- a/tools/perf/util/stat-display.c
+++ b/tools/perf/util/stat-display.c
@@ -236,7 +236,8 @@ static void print_cgroup_csv(struct perf_stat_config *config, const char *cgrp_n
 
 static void print_cgroup_json(struct outstate *os, const char *cgrp_name)
 {
-	json_out(os, "\"cgroup\" : \"%s\"", cgrp_name);
+	json_out(os, "\"cgroup\" : ");
+	fprint_json_string(os->fh, cgrp_name);
 }
 
 static void print_cgroup(struct perf_stat_config *config, struct outstate *os,
diff --git a/tools/perf/util/string.c b/tools/perf/util/string.c
index c0e927bbadf6ff8e3a75757b375afd089a87da43..9eeee43c200f5d89bbea54eae3e2a1dab2a3257d 100644
--- a/tools/perf/util/string.c
+++ b/tools/perf/util/string.c
@@ -458,3 +458,49 @@ char *strreplace_chars(char needle, const char *haystack, const char *replace)
 
 	return new_s;
 }
+
+// Outputs a JSON-encoded string surrounded by quotes with characters escaped.
+void fprint_json_string(FILE *out, const char *str)
+{
+	const unsigned char *s = (const unsigned char *)(str ?: "");
+	const unsigned char *start = s;
+
+	fputc('"', out);
+	for (; *s; s++) {
+		if (*s >= 0x20 && *s != '"' && *s != '\\')
+			continue;
+		if (s != start)
+			fwrite(start, 1, s - start, out);
+
+		switch (*s) {
+		case '"':
+			fputs("\\\"", out);
+			break;
+		case '\\':
+			fputs("\\\\", out);
+			break;
+		case '\b':
+			fputs("\\b", out);
+			break;
+		case '\f':
+			fputs("\\f", out);
+			break;
+		case '\n':
+			fputs("\\n", out);
+			break;
+		case '\r':
+			fputs("\\r", out);
+			break;
+		case '\t':
+			fputs("\\t", out);
+			break;
+		default:
+			fprintf(out, "\\u%04x", (unsigned int)*s);
+			break;
+		}
+		start = s + 1;
+	}
+	if (s != start)
+		fwrite(start, 1, s - start, out);
+	fputc('"', out);
+}
diff --git a/tools/perf/util/string2.h b/tools/perf/util/string2.h
index 4c8bff47cfd3014d92d3082f642fbf1c14b2ec3d..f04d3e59320ea47dabf1c8ba4bb9030018499a24 100644
--- a/tools/perf/util/string2.h
+++ b/tools/perf/util/string2.h
@@ -6,6 +6,7 @@
 #include <linux/types.h>
 #include <sys/types.h> // pid_t
 #include <stddef.h>
+#include <stdio.h>
 #include <string.h>
 
 extern const char *graph_dotted_line;
@@ -43,4 +44,6 @@ char *strdup_esq(const char *str);
 unsigned int hex(char c);
 char *strreplace_chars(char needle, const char *haystack, const char *replace);
 
+void fprint_json_string(FILE *out, const char *s);
+
 #endif /* PERF_STRING_H */
