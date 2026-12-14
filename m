Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260533;
	b=ffpL4dAlVSut7aFwaWyH1hG9AkgjyDvE/Ix8QmJkAw4ONH4o4MJRxVNQd4U2gngoF5Ax
	 c9ZoxebFStjJE0sODv3BlvT5H0uQctQ1mCm6YUG6BkSeCHJxsT0NkQVIRXGvp0Ho+kNIG
	 l1zpNs/DbGF0Cn7TuiZOw8HnlffGi5pv4SO45TB/XqjVXhWcmdvTw06fcfST9NARKqY0s
	 GrniR1rwEO1XrS35N+fnp/5SYop8iZQhzwu4Sm7NIFNNrdIiEs0RuUA0PP7IwW7C1GYfT
	 Ssn4QUkT0pp8V1PHlEZFEARlbPX6ESWsWsI4SbvgntmZlbSOaPudPkPv4T8duaj5KYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
	b=NoiuUDGaY+vEa7rCVejCMIPzm+LkYjDm6kqoA2Y54HOkgPzOhCY06iBh6YGnRhIKukHq
	 PupfgKn37gKcZMWRSGQbb+agWmkEK2UIWVYcXdWvsrBcDaZijK10izhdM6UA9g4Q4yc95
	 hc3T/bxHCWHl4O2OOUcDTRuVDJU7b3DgE7SfSdR+aG+JPcCn5r+kTQelfvLyqzTnlKXrK
	 7Ur1CSz9BdJEPmMj7w4yLZCxx4m6VL6xPiXwfvHqIBKaud2RvaNWPZk+G+/ocS7h0yIv7
	 Zf/Z3t/ABLZcFMyUV1C/nP8A1fLrchH8HK57Dl9/ARFHmoWSNee4q8CG9UNHtwspEgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F37gAC8v;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A1760A2631
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A1760A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F37gAC8v
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so29814545e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260531; x=1797865331; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
        b=F37gAC8vPE1NCb+Xlnl/olfiMAWBXvtQC30t41wOVVMMn81oxT8dKxdV4vBe+snChx
         d/9NqMAX2VogsEe2YIY26gLTseyObe/v0T1hUtEUr444OpWv3+FdXdh5U/gY1EvSsQ98
         pGO8xswiCVnKYAJeTckkbvYAydvtMHoRxhCKUi8aXbbadvbtFwKiARrT3Sd8ql+88GEz
         RpQ7gX7fgzjbXQq4GNMNjGzJStkZ2bSBCcQIMy5P47Lbab7pxyOjLDApiglJGxHGFjPi
         B2wTcqIFmAqxMu8Vq/vmRL8NAiGODyfssnIe7qObNXRFmE7WZ6eG7lYWvPvuWKUSKCxM
         paSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260531; x=1797865331;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
        b=Bh5NquKS3cx9JWIpd6IqnDHkWUaUoVDdypKviqZFvplY+wOCubDYrB1F/SLrJyDbr+
         WWpzNTzjdWSLmLaM6G9u+Kl+N/7wy47QX6iX7EkgAkyknz46xi4W2QbH9F5bP7B4iBjK
         IYovpUPuz0t9j8dI0vXEJPx8vlTqiyu8FgNhtqy0KocdValwvwlpN1FUOJa49GVJNZb1
         zN32brG4XHBase+EBqjEVT3rE9ibR8TFCbFENgxc9S3k7vdhcztP7ny2Mu5kcRAfdrhQ
         3Jkgu5/bjPn0VeNkRXwXQcI6YBreIU05Ao9OAAPCHQj+Zt/ufe3Yg/FEYWvwI1TJpqMr
         kmqw==
X-Gm-Message-State: APuU4Z8wif13eydT/kDntetpkBTfNLypWxj+OIomu7cnUeDUUz0Sn0dp
	wX/zEThc5Q6aOdUNlZMgxVkCUyMB8wOqqo1SmTRxKHi4r11EGeVX3lktQDihrKvEs2W6BqoBeBc
	45Hck
