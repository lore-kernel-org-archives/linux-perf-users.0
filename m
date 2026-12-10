Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917138;
	b=5eyoY1jMe0VyfdME/thnn3JDAtUWGd2wR/9fcXfwyBjOjd1HFSav9ZBQktI9PwiDs9+3
	 DpcKpBfkboTyPKmE/u+tlamZwSvL+IT7hYtlkihI8Vg5HZJMD+YOoF+XLTJV0IRT47ODg
	 vrKDWs9dZ3PP9LZSMfmDLNzS1em/f1CX6gJi0fslPSkpcpO2VAIYVvG6N6/XygsQCC53N
	 BpJ/NNJRUCdtksK8p0R7ANwR81W9OKWVhrlMwpRp+FClgdeaR3Xem7xsBpjgK/FkJY2qV
	 eDSAbb0ydYfRAMGstaiufEDxjdfp/3jqwOJvTEtQUsw0tfRnkciDoLP1ZwLsyugz9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=WNygfbdDQNwiXyYrY8tY39tQzwaMON1duvrZ6GMq7C0=;
	b=Drb6mQb6S/T4u/5dOb0BUd1aHNlFvD/c3IXDrEjbO2NIRiD/7hoS4zHNQ80dm7igYOfP
	 niQ8LrbSMO74Q155/cL4T8+ycSryZgYXMxh4J3shbs+MO2DnQNgj6ehIizyIzXPkIjR4r
	 VnjAOn6d68Ckb8YjCnt8wh8oN1JtNQl3+SnojlAEIG92UHMGNojngsK9UyZZ+VnVzXduf
	 AlIDu+RLU5ZR9w+2TRJAAusSiD7GEfFtfHkV9/fNRltqoPYBsdDf/WOboJPuzjdd1i6QC
	 JINqoAZ2WRyX5WAxOWB4FTW/bzHvnNlcWBKG33OTqGEZe3zC5Hfz9eG6VTjRaFTOHjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YcZbhhv4;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691C460A2629
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 691C460A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YcZbhhv4
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1322665f8f.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796917137; x=1797521937; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNygfbdDQNwiXyYrY8tY39tQzwaMON1duvrZ6GMq7C0=;
        b=YcZbhhv46iPWVhEACAc341kgTyv+d0nPM02odcIBCZvgUVRwYaFGKVF9/D+apC1r+2
         vdWthIDHeG6k4Wa1BvMDvgKTjXNfeAPQ3k+1IdWb0cGVZ5TYIRuKOSkL7BNvX40dx8xL
         pq2K661KMb5Nkei+BuGcZ+vmMKYyNCsEip1rIC1WNhm4UVDvgOOKjarWqaNHlSUiyV/2
         eefQR+6lBOSe3znisCZ+NWc+A0YxUN2a5PqSWk7L93pIhl5hsLptHjOnenxXabEOlMTO
         29JnOZ5bdorpopO0y8c+8Z066JlNCnXRvJwYlxISfc+9Ciwqt6yx5v1pNn2bCIC3L2Lq
         BQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917137; x=1797521937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNygfbdDQNwiXyYrY8tY39tQzwaMON1duvrZ6GMq7C0=;
        b=mxSQjdJebr7yMsUtVLzZbtNl16LpRPrVVPpvM+vveW8QCBYdDki2JfSc7Bq2atgPAh
         ZCfJCcnQhREJgsre57q4VGp8spUDDsDKp7k2v5s/FlaHTTeDh0GsJ2GHdJrsfdmUIhJ2
         hisPSSTlaljWXPOksx6WDkNKIYHi6PVdkuhkbbryhUz/Xj/nx2B4kp6VnVMmQkVpBN10
         4+/5o9o3LeVq/1QWQv4KZfng+VTZhvGMEWmZwOY7jbakTzV8ICU+UCB2aI/nG1cLS+oG
         qmlFtfVd3L+dW32ubOnrgiDtdbDwWUQk9zYppqcLJ3dIPxnCRNups+zr11UeZf7aGlAM
         pbdQ==
X-Gm-Message-State: AB4q+uFcTOX9d13VZqZyi7mhkoIDLCzUeeG3MrGJSjpv04q27Zb1y7Y3
	9pGI4dEiVsxkETzLWmkCQfQEzmKhmMmYus8OqCxcNqwEhkMAm3CVcuZFnDSLbtXpZBk=
X-Gm-Gg: AZFdTZfRW9CFMO5V80NzHnEmPYVhXCZqTrWjfhtE/loLv+CnzcFp6EwK5rzumBl2fyv
	+zRHjPPTxHSlm1/ymCjCdLKvYIfAO7GLYvXd9EO8A1Xn0EJIXNUl/5BWcO29lpKO/joBSbui3vY
	4SY/eQDZw2r6aFeRpznQLMf83QLOFg6n6eZ/YZs8qfNteggNWs6+h2E77lWImdjD2aKh4Loi1XI
	fhMnHX/3tpmKCxJdtIPzd2ZGEhRNYfWOX9k0ujTUDdcwMMVuPKIQrwGBL0mcVaatKS5Mh6wSxi8
	8ECP7Mh9kEuYoKf/pIDSFYCiIZd0fq0S0TxfOz43qIRtyn5RG96SAGJ8V34iOymfziQ2lyZ5rKo
	PVnsAqAMBGBWXcRq+eYz8iPzKgTuXXPBLNdicSculydQZ7RljEoulwUySIBleUR4nEJc8RTSL6Z
	F+zVAW56fkZhPP6UDPm0ADOnq19/QCzXHMrE+cjbJ5Ky9hAKEivUDaaPP5D4pT8oajGEK1Kcb1V
	G/DlKWoa9C1D759i8PgodsiLUM2p6O605tfeoiqBOUY7E96rZ/Lzuvb0Cs0Lkzs8x2pVZaxOXJT
	tJAfRZ3v4m/KEAcgOXSdpKLf2XS9QnaP
X-Received: by 2002:a05:6000:186d:b0:492:b5e9:4916 with SMTP id ffacd0b85a97d-4e045f4bd6bmr12096860f8f.24.1796917136755;
        Thu, 10 Dec 2026 07:38:56 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm14372511f8f.5.2026.12.10.07.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:38:56 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 15:38:37 +0000
Subject: [PATCH 08/13] perf vendor events arm64: Add Cortex-A725 events and
 metrics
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
Message-Id: <20261210-james-perf-c1-events-v1-8-cd73d5864fa1@linaro.org>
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

A725 events are the same as N3, so add its MIDR using the N3 json files.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/pmu-events/arch/arm64/mapfile.csv | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/pmu-events/arch/arm64/mapfile.csv b/tools/perf/pmu-events/arch/arm64/mapfile.csv
index c9814839487c..9cbcd200a798 100644
--- a/tools/perf/pmu-events/arch/arm64/mapfile.csv
+++ b/tools/perf/pmu-events/arch/arm64/mapfile.csv
@@ -38,6 +38,7 @@
 0x00000000410fd4f0,v1,arm/neoverse-n2-v2,core
 0x00000000410fd830,v1,arm/neoverse-v3ae,core
 0x00000000410fd840,v1,arm/neoverse-v3,core
+0x00000000410fd870,v1,arm/neoverse-n3,core
 0x00000000410fd8e0,v1,arm/neoverse-n3,core
 0x00000000420f5160,v1,cavium/thunderx2,core
 0x00000000430f0af0,v1,cavium/thunderx2,core

-- 
2.43.0

