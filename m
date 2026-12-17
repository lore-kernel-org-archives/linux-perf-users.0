Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505061;
	b=sis0SBrzFZiPiVbNL2vDGi8q+xj4TcOWUxUxdibF4JMN8d8O5vR9LlDQP4H2K79Nr+pF
	 Q/CGtN5S/HOVOO/Uj5h6A3HkFjEL+OP1AtNSa3M70DgQ3LwDF229ub6sx6YAxXNztZBWN
	 edcLz51mPJ0/qLKGz5noxBQI5hedsUX+rPEtVoBg15dLmgF+c4snpGAzPk/LmUjFjHUhb
	 9oX9ihroF1q55dWg7V5DRPiDebN1UREAhZ3S7QXWHm2RqlTq4BUcXDCuE1My+JyP6toBZ
	 O/3Mc6kmtBpaiq2lDAFoPJj6QYCzQGmBRqmoArExJ/8Y6GIjbJSE6YoLh1e0rJPZ4pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=g1sFRlqeHJCsbrFvBgm1LKSUM9uHwyNtJDyRoXE5zaY=;
	b=f3bxce+FqdwUlYgdpAvFGLj5goSyTfzoE1Dp9fKBUmNDSKxUGGBEq6DivS9BOz8UWkYe
	 if8itPgbKuq4WDQ1S1iA1aRtNvjkZcRfie91HUgwHChDj+NMU/f1jKobd3epNVN8QlKhZ
	 JtjCOMv7QMujNGWh0s6ehnkVcGCTQeX6oxGluLqqR1i2diZHmZOgIF+nyZVZfuiqovyj1
	 Q2ztZDt/YOaZDtlqEW/Q6ZwI8JXRO8hRpdjm+mDPqqjtb7gWObI5MwIn1WBb5fbfg84Xx
	 WFkwgy23u2rAsEg4Zac1Wha3eCB2zZ2sDE9TdyLwHZXvqunMcAtQO21g9rp5GHTI89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImCBEjlD;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED514606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 10:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED514606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImCBEjlD
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f53ed6a424so4175845ad.2
        for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 02:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797505060; x=1798109860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g1sFRlqeHJCsbrFvBgm1LKSUM9uHwyNtJDyRoXE5zaY=;
        b=ImCBEjlD0gDkYOOU5MsuFTuDIzBnlQ0Ag/X5X0SH3z2Ua1x8JOoTPFtFKOVA4Ncf+M
         4FnE87SIcHd6e7CkQSuUcgmc1v/Iqj0pTNWwkSU8SZpHG1ROjZCUZsbnTrUGssLr+vDn
         Bqpvq0wW519kT2lnEiTdYr8wFAKpI52LTSIySQDdMDZ4D15Gt/Z+B8LEyIwM67SSPknP
         UQK5bU4Retg1e17RsjWscVwhigXm9WE1QTuJGbvQorjOns58Nrn9xiGqcp9YgWC/dh2N
         f79hcry8V6rPZEIhfh3zh+cK1uMFXX/qtRYF1wgeUQFl8+UchR8zhqyx6uvgn8G8H2c6
         90xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505060; x=1798109860;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g1sFRlqeHJCsbrFvBgm1LKSUM9uHwyNtJDyRoXE5zaY=;
        b=r25SQM8pxwRoyvIbxpYggAShHBOna5sZX39AqPU3Y4bxJMiTqTP3ja4TFQNu8QN72U
         ZcviB+GN4ASE0PB13kbqGk5ZDUUs5k4G9S8n/BxhuXrDFuYf7uxhWDpljsYt7Ry7k8eh
         opD7FxhkWsGfGVUV49ICUTDpVU4XvzzOILVsG1XQOImR8UdqiGeZqEdHJric6R6d55Qo
         9oAedANFCqOz81lR43Oeg7ng5QfeHziNbaVaIEBLLJPpa1zx1SfCxDvJgXjxktUQuOy0
         sCmiRsrp93spWMuBwwuv3YfNo/9Dl5rGOF3sBxucEvIwQuA0ZK9P41axp1moq5gc3O7q
         rZIA==
X-Gm-Message-State: AB4q+uEMXYUx8YbA26bBYA2kq6ipHgMEduEr+Bfc1C7QQyHd/PW4MRca
	Hc9BUKhc2hOTOYO4H+EPtFfwgtC7KFqp+5uOmJs1EVZb8UTe4Bu9ygWWPnyM/OPW
