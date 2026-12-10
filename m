Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919996;
	b=PY6shNjxB4clW3ELYDV+TgFvA9XjjOaoU+TXXzNE34tpJvL94MCe1zlYwo2PeIt9l6NH
	 dB9qd7Gs3C5qKjR6vYIuWf/rowUPM2/dJgMrvYh8NVE12j7XdFa3HDgDd3oUmNyzKK5Mt
	 JS/hIv94LHJ6XoayudSefy4L9xSl7oWeodBCayFUljJzME1HSeNIgdSqv0jUWn+7oQYKy
	 adl/yi0pTSyp0LuD+U/EzNcgw5/7Q2RCZhK3CL9DtB7HiAweyUDszZ8JgUiwyTq693zmE
	 WUhEtT1ByJxOg30LpiIYCF7UQR6IBTX2MlOsphXT022YP1yy4FofhhAhpA7kuLs321Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=/t6sAyhXV+Vqw5vC1GWv+bWZLMMBHZOuQkI2oHK1Vto=;
	b=C2D8DNwHutx7b/D0tdVN4nQstFBUS79fl01AEY+pSNZkotDvaf5OSrXxwfc7N5MEjTBK
	 wUfkJOmhPoTa7gNDtbIBT3TKz3jL+1aBGQ8OPjXwnxNy5CKkR58eIitOP2/+ojUMEdYvj
	 LtXRwljlghDmhE2Py4fYdBPXzyjSFUDXUPMpXpJ7pi5CdULASUc0pi/8UOw3/szW9YvBe
	 brAVoEVtMp58m3H5gfRd6OcM5NHCKDwLLwMbq+TkhPwAYm0FFgePxf/H1ZHB1C8dMZ2P0
	 Pl1RR2ktTN79ym5L3JBBJENKhkH6P4Ia1CKJiWZL4V+m7XDUDJbQ3CYQOGxssRihSJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LO+xwlk3;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE02606A6AC
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE02606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LO+xwlk3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1929176f8f.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919994; x=1797524794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/t6sAyhXV+Vqw5vC1GWv+bWZLMMBHZOuQkI2oHK1Vto=;
        b=LO+xwlk3ppsziSkYn3aTTMnnGRUpW/vnGGE7ICMyJ5CbDXd0YSKztFQdTBUzogvrta
         P5bwgCvRX6ojD7eHFh3dab2ZyiBdDiIz/I+/VHTwnNBcgoMUVRa2gMEv8ld4z4uPzBzI
         XdG6vEXxjHO+57g82SEp5gWl+3Xq5THaiokjzzkUQsnKDtxiiyQekkleJwNRwMEUF52/
         IqJFCAuwLM2e0qXeXxY87DPu7b3azd+pq223ovoVpnXmbI7ylRv4kNv9TfyHSj/VjAQO
         y8oayqSKoJtUjYQuF1G1z9352KckDTIe4dSSxqU4yxRJLzGlaZXhcaCLcUEcMynB9HKS
         XNVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919994; x=1797524794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/t6sAyhXV+Vqw5vC1GWv+bWZLMMBHZOuQkI2oHK1Vto=;
        b=axFASU76qZiHvIPrFU19rjsdnj2uNAvMMWyHjfOS/ftMAzMkp1R6vq2zbEJ/aDB0w6
         jSBvy4oNPp4M02/f0W9gA4shxiZZ3eMEHhPkR/Sf7OSx9dUioz3bl7SyhL3sGiL7QFX7
         aYkcT3DHsH82DxKw/gxMc2R2YxJICZp1XM7NpyMeRV86ALofXz6Ci9Fuo0D3gwHiq9SY
         0jzLwGDsWOvnru38O9NSMVy6ltVhDESFROLBeKsVZdNg3iWHk7aoewobX8vnffZoklUA
         eEyR3P4weGVleP563/g4sjoEdxbWp+nnZekFkkyIzKQwVrpATequlKbLVDJyPkO43N8s
         uPWg==