X-Gm-Gg: AZFdTZd7N2LZVII2WSzmistalG3nV0g/hJcQ9KEJFl/1e6316tHMZTRs7KxbWHSpDRS
	RJJoCoNJde+pJe8IjgWcz/iuQiW0MnPoFRSfCOYXJNSib8aD+3waXa3qmzPr8m3n/Kp3ggcUXOs
	+ACLlAITy5BsxpFQTDWVh0P4Pkgr3JU2/cn24PeTvfFf2pjSYsIZHNQe/XBH2IjsqCI4xeNm3yb
	m2mR0e+2LtXn67ueoZzgPCwUeVrNmP5JPuos6fJ6zRZuLvrE+kI3vKa5dyQtYsZBafTwe8gtuMX
	BQpbxWu/hjRqiIvc2UCW7cuBDBP1zYp7vpcruUJnoyn6hv/rEkd4lr0uh7czOvcHas8pySB/T2c
	mbMoth5hhBsVVlCfSuFrBVD8uMCFx7ZyA8t2QHrP2rEzIfUvE8YoOQubsEgP4MkVHdKk/KAsIPJ
	vR4NtRGrO68WbdHgZHNmmG86fIYMopNdlygo2JQkRlnyJRiwAyU5CH+x7HoGwxIj5KU6sAPHK0b
	0fhg7xDGD+UZ23XrccfOkya0Tu1QH4xIDh61f6lyN0Gi6rmYWodULU0SYK26FsKivHCdNEr66sP
	buKPmFEeW2jyf9rg24MemumCGJ00pdY4
X-Received: by 2002:a05:600c:a46:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd834864cdmr49610095e9.29.1797260531110;
        Mon, 14 Dec 2026 07:02:11 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:10 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:12 +0000
Subject: [PATCH v3 07/36] perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP on
 arm64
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
Message-Id: <20261214-james-coresight-jit-v3-7-ded477841da5@linaro.org>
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

CLOCK_MONOTONIC can't be correlated with timestamps in trace, so to
allow the JVMTI agent to be used with SPE and Coresight, use CNTVCT_EL0
when JITDUMP_USE_ARCH_TIMESTAMP is set.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/jvmti/jvmti_agent.c       | 5 +++++
 tools/perf/tests/workloads/jitdump.c | 7 ++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/tools/perf/jvmti/jvmti_agent.c b/tools/perf/jvmti/jvmti_agent.c
index 526dcaf9f079..674eed455586 100644
--- a/tools/perf/jvmti/jvmti_agent.c
+++ b/tools/perf/jvmti/jvmti_agent.c
@@ -96,6 +96,11 @@ get_arch_timestamp(void)
 	asm volatile("rdtsc" : "=a" (low), "=d" (high));
 
 	return low | ((uint64_t)high) << 32;
+#elif defined(__aarch64__)
+	uint64_t val;
+
+	asm volatile("mrs %0, cntvct_el0" : "=r" (val));
+	return val;
 #else
 	return 0;
 #endif
diff --git a/tools/perf/tests/workloads/jitdump.c b/tools/perf/tests/workloads/jitdump.c
index 01cbbbd564e8..8422b66ee600 100644
--- a/tools/perf/tests/workloads/jitdump.c
+++ b/tools/perf/tests/workloads/jitdump.c
@@ -34,6 +34,11 @@ static inline uint64_t get_timestamp(void)
 	asm volatile("rdtsc" : "=a"(low), "=d"(high));
 
 	return low | ((uint64_t)high) << 32;
+#elif defined(__aarch64__)
+	uint64_t val;
+
+	asm volatile("mrs %0, cntvct_el0" : "=r" (val));
+	return val;
 #else
 	struct timespec ts;
 	int ret;
@@ -55,7 +60,7 @@ static FILE *open_jitdump(void)
 		.pid = getpid(),
 		.timestamp = get_timestamp(),
 		.flags =
-#if defined(__x86_64__) || defined(__i386__)
+#if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__)
 			JITDUMP_FLAGS_ARCH_TIMESTAMP,
 #else
 			0,

-- 
2.43.0

