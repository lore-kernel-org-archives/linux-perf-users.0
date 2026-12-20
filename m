Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797738045;
	b=Kal7vsJOU6erPe2nKBvKWJOgWmnCdkynvt78hisvWvXIrjxNC7Uzp6MPvh+R+fNX2vT2
	 rEUkIivdsy3zFg1YBDOjpcbgH5KiCsGhcOpLjVYkOjJ0s2lgmR6UGsHG+G8bdQAtdcSK0
	 9DJwvRHzF+zrUzCH+vz0OlyOH8lShysfTYJ/W5DsElDmxd7AYXeYK0vSatrvdZ2rV0aeu
	 axOCR9PSx6xdT0dNBCbzgHf1Zwid81hAP/LqCJ546DOC3NFjXf0f8wLbEur7jTY5rQdaC
	 NkzSFsuaTaw4JxR9+hgzBnh41Mv3Tf6ogJzlGRecyeBaghi8pS2O5IBnXTuPaAq3Btg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797738045;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cnaPX8oXRRN2JNxqAmmkk1KkOvavquHCRUcvgWytSiQ=;
	b=1ObYICDE53vu+IiKp01ry9HcXRkkppGLKdmbLxiB0o5Gzgkvxde7SSWTvV96Zn6Vq/qM
	 oGqq0RWfhNHN2PfA2pFqLXvgbArhACB6PTJqD4jOzp7tIqMDHu0KSuM2gdbUcGMfSNT97
	 hrteZj5kmY3ggtLk0Lho7GdcVMo1A6tZMF/Vv0+1wWy6AMevMB8GC8vJeuHhpEK8lq4yi
	 JuyeJGnVfoRzzV49yTSlbHLVdTo8wDmydxweFOLKwNZSxmIvXa0Z1baleFV6w4uMSdyqy
	 ZNxbckIa1aDiaGYiujVqNsMWIvb01V+L8eMAP0IbK6nlTCTgSi+GiDqSbTv+v9/iHWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bW+1moUU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29DD606A68F;
	Sun, 20 Dec 2026 03:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bW+1moUU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797738045;
	b=ZOivjRohC88dCjOiQ0roc2Tzf9Duzeaz66uXQ4GfHJoa3priu2Z5SpUiS7qmEkiIbott
	 vQrexNz52LV9smSdvXLQ/9x0Pg1+gVp+7U4QEkPDGWF0BuPZix3BhuXq+kvMx+pdkUrhc
	 7M/I3F+THVtVqSBiUPjbk/LlZZQ+sn91T3jQFRFZqhwDcDnZg9/cnAzT0LDm9xNN98YSm
	 +yKt4Zg5+exodvpDlBPW9MM4hBPiriDv72GvF+ZOZpOvnfKVjj3ASwzmhrzH/HUdld9Sc
	 kzB4ahhiSvSpdMNBy8LEcbvLXY2I9poLCyhJWppEYykdD4byyWiS08SNWzxesrPJhng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797738045;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cnaPX8oXRRN2JNxqAmmkk1KkOvavquHCRUcvgWytSiQ=;
	b=uNyG+isY56O0tQYPNTjjIz0u2tyA7ucDtaXG8kVuk717BrVoY4uMIgwXI4sanuWZH/+d
	 G1Gv6y8Ie1SGfzL855Uwu+O4VOC2Iuu2cTdUFmPSukuTXQLmcu68W9+95oMTtj0/Ojkjy
	 aeSd8rE76NBOaO7gJnUAiTvBzmk7xJ4n0Qe1QDK5PzxKqDIq83Ggq8h5LiKTiacSgrGvl
	 hZ0dnxvCO4fvJCfYmwZTJvOMJbN8KOftZOHmgBCi/4zQQz5l6FLBTWmK7b3LuIcKJaa57
	 EvrV1wwYBRt85DZwOO3mVABFiHorlO0IrK8QkB0kb/yImRqxJ2Sgn1h0Jazf2HB4rKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4CE261F000D9;
	Sun, 20 Dec 2026 03:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797738045;
	bh=cnaPX8oXRRN2JNxqAmmkk1KkOvavquHCRUcvgWytSiQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bW+1moUUL5hmJfP5gejq2XYvSUnz+Is8IfH9Yq1flOqg1ScEsZYPb4RkB4yg52ML6
	 bhvKVjjruxiMzThQg7Yz8Ak/yy9LrvF9b5bIepgeJPB8Chi2ptf7rP4lAPIFgUE6r8
	 Q9jVo1j9jcMMs2jNCsaz1Dpar6CQEc3ae1X3S37Ur+0r+PC7FCJ+LHZJ6re4cC7/rZ
	 7YK5a/zQ3S4M56KJuwawGdtY1GRiLV862EwJZVHEiMPk+cUqwxwSI4MGOy8nObsFOj
	 NTaCZiw1hof6dDO+6kAxdZrEApEgKeiKHsAFjquigAWXUXXW9rF5abT9Ru7DGPGcUq
	 CAPjV0UZlsXgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79D0B55AEA;
	Sun, 20 Dec 2026 03:40:43 +0000 (UTC)