X-Gm-Message-State: AB4q+uE1Vh1GqVe9vrPvVt+2rmJOOpJLlnxnzmOvHTtzv8opHzF+9ZA1
	UCYaQRdqh9vR7Jr3EW4l98JwRxMaUhBupByuTJ/j/Rz45qU/WJsRE6O4xhGS8N3lpMU=
X-Gm-Gg: AZFdTZdWtGhzR1W3K6ppq4Bit4bmj8FbFE+X1yE0w7ADis8DCVOdCpjXIo7ihRisg3O
	Nlvmmq+JAyTdRFr1rMpkO6nsmq6Ohx6LVGTxQnbKBlxCz7Ae4LfjV3PYGYTL/JzG7a6hYBM4y53
	z0K6Zwu9bp4OtUY3L0deJ7n+hyHHHBuGKPpD8NPhC5RGAsR3o781ei41xDuDP7Mf19d8v/h7rY4
	Y5260nToLGXdSn9uv8naOeBMqFdkUL4ZOQ6Vh71Zm6MKiDzY5AZ4atwCQsCgNc3SVRoXnDKOXWi
	8boco1KoBhckhncV4D/INSf/2exB9F2zWnCmMzCWZEvux8lFLK8TPNIxGDUFbfJf1r3lElXyNps
	555KikWtfwDhp2Bai+hGbCbE59Prm5y1sa89vTu+hbMkG2oolpBFKo0RXTazIVkFFgw4lSq9S/h
	TvDfn6Pt7PcrFE2tPqUYZhZviUSc+QYuWN2/bOVs8zqt1Q2+qX5QumfzoMe2xiGnzJKFD125aw0
	/9We86X3pwLcDMib88lymNM4SrXWFLk5HlXKMEHw4rhdk6hhhnfs03zEdYhWerYfCNpMUGJ77+e
	rijKiRHMdEuM/FpDny6e00DIufiw/D0z/avXyhhZFo3x7QpQq64zTQ==
X-Received: by 2002:a05:6000:200f:b0:493:f3f2:2241 with SMTP id ffacd0b85a97d-4e04b781dcfmr11042413f8f.23.1796919990107;
        Thu, 10 Dec 2026 08:26:30 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:29 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:51 +0000
Subject: [PATCH v2 31/35] perf test cs-etm: Add a Java JIT source-line test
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
Message-Id: <20261210-james-coresight-jit-v2-31-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
In-Reply-To: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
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
 tools/perf/tests/shell/coresight/java-jit.sh      | 65 ++++++++++++++++++
 tools/perf/tests/shell/coresight/lib/PerfJit.java | 82 +++++++++++++++++++++++
 3 files changed, 150 insertions(+), 1 deletion(-)

diff --git a/tools/perf/Makefile.perf b/tools/perf/Makefile.perf
index 74228d1d81ca..344a7574d405 100644
--- a/tools/perf/Makefile.perf
+++ b/tools/perf/Makefile.perf
@@ -1015,7 +1015,9 @@ install-tests: all install-gtk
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
index 000000000000..4c47a5e9eca7
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/java-jit.sh
@@ -0,0 +1,65 @@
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
+command -v timeout > /dev/null || exit 2
+for lib in "${LIBJVMTI:-}" \
+	"$(dirname "$(readlink -f "$(type -P perf)")")/libperf-jvmti.so" \
+	"${PREFIX:-/usr}/lib64/libperf-jvmti.so" "${PREFIX:-/usr}/lib/libperf-jvmti.so"; do
+	if [ -f "$lib" ]; then
+		LIBJVMTI=$(readlink -f "$lib")
+		break
+	fi
+done
+[ -f "${LIBJVMTI:-}" ] || { echo "SKIP: missing libperf-jvmti.so"; exit 2; }
+
+tmpdir=$(mktemp -d /tmp/__perf_test.coresight_java_jit.XXXXX)
+trap '[ "$?" -eq 0 ] && rm -rf "$tmpdir" || echo "Java JIT test files retained in $tmpdir"' EXIT
+trap 'exit 1' TERM INT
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

