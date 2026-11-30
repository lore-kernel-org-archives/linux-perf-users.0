Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043364;
	b=i30SMtayhlGEfrK7OW36MJhRzAH0KLzQTjE+NSFJMF2g8twm6bOt3obEA35JV1KBUJ2i
	 S0DoxAs0RbeV77LhQ0F8tNAdtrGEpOhXfE9DsGX72KrWHx/n8C4QWgQBMdw/Ogr/dLmpl
	 eTgQ9g5dCC3rNd0SWd2LIb6erw4l1ZkcLv1RhD8HroP40rSyYZAd07wVPOgUhDRP0awAD
	 9fIFR7FESVx6v234sW1qTXapQUHEsa3vvQRBXZf1dL2ztNVDA4HoSGMtnkCqtA+Pwxok1
	 T4uUQw50+fQLWEzKbEp6rwYxDxSjhV+nV/4N429uXIO6ZfTDrBYuWLM0a8BhAQG6+iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=;
	b=G1fcwS6KZuEjFs6XX/ltk1wAUruLQ8VPsuQCZD8qMOXu7eNYMt4u9IzAY3XX3o41EjQN
	 kU5VdtWi+ZaRFEguQoY9cFVbF056tDq9hv6GGmA+31gXOJv+9rXSSu6uAyMERcyqvec3J
	 5lWfgrK78lUF+0JwQia+nZq0ZBaVRmKyMQjKSYFKjTyr24VDFamyiUi+HzqZMTFWDz1HW
	 tlg02GpPUmurK45Q2JP0dQ/polXsWxTsb7O0Rcg7IQFGADArea/OuO3xoFNCwkuqm0cgQ
	 5dBpv31pRcsTpf0hTHfxA22xX3rXYM1+xRU8F/rjP76GfCkdkzA90MSBBx336eHBAOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qX7Foc2X;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E42BF606A33B
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E42BF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qX7Foc2X
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so75223955e9.3
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043362; x=1796648162; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=;
        b=qX7Foc2XzLca7uIF+/ccMrLIDLoX/sJstNilx2bxhD2sj8Jb8VncHrIFhhc59W1qv1
         TUfu/CAiDskShrBBIhQ5uPdENLNl+O0C0RpB1HAetcu81k3dw+Ao8dLSbbYRaX70kxoE
         hiSSE7uo5WDK1TZ2rXEfUOw5VdIhpo+CuVyMgHsQ3mJA+V3UzYSLaAvVA3x1j268WYAO
         x0OLnAn9EuE0rh3YxNgTK49rrif6HOFyZBy8LR+GHndw9LjoPvZx9HgjpsxNN4bhjv+F
         X18H5avdEF0XTSoSwvsdJIxORA0oI9ny1/p92s6IfLangz4M7iuNeAV8qiLQAkIH0UK1
         JPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043362; x=1796648162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gUWiFRM+jw/H+hBVieDnKYNLauqU39ebBR9r6EahKCk=;
        b=YA8TyU47jdkiHRJEvqt26Ztt64czcm6rxPt/EtZNrW9N45jR/EaVepz9r+ibi4AtXA
         fGHYuZwEIeOIEa1DQG5V/3O39XUQxuGEt5XGCLZdgzCs8IcWwFoB0CBX9UBEw6XCKF6q
         qsOj/qwKztmwo8vsdzWOYqfUAb5c4p1KMFlrLhY3RJMSM37O49tfiZIK6PBRCm5YmbGZ
         UujKH0757RtAh2tQPkynvcbH+IRoR+OFw0WYesVZB01S/rA1F/9r0Vs3ZWU4rVFfeMDk
         YU/LdjzDX63gOOJSPSGKF0kKf03heEwFN6e2lwUqFM+CNdAMOB59fcAzsnCK6uwtufqF
         BZ3w==
X-Forwarded-Encrypted: i=1; AL+hErGkIcnI/ygNADEasHCKKkwX1EV9fE8PKqxH23hTGyfG5hHWwc5u8b/OH/FOPCOWYWgpBC83hew/HyQzwpUOYt+M@vger.kernel.org
X-Gm-Message-State: APuU4Z8NLTgBDbh87mD6hV9RSUDduAQr2LrSyK3cwoe3dH39SzBq4BMn
	W29IaLMwnoTo6aS3k5KAai5MD8DF2r6s/081LopRxeyPDKxTSCynbV6ZnFgaedyeI4A=
X-Gm-Gg: AZFdTZfIdxG39kulWi9sKGrG7svC1EQ0aiaFfPKbVv2+sAdTsrDm2JrCVV6GZkTZ98I
	cLLu0+yrxtuos3hGE0QYZxTs083PtcfGA3OcEYRPv5PwII9ZIoEgMPa3fQtufl9AJ4C+/fF++Aa
	1IFsEEh69Z2me5/7CCgc1ouz6/QM/fiHdQUvBmLGcKy6Y208Dfn/lPiUl3CiIwvMf7x1LVxyEmm
	CO8uqNxJQQ/dRGnnKgOXRf7uYIDZPE3K3hpTrJx5u8AZkyE9ryzGsF6GS95yBfAs2vuLBuErQtf
	3qYjz6SYAVVJr/RJ09z461j34kSbsRWLi8Emsz3e8quuu6VWHjZdrCDXTElvj2eaJrGvKMss0m9
	GFTF9EFaNeIUkr15p+JCBwpZp4KGH6GvYMfRqLRHwKVNttFJNkiAVzO82zSEGerPGPV+E8xoVr0
	SeJjUjLqb65pnK6+FGb8dQ6oV1lhlpRPiFeeN43KJI3JgxGVsStGqvwPtsI3pN9QF07nymfHKFl
	R/PACw8gf1DMvZwTWNJOCLXeiTdvwF/IjnUBC4jJ+KjYlVEZpH/nJdWgNIG416lyxCsG5Rix71O
	BFO1YNKlUtZTDVDFdRUxwgQx3g33/i+IIxNfWICffZYVpF79+Kav0g==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr699158915e9.35.1796043362425;
        Mon, 30 Nov 2026 04:56:02 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:02 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:15 +0000
Subject: [PATCH v5 03/19] perf cs-etm: Turn on context packet timestamps in
 per-thread mode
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-3-f1bcc4d18c9b@linaro.org>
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

Practically this costs nothing and preempts future changes that will be
made to support decoding trace in order with Perf MMAP and JIT events.
It also helps keep samples in order when we add support for multiple
per-thread mode threads in the next commit.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index acfdb3f53821..47b4e386cc53 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -453,13 +453,26 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	 */
 	evsel__set_sample_bit(cs_etm_evsel, CPU);
 
-	/*
-	 * Also the case of per-cpu mmaps, need the contextID in order to be notified
-	 * when a context switch happened.
-	 */
 	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus)) {
+		/*
+		 * Timestamps are required to interleave samples from different
+		 * CPUs.
+		 */
 		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", 1);
+		/* Context IDs are required to associate trace to a process */
 		evsel__set_config_if_unset(cs_etm_evsel, "contextid", 1);
+	} else {
+		/*
+		 * Disable periodic timestamps but generate timestamps for trace
+		 * synchronization. Even in per-thread mode with a single
+		 * process we still need to correlate trace to a specific mmap
+		 * around execs, which can be done with only timestamps of trace
+		 * synchronization.
+		 *
+		 * Use MAX to support the kernel widening the field in the
+		 * future.
+		 */
+		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", UINT64_MAX);
 	}
 
 	/*

-- 
2.43.0

