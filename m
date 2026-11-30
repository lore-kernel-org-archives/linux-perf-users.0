Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043383;
	b=D0qknOiENyltp24M/SpNWkMz8qJMTcJ34GyK4U0suvWHVsAAz2IP5cLXgb/jam9gTfDv
	 lck4P15gDUcdzTzvz3dO578uY+xfOZ1EoxNf+vGvqc9TW3e5Xe/opFRL1+Bb8XZrXp6EV
	 rbLLmbLg6iD4b1H3cNhgLnwhrBxfVmJ/7LPtJXI4wpLlRriegoiaRR7hypXoayi+EH7/Q
	 A++s5TJPYclfqDXW9zb0iRi6C0cRuKN6hJZzpqZM2R2n6Eip74CsUsj89ck/HKQtAc+y8
	 /7IDzi7Edl2YKkJvO5BRZZHfcjw1dmc8o7DQUvh17zS536W18UCf2ybtRg2Lm35jBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=;
	b=ZyQqs06Se/1X6V2KKtR5O0cv0HOH/yyN7P7wfYbHHV/ivk/us0L7lr1nK2w0q7gJcvYS
	 qOlDg5ieRai4jwrsLShe4wjMfL6xsdwcP+33pjKVZH8uxAp+UInhDTR3mi5nZUn7cHvet
	 oOxVzFv2tIg7YYx+j91AsTH5VtmKn88Xg8HCkcJVIofg4QD7nL6nuR4Tyb2iSeFzK9Fg6
	 KKR2d6yMO1xxcQIV+u2w2u4Ucov6RjrdvrH76qvkvkYK6BexfoX9UnXxB6d5ude5Cq5dj
	 4SoLj24qSiIIDuRe2CGLNvbXBN8D2xImYlcjXGuOdQy+RFhp3FBksAyIJKEmkCipwCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="R/XmzgCs";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E7260A3813
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12E7260A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R/XmzgCs
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb606491faso54457045e9.3
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043381; x=1796648181; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=;
        b=R/XmzgCsc4wAyxX59hEj3LZNNluR5n2s5hJJFgTd3C7d4xfalVu8jnkpLFdq+JxsjB
         oofHzWc066DpmAKPU5ozDnIyal5OmqPlT0Va3TACnI5k4shhe1FJnRI+ogL0GjtaJqwV
         s6d7I8VshsKBm19xfMsTW2pTtJfywN6akLDAQ00FDNPvs/B7iE8E3dhCslGzEpoFiyQW
         OhrozgOzEHF/Z8J1YahaPf6zOewuOdNB9npsPzh4KLM2UBpiVkz40LZXl1W1lsG3wmQ4
         6mN8h1iRaWRLayNcNZ6qLiKg968ee5W94+w2OYKebyabbXf0ESy62hZ0s32KA39PSK4T
         DU8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043381; x=1796648181;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=urrgTOdhrZbA2FGtYgxftgMNBud/Y8/6+LuWZZfe/7k=;
        b=KUuXkJOz5f5AaWERFjvtKzFOLhyAhjLS+tD3JC0ArOH7tAdJHMyi1JkBVsHKOJyHHg
         xHMaZfYLrkQ2EVWaiDb2tufe85w2svA6oUq0nGNM6ODMeguqgxcpQYlCiuYwc9rliSCL
         DlSioke2azEHTmitNOT80il/532L6+rTH0fEErvxd85dMzd15+4HyJ7f3G7UitP7rfXy
         mNSmNr9kyzYgbeMZlBY4P7J07/m4U4Rzi3bFsscW/74UENo7Kk2poB+2zp1pfPSRrXXA
         c8PKMvbsJicBU2Qtk1d4WPFKW85HFWL2va8AJCD8Vky7TEpJpK5+6/E6TL3JEUAOF3z5
         ATRQ==
X-Forwarded-Encrypted: i=1; AL+hErEBQ2oIaU/Memlmu2lw/kbDCQ1T11C+bVlXLUXQR38DEdPxu5qkNotvUPImeisgv8UV7oDkOq/ZvQA3cKFDk+ag@vger.kernel.org
X-Gm-Message-State: APuU4Z8xTldEom3PRCOpd5wxHwz84xr17sG+//XsEminTEe7sYvbDHRi
	Gij6x1NBJtQVUQxcqxXk8FBwHS2SLU1zaVPjaFsLMNhq+I1fEqywE4LpQb0Y/3VMDLs=
