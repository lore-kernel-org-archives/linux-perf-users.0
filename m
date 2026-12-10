Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919998;
	b=j/K6l1eJmhYzqKHrhqdD9FG5N4jv56S9tGPDl7xt5G+WltZublbvvXmxuXS9jpzIm48v
	 FQ6zH/K3IdHQItitHYShgOphSvqC0yQUniWR3z552ayYRS5kQaMICFj45Fr6QRuKtNO7x
	 S2HzfBex+KP0t30MH1gMtGe312U1Ew0X4ewfaLQw1pHCRskIJvqWPkJS2AWDoUj6kzsoH
	 Whm98lP6PUmHM2KDFo6k+7jP1bty0Hp5ZOEmsFXGpb7S0o5qaxCWwpL3FBnWV6JXlG9t5
	 JRr5Tpurh7Lo61m3HHQUPYDxHc7ekRaKk7kC0TLCn+GO1cByGC1ji0l5nlKsefYcv0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=SiqY0w/xymf7iq/l61T/GDgXYAk44ZwaGQvD7Af6u2w=;
	b=2y/Ip1MAmUvJpe18l0cep6FYY168sKW8qyArUaIdFBX8wwU5e0PvmD9ZNSByn7PcYXK4
	 UW2NOD6rQ3HItVUuSHAXFGnp1Ls4GuPDVwKdbZeQlN6TUF8iQJiPJDKCDH9jNaefr6DaI
	 NxhFiciBaLJ81FjqUqVlz38VGnH7mp70Al5aybzim1XZZ6Im6tQStLHl2YqubjrIo312C
	 S6lKP47HbGOHeX8dUFzNjUE1Ng53i3j/trnXrNPTyFNEYqcJhFURnrFDnVqthFxcaIv5X
	 2zrfzVK78tRdf42J/lN8EPWpMctvj3LJ3RktETxfezFqMB7+mYEXJVrsnlODSUKVFTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A9XzTCen;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AC3606A6A0
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4AC3606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=A9XzTCen
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo909132f8f.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919996; x=1797524796; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SiqY0w/xymf7iq/l61T/GDgXYAk44ZwaGQvD7Af6u2w=;
        b=A9XzTCen+s+jS9GNb5ZJc/xq2Kv4I++78FAgyQ0SvvFCmAzGUQCjTGN4fbR3M6+cpU
         In3qoyN5kKgIE3FofBclEcLJjYi9lknkQF+on4TTTQ2ApeXi6+UHnKrcfN2RNYbFXaGv
         1U91DMP+mtFzJWuoPGNjpuRigxHKBnuWtt89s8xweupZWfFCg2taPlMDObuaZJZNqE52
         jRlCU8j3uEcu1pLuQlc3NlpmbCM4y6QNLVD9CsPTuHGdX8rhfuZBkHA129vSsKXiJGTJ
         xQ29asPsGmlLB9656MYfdAbHGeSTWiatj0PN33HrtXEQOHdLeOu8YpEsgwa1BryrOAKD
         BJTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919996; x=1797524796;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SiqY0w/xymf7iq/l61T/GDgXYAk44ZwaGQvD7Af6u2w=;
        b=IINUDB6IXsz0Y2S/4XnVJgdzaITJjyws8SbFWXenFDkwSEBXvrFmn50GZ9uOfwARQp
         O+h0RJIMa5wDP9AVBUnngv32ih9/uaY7QYsQahDlB2Xf0RPvQvjlz+Mg6f3CKJ+PVR3e
         jihNF6tIlbnUz7OR3qwm/mzZUQgRXUAnsHBxVjYVjwxSdCI8G7PymwDnFQeTVpJzOm98
         z0SUpUxwEDuCu8rs/aqkxqRMpzM7BR7nZGNhR3zxtEL+gDBLa1iZZzqi4QROIfe2UL43
         PGy+7Bu3cWHRcV65V8y/8rlnUqSMmJYXbd3hredpBwGp6dRxkCqe1IZrVQRMn4EReMku
         A/CQ==
X-Gm-Message-State: AB4q+uHcSneYoXJsceGVhMt0lzrNVT+kspMW2BU0Qn8LtNuN8snZkste
	JVQ8m9TGm92QcVt1HRFrV9a6cxbgklriLjt3Ko8WHwPpBI8kc+AyFXTKY5dHclrIpV4=
X-Gm-Gg: AZFdTZfDtVx45kc5eUnowKkVZ95sRHVzQz3bRxus9s3uHsDoQw0oe7F7ZS1q7G5YnUL
	WInqDdq+3YObui02OJmidBdhGbLCBen438MNH95ejN+c//nG9iLB3Fu78TxdEUi5DOcer6AtL8F
	KyxmjTAMDLPcMEV3waoxv+JChzI+pQJ/KT4n5OQp/jQOcYpbZSYY0Voa/DCvKzX+X5pP1hcSSg/
	zmboqp5w1YtznYM17/9lL22wzHOyd8ZNxQLerK3E63rfmM0nlLI5V6kV5aeg37iMswcTUlixFU2
	ciux6hOIVAvoDd6yazJDcQsLRHYMlHbszGUqsxKbIPjeIeU8Vvo/keLZgUp8KjXdEOOksYW3XFG
	Qvx7Cafhngzno5glZBojCC3DiGU8LaWJ8UwtM3U1Ks7dimxu9xCZRGLydl8fb7bh/XDMr46ZxL+
	2WEfeJ2VHfYpfFMR71Rq1WXv07wnGKk5SGyT+MSEVQjlR5aiw3se4Z4MtxPe+fLBIFhT6fEnaWy
	+EndFcKWvxcVOJ6nBqceP3fOlTXLe/V6YbICpTrkFVpMluS6yKQsh7WqAR6zwXYTkdDIA95D5F0
	h71Gncf2vqI1A1/1M+oM0sEXQTfbXmIj
X-Received: by 2002:a05:6000:4513:b0:4ce:4963:cbdd with SMTP id ffacd0b85a97d-4e1b868094cmr4027290f8f.5.1796919996180;
        Thu, 10 Dec 2026 08:26:36 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:35 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:55 +0000
Subject: [PATCH v2 35/35] perf test cs-etm: Test decoding with a CPU filter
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
Message-Id: <20261210-james-coresight-jit-v2-35-981dc795deb0@linaro.org>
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

Filtering out a CPU with -C means that no buffer is queued for that
CPU's AUX records. Test that this is handled by recording trace on only
one CPU, then checking that decoding the other CPU works and doesn't
produce any samples, and that decoding the traced CPU only produces
samples on that CPU.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/cpu_filter.sh | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/cpu_filter.sh b/tools/perf/tests/shell/coresight/cpu_filter.sh
new file mode 100755
index 000000000000..5477e9b88f8b
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/cpu_filter.sh
@@ -0,0 +1,42 @@
+#!/bin/bash -e
+# CoreSight CPU filter (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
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

