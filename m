Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919997;
	b=0sEeoAhgggkZBA05fJNFWYomr42MD3EOUHo/3gp5Rb8PKa0PCXhvCMpZQYsFr63MCE8L
	 RLASEADBfG/3j0G5OTROKXlwU9Lz0HzeI3UNRRA6utquC05Xsf00BklGUl84ym6YgD9H9
	 dxprekSrOE5GlSWyOVF/lT6rJMXi2UErK5E+DTwZYV2HqX4zXh3hc8RBIcv8jCcBWm6Xb
	 4ZDg3Nuhe7vWe66QusyWwg9nESfAW0jwlk+f/46tuuI69MIp5LwjM6yZjwRb2bSvCJWJ5
	 LoLfkD9oxnwteyPN7AWRvRnZWywgAyb/yOVmZl9+PG2vsFXQNbA0PJ+LKmMoTOI7JnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=zsd+fkHimyXOaHNt1tvHmLzM0oxFWioZr6/bl7EiNi4=;
	b=Mx99tL98IkZSSAdMySaQfgP0PCF1trSrdhl7ye3TtKVpAjBlnt0qHd/9WZM/n7L9EXKA
	 WyQ+YrKdPvcAhvkJViVEJvwrKlQJC1NOWDMYD2E/IrtBZTusWgrD4n4ua4hG87tyuzwOu
	 shDzCNSfORG/Zx4Gdwj2qTCQ2foZCYex/U1H3/KlSpufEYfgHvNYXKyAHPVAAcL5xt4EP
	 j69NBNKpF2rL+3zY/AejUN+Fi5A35qsvWoMFxyXXzGT4surx2evWR7TM7q9rE9CB7gT3E
	 lePDyrCWLiCnaasQWrJM//bzZoZN2iUJ3Bsnn4fQacq8XUk9RXvb9PgLgGUnqoeOY0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ok23stcv;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D8060A380C
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D8060A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ok23stcv
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso134285e9.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919995; x=1797524795; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zsd+fkHimyXOaHNt1tvHmLzM0oxFWioZr6/bl7EiNi4=;
        b=ok23stcvQzg5psRWDF5gSac3xSlFoxcDK6ovDeRYihThoQ3Zfe+lgPgoWTaFk1alxa
         SCci0wpt9nXjkWuXLsn3jtGp5kmT4hQD5U7LtOmQN8QLg0+tr2ZVzg8AGP+fOFOoxGbR
         7CTwoHMsVkfik6DaTHVbb1TCdKTU3vtJhXXwVTkvxVi5qth1eaxN7xC5+6BZnfv0+0OL
         Cym4i7C+EchA7SR6I8CczCaTHvESiEqd4suLNhDbOE16Kq1J1f9LAy7RMe15xw2j6Yvh
         z1Ito5WVRplrblZNsE9Gyl+vZr+2+E+Vj6SmPgDX5DdlGnJcsCZ/V2RHZDJYMtphGlO0
         ++Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919995; x=1797524795;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsd+fkHimyXOaHNt1tvHmLzM0oxFWioZr6/bl7EiNi4=;
        b=wJZ3zY+ceFJdlkMXLJiF9VeDKZYgyDRT7F5EYvkXq6I1RzQmAaZYK0cWiQbLa9rPt/
         YqeD6HW6Ofok94DWveVHputcrLyK6YOToqoViaiSi0RLrjM13n6VKythqn79Gv0YMLSM
         kaSzwt8aM9xytFrYEr8Il9pwvl3i96YP1j5Aqh+saQ0AThTLBZ26C0sUY3wRhqydnlti
         NyzyznFO9BYEjwwC9JG7rYgUnRbpt5ygMenQk4tEi1kak9pe7XpwX14cGIJmF5ur+T4P
         viqJgb+TybL3eHWWEuekBN4PqQC2OwH1iDfC94DdgqhcYJFA3geZNLgjaa/0YE/SFH88
         sfWw==
X-Gm-Message-State: APuU4Z/xUxdSv9ZwQ+9IB81A7O4ffDSo41MyVsRs6wFIBej0nf1nU+ru
	7SyVsyaUIv9GUiKHlU36x0RP0cIlu5JIH5GGiWmzn7+JOV8V6zFTHsDnzGVdRtczrug=
X-Gm-Gg: AZFdTZeVi4Z8dPk23gx9EltFfK7EIpmX7TP2ReMFf4vyILiPMgDTDC2V8palBek8cCI
	v2Rf49GmIMkAWE/MbVajvgpCgy8mUfGuNZBIhBaNnOjx5iPh0VjOXvKFOfj7pwd+an+CJ1dHGXc
	frXuZHeEbeawkLs/FH/wOcd/zlPs4Jb8lfQRlC4+Swx4fn5pm7SD79E9lY7HhbD+qnakyLvjBEA
	ipiGOhCeg2zyi1Gg6gLLQFty3wubWLw0lhkMPgZdIZYVCld3g404rjQfP34gj21TSSoyX1PtWKs
	xbHtL5SSqn4MKclYW4XxzPUnwDUD8jxJHHbyXIt10ALoAVO6dt3f4lgVrl3Gi+IgoXhj+mcRQ9D
	syQ62/l68Ao3JIriGcEU+RWycN8+ejWzUaoMTzqrohzMdxhFN6yljgD2q1R/4AT7SjNQSvCbWRb
	kdiAqF2xX+VLH2MPeRatXYTOiAG6P/Rlzwo3YW406Sy/477/OvNi+PCRb4JZbf+219u9+HkINoB
	EAOxhQUV8VkjVSUmscIqhm/SImG3Ec7KY1I7ERvfmRjlwCNqy7smT8Y46vdPb0jLMJwxyB6P3e1
	cryxh0TlDukMD3pcPb7rhx8amR6tgGh4