From: Alireza Haghdoost via B4 Relay <devnull+haghdoost.uber.com@kernel.org>
Date: Sat, 19 Dec 2026 19:36:14 -0800
Subject: [PATCH 5/5] perf test: Add shell test for perf data convert
 --to-pprof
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
Message-Id: <20261219-perf-data-pprof-v1-5-c5c33b07f64d@uber.com>
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com>
In-Reply-To: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alireza Haghdoost <haghdoost@uber.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4427; i=haghdoost@uber.com;
 h=from:subject:message-id;
 bh=qs6yrSN43AvSM/QUTAr7DxCF4cg04E40mT0b/MiC1yc=;
 b=owEBiQJ2/ZANAwAIAVNlBDxl2ALYAcsmYgBrJ0435+nA2/u1251BtsMgBQBsDJji/PJoCrNy9
 70EYjbe/deJAk8EAAEIADkWIQS5+sFL3gX/8PrA0S1TZQQ8ZdgC2AUCaydONxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwwLDMACgkQU2UEPGXYAtiSAQ//Yk8f6v7r00FaTolj/nnilT9F72f/Tg3
 mxFY32Gb6uNazOpycXQqEFZ3V8v1IeA2Op90S7LSxlmBPuxyfiFvu0GG+xK2EDfXujIwdGytZvi
 vR9g8zoKxTla5MG8UakbeIcE+S+WBFK5r0dLbjdEjvx3dlqUX81fQpnhGsr63+TELnwfqchV7id
 ZoRdzgQfABpnTXTB3YfEI8rYG6BSXEk6o6gnq8qoo4vhjKrGOF8NZhwiImQT0M/vemOFQ0yAMxz
 kPhinmitljPFoUB6qN9ScQrzmGbcnW5soTYzEseM+eZkO5XVF9GUSNo7dlvrLAI1B/hj939F9vO
 jYW7/Dt+V/icya6C3lxfEdyF+JiVn3DQ3iSUSsJg8vf82QGu78f97pu94v39j/Tn1+M+YXzXSEG
 dtRWeiVt84G1tQcYr9nnWNnNqvtm/M2/BHcIyariC+3GDhqYO5rcGVvrbpctDNjgk3GypFB4253
 a+uQvyfDFqx3/CQB7A4AgcujitNY2VUTEwHHO4Q08dAPAGwH2Y0fBGzlPFqsnUCrSw0cKcCCrJ5
 7kb9UyCNww8hcscVfO0jtRJHE3h2LFy9Zgt0gdFDenG+HLlrmjOTK1z4dN9jeNhWvfXt0vDjXuU
 IE2p/qb9VtLaeOmywSJWVbzMQ8sVsN+aelBLEIRXpl4CO+TIkz+o=
X-Developer-Key: i=haghdoost@uber.com; a=openpgp;
 fpr=B9FAC14BDE05FFF0FAC0D12D5365043C65D802D8
X-Endpoint-Received: by B4 Relay for haghdoost@uber.com/default with
 auth_id=764
X-Original-From: Alireza Haghdoost <haghdoost@uber.com>
Reply-To: haghdoost@uber.com
Content-Transfer-Encoding: 7bit

From: Alireza Haghdoost <haghdoost@uber.com>

Add `test_perf_data_converter_pprof.sh` covering:
- File-mode `perf data convert --to-pprof` conversion of a recorded
  callchain workload, checking gzip validity and running `go tool pprof`
  (`-top` and `-traces`) when `go` is available.
- `--lazy-load-symbols` byte-for-byte parity against eager symbol
  loading.
- DWARF call-graph (`--call-graph dwarf`) conversion (gated on DWARF
  unwind support) verifying multi-frame user-space stacks are preserved.
- Pipe-mode end-to-end streaming with both explicit `-i -` and implicit
  FIFO stdin.
- Clean SKIP (exit 2) when perf is built without zlib support.

Signed-off-by: Alireza Haghdoost <haghdoost@uber.com>
---
 .../tests/shell/test_perf_data_converter_pprof.sh  | 124 +++++++++++++++++++++
 1 file changed, 124 insertions(+)