X-Gm-Gg: AZFdTZe9k9EOD2h4LkIi0AXGwGnNL/ZCqvcwKrvXe9bjYX7oF92CMmDi+SBykhk8UO9
	8iXUEMCWZFESsuqvHnTEmfmeyPI8TlINF6LoNjYJal8+JMELElE+OV6TEzZZFro04BaHOPJETVt
	fO0DmaM2I47X7nTCrCn2SytRn0VLumJCWiBpJRWg/rTEJ3iTNa7ok3RA07szREX06p86i0vDlT1
	qBkwBtiZ6bmF48CUNA5bASgOdnZxw3JEyrgW6bzS+7sFJGnyRn1P+HPf/VhmPYg9uGbCNzh5nkJ
	RK4YQlAufhXE0HuLot+ON3g/JIyrmXJA3L3aAity1wF3t28D7SxiMfytTXsCI/QWB7cbzp1SDjW
	ofxm8osIUqqWcWjqzUuTsnQJQCWYm9A14DsTQmP5NWAUbqccz/93ZMWnkNLmieSsfccK0Z/OVh7
	0Polsm92F55+4Sp97Hvcwb/SLH3/aaP7Y6vnoz4Pumk0SJC41xhodcsPfDUafsi2EAlVm/Kk4xD
	4OUH33SefVzOz9Ljc0qpA4C1E9zLAwKi62uoqIG5OTdDjaxQvi0EtzUuEbEumhuR8jHcfSLbfpV
	eqFsHPExGOFi1/fml3zOWYnjNzcQThqgWDnXDOKtlnKj+MMFnK8XthseOiRfv2V+hP7APTuEHNE
	pKYRqnUpKqRyKpuGt3C4EO7iBcWQpDGuVUTJpKJ19T/4sO7XjWSAlftWq5A==
X-Received: by 2002:a17:902:ef08:b0:2f3:c705:6b18 with SMTP id d9443c01a7336-2f548ed3b40mr13754715ad.63.1797505059822;
        Thu, 17 Dec 2026 02:57:39 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f540212798sm18914295ad.8.2026.12.17.02.57.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 02:57:39 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: namhyung@kernel.org,
	acme@kernel.org,
	irogers@google.com,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: [PATCH v2] perf stat: Escape cgroup names in JSON output
Date: Thu, 17 Dec 2026 18:57:34 +0800
Message-ID: <179750500531.93986.1552729946860004907@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217084213.30781-1-luckilystar08@gmail.com>
References: <20261217084213.30781-1-luckilystar08@gmail.com>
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

The cgroup field in perf stat JSON output prints the name with %s.
A systemd-style name with a literal backslash-x escape produces
invalid JSON. A name with a literal backslash-n is valid JSON but
decodes to a different name.

Move the existing JSON string writer out of perf data convert and
use it for the cgroup field. Treat each byte as unsigned so the
shared writer escapes control bytes without changing UTF-8.

Add a perf test that checks cgroup names round trip through JSON
with counted CPU-clock events. It fails with an invalid escape on
an unmodified build and passes with the fix. The existing stat
JSON tests and JSON data converter tests also pass.

Fixes: df936cadfb58 ("perf stat: Add JSON output option")
Signed-off-by: Ng Tian Xun <luckilystar08@gmail.com>
---
Changes in v2:
- Read /proc/mounts as bytes and decode only the selected mount path.
- Own and reap the counted workload and perf separately. Capture JSON
  on stdout and clean up on timeout, SIGINT and SIGTERM.
- Validated on x86-64 cgroup v1 and arm64 cgroup v2 with an unrelated
  non-ASCII mount, forced timeout and interrupted runs.

 .../tests/shell/stat+json_output_cgroup.sh    | 163 ++++++++++++++++++
 tools/perf/util/data-convert-json.c           |  43 +----
 tools/perf/util/stat-display.c                |   3 +-
 tools/perf/util/string.c                      |  40 +++++
 tools/perf/util/string2.h                     |   3 +
 5 files changed, 213 insertions(+), 39 deletions(-)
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
index c0e927bbadf6ff8e3a75757b375afd089a87da43..2508345f9beae68937d051d78af017b90fd5eb7a 100644
--- a/tools/perf/util/string.c
+++ b/tools/perf/util/string.c
@@ -458,3 +458,43 @@ char *strreplace_chars(char needle, const char *haystack, const char *replace)
 
 	return new_s;
 }
+
+// Outputs a JSON-encoded string surrounded by quotes with characters escaped.
+void fprint_json_string(FILE *out, const char *str)
+{
+	const unsigned char *s = (const unsigned char *)str;
+
+	fputc('"', out);
+	for (; s && *s; s++) {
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
+			if (*s < 0x20)
+				fprintf(out, "\\u%04x", (unsigned int)*s);
+			else
+				fputc(*s, out);
+			break;
+		}
+	}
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
