Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919995;
	b=gQMkLLcndh03Ed14K4KNyRgrNC4BQ0QgROBJHJXyJt6N0w2bPRKUKSwzs6pIK/LcPBki
	 b0GLAD4zKTovH+kt+xN2QGK3jYxNmdQRde8A2XFLfzZJOOhffo3q4Kk4/g00atsbsVYmh
	 ZPbc0f8UbnIXl74xwj14L4oNzR3WTH6Phjap1d7IM4lrOL9w/BF2veLdiNieB1wA19EnY
	 7D1bjuAZdaQHy9djFfhhqO0syWdFxf/CkFxmi2I0lrH4j0PKhU4/2ZATqWI8X+GF++Ljx
	 SwsiC7h1px6rrgHw4y+czKMOGiJ7Zg6Hf+DNbRpQ39cQ+/c9acKCB4nD47V94kBLmPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=FB+QoyUNCGTcWdS358OlVYLl13hqA/diH5QPwbpvnw0=;
	b=JkAA31RLQOq+5Xs9wyYOhaAAuRSHhbviONcHzej7hsMri+O4anDXE8gmquWbAgQuqa52
	 v9AotQd9tXH+MbBDpkSFazkHvvvi2IynU66FJTJio+O8V2CrQn285lg9YgEbCzgEHu0RN
	 Gi5n90rsZT6gcYHJxvJJKsu2TIm8HjHvjWhKIcSDXBAfRTveD6hZHzPO/e5zjZ6CmK3HH
	 yJ7A1fxXbHj2ToYWcBQlP7QwqWQDwMLmdGpRgDmVWyT9/yOaUOJvmFcw8gluJToF+mrd9
	 KtW51WI1kvKignABRK4Mq1737imiBm1tm1s2xACriiKGMAZHLgu9J/P8rc7siGi9ABw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LAY8Gp64;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B261606A698
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B261606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LAY8Gp64
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso16798005e9.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919993; x=1797524793; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FB+QoyUNCGTcWdS358OlVYLl13hqA/diH5QPwbpvnw0=;
        b=LAY8Gp64ezyp12nwHLGouFj6DXeCpi34cczk/Y19rqzHwwObLcXKGdBYcbAOksSHc1
         XNX3Rj1jmQBNl3TxrMx0fD+w1mprifEnde9G1ior5UzxfbjWA1Ca/Mmf+9hkNCXjWpvV
         d2+8Z1Zho89Z4NIcyc8OfNMxqyEYiyxWU+msmXWWSG5Mf3yYF+IpO+e47DwyrS+AIFuO
         aRF7RGjPXrBUS0JhBRHIFGA4UYTkRdP3oz48ZCVM/DHfv5nz8lbtWMcBnd4bv8nuiE5m
         6//RFCuAXmx/m7sunNy+NQp45C1AV/EkvD3khKFedJDUn+QZ6NYOLr5p5jQOOCDv7Zxd
         vtRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919993; x=1797524793;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FB+QoyUNCGTcWdS358OlVYLl13hqA/diH5QPwbpvnw0=;
        b=D/jEDjWaxMp/HwBJNu6vU1p9YKM4WW1EC+ih3029tNe+Z0mkMFEJ2Xl3CHZLQxctTZ
         7vWZ0THk/GnRwZp2juAka/r6srwxZ+zeO2IuS5EQrPhO6/SkRoQUQowAxXKJ0Wi86/r7
         inowNImsjQFzgfFSm6TKGjg8JJxMubYyrroXNM8OwMdklJJeqRf7SD3ICclcWeq2xZ1I
         8vCU5veZMrAFdul0FO2auIOMbvG3kYdccjeyYfP2cFhz6muVwkKz+eC4DLznivJAkuN6
         B3s5CvOVAXmKkj5DJxAGsM+bAGIAsjKKa65zzejF51PHa3FqXEM+oJJYWGS3Df17RctM
         5gbA==
X-Gm-Message-State: APuU4Z/JyVbaB3rioR6tQY/ei2UL6k6H39VfO33C5ATbeVFZfomm+pVp
	MIdy4gg+Ir5lEe2tfYPamqQtRhWg0wlOu76qLp5CJ7ZQcrFPvQELYVI/5ugpUOYPvpw=
