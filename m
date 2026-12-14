Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260535;
	b=gc7tzq0QeeNyUfnxTwG9t0Mh1TA3cb+WbJDR9Wo6R/PD17w99JNB02iZLl820c4bJdWq
	 PHE+TCLg+fub42/XX8RIZpk4B+jWzQbVY7SbWSGzKJz0XiA5FJBSqrEHsxRlkZycIsVKl
	 XK9t5vAEm5sw6nLp7ERIKHDHIRbdDr25LjDMV4QbLL3ZfBxtFidpFrNYASrBT+8zl1faU
	 2Pfhszh+B58uCXxbbolwp9CpQ9mMtqC3VYB4sjfWwXzFlG16GQ3uAqIZgGWEGXOtWJ4Aj
	 BrVF84eFjmKywn2zZWVAvM+/o0sgBSB7d0DYTgDPLQ9a0G1/1/3hWoLqmjFt2/BmNJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=yMgmVJoRwGI79F6K3p0rjhHuzlIjK2GxA8Su4braNYY=;
	b=u8FZEGxrRueN4ax3FbVJdBlsDzRd4mQ2tH43AwaFafJZ6hZWYyHVu0dbOx8vh8pXAMOR
	 59ojsK/xNgqwIYvfBFqZ3WcYNoSQmAWYpIaFHWdYVTD6WhYLD7ftwMzMoSuOJpMuKC5ND
	 BS0DgUjVyscCv8F7/RxsuKIyb8YjQ4MRuKwd0ANfIwJCr0poRPgJ73GQpLrHSZtdX3vsn
	 HjDYnX8Am/JGY7tH45W6a6tAR1mIHZZ1mynPTvk5VIm7iL0UWkjC9JUsnhOV4ONb5J2z+
	 e3k/qnbexguq/4nzlFKcODWHF5gL8WtRohms/B3W4gVIYoLR3a3EdJEiBbgu3fU3whw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X+2u3SPz;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D62FE60A2615
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D62FE60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X+2u3SPz
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd81927addso9808115e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260533; x=1797865333; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMgmVJoRwGI79F6K3p0rjhHuzlIjK2GxA8Su4braNYY=;
        b=X+2u3SPzTwQ1tiM56f2YtV21IhiUxeTbnz7xsKb0RmYyafXg750q5i9AmGsCb65+nD
         b9Kek7Vth1TAKCLekL7iokRpmbeZmKjlXvNGg8bGKy1E6XglmpTmU4Uc7ixlXVXjlkG4
         yEVaX6mJ5AOjCB13gBXQTKyLZ88i3w02nvs7MN5y6w49emzWlw42uHkkIUmvCH2GdFKo
         /L7biiakWoMpmyHG9ko6B0y74wi9MfVxTEAgDEqPtS2+5iPy0H0yusArbxi+JSgbLrlI
         O6zrYa3bQR1XlkboUM1mEv3okqcR42yoUgIOgpHKoR2YROBrXtSRuqomkaz30961pmqh
         2LCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260533; x=1797865333;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yMgmVJoRwGI79F6K3p0rjhHuzlIjK2GxA8Su4braNYY=;
        b=19YziKCgZ2rwN2AeAX0AENNDjmaFfCfapS+8OVFEdD3ecfS+uyHlbun2iMysVuBV1w
         JqN6ptHLtZQKxA9eXOf4OvMz4BVFaxSMJH/5dgCFl4Nl0irT1hKJWbPKpvkNtpSHw4T6
         zaQ1ExTxAjphE7qUz2Bj1/Xz93hgGpmh9muh60gRrBHhwoHd2A9J2ngKaeEFfPGKIrB4
         vmNTqadPDi0qDMU/JhD/si5rx9QWK6rilOrdg5P4p1/v0LRYHt8uXiZIM+J6RmQjdWaR
         zci7vBPhZw0u/kInk0Kq1gaQzEBP0/2D2oeGXFYISwgNnmCF27Is5Ndk4UsMIaGHnDHU
         q+Bg==
