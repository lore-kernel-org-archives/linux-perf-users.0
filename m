Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043371;
	b=i98HMXpyfJ5fq7dkWgnD9TP0D69TFk2Tr+h2v7FEABv9TeitBzXtSMC+HfACn/PMVsQZ
	 1NZuGs0Xx9nZYZ8ZF5QfZI+JmVYjSGIh2HzeZn0Srvih4E/qOAYxz8UXycwUlVQ9/lurE
	 /GcWLuyNUFrwZWC4bnDW3Uxb8P1OpztOBRVJeqDpLC8reno/RR5U/5QXwZI+l/pOMONlP
	 5bbkiftI/I89iIIzpfYrel6Ybe7QgQtQVME7CNb7VYazMfUKOWHihdKf36VJla6WqCSiw
	 RATGxu2Fj+v0Xa41Oiqy7TqVkEiF8CeeK6h+M15YhCUNMu5PL92596yxhOFMYuRrCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=;
	b=kvKkcDtuRV405KXtb+rNGnhLSLE4AddxgEwT86yY/OriEOj1hiZK9tFzGFKAukXuOm8h
	 lMIw43cC8KZL5YWxGw2UXFtAxvlHlZ7zRlR5x1QrUuEnnZeihc0/MGRRItinfkqLtItl2
	 VrEinXdiK/v1tI/R0/FfsXoSw00fT7gHzg3MTXNRAT+uri1ay3vm7wP4TPQSvTNmjTPt/
	 09tPj2NCmTwnf1V/SQ3yb0R0J83sX9gJi6GlvhYvkxREQXC1dIhJLLKSgtzcHjWwTc8B8
	 wimwolkw0NgUqiTB9Dqs4DJ1aprT9zVNCyV4BnQ2FLLfxRTBTFRV8owrFcPJ4sq0TIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="T6ed/U+3";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEB3606A68E
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EEB3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T6ed/U+3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so71669755e9.2
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043370; x=1796648170; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=;
        b=T6ed/U+3vKGYFMLNnv67q+85oF2YQSXt9cs/8ePcsBAPH2/knZrbJl6yYyPIbPccMB
         OT30DVbD1GUowHgmGvNRI90+Hr1hkTK+siR3ZPF5S9d5PYkT4iRJc4P8JXggChJdQHYf
         VoeTjAO+vRqTdkXJaPL1xKQT/Q93V6WtF7TGn6LvjLisMaw/NjpJGRjMsz1eNntWe0w4
         /HbnnN6MmRewtGwsiI4gepCWtsBwtBHYO8P9GCARRYd9NYPa5daDVeQsgYC/73Stq3iZ
         zlLJDEpdomgADtG45KPV+WxkDGtODmXKN3XNzbYX519yfEKGMUzD2P3JoFooTcHxvzps
         /JLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043370; x=1796648170;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oqj2T0WXB8ZBG5xgwGVwwKzGsMQkmNW87CSFX8dkW1c=;
        b=LerthOEcxHxHsMtoFjc0+pY4tEeIfgIopNVEJe7W61tsE1f+n2r3dKVpycR9W9FGkJ
         5+7MOM/cncuENgjmQzr2K7+Ld+z39i2ANorj0iVMlCTuPxbtnJo3cykFTxJOVcDI057C
         pkc+J8QAeoE5YJrefwmfWF0P5wmyz30ydQ5/iA4AB1sreMe2SHLK0v+cGsr75N854cvn
         hbZy1Xat5I6kMw9YngffJbk1D2UN1iCillwGogD5l1hJpWYtNrCY7mzAmnvBX4XXvZww
         iFXAm1NbWMkHqXhlP5/IZcKKQsUDABjwqxYFN7vuiOrgMMC5qDLtuezZBCY9/oK5P5rH
         AKLQ==
X-Forwarded-Encrypted: i=1; AL+hErFaxoGrb3b9FBGOdF+JPIELBuOFB5BaVQFfOoofgZcFGcOrYWbKiA7J7PY5mPQiP+ncwcGbL5ZCDxdPt2ubhJDb@vger.kernel.org
X-Gm-Message-State: APuU4Z9vJhcisP9wZBa1v1pV7wmxHxCeeucHU4godI4mpostSwdh80VC
	ddjZP5D7kaNkjXoSAnpsSuIvFD1yTZwLBPxcX+3UhaQwqLszmx/ONj2mqcvxSvlyMts=