X-Gm-Gg: AZFdTZfDL4JGBPlSeJEIMlDCK1ZsNR4BYw7RQ+BhbVHZ+l7W8L50FngrxnoDbu38Tu/
	gSt51pD5Gkh0jYYOXzrbKxNSPHc6dVLUK+YA0izh71y0LWxW2f8x0LlV68P3q66abQk20gpSraD
	KzmiMj5O+4Cth6MnUZHv7nnql7nb+t0qM3zYBF1DdkJN2xJOMwtboK7BbmKDw+7rSOKNEjcTvx5
	5u85DEYQ81oexHtcBxI7QihrnRgmbtPQmjbaQpHXEinygq4G41KBSbeoEG9z23KJ4ySUz8/IeVI
	vECD8xP6k26mOolLJzzyax7rOhQ6GgPoVOQoriY/WULEoky4nV6w8Z2qGasd5uaktMKKcWOLs4E
	d9tJPCw1eVs7iHzToMuBM+60pZe23bHc15+TUV+NDBoLAZK7TlIKaUUa6SFtyMaHfiqvOBh1cCq
	iH8AjbvDaEFedaTAeMnJQTUeKpavm6fo01B+X4QCuqaVsKcZyaknEMNPxtIW1KC1GA9J59SXNLZ
	cLDasCEA14PBsx9niU/sB3Qv6WdEvNDwkAr6f4FxXxgegMpqEwe5gnN/dHjSf8mHZKz7VNr2wO5
	HdBq+yMPTqoXDPyUaKAWxRkiz6L1i0YH
X-Received: by 2002:a05:600c:1548:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bb88814405mr687408385e9.13.1796043381519;
        Mon, 30 Nov 2026 04:56:21 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:21 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:30 +0000
Subject: [PATCH v5 18/19] perf test: cs-etm: Test multiple per-thread
 threads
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-18-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
To: Leo Yan <leo.yan@linux.dev>, Adrian Hunter <adrian.hunter@intel.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>, 
 linux-arm-kernel@lists.infradead.org, coresight@lists.linaro.org, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, linux-doc@vger.kernel.org, 
 James Clark <james.clark@linaro.org>, John Garry <john.garry@linux.dev>
X-Mailer: b4 0.16.0

Launch something that has multiple child threads, attach to it and
make sure that all child threads are present in the samples

This will only work with 1:1 sinks/sources, and looking for TRBE is an
easy way to guarantee this. In theory this could also work for ETR
sinks, but we'd have to attempt to record and skip if that fails, which
would make the test silently skip if the record command started failing
on TRBE too.

Tested-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 .../perf/tests/shell/coresight/per-thread-multi.sh | 76 ++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools/perf/tests/shell/coresight/per-thread-multi.sh
new file mode 100755
index 000000000000..bace76cb6a51
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
@@ -0,0 +1,76 @@
+#!/bin/bash -e
+# CoreSight per-thread multiple threads (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if ! tmpdir=$(mktemp -d /tmp/perf-cs-per-thread-multi-test.XXXXXX); then
+	echo "mktemp failed"
+	exit 1
+fi
+
+cleanup_files()
+{
+	if [[ $parent ]]; then
+		kill -9 $parent
+		wait $parent || true
+	fi
+	if [[ $perf ]]; then
+		kill -9 $perf
+		wait $perf || true
+	fi
+	rm -rf "$tmpdir"
+	trap - EXIT TERM INT
+}
+
+trap cleanup_files EXIT
+trap 'cleanup_files; exit 1' TERM INT
+
+# Multiple --per-thread events are only supported with 1:1 sinks/sources
+if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
+	echo "No TRBE sinks, skipping"
+	exit 2
+fi
+
+# Launch 2 threads to run indefinitely
+nthreads=2
+perf test -w named_threads $nthreads 0 &
+parent=$!
+
+# While parent still exists, wait for the 2 children to spawn
+while kill -0 "$parent" 2>/dev/null; do
+  threads=(/proc/"$parent"/task/*)
+
+  if (( ${#threads[@]} >= $(($nthreads + 1)))); then
+    break
+  fi
+
+  sleep 0.1
+done
+
+echo "Recording..."
+perf record -o "$tmpdir/data" -e cs_etm//u --per-thread -Se -m,128K --pid $parent > /dev/null 2>&1 &
+perf=$!
+
+sleep 1
+
+kill $parent
+wait $parent || true
+unset parent
+wait $perf
+unset perf
+
+echo "Decoding..."
+perf script -i "$tmpdir/data" > "$tmpdir/script" 2>/dev/null
+
+# Check all threads were traced and they have the correct thread name and symbol
+for i in $(seq 1 $nthreads); do
+	if ! grep -q "thread${i} .* named_threads_thread${i}" "$tmpdir/script"; then
+		echo "Error: thread${i} missing" >&2
+		exit 1
+	fi
+done
+
+exit 0

-- 
2.43.0