X-Gm-Message-State: APuU4Z+wo+5HprRx4SL8iPaBTcD+GCX3qApXe6wJN9uRCJTqnTU3gY95
	Rw+DdGUM//yGxLIB1j4+tiDOJni+dEXeXT1GqMbeto4vfvPL05ohR3jQCw7P9YkUOM1N05WQ4HW
	RNVC4
X-Gm-Gg: AZFdTZdM+TN+gZe2181V2TQUm5XfC0AuJT+2WtXNWsFwzMUbYmL/V5MGxjBcBEtlngO
	uwaRR29uBYLc4+FMOtFmS36EypSdBMeah/kihtOBP0nsyxG6zQ65hp2YzTpLRfLz9crs+8zfdHx
	vaqiz7eE2444qIjx2QptKdjl9rt9PLWmAYN/OSrCZ70MmZPq5wioAWcF55FaDZFVRT6/aoPPXF4
	O4N94KsUEx0x72ZrF8FydBo/EWX9sc4Im7anHGRz3W/Wgt4E6znAXdRlIU+dvVmHuSmRSCT84GE
	/jhJ3wAAZsqcHHnxuxUkwbf1F+pUEP2rcSVAr5daxIIdrddLDN8k7eMQZqTvCkSIv70OZhyAQ8z
	C6oVlDYuHScHBTOyeMAnoD5+IF6zG5dFMSvgC6U25UFDVQYF21awdVLR0rwl/QYoPsQDe10VEpK
	/2SgMmhXQ1ZnjUVdzVfdDuLqPHUT7YGzjp+02SIOFPzQC7pjlsOU0YiQUqIwE4HurAQarmdSxly
	RV5sSsCdd/MVbEhvpTu7a/rspG157OBEBVoInDOHSxAG05jXHAHFx9i37awAsG/v5XpRUypU+p7
	hGOGlFIePDAwmlf/vTy0v/gfligx0uXS
X-Received: by 2002:a05:600c:3e0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bc34d3da67mr128374925e9.7.1797260533184;
        Mon, 14 Dec 2026 07:02:13 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:12 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:14 +0000
Subject: [PATCH v3 09/36] perf cs-etm: arm-spe: Use arch timestamp in HW
 tracers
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
Message-Id: <20261214-james-coresight-jit-v3-9-ded477841da5@linaro.org>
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

To allow the JIT dump records to be correlated with the HW timestamp in
trace, set JITDUMP_USE_ARCH_TIMESTAMP.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c    | 8 ++++++++
 tools/perf/arch/arm64/util/arm-spe.c | 6 ++++++
 2 files changed, 14 insertions(+)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 84a5d7392a5f..d061173e581c 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -909,6 +909,14 @@ struct auxtrace_record *cs_etm_record_init(int *err)
 		goto out;
 	}
 
+#if defined(__aarch64__)
+	/* The JVMTI agent only supports arch timestamps on arm64 */
+	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
+		*err = -errno;
+		return NULL;
+	}
+#endif
+
 	ptr = zalloc(sizeof(struct cs_etm_recording));
 	if (!ptr) {
 		*err = -ENOMEM;
diff --git a/tools/perf/arch/arm64/util/arm-spe.c b/tools/perf/arch/arm64/util/arm-spe.c
index 8d6a2bde2892..186e0d3c7f7b 100644
--- a/tools/perf/arch/arm64/util/arm-spe.c
+++ b/tools/perf/arch/arm64/util/arm-spe.c
@@ -11,6 +11,7 @@
 #include <linux/string.h>
 #include <linux/zalloc.h>
 #include <errno.h>
+#include <stdlib.h>
 #include <time.h>
 
 #include "../../../util/cpumap.h"
@@ -521,6 +522,11 @@ struct auxtrace_record *arm_spe_recording_init(int *err,
 		return NULL;
 	}
 
+	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
+		*err = -errno;
+		return NULL;
+	}
+
 	sper = zalloc(sizeof(struct arm_spe_recording));
 	if (!sper) {
 		*err = -ENOMEM;

-- 
2.43.0

