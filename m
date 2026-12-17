Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496952;
	b=YY+ltMRtuGXkpJ+tjS0ySaciCwsgTnFgOEJW3dj98HJyyGa3/xHLJ8pLh4J6NBTtxHVM
	 cAPn4yfXoCjQV4mhSHZBZuEb2znWp3SW5oEzs4wcvWUfycm6KJynheuXj18L5vC4iJW7W
	 9pOP6W9iDE+o0GBJDcrZ6aluvGKf910H+GJ6NJwJAwiK1cVnX0lNjqOY0xnQyDGl+7Axa
	 A1RBt4U9VV8o/TTKH5Kt57mTO9Y2HyUcEi+QMWoo81xr5yxm+YDkrfj5ru27gSgXiOGBo
	 D7xjZ4WYox6fHplsAf7rE0PKSnaYDT984YQ8TXBrvKP1IOWfZBh6MY0ZJgqOgx25HUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=d4OdrF5XEMekdnAXfAPbJi2ML4C+gyarpI4+1GCnmQk=;
	b=0h3/9sbx+GkxWIjVKKz7Dqr60CAM511bXKSXlFdgsGm2xxVCrEeY2szhlrks1YhliGUw
	 JWZfoboJ+DfZ5IiyzM4otdYAMD2egid9bkZsLWzLpI43iC8qLBnsOPAtR7ajnNUswNE6y
	 iJR5I+igE1+RogI2ST5AkSCn3K4d2qRDyPbJKaNbQqInHIiIEALeL4ihrXmXk/bqhJhHV
	 oGcpPQJawVGeOLh1TJhfolsP4xuTSmNbp3oojp7b6hWnXpc+E3dKr3jCLC6gbLfpgA7Nv
	 KyyO8VTIF5ly1Xttbin8RXPTGk1VTT1ZSSGZbhmk9wU/TYutAY05muG8KXmPJA+oUbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3xnaZoH;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FA9606A690
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 08:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FA9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3xnaZoH
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so241921b3a.3
        for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 00:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496951; x=1798101751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d4OdrF5XEMekdnAXfAPbJi2ML4C+gyarpI4+1GCnmQk=;
        b=X3xnaZoHp8cplsFo5Of0EUogcglTlcQZVuK24Q4dF81V2quwHJgnnpRmquXxMuRQav
         ++VsKgb3t9LKc3xg0+HRH0EsJI6MflGsMbvhArSV3ArKChOyximzUQqv7DmeVZoaBZZX
         ro7btsq9ahunnETQ0G/hOInbpRdiK/pk7biEWlFXb7kd7bgANt6yrs57eHrFcMpLeSrA
         /nf8IU54FqW2BQQeXTsf0b0z3cxLojipPY4zNCAHY6wVQfvpA1WZrJMkzxqfPvg4aGWk
         nyI2FlyCQivQXFbieGPOpB45MTNrSAGylimoHABRqCtMNQpLzPAvtPyl9cRe3x6/ywm/
         BkyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496951; x=1798101751;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d4OdrF5XEMekdnAXfAPbJi2ML4C+gyarpI4+1GCnmQk=;
        b=Win241Oy7CX0s8VSsytUchLc4awIZkLBqiOa+9A1CnQLht8opEiXjC2qjBUzeLuc/k
         3VW9dlRLm/NB3qYbTAjCu9Vb6vuG+EDtTLhpga8DjfECRD0RaJFAsCFDwlkoioEGZFIb
         rQXxaaPBJS4umftMEs8nyaidGIwg22Ega0Y8XJ3ZPEKvX+p9v471RvkQtU8seCpnA6Em
         nZdhAfqtKo9orN//0aT579wc5ZjDbODuKbLkPfh/kMaE6dZh9m637OaQ0J8wJfTb6UG8
         hrv/vX4XKoM/eqxhIUoucDsdh2biEpliSFXcSI9C2R5X1uNPaAn/yk5f8Bvec8NP1c1+
         J+TA==
X-Gm-Message-State: AB4q+uHtbnoJOXDWDE9rQJxtgxnIuD23N6NIKZhmT0NIKMMf3cBYr2Sb
	L7SoZ+igy0cqMq7n66b/qc6jD4jcp4UJgC3UYW9YIT2tW9G8+RbAv4EyZ6TzWq1r
X-Gm-Gg: AZFdTZcSSHxQ/hREvVVyn4YPD1ItC7Vu/J0VgkPoSgKSqakonBkwsHvquyyNJt4SrI2
	/I29LwSbVYI+svNqltKy5qXRW4ZEgdXH5AdWErPk62CTyDbSWYaNIVgzfMxxqoUt0P4NBkgmDkK
	208be9oBVqDvw5ndk/B4X8JkrZ6I1Ek0ASlgCJYUg2CVA4sH8BJX5EgrTq0RDfUaf0Q3huoUflL
	njiuIUtMv2SHM65d3Iyzo3nvDbW/Fsu9WZnTx+kRyYJmyxCp4/6lD8WgxyLbKvJ8CWiCOVSzVeH
	+oyjih0SQVdgJKAC/hyh4+nUeMdOwu1XEDdX/oUS1wqZDMkcK/f8+lxJUaP8Ny5ioU/iWKJHJOV
	R2Lo9N+g+HfD6863STir7D4qhX1wgTSxLdg2P1buAHQjYZGbovVkoMb5Id1wGZP9c/UcN/F9GST
	5y+wYl4fP4OmAQr5+Rc8tDOTBYWfpoPkBWEoM5COaZj8kiILzPlU/tI4+ARiYJS7ayRtnnMCFyf
	RSoDcc6OqR0WHduLj3O850Zcy5BTS9Yi0TAAueaUnaEHU6J2LUV9U96TtmXbNU9IPzYwIa4LeyK
	Sw26BUi/wcGjUiRoJV2ZNoMg16pOteqCeWU7pRGGNLdMliDtz6Jke5jJw9Gma1rlO6DH5dtfNxd
	ZyhCXLOtVlR8zENvLlMOJa64XFhaBJsMqjhwT
