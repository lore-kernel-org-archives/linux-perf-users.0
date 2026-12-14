Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260564;
	b=nG+nfws7fvdTfWwmWevM4bxgnQRopM6zEXrBE+rKcJl1LsmB7bm5e696VdvSLZYO90Ii
	 nEN/KrY/lt5rJqOlR7ZreoE6YykI17Tl1oVLefYIffI3UeJW4u9VIXOwID2wM5z8rkH9l
	 kgvueJOQBlfRwAQ7914ZGr0VDWcGhpjf7lyzgxxrlFcSTLya1uef0Qq6LC2LXs0wMazoO
	 l2AhTNa5MpJoqRNSaWfO0fnEpENu5Zcr3qo7xYUYICw8VSyUSNMVYlQl+7EE3/y8sNGFW
	 7o8TkxD8fiHrwwR9slnqSdTrpfp45gpps/bK7Yl06ZnI3FZx0YI91Oa6ptXizpPgFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=8nmL9FfzMVgy6tCNfJJUQ525HYTqN/DqSb6Tg5mZIoc=;
	b=aTab9IuD9I2kuwTUKC3POwPyH2TSB4d0g15rrH5lT4kkdexESpONW1pU0xeZsNa4GsP9
	 3tNnuYvDSG8wF3Q1zhEZEBXXBCTJJVxVqX3XSHYPXo9qFHfki3I2kz6jZsmDomwVMaAtG
	 HNpfPywB35PjaLoKgeQsAtMzEJRzVu0pABLf7SnicNVtpUmLIeBkmRlFRrXqvneFtiC1W
	 YUcsTpDBM2GOo1qQ48YCDn7jYuWFlkMMTr8cyekBjU3HTmUUHs0CZ93jJLa8jjEORjuLe
	 jPXOk76ee8zhXNMgNTnv1WMFejAmawQit4Up8stS2MZUN2rbiOG+8Bxv5eW9jxywPjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R0mr3rdQ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CEB606A6AC
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17CEB606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R0mr3rdQ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so8311425e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260562; x=1797865362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nmL9FfzMVgy6tCNfJJUQ525HYTqN/DqSb6Tg5mZIoc=;
        b=R0mr3rdQI9qhm+uHmFZ0Y4xHrzTEskCXMSfDu7GrN10c3ihgufjWsmsf++v7UXJBfi
         9AvldGTZ+8aPNk6XprEVCkCZq0S6Gn+QzfPXvMP7bkmxm+7gfVFZl3dQq9uJpjJG/Eup
         0rHYKiXwmmK9Mad+BwaokXPCWSIjn/i+hSxdL5stAOHl8bMCgfu59o5z4KKNvaGIisq/
         OUPeCD815YfWGIk01VmLfgmGKwot2ofeB7Qb4W2FDnFMhWEq4HmNpiKWJGUR2982ir3a
         s3qlkPOOkiL3RzXVE6vcUT18Lohoe7pNzyJOWGikg/SNYw/FuTjEbwIDVqjRssuqXdwP
         S6yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260562; x=1797865362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nmL9FfzMVgy6tCNfJJUQ525HYTqN/DqSb6Tg5mZIoc=;
        b=I8WuZsWDwSXCAY/sxpzGQbn5kgir6nlExwt60voR2d7XvJgZVJ6g5n1DDSp5pu2u95
         gzNC3CuqNYBG370juhl2gJ8tlCilDUkj6DmcX48wazzTZDkDyZ3I1zIJFbrDWc+R5AfG
         98kfKnvdHA9U16rzaqXMgro3PD0xS0IhbyU3O7zv82uQeZExhODQSEaeNKRkfAIfJVmk
         AnbeUo4yWhBllhbZroe71jYW4+JUxgW5OxiT5hsNeBQ058vKgKv2VjBjoxMTLmrjmSJP
         kJ9gpDgP0smwu7LpGZMmzAqZ6qOizIRzT6PYkyCr6Gq7cmKKkBFsPmvQIspr5ndmvkGF
         Fhnw==
X-Gm-Message-State: APuU4Z8asAv2HaH6iLtIDdtqh0dwJ7m2zpJTlY8PJ05/eY5bcMgGQnI2
	uEvO+/0Q+Q9svpx1X0ASetXSRp1UDeWEQMta9Xq+2aNjwOJEQGTBWInkSeyfpZ9iX5dZlXdEFBc
	WZxgG
