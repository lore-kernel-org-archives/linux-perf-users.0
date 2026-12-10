Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919964;
	b=TqTR295gASw2fkJmviOm+1AqgRgk7+trOL4aUfeM8yNE5L8znURjv0w7GdudNKVym0RI
	 2fqRjq4jdFUQSWegtlcUs0QAHJaMAJAL+lsQbp3bXNcQA8oZkAPcjSL574aBnfvAObXCN
	 HvMC92LPHWB9uklziYzsN1LW4RFMDy17c2N+DwXeyyNBrcE6UU5QfSB0XAkyMdjwSAD9d
	 XspLAM1aYLsyhsBr0gi17w0T2zcIBbFH4lhT9sgEwNSjDqrOyy8dDRKrVFr42TWzKFFXR
	 ktIQHx5Whzn3eoje/YLDh9rE7s6loHOsIHf9z81oCLa8rroaSAntT3L6DoLuhWz5xeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
	b=2D9Wcsf8ZUCIs7NsUEG79l4Wwa4b938stA9VSwGrKMTqjCWDAMRVueK87B08oQrsEsWU
	 xPvDwypaLW+ycNFKmG6pztIJdRQr65yl6miwcLh3flcS7dk0cBp2qL0eP+6F0wzVnXHgw
	 VigX07j6hKaw/MuGojLNyf/YYuBhLwuDjnfPfX0i8E2C2tzPDOXozjaCLhFrTM9sIRuaj
	 cA8fFiFSAE4XmMG5684u86OWZMDYtMo7mzTBjOCusebJBBS4OEi9Yvot7QpXRNoEPKDUx
	 Ny/HY2KUEYkJ8kVBkHyH/Usnp3DCzeqibKgH8S55dMHe8nTqyzgcczgRaHwd9BqkCUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="FvsO/bwQ";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74528606A6BC
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74528606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FvsO/bwQ
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so8627685e9.3
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919963; x=1797524763; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
        b=FvsO/bwQLMqmAomtD48jsPMCwmh7hYzvvdRWLIEWljdr89ZW+MDMwBlZ5UvDLICpAd
         AcXP54d2t5gdtTyIhVB6PDd5NjP7x2da/8xK/z8DNjyT3iypDPHmsCDfv0ZB8WqqHzLH
         koi0kaQbkyJ9yVzoooFvlAvCdqQvHjMqsXh60CbR4/1RB9drlvt34EnTZy8nYe/oM9zk
         Lmj3SPCF4BBi1SVe+Ffv/PAlZyir1TYUYEU8JfNppmo5p+N5UzH8BotGOhsJsJz3ERUo
         x5qrEr5wU0tOoDMh9tF+Bk/54u9zxgOteqdHkhe+0MT46xJmf1bQfHtNKDfIO4E29EUO
         uJ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919963; x=1797524763;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoY49G9OBW2Ss+uxh9zKm04Sv5cGEWU0IEPT/pkp6FA=;
        b=kRk9clnInl6H1nyIjObYAxAxKBpKEu3m8VwYMVsT/y663oCAdGgmjIWKyUd854+wkS
         3yLYnlJDa/ixH7eYy/KT/+C/z2bQwpoSsOvbRZDsJcvC+Y4rpOXC9VjQTgGV08ThAEXK
         qOH7nuy25kXhp6eirK/3JCjmISs0NfSTs1Ojmu7ctVGBFfQogYVWe/prRN3p/EoZQCrY
         AYyeSTfkIz92VnlvNbjzusJw5eSAYlw6Ncf6I6fVhlhOz80+RBiJ4MgwJ0JY+WKsAozi
         uGLOaYE+kjeDdJb17jyITlU7SsGwys374VVHAMhDSLVmDrAeHIWKHTGppyEpEtNseMJB
         uKKw==
X-Gm-Message-State: APuU4Z+JgBkRM4ktiIL/oxD587RNHKgAxl2s5h9bTww1oo2+eHjNBAog
	CQwuPmTUSdT//mcKn5X/wuXTiNxxONsvJanz8hoAy7Cq5iR0Gx/MVK2ezUTGUU84yvA=
X-Gm-Gg: AZFdTZdUpyFG4W+Z8XX+WgEdVQYya7JQq2rL7gZZumbc7BztajWS8rRq7t+JYAmdtDu
	s1tztjOggBnaGiPvq0U4f4BFtBMX6r5YoXbq4/sY7bs8KHu3VifN6GSsr+T1HWr4jbef/E9joXb
	7HFsVKFiV3T/lTp5rbpwsyTRJIcdralrSasVD65fwbK6L0g2nVnPX2wCfWimsiUJeUa6p248olD
	F0T22Zdvtqb/0RErJdbY/Yo6SqMC0ZzntVvuy0lJP72V3xpXBwhls4xTjMTXhG8X+mowxS4V+95
	y8NysF9qVuheE/zw1YbIFvOwNx7ib+43A9vsvqeojMHpognQGkGuAACp7wA+1hnh00vEP7rapUe
	CKNc97QQc92HYNJSJp7DAM9F10DL6fb5bkdNMIvpVTBkVkjlze4hGwsHHfypQQI3IHrgG/qRlhP
	nA2HDx1pHMDpnMkrH9/pN5qsFwoxR9xSDpwMRQ5Ti6suZZZQ1V0ScNI72tjImeZ5wl3bmwfa6xR
	7UbFo+Ivxjb0VNWhi1HQvhuKGOzjj+9VRIeDqLjOy9eLH+CsHfAeRKnTckDhaJ/bqoTQfAHAutx
	g5seqENtdscizbFrk+8IqpkNRdv4ihTx18jzjdh2DxzSEN9QQOd7Gg==
X-Received: by 2002:a05:600c:628b:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc0ed52c97mr122247505e9.32.1796919962987;
        Thu, 10 Dec 2026 08:26:02 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:02 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:27 +0000
Subject: [PATCH v2 07/35] perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP on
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
Message-Id: <20261210-james-coresight-jit-v2-7-981dc795deb0@linaro.org>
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

