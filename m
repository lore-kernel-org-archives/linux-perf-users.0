Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917131;
	b=Fm8jXMAy29tUPEwPiIeeVQhYFojbNJYIdR1G8W/yppguPGTP/qpVJJZbukpJBziYS8dV
	 yX9/Xj6i8qTH2WyUlvQwL/a3IcC8HTk/M2o0dLicIWjrKosJHnEAcxXEUGdICebOt92ep
	 rY0O+0O1H0Hz80TcGlP4sIXb10K5VtKkGLw0AlcdvIoNbWwv6xBv1dzS30hIaQ9nKZ8bN
	 b1yMWMSvUmUm4eqVfJSA0/5qfmmlXySQkwaJ5J1zyiRUVaYGdbUkKINMj3swXLIL585jP
	 QaOaJoAviKHzU/2rvV3tg7Bgi0PS5UIu3+xLB6UWRWNmi9eE2zpG+AYFdDmgNZ9URKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=rCRj+MkDx9tWSEaEU3cHSOBNRvtXovlouJeZ4k+0lVk=;
	b=PeuOk2qw/gkyz3T94Td38Zue0Jry/TU7yTwWt4o4p4Wf4Tlpws/IF9lJIzilxrwvXPpW
	 05X6qiFpeF8ysovURwtm0MpYyUkwpDvD9OBOkGTcvVX63+sJbOaiDR6rq2mKz2b8RYNjR
	 J1KtMdVK+iJNJBWkfbEVR24eccV405F/aANeYc6P6zE3/ioV7wrMyKd7Ck3G3pSw4+MQY
	 Hqjvwe+vGdxHoIRfTmFMrUQ4Si688JyT8fX8TXL6RsZPIoeNmUXSp0QbyZXirEvMzKiYa
	 M2lPHDVau0TctZQ8wt2DMP2hzZslQEFqeNSVkWVgBUQpkYLnNAB59Bc2q3Vyb998B4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oyMEAOGi;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE0D606A68A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE0D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oyMEAOGi
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so555873f8f.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796917129; x=1797521929; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCRj+MkDx9tWSEaEU3cHSOBNRvtXovlouJeZ4k+0lVk=;
        b=oyMEAOGi0GS6cL555z7s2OrS/cXNlYPZpMioimouFzJ/sXkCqgAz6yA3fG80GzXU3V
         /kN5+xmoYuT23aUC2pRlRdOG63fwr/MHtrGpdRyeqUog0+fKBiR1/ONg5W7GqylJK7rU
         TomK9owVSF5W+b+Nk/ridS1Yd+h8BAkyPmwNP0mdMmw9xh7qWK2LU9OYXezcPEBH+P4Z
         p78YJBMEISUyffSzWJltGFy5NdcmxQbtuqz09s1XAl0LyBJrRNJ2RSMFZvfukfJu695+
         mH3EEkv2PRWo08imgyDHeYHa9gbH8XIqplYTv6WIjERk4RBqQRDbjFZq9zhjLIoqXGu3
         X/cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917129; x=1797521929;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCRj+MkDx9tWSEaEU3cHSOBNRvtXovlouJeZ4k+0lVk=;
        b=srLGD61QJ+MPJFNGu42vwx3DrhA8HjDwU/wk79S/7eQ25ZENnJQqqRlVnTntjcI5yy
         s+/FHMxffuKxrfP259Q6IQArcKcjiV0UcNJ5ussir8LlmRzEOxv+yXP2OiTc8YcaQ88Z
         /GPjOXZObfLUe3Rfq5WAI1k9G8pI+IZcdLNTqSM414LlMDBcvcv3UQ8+lMfu3jhDegLl
         6tcx6gWDoHhf8lvPzHYw4VIqwoiuXniJF7J4XkbuHFCmFuHEVQp9VvTy0UAjYDo/i/7B
         QxSQAVoSGPocVMuit8I3h+JtZdc7OQNc0Wd0u6cuji1/iTkTDHGB2PTC5vo7T5cjNn1J
         W74Q==
