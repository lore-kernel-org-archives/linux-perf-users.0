Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260568;
	b=1ml+q7e4erMnRQK8tH+cqlxFTy4T9L9SP9ZPb9bRhWBPmoqTjlrFjQGzIJ+5Yj3YKlrp
	 UgXXKan5A/NJ6fmjpxQ8/Qudrfegcd57LmMFpgT8YvM+4DYnEE76xQptztF838mMt0BP6
	 jgGEYbJHOpsIPeFAHeqfgBfym1K7R7VxzuKl84f2FlMpUEIucKmGYKysrRiHZf6jwThfv
	 +Fq19i/at5082b6+wGEosx8e2DFhTLKtg7LherZnpVRhUZSyWZ7MxX5SXb/g47zWR4oRb
	 hd7icnkOuvSAjs5Rp1AqD7du1ZcjTArnbWdC9Y8jnZtiY+kpPLvPYoxwegfmfq4QQyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=lSrLTRxCVcB0Ye8mD++rCWfaHLoHxGHh0DwZMAULOEU=;
	b=zGyEchP8ZUjympZRgT0QGdIwLJkYZbtUsh58V4YVsCqRNI6yw88JRuEhrTl/SB/nPHqD
	 1G06szXHalhLnPCsbcfgQluMnohv2/nwUjVjOEJxpfCCL3YlNlzhmck4f7uu/UhvPwW4Y
	 1ZfWFpMpizHkVCB7eVgfrMhMu2c5crwkdvYtNGmmRXoUTmaYnFAdokJcoRVLHPV44zWUV
	 DIry04oQ3uQPjpSmhRYmKuY5IgHXrgWrb3CU+/gpAVnaZD2pI1YuKS4YOdlM93GHWh8gp
	 eVtVAfIXwhD8nzuYeiRqN3cFBkfdSPYdWXrPXZ+5cJXMMThtrTcRqAFxRgTQM8iUagA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p6JDIaiD;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A0360A383D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A0360A383D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p6JDIaiD
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc36889656so16045515e9.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260567; x=1797865367; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSrLTRxCVcB0Ye8mD++rCWfaHLoHxGHh0DwZMAULOEU=;
        b=p6JDIaiDT2LVtgzBQSRlkyTnoV+DGR1JryqbhidWa8ZHxlMO7f9lpZhB8yOFbc8Nxs
         uOsO7EUsOpR7T4yP5R04k3pNKWidxAciJAcDjbblnBwmftsjApgpgHyh9I4qMRy1ZRsh
         VIiwz4abVqWLyivEI3s7FejHG+V1U2FY1pc/RsPfJdE74nYp9JnVh56HZKq6AYjLMIcT
         uSmLqUH6MjCq7/+0u6WOrm/o4ptYNoayQA/J5p06qF3Vyj2ULHmydDelzGaFXP/Jsvy0
         tQ+2+tL2AtuuclEnF/qmJmvE9WCeHph+0K9Warq13NrROY74FVw9FD6ybrknNJVMzVWK
         US8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260567; x=1797865367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSrLTRxCVcB0Ye8mD++rCWfaHLoHxGHh0DwZMAULOEU=;
        b=zZPhNR+W3EC7QvYSf68PW+8/kc4zyet+Afnqi/oeGoZ4jn+2TADw3bE8/qQReIHXS6
         Hm7oNH2TlsJysijGqbjWjwbZf4/KfW3ILR/R6x5nh+vIvSPiyosJorr+smfbU4Ram2jP
         81lGQwfsIQO8KJfWVDIJcsrtQKlJJVBKKaOBhrQ9nh7XukplDfjoTXT1Q1OaPNos+WPb
         PVwM4J8cnZ0OU7u97TrtDUBZRLXvs6Ypri0ui1yDQapA928+2HIAMFkuBdNJAhRtobRM
         87XoqgPobrCsQfqo8baAcMMomIyd3bU5rSWWBchaD3Du6bz8/KGAXG7xo5/5iu7qeVVQ
         3ziw==
X-Gm-Message-State: APuU4Z+r+YeowZg2NHhPlB9OSt0PV1gRs0SKp7SC5QmfcK8KzNRuiwYD
	Z9d54LE6HLZB/rHfZed/jlUBlSUCWarnd3yk38rrA7PdGKFwAtU7nIyvtYM6Hh76R0PvxoedA0S
	ToRO6