X-Gm-Gg: AZFdTZfK5KgHJPmcUEoP/qi+SVyXOKgmeFmkvHblSV12vEtoSRh1LR3MN4krhVco249
	jRM31NTCYn3++zlnFjgrEmZc9KT2JW/slXaIHuCtYnY0+qIvYmybRVE8m1nhEsC6mgmICPdLMdy
	tSRFtE4rW4ZbgzVaeMLJh6MPXV6l4QqdLNgQazr6RWRrQzwVXAghYlQKqQTX4IEX0tC8MG/d3Bb
	MEeY52sQF2ACPXu+O8CJa01ZI7+omJncHFALE01Ery1DrpEWyG+Q+vEq/VNuA7A9sVqv+jHDhTF
	wWzfQacfhVViWMejplJQryk9Kh/W9JelZT0++acQtc48gzYcOdKFUAXkj58tTJsi31R1MNKMJDA
	7XAlx623VmMRZsTEzHQPzIhsIhfZCFtbRvYstWQb13QiwGgGRFq2w1c5rwB8ADqYFsfkT7xBeQh
	2OpaboqjkgjZjRbDgQyHjAqfkF1BfevgxnUB8uwUIhfZ/kwrN4DWMZ8Fg85BRfD7Wl2H9tIR1y/
	8ZvzUb/8cBsqh1R/Gg8BTtWV2KYJUWkrzcb9V5FVs4l2TWjw2TGUrco6cYBF9hG0ppMYzHKzrSn
	coohzqJZ2kwPaXkZAB2QxUhzkLPJiiNUKE35HNl9CYQztRguIBdgFQ==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bc549a0fa1mr79464895e9.5.1797260562400;
        Mon, 14 Dec 2026 07:02:42 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:41 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:37 +0000
Subject: [PATCH v3 32/36] perf test cs-etm: Add a Java JIT source-line test
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-james-coresight-jit-v3-32-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
In-Reply-To: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Amir Ayupov <aaupov@fb.com>, 
 Suyash Mahar <smahar@meta.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Record a deterministic Java workload using the JVMTI agent and check
that the decoded source lines match the expected sequence.