X-Received: by 2002:a05:6a00:17a1:b0:8e1:af82:d3c4 with SMTP id d2e1a72fcca58-8f21170ec2fmr850425b3a.21.1797496950954;
        Thu, 17 Dec 2026 00:42:30 -0800 (PST)
Received: from C9P9279WY4 (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af8c0sm7552480b3a.37.2026.12.17.00.42.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 00:42:30 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: linux-perf-users@vger.kernel.org
Cc: namhyung@kernel.org,
	acme@kernel.org,
	irogers@google.com,
	Ng Tian Xun <tianxun.ng@bytedance.com>
Subject: [PATCH] perf stat: Escape cgroup names in JSON output
Date: Thu, 17 Dec 2026 16:42:11 +0800
Message-ID: <20261217084213.30781-1-luckilystar08@gmail.com>
X-Mailer: git-send-email 2.50.1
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
---
 .../tests/shell/stat+json_output_cgroup.sh    | 98 +++++++++++++++++++
 tools/perf/util/data-convert-json.c           | 43 +-------
 tools/perf/util/stat-display.c                |  3 +-
 tools/perf/util/string.c                      | 40 ++++++++
 tools/perf/util/string2.h                     |  3 +
 5 files changed, 148 insertions(+), 39 deletions(-)
 create mode 100755 tools/perf/tests/shell/stat+json_output_cgroup.sh

diff --git a/tools/perf/tests/shell/stat+json_output_cgroup.sh b/tools/perf/tests/shell/stat+json_output_cgroup.sh
new file mode 100755
index 0000000000000000000000000000000000000000..fc6cb7799ea7781ee580b620da84aebb31f9dfd6
--- /dev/null
+++ b/tools/perf/tests/shell/stat+json_output_cgroup.sh
@@ -0,0 +1,98 @@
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
+"$PYTHON" - <<'PY'
+import errno
+import json
+import os
+from pathlib import Path
+import subprocess
+import sys
+import tempfile
+
+
+def skip(reason):
+    print("Skipping: " + reason)
+    sys.exit(2)
+
+
+def perf_cgroup_mount():
+    unified = None
+    with open("/proc/mounts", encoding="ascii") as mounts:
+        for line in mounts:
+            _, path, fs_type, options, *_ = line.split()
+            if fs_type == "cgroup" and "perf_event" in options.split(","):
+                return Path(path)
+            if fs_type == "cgroup2":
+                unified = Path(path)
+    return unified
+
+
+mount = perf_cgroup_mount()
+if mount is None:
+    skip("no perf_event cgroup mount")
+try:
+    root = Path(tempfile.mkdtemp(prefix="perf-stat-json-", dir=mount))
+except OSError as err:
+    if err.errno not in (errno.EACCES, errno.EPERM, errno.EROFS):
+        raise
+    skip("cannot create a test cgroup: " + str(err))
+
+cpu = str(min(os.sched_getaffinity(0)))
+workload = """
+import os, sys, time
+os.sched_setaffinity(0, {int(sys.argv[1])})
+with open(sys.argv[2], 'w') as procs:
+    procs.write(str(os.getpid()))
+end = time.process_time() + 0.03
+while time.process_time() < end:
+    pass
+"""
+
+try:
+    for name in ("plain", r"test\x2ddata", r"literal\n", 'quote"tab\t', "café"):
+        node = root / name
+        node.mkdir()
+        group = str(node.relative_to(mount))
+        try:
+            with tempfile.NamedTemporaryFile() as stats:
+                run = subprocess.run(
+                    ["perf", "stat", "-j", "-C", cpu, "-e", "cpu-clock",
+                     "-G", group, "-o", stats.name, "--", sys.executable,
+                     "-c", workload, cpu, str(node / "cgroup.procs")],
+                    stdout=subprocess.DEVNULL, stderr=subprocess.PIPE,
+                    text=True, env=dict(os.environ, LC_ALL="C"), timeout=10,
+                )
+                output = stats.read().decode("utf-8")
+            if name == "plain" and run.returncode:
+                if any(error in run.stderr for error in (
+                    "No permission to enable", "Permission denied",
+                    "Operation not permitted", "No supported events found",
+                )):
+                    skip("cgroup software events are unavailable")
+            if run.returncode:
+                sys.stderr.write(run.stderr)
+                run.check_returncode()
+            rows = [json.loads(line) for line in output.split("\n") if line.strip()]
+            if name == "plain" and rows and all(
+                row["counter-value"] in ("<not counted>", "<not supported>") for row in rows
+            ):
+                skip("cgroup software events could not be counted")
+            assert rows, "no JSON rows"
+            for row in rows:
+                assert row["event"] == "cpu-clock", row
+                assert float(row["counter-value"]) > 0, row
+                assert row["cgroup"] == group, (row["cgroup"], group)
+        finally:
+            node.rmdir()
+        print("Cgroup name round trip: " + repr(name))
+finally:
+    root.rmdir()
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