X-Gm-Gg: AZFdTZcLjtScVnlS+b7pulHgJoLRZC2wslt1Z8KgXur9OM3X8ydg/scMsEen1y1HkUI
	KY5r/E1flIpd3l36RhAuFSDruMNG1uGx5wZPKm08UEnIPV+CJZAsOLKfaLs3hRp/li5b3jGyE8G
	rtcP0TfB/KadUc8MwXSachQ4Gbug0m0nJriLEwvZgqSDDIfuYC/Xy2a2a0o7wBiv8nfcJ2tdJJE
	2LZkK8+Iuwfs16XMDnUePZ9FpaEk2DXN0pfSuFKh9xiuw1Um1Pi/uoqzHXsjipTm/n3InwePUxG
	/G5s+v4O1N5JBb5yiwiigA9vptEcCP0TGG821sSM+NH3Osi85+fT/XSXgcbzFFOrft6SsF9om9Y
	71vNAdM0cjwx9DfVezMrrq1gUIK/k1NFBps36kIuSXYKVYayVYnTawFbI/eiZHu8gruupmzC6M2
	ryKzccZXdwCDlI51SqQ4w/L/A14HKOFSEQ4pAYhEjJpTtFGY+0axOn1VJcND02bKTm80jkm6c3y
	/FaKGvGmGRjlunRZIiqt1yOqBpElQMLwtpRVbi5sDgW76wvYlEOSD/i0bepZ6MVDZTm4bD83vFN
	dKMVpTfgGGwbf43rDDmd+d1DjBB/mfu2
X-Received: by 2002:a05:600c:3e85:b0:4bc:3a74:5cd4 with SMTP id 5b1f17b1804b1-4bc3a745e7fmr78248565e9.13.1797260567017;
        Mon, 14 Dec 2026 07:02:47 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:46 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:41 +0000
Subject: [PATCH v3 36/36] perf test cs-etm: Test decoding with a CPU filter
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
Message-Id: <20261214-james-coresight-jit-v3-36-ded477841da5@linaro.org>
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

Filtering out a CPU with -C means that no buffer is queued for that
CPU's AUX records. Test that this is handled by recording trace on only
one CPU, then checking that decoding the other CPU works and doesn't
produce any samples, and that decoding the traced CPU only produces
samples on that CPU.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/cpu_filter.sh | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/cpu_filter.sh b/tools/perf/tests/shell/coresight/cpu_filter.sh
new file mode 100755
index 000000000000..2758b917acb5
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/cpu_filter.sh
@@ -0,0 +1,48 @@
+#!/bin/bash -e
+# CoreSight CPU filter (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if [ "$(id -u)" != 0 ]; then
+	# Requires root for "-C 0" in record command
+	echo "[Skip] No root permission"
+	exit 2
+fi
+
+if ! tmpdir=$(mktemp -d /tmp/perf-cs-cpu-filter-test.XXXXXX); then
+	echo "mktemp failed"
+	exit 1
+fi
+
+cleanup_files()
+{
+	rm -rf "$tmpdir"
+	trap - EXIT TERM INT
+}
+
+trap cleanup_files EXIT
+trap 'cleanup_files; exit 1' TERM INT
+
+echo "Recording..."
+taskset --cpu-list 0 perf record -o "$tmpdir/data" -C 0 -e cs_etm//u -- \
+	true > /dev/null 2>&1
+
+# Only CPU 0 has trace, so -C 1 filters out every buffer
+echo "Decoding CPU 1..."
+perf script -i "$tmpdir/data" -C 1 -F cpu > "$tmpdir/cpu1"
+if [ -s "$tmpdir/cpu1" ]; then
+	echo "Unexpected samples on CPU 1"
+	exit 1
+fi
+
+echo "Decoding CPU 0..."
+perf script -i "$tmpdir/data" -C 0 -F cpu > "$tmpdir/cpu0"
+if [ ! -s "$tmpdir/cpu0" ] || grep -qv '^ *\[000\] *$' "$tmpdir/cpu0"; then
+	echo "Expected only samples on CPU 0"
+	exit 1
+fi
+
+echo "CPU filter test passed"

-- 
2.43.0