Alternate fresh class loaders and request garbage collection to
encourage address re-use so that we can test if trace timestamps match
up to jitdump events.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/Makefile.perf                          |  4 +-
 tools/perf/tests/shell/coresight/java-jit.sh      | 78 +++++++++++++++++++++
 tools/perf/tests/shell/coresight/lib/PerfJit.java | 82 +++++++++++++++++++++++
 3 files changed, 163 insertions(+), 1 deletion(-)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 8e69c3570644..0eda7b6451aa 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -1065,7 +1065,9 @@ install-tests: all install-gtk
 		$(INSTALL) tests/shell/base_report/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
 		$(INSTALL) -m 644 tests/shell/base_report/*.txt '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/base_report'; \
 		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight' ; \
-		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'
+		$(INSTALL) tests/shell/coresight/*.sh '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight'; \
+		$(INSTALL) -d -m 755 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight/lib'; \
+		$(INSTALL) tests/shell/coresight/lib/*.java -m 644 '$(DESTDIR_SQ)$(perfexec_instdir_SQ)/tests/shell/coresight/lib'
 
 install-bin: install-tools install-tests
 
diff --git a/tools/perf/tests/shell/coresight/java-jit.sh b/tools/perf/tests/shell/coresight/java-jit.sh
new file mode 100755
index 000000000000..dde0986af077
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/java-jit.sh
@@ -0,0 +1,78 @@
+#!/bin/bash
+# CoreSight Java JIT source lines and code address reuse
+# SPDX-License-Identifier: GPL-2.0
+
+set -e
+set -o pipefail
+
+script_dir=$(dirname "$0")
+
+# perf inject needs libdw to add source lines to the JIT ELF files.
+perf check feature -q dwarf || exit 2
+perf list pmu | grep cs_etm > /dev/null || exit 2
+
+# Require TRBE so that the trace always has virtual timestamps.
+if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
+	echo "No TRBE sinks, skipping"
+	exit 2
+fi
+command -v java > /dev/null || exit 2
+command -v javac > /dev/null || exit 2
+for lib in "${LIBJVMTI:-}" \
+	"$(dirname "$(readlink -f "$(type -P perf)")")/libperf-jvmti.so" \
+	"$(dirname "$(readlink -f "$(type -P perf)")")/../lib64/libperf-jvmti.so" \
+	"$(dirname "$(readlink -f "$(type -P perf)")")/../lib/libperf-jvmti.so" \
+	"${PREFIX:-/usr}/lib64/libperf-jvmti.so" "${PREFIX:-/usr}/lib/libperf-jvmti.so"; do
+	if [ -f "$lib" ]; then
+		LIBJVMTI=$(readlink -f "$lib")
+		break
+	fi
+done
+[ -f "${LIBJVMTI:-}" ] || { echo "SKIP: missing libperf-jvmti.so"; exit 2; }
+
+tmpdir=$(mktemp -d /tmp/__perf_test.coresight_java_jit.XXXXX)
+
+cleanup() {
+	rm -rf "${tmpdir}"
+	trap - EXIT TERM INT
+}
+
+trap_cleanup() {
+	cleanup
+	exit 1
+}
+trap trap_cleanup EXIT TERM INT
+
+javac -g --release 11 -d "$tmpdir" "$script_dir/lib/PerfJit.java"
+mkfifo "$tmpdir/ctl" "$tmpdir/ack"
+export JITDUMPDIR="$tmpdir" JITDUMP_USE_ARCH_TIMESTAMP=1
+
+# A small code cache and class unloading encourage address reuse.
+perf record -o "$tmpdir/data" -e cs_etm//u -D -1 \
+	--control "fifo:$tmpdir/ctl,$tmpdir/ack" -- \
+	java -Xbatch -XX:-TieredCompilation -XX:CompileThreshold=100 \
+	-XX:+UnlockDiagnosticVMOptions -XX:+DebugNonSafepoints \
+	'-XX:CompileCommand=compileonly,PerfJit$*::run' \
+	-XX:ReservedCodeCacheSize=4m -XX:+UseSerialGC \
+	-agentpath:"$LIBJVMTI" -cp "$tmpdir" PerfJit "$tmpdir/ctl" "$tmpdir/ack"
+
+perf inject --jit -b \
+	-i "$tmpdir/data" -o "$tmpdir/injected.data"
+
+perf script \
+	-i "$tmpdir/injected.data" --itrace=i1i -F ip,srcline \
+	--symbols 'PerfJit$First.run(),PerfJit$Second.run()' > "$tmpdir/script"
+
+# The workload runs eight pairs of First.run() and Second.run().
+awk '/\/\/ TRACE$/ { lines = lines "PerfJit.java:" NR "\n" }
+     END { for (i = 0; i < 8; i++) printf "%s", lines }' \
+	"$script_dir/lib/PerfJit.java" > "$tmpdir/expected"
+
+# Ignore entry/return lines and retain the order of the marked Java lines.
+sed -n 's/^.*PerfJit\.java:/PerfJit.java:/p' "$tmpdir/script" | uniq > "$tmpdir/lines"
+grep -Fxf "$tmpdir/expected" "$tmpdir/lines" > "$tmpdir/actual" || true
+diff -u "$tmpdir/expected" "$tmpdir/actual"
+echo "Java JIT source lines match the expected sequence"
+
+cleanup
+exit 0
diff --git a/tools/perf/tests/shell/coresight/lib/PerfJit.java b/tools/perf/tests/shell/coresight/lib/PerfJit.java
new file mode 100644
index 000000000000..30b22e952bd4
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/lib/PerfJit.java
@@ -0,0 +1,82 @@
+// SPDX-License-Identifier: GPL-2.0
+import java.io.FileInputStream;
+import java.io.FileWriter;
+import java.io.InputStream;
+import java.util.Arrays;
+
+public class PerfJit {
+    public static class First implements Runnable {
+        public static volatile int value;
+        public void run() {
+            value += 1; // TRACE
+            value += 2; // TRACE
+            value += 3; // TRACE
+            value += 0; // Give the last checked line a DWARF end address.
+        }
+    }
+
+    public static class Second implements Runnable {
+        public static volatile int value;
+        public void run() {
+            value += 4; // TRACE
+            value += 5; // TRACE
+            value += 6; // TRACE
+            value += 0; // Give the last checked line a DWARF end address.
+        }
+    }
+
+    static FileWriter control;
+    static FileInputStream ack;
+
+    static void command(String command) throws Exception {
+        if (control != null) {
+            control.write(command + "\n");
+            control.flush();
+            // perf writes sizeof("ack\n"), including the trailing NUL.
+            byte[] reply = new byte[5];
+            if (ack.readNBytes(reply, 0, reply.length) != reply.length ||
+                !Arrays.equals(reply, new byte[] {'a', 'c', 'k', '\n', 0}))
+                throw new Exception("Missing perf control ack");
+        }
+    }
+
+    static void phase(String name, int repeats) throws Exception {
+        byte[] code;
+        try (InputStream in = PerfJit.class.getResourceAsStream("PerfJit$" + name + ".class")) {
+            code = in.readAllBytes();
+        }
+        // A fresh loader allows this class and its compiled code to be reclaimed.
+        Class<?> block = new ClassLoader(null) {
+            Class<?> load() { return defineClass(null, code, 0, code.length); }
+        }.load();
+        Runnable work = (Runnable) block.getConstructor().newInstance();
+        for (int i = 0; i < 20000; i++)
+            work.run();
+        command("enable");
+        for (int i = 0; i < repeats; i++)
+            work.run();
+        command("disable");
+    }
+
+    public static void main(String[] args) throws Exception {
+        if (args.length >= 2) {
+            control = new FileWriter(args[0]);
+            ack = new FileInputStream(args[1]);
+        }
+        int rounds = args.length >= 3 ? Integer.parseInt(args[2]) : 8;
+        int repeats = args.length >= 4 ? Integer.parseInt(args[3]) : 1;
+        // Warm up the FIFO path before enabling trace for the first method.
+        command("disable");
+        for (int i = 0; i < rounds * 2; i++) {
+            phase(i % 2 == 0 ? "First" : "Second", repeats);
+            for (int gc = 0; gc < 3; gc++) {
+                System.gc();
+                Thread.sleep(20);
+            }
+        }
+        if (control != null) {
+            control.close();
+            ack.close();
+        }
+    }
+}

-- 
2.43.0