X-Received: by 2002:a05:600c:4e8a:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bc0ed48385mr122393615e9.24.1796919995146;
        Thu, 10 Dec 2026 08:26:35 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:34 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:54 +0000
Subject: [PATCH v2 34/35] perf test cs-etm: Add an HHVM JIT call stack test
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
Message-Id: <20261210-james-coresight-jit-v2-34-981dc795deb0@linaro.org>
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

Record a Hack workload with HHVM's jitdump enabled and compare the
decode matches the expected order of execution.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/hhvm-jit.sh | 99 ++++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/hhvm-jit.sh b/tools/perf/tests/shell/coresight/hhvm-jit.sh
new file mode 100755
index 000000000000..a16453c8c618
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/hhvm-jit.sh
@@ -0,0 +1,99 @@
+#!/bin/bash
+# CoreSight HHVM JIT call stacks
+# SPDX-License-Identifier: GPL-2.0
+
+set -e
+set -o pipefail
+
+perf list pmu | grep cs_etm > /dev/null || exit 2
+# Require TRBE so that the trace always has virtual timestamps.
+if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
+	echo "No TRBE sinks, skipping"
+	exit 2
+fi
+command -v hhvm > /dev/null || { echo "SKIP: missing hhvm"; exit 2; }
+
+tmpdir=$(mktemp -d /tmp/__perf_test.coresight_hhvm_jit.XXXXX)
+cleanup() {
+	ret=$?
+	# KeepPerfPidMap also leaves /tmp/perf-<pid>.map behind
+	for dump in "$tmpdir"/jit-*.dump; do
+		[ -e "$dump" ] || continue
+		pid=${dump##*/jit-}
+		rm -f "/tmp/perf-${pid%.dump}.map"
+	done
+	[ "$ret" -eq 0 ] && rm -rf "$tmpdir" || echo "HHVM JIT test files retained in $tmpdir"
+}
+trap cleanup EXIT
+trap 'exit 1' TERM INT
+
+# Use the control pipe to only trace the two call stacks rather than all of HHVM's startup.
+# Run stacks() twice to test hot and cold versions.
+cat > "$tmpdir/hello.hack" << 'EOF'
+function command(resource $ctl, resource $ack, string $cmd): void {
+  \fwrite($ctl, $cmd."\n");
+  \fflush($ctl);
+  // perf writes sizeof("ack\n"), including the trailing NUL.
+  invariant(\fread($ack, 5) === "ack\n\0", "Missing perf control ack");
+}
+
+<<__NEVER_INLINE>>
+function leaf(string $s): void {
+  echo $s;
+}
+
+<<__NEVER_INLINE>>
+function a2(string $s): void {
+  leaf($s);
+}
+
+<<__NEVER_INLINE>>
+function a1(string $s): void {
+  a2($s);
+}
+
+<<__NEVER_INLINE>>
+function b1(string $s): void {
+  leaf($s);
+}
+
+<<__NEVER_INLINE>>
+function stacks(string $hello, string $world): void {
+  a1($hello);
+  b1($world);
+}
+
+<<__EntryPoint>>
+function main(): void {
+  $ctl = \fopen(\getenv("PERF_CTL_FIFO") as string, "w");
+  $ack = \fopen(\getenv("PERF_ACK_FIFO") as string, "r");
+  command($ctl, $ack, "enable");
+  stacks("Hello, ", "world\n");
+  stacks("Hello, ", "world\n");
+  command($ctl, $ack, "disable");
+}
+EOF
+mkfifo "$tmpdir/ctl" "$tmpdir/ack"
+export PERF_CTL_FIFO="$tmpdir/ctl" PERF_ACK_FIFO="$tmpdir/ack"
+export JITDUMP_USE_ARCH_TIMESTAMP=1
+
+# HHVM deletes the jitdump on exit unless KeepPerfPidMap is set.
+perf record \
+	-o "$tmpdir/data" -e cs_etm//u -D -1 \
+	--control "fifo:$tmpdir/ctl,$tmpdir/ack" -- \
+	hhvm -vEval.PerfJitDump=1 -vEval.PerfJitDumpDir="$tmpdir" \
+	-vEval.KeepPerfPidMap=1 "$tmpdir/hello.hack" > "$tmpdir/out"
+[ "$(cat "$tmpdir/out")" = "$(printf 'Hello, world\nHello, world')" ]
+
+perf inject --jit -b \
+	-i "$tmpdir/data" -o "$tmpdir/injected.data"
+
+perf script -i "$tmpdir/injected.data" \
+	--itrace=b -F ip,sym > "$tmpdir/script"
+
+stacks="stacks a1 a2 leaf a2 a1 stacks b1 leaf b1 stacks"
+printf '%s\n' main $stacks main $stacks main > "$tmpdir/expected"
+sed -nE 's/^.*hello\.hack::(main|stacks|a1|a2|b1|leaf)$/\1/p' "$tmpdir/script" |
+	uniq > "$tmpdir/actual"
+diff -u "$tmpdir/expected" "$tmpdir/actual"
+echo "HHVM JIT call stacks match the expected sequence"

-- 
2.43.0