X-Gm-Message-State: AB4q+uGCGQCU6PW4v16JizuXECZrOWHAas5wFoW5yyv4cLpLKADpQEDu
	6pwza2FoqFwWriIrVX2wkg7SlfMplXNi02Sg9XYxplAmS02FyH4HpNPmoX20cvxNVFE=
X-Gm-Gg: AZFdTZcBYz5MU4qGNza1r8J2GWWao5bwXfL6XXjg0L5ibSVV6IbQ8vbFfad0H0zZO0t
	sUqL0Sxf8A6BnUwjNMA4bVv3vqyM0Htvy+SxBRzaGXlsR782TOn+wV9yVofTO0nwJ+0vf9neSWc
	X0MW8EBqWrXcxplEjXQ+pSK4tg5APLOD9dcsib+djocF4CCNEbEmwN6cLyNeNHn/QKdn7igKswR
	7zHzvp9ulFf84HJUs1xFySe9rUzMId0y5jwa6spglcnlHb5dAGcvXzRxgYrBbGq5A+MFxBD9g7t
	TqIghxNb6cGCcHuyBFnHUPsZanlpan4Go8cmkcs+6RaZPF2X+UjX0MqFV1LKpneriLiLxxCK6jZ
	3ftZZW79Xp0MAWdZtPzcgfn6zUWeAPp6OlrFtmPbVuz0IWmMt6kDEikbWF3ygh4kfWruiC8O46Q
	SUn13l8ufvG8z+Ggdl5BTBVOen0uKmAXRsU1RtzcrXQkCS/37JpdV6ZLoT2MuQ4dRMWT5ee5Hjc
	sDV0MM65sg51jWsaFWPKc1Va3ShwyriqJ9RSvKA0LY6DvBI8qEXrzp8hRQC2fKnmO2USGmWxBNt
	S/6qEE0TCNgyTiyW1za8Evqe5uEUnoId
X-Received: by 2002:a05:6000:613:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4e04737d6a5mr10712887f8f.11.1796917129092;
        Thu, 10 Dec 2026 07:38:49 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm14372511f8f.5.2026.12.10.07.38.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:38:48 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 15:38:30 +0000
Subject: [PATCH 01/13] perf vendor events arm64: Add correct Neoverse V3
 MIDR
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
Message-Id: <20261210-james-perf-c1-events-v1-1-cd73d5864fa1@linaro.org>
References: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
In-Reply-To: <20261210-james-perf-c1-events-v1-0-cd73d5864fa1@linaro.org>
To: Leo Yan <leo.yan@arm.com>, John Garry <john.garry@linux.dev>, 
 Mike Leach <mike.leach@arm.com>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0

Originally the telemetry repo defined V3 as 0xd83, but that is the part
number for Neoverse V3AE. That was later fixed in that repo in commit
58986297938e ("Update CPU JSON files to version 6687b72").

Add V3 with its correct 0xd84 ID, but also leave the old V3AE in place.
V3AE events are pretty similar to V3 and we'll update them to the new
ones in the next commit anyway.

Fixes: 66e99fd5a1a6 ("perf vendor events arm64: Add V3 events/metrics")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/pmu-events/arch/arm64/mapfile.csv | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/pmu-events/arch/arm64/mapfile.csv b/tools/perf/pmu-events/arch/arm64/mapfile.csv
index 7f0eaa702048..5c068e3aafc9 100644
--- a/tools/perf/pmu-events/arch/arm64/mapfile.csv
+++ b/tools/perf/pmu-events/arch/arm64/mapfile.csv
@@ -37,6 +37,7 @@
 0x00000000410fd490,v1,arm/neoverse-n2-v2,core
 0x00000000410fd4f0,v1,arm/neoverse-n2-v2,core
 0x00000000410fd830,v1,arm/neoverse-v3,core
+0x00000000410fd840,v1,arm/neoverse-v3,core
 0x00000000410fd8e0,v1,arm/neoverse-n3,core
 0x00000000420f5160,v1,cavium/thunderx2,core
 0x00000000430f0af0,v1,cavium/thunderx2,core

-- 
2.43.0