X-Gm-Gg: AZFdTZcJskAodeA5hYOTm3yJDE9aSDKTDW+U7+HRBvXpL75YMIDySc/50QOUJqcj3Cj
	OAaJGKh5Ni38BHTiBvaUA0QudwkMcXOQqdWQHeZMG+8YpNaNZ+dzsLmS2hgd65TiUGFCndytMcs
	oWcgV5hwlY0yO+M9H3E/GvCDflzVyBW55p0tIOMd4QLA90mgsJIreZB1wXJ/NDfBa1sUbFKaiV0
	9Fymmc/cQPTGONjRH5eri/s7dNE6bOx4mSfZqoQQ7HonmIbBR3wMXHcDAMBp8Nn7l+PQ7S+zHPs
	rejgvvkZ3kgr4Vc3Iglmmxt378hs3UDfj7bGMT0ECjk79im4vw8730EMXrBm0vnz8aCYt9aRuqH
	FjCarEal6rIQ2u7YAwYOXi2AJUNp8k59N7UVFa9ykG9OFRb1pYkJpfDkbA8Vsf8EDVr6Yl1Qz/y
	/bMI2tkQFQyGUc18qZzP38jjzB4Ne0d++/is7gzzq8QIvCNhkakR5VN1mGsFg+F2OIESHZZfUcL
	ey8OAPFB7rQFJdWJ0vxjALlFL+xEibuIShZScRlG8m3wQhNtw8M8gKCznvKA/AMEmZSdohekmUq
	xaAZwLUe/1lrDpMxixURxlMyPS91E6WK
X-Received: by 2002:a05:600c:a085:b0:4a2:526b:d410 with SMTP id 5b1f17b1804b1-4bb8881092bmr680869835e9.13.1796043370094;
        Mon, 30 Nov 2026 04:56:10 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:09 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:21 +0000
Subject: [PATCH v5 09/19] perf cs-etm: Increase default timestamp
 generation period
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-9-f1bcc4d18c9b@linaro.org>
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

The original purpose of timestamps in per-CPU mode was to roughly emit
samples in the order they occurred across multiple CPUs, rather than
emit all the trace from CPU 1 followed by all from CPU 2 etc.
Previously there was no way to change the interval from the minimum of 1
cycle, but custom intervals are now supported by the driver.

Drastically reduce the number of timestamps emitted by increasing the
interval, which is more than enough to interleave sample generation.
This reduces the size of the trace generated.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 47b4e386cc53..5e7d09b7170c 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -70,6 +70,9 @@ static const char * const metadata_ete_ro[] = {
 
 enum cs_etm_version { CS_NOT_PRESENT, CS_ETMV3, CS_ETMV4, CS_ETE };
 
+/* Default timestamp period of 256 cycles (2 ^ (9 - 1) = 256). */
+#define DEFAULT_TS	9
+
 static bool cs_etm_is_ete(struct perf_pmu *cs_etm_pmu, struct perf_cpu cpu);
 static int cs_etm_get_ro(struct perf_pmu *pmu, struct perf_cpu cpu, const char *path, __u64 *val);
 static bool cs_etm_pmu_path_exists(struct perf_pmu *pmu, struct perf_cpu cpu, const char *path);
@@ -458,7 +461,7 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 		 * Timestamps are required to interleave samples from different
 		 * CPUs.
 		 */
-		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", DEFAULT_TS);
 		/* Context IDs are required to associate trace to a process */
 		evsel__set_config_if_unset(cs_etm_evsel, "contextid", 1);
 	} else {
@@ -481,7 +484,7 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	 * timestamp tracing.
 	 */
 	if (opts->sample_time_set)
-		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", DEFAULT_TS);
 
 	/* Add dummy event to keep tracking */
 	err = parse_event(evlist, "dummy:u");

-- 
2.43.0

