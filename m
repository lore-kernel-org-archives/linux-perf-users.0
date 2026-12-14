Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260568;
	b=N6zav0xaSydz9O9pOUCq4x9+bpqxuUdqNBWx1yWj0LLqv5an6OWIxn72dDyhvIHIBfFS
	 o0t+t0XeLOBk9SnwLaU3g5evjdvrxljr8FhhIFcbO3RWGHpk8hNzlinTmyRQIN6DZpU0F
	 O8m0KguY1vgpDMP8LQ8vW2JnZWF0OwcNyLxP70myLH7XlcyHsJW1Ao1e+BaUpwSwtBkEt
	 6Wq9KdxOVPQiHMJbeUUPljh2uiTCnA24bmB+YUpbr/f0ocEJkY3GB47GLDjsDSGsqykE3
	 T8GiaS40EK6ntMxmM93fkZhmOgbdxHL0LmC/uAYvv3Zr0ImjKqf6fxvXWJ6DorZ/m2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=zsd+fkHimyXOaHNt1tvHmLzM0oxFWioZr6/bl7EiNi4=;
	b=ysJzUMkKHI5km78G4SRvoVPqUd5X7AKOykOwVqVO6KEh28KLFKKNC+trfZtvTYm+n+oF
	 ZSab0GogdDUcaNQ26/1TcUUIvYgHluzKel5oTOgXM74mLwXBgPpHijuYCybFEwANq1kXc
	 nh7xvQVo54MRGqmC2wrGXuSaDbrn8V0pvkoD+IvdN/0dkxuKXvjDgxxmJOasxgDjHF+nM
	 UZfXp3JCvofilV5yGeei4jq0qPfgwL0mjJpNP/uzIjlyw5eGE2ZqpmZ1KtXNoKRTbU6KJ
	 q0cgdNUTMRyrxqhI2v3494ukh5S1AG/l9MhYB+ozV4FPsZBlDLTn1nulzvrXQulTNww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gA3RJUQS;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9668860A382B
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9668860A382B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gA3RJUQS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so29483215e9.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260566; x=1797865366; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zsd+fkHimyXOaHNt1tvHmLzM0oxFWioZr6/bl7EiNi4=;
        b=gA3RJUQSSZEMDEyoLjZBsYb3WbfLDLrNgJKwsKv6a5UElP7DiO6/0fmPmLzHdx/bAJ
         +s8qYGutf/Lljzvi5cr0uXI6isCmhEbHJXuv2bgRR1JCTVQDk6VYx78srqBAZhkcW3c3
         nvP0AmceoX4mOtG1BfuBcveRsrqYna2GeZ+lrPFyHhhrAK/Q6ZGuPJH4wF1aHKK/dsXI
         OfC2Rahd2Ib3mNvmu6WULJ8/hiMgymjnYLnxetVB+uQyPIRqSJlm0cuSJ78vFpxvE++A
         Wuov8xKtMMLwWDX+BzFOwbkO3hbQcFxtBJOUCHkJvlbuSrnBDNndmJBQwgYwk8Vd7ZZM
         NIbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260566; x=1797865366;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsd+fkHimyXOaHNt1tvHmLzM0oxFWioZr6/bl7EiNi4=;
        b=NJFxkLjRZ/zwy7/xS4I68kUvgmQ9n4mbvGxpc991cA6utYMc62o8Q6n5EZtB+FevND
         YK38l8k3PBNzc/+f226h0NLekZ2S5Rj7U9aqVum/xB+ZPdDh7we1LjtfapMfWG/zPojr
         n4MKa9xP0QkRwV18Vmbcm5E2ZX7r+DyDIYZPX6MlF4j41/BzIhsGweUyBJkC8wh4x6+N
         HDkIKc6J/bDa2Rdj3IcRg2oaYZAjv7XZ1yF4YnPMdID3HIxQN5W+W6jScETa2e9F7gSh
         vVgq8wUVZSJzDcZaCcryAbEK6eP8TLg/KmN9Dq5GyrVUwdGtY4FY0PhiCX+StU98MY3t
         LODQ==
X-Gm-Message-State: APuU4Z/l+Nwu1z+mDtnNjAhUgt0brSjwRxcoQA8dNNZxOyH0RZEj/CT5
	z0rfgbE7W10MThUHg4uxfl2qO33qWdeRqz47fFHJu/qrdS8p340OGFOb95cnomhWUaWybPXVSAn
	0Li2G
X-Gm-Gg: AZFdTZe5VFkd/TDCLyEiM024mjr9GE8IgEeGYEFS5+0LiQDgXdWv2L+YYxVys9FSuy5
	kvFhFe2szwwylsCOKm7aR1sdBqNaeXkI2ncCxM9biIB/131QXFX5hXV6otapsVlR0PUy8ilAgsv
	v+tcc3Ix7HWweMttVekc1mqVFnAN7NsO5Mh+b53x0jivij+oCM4kbns+K7LcAIAkYNW6t/04jZe
	WtY+Q34iFbjQ/xqbfZAKM5SwIpLi37nqtFMdCCg0LEwv7dwlMxeFQUmdW/uR+zhwdMfkXBTB6UT
	PuWV5lXpzdPL5/7wIa426tStdBKF/Ae2KcmS8iJoeenCYEPB4Uiu4QtxoD44LudX2jM3sCNBHpw
	/j5kYYRnhzlCSi3Pov3wAaafhNowTmMtAeDxFH1hIdz6k3rYX2TX3P/kaOChwQIN5XAekv+0U5s
	iCwJQWspLDpKHELn9mdGJ2RH2ThrA2cuON6C8Sy1MC2HIVzoJ5V9WHywn351AM8H26kXj+tGZGz
	Y6koiU/lBrftomsW71r4q6GS3jT4RNi2H0GNFhL2nHG9HTMRrHUMR3GD0+cNXQUXSzsR0GTSk1U
	s7qj1ZLpzVqgs90VLxL4jMVOcLCCgBrn
X-Received: by 2002:a05:600c:4e01:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bc368b910cmr108693985e9.33.1797260565566;
        Mon, 14 Dec 2026 07:02:45 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:45 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:40 +0000
Subject: [PATCH v3 35/36] perf test cs-etm: Add an HHVM JIT call stack test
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
Message-Id: <20261214-james-coresight-jit-v3-35-ded477841da5@linaro.org>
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