X-Gm-Gg: AZFdTZeADqD7AV+MDiR1X5Z8++yxpkIcGQv5NyIDVsb2WfwR07kxfAga0ZTrbuoIP0o
	Gw4JYo/8l9anosg7bxXtqGZVbX9HuEfWFp93YDZOyEGs/WH2h0qcWxJUX9Mw6+qXjiWGemPRp0e
	QNFIJiix8QvWZxYoNlGpJEIhV0hWlEnoVsqgM3Hhb+UgbnNdaVn45SjRaDepdg2KeNgF3vr47DZ
	+2HfQdTFT7CIK8A8OIM/jETZnj9P2dqibujNGKsz6ZL539L+gUARDqthKNHEf6VoHqU/2Ft4GTu
	1jx0zFlrt4UU7rPPU2GHZU8ZiNZqxK2FuJpuDzuf/zvHUIQcYxyNfeDSD+j+zxiZW9NpMiE1V/5
	a7trRPEBb9BLPtv9hWSAbezRBg7z6oC7Ptr8HmI2YArvfOyxOyWOQgocNgmWVPjc8QgqjOGmO27
	qc5N4Z5qWo8aseTisiKlnrcBHRpEj/gzpq/Wn16pNM6hRg2c71msL0nY/kCUi3JUfHwLg02+HIk
	Mgxa0cgXVIjLqKuuyZfCBNeu5kmo/b85BLTCNcRk7eQ4U00W/ecvwwhT8k2TsXzbNuEHkvvMDhz
	ag3Akfe7BzheRkl733XWihLjMcYi60qk
X-Received: by 2002:a05:600c:1d1e:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bc0ed52b44mr122916455e9.24.1796919993486;
        Thu, 10 Dec 2026 08:26:33 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:33 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:53 +0000
Subject: [PATCH v2 33/35] perf test cs-etm: Test decoding of kernel modules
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
Message-Id: <20261210-james-coresight-jit-v2-33-981dc795deb0@linaro.org>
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

If kernel symbols are available, test that recording the kernel results
in etm4_enable* and etm4_disable* symbols. Use these symbols because
they will always be present when using trace.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/tests/shell/coresight/kernel_module.sh | 59 +++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/tools/perf/tests/shell/coresight/kernel_module.sh b/tools/perf/tests/shell/coresight/kernel_module.sh
new file mode 100755
index 000000000000..eb767bb13be0
--- /dev/null
+++ b/tools/perf/tests/shell/coresight/kernel_module.sh
@@ -0,0 +1,59 @@
+#!/bin/bash -e
+# CoreSight kernel module decode (exclusive)
+
+# SPDX-License-Identifier: GPL-2.0
+
+# If CoreSight is not available, skip the test
+perf list pmu | grep -q cs_etm || exit 2
+
+if [ "$(id -u)" != 0 ]; then
+	# Requires root for kernel trace and symbols
+	echo "[Skip] No root permission"
+	exit 2
+fi
+
+if [ ! -r /proc/kcore ]; then
+	echo "[Skip] /proc/kcore is not available"
+	exit 2
+fi
+
+if ! perf probe --dry-run --module coresight_etm4x \
+	--add etm4_enable_trace_unit > /dev/null 2>&1 &&
+   ! perf probe --dry-run --add etm4_enable_trace_unit > /dev/null 2>&1; then
+	echo "[Skip] Kernel debug symbols for Coresight aren't available"
+	exit 2
+fi
+
+tmpdir=$(mktemp -d /tmp/__perf_test.coresight_kernel_module.XXXXX)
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
+if ! perf record --kcore -o "$tmpdir/data" -e cs_etm//k -- true > /dev/null 2>&1; then
+	echo "[Fail] Failed to record kernel ETM trace"
+	cleanup
+	exit 1
+fi
+
+perf script -i "$tmpdir/data" --itrace=b -F ip,sym \
+	> "$tmpdir/script" 2>/dev/null
+
+# enable_* and disable_* functions always run so check they were decoded
+for symbol in etm4_enable etm4_disable; do
+	if ! grep -q "$symbol" "$tmpdir/script"; then
+		echo "No branches decoded in $symbol"
+		cleanup
+		exit 1
+	fi
+done
+
+cleanup
+exit 0

-- 
2.43.0