diff --git a/tools/perf/tests/shell/test_perf_data_converter_pprof.sh b/tools/perf/tests/shell/test_perf_data_converter_pprof.sh
new file mode 100755
index 000000000000..c2762a1c6f10
--- /dev/null
+++ b/tools/perf/tests/shell/test_perf_data_converter_pprof.sh
@@ -0,0 +1,124 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+# 'perf data convert --to-pprof' command test
+
+set -e
+
+if ! perf check feature -q zlib; then
+	echo "SKIP: perf built without zlib support"
+	exit 2
+fi
+
+err=0
+perfdata=$(mktemp /tmp/__perf_test.perf.data.XXXXXX)
+result=$(mktemp /tmp/__perf_test.output.pprof.XXXXXX)
+result_lazy=$(mktemp /tmp/__perf_test.output.pprof.lazy.XXXXXX)
+
+cleanup()
+{
+	rm -f "${perfdata}" "${result}" "${result_lazy}"
+	trap - EXIT TERM INT
+}
+trap cleanup EXIT TERM INT
+
+validate_pprof()
+{
+	file="$1"
+	label="$2"
+
+	if ! gzip -t "$file" 2>/dev/null; then
+		echo "$label: invalid gzip stream [FAILED]"
+		err=1
+		return
+	fi
+
+	raw_size=$(gzip -dc "$file" | wc -c)
+	if [ "$raw_size" -le 0 ]; then
+		echo "$label: empty decompressed payload [FAILED]"
+		err=1
+		return
+	fi
+
+	if command -v go >/dev/null 2>&1; then
+		if ! go tool pprof -top "$file" >/dev/null 2>&1; then
+			echo "$label: go tool pprof -top failed [FAILED]"
+			err=1
+			return
+		fi
+		if ! go tool pprof -traces "$file" >/dev/null 2>&1; then
+			echo "$label: go tool pprof -traces failed [FAILED]"
+			err=1
+			return
+		fi
+	fi
+
+	echo "$label [SUCCESS]"
+}
+
+test_pprof_convert()
+{
+	perf record -o "$perfdata" -F 99 -g -- perf test -w noploop
+	perf data convert --to-pprof "$result" --force -i "$perfdata"
+	validate_pprof "$result" "pprof file conversion"
+}
+
+test_pprof_lazy_parity()
+{
+	perf data convert --to-pprof "$result_lazy" --lazy-load-symbols \
+		--force -i "$perfdata"
+	validate_pprof "$result_lazy" "pprof --lazy-load-symbols conversion"
+
+	if ! cmp -s "$result" "$result_lazy"; then
+		echo "pprof eager vs --lazy-load-symbols mismatch [FAILED]"
+		err=1
+		return
+	fi
+	echo "pprof eager vs --lazy-load-symbols parity [SUCCESS]"
+}
+
+test_pprof_dwarf()
+{
+	if ! perf check feature -q libdw-dwarf-unwind &&
+	   ! perf check feature -q libunwind; then
+		echo "pprof DWARF call-graph skipped (no DWARF unwind support)"
+		return
+	fi
+	if ! perf record -o "$perfdata" -F 99 --call-graph dwarf -- \
+	     perf test -w noploop >/dev/null 2>&1; then
+		echo "pprof DWARF call-graph skipped (record unsupported)"
+		return
+	fi
+	perf data convert --to-pprof "$result" --force -i "$perfdata"
+	validate_pprof "$result" "pprof DWARF call-graph conversion"
+
+	if command -v go >/dev/null 2>&1; then
+		# Verify DWARF unwinding produced multi-frame stacks (>1 frame).
+		if ! go tool pprof -traces "$result" | awk '
+			/^---/ { if (n > 1) ok = 1; n = 0; next }
+			/^[[:space:]]+/ { n++ }
+			END { exit !(ok || n > 1) }'; then
+			echo "pprof DWARF call-graph: expected multi-frame stacks [FAILED]"
+			err=1
+			return
+		fi
+	fi
+	echo "pprof DWARF call-graph multi-frame check [SUCCESS]"
+}
+
+test_pprof_pipe()
+{
+	perf record -o - -F 99 -g -- perf test -w noploop | \
+		perf data convert --to-pprof - -i - > "$result"
+	validate_pprof "$result" "pprof pipe conversion"
+
+	perf record -o - -F 99 -g -- perf test -w noploop | \
+		perf data convert --to-pprof "$result" --force
+	validate_pprof "$result" "pprof pipe conversion (implicit stdin)"
+}
+
+test_pprof_convert
+test_pprof_lazy_parity
+test_pprof_dwarf
+test_pprof_pipe
+
+exit ${err}

-- 
Git-157)


