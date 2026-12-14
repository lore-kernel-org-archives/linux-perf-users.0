Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260542;
	b=ZZACJgIbrU2ks1tnY+WNEmzO2Ru4R0dGeXc9NBdslQva46MVOzXxTiHFlbEomyfRuOza
	 REK6v8mQacG5t2/0rr5/FayBr+hapv3lyR38E4lJ88OtSEhuwGYiwpRYHrdsIxFgkyKig
	 1HNFASC8zFFigmNqw6lImZj0KYHNR9OM4J1IVDJxipd95Fv2B1Z48dpMlnfhKiKb6vH6Q
	 OPKjTtf3p+mx+Zaigi13GfNW7Mb6+9JxITvFLnIChuDY0Ykpg6tTTHhB8fDMASk0LMpHT
	 ByzG5Wax88EkGlf5zxjVjiKGY7Sd9ElJfJUT3bj6UBDS8cNML0YAWH4WQS1h7EstRdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=pF9GpYAmoeVzHs9yugZwosuBnlVT4Fi6FgEzGSFHQlI=;
	b=Hq48zgAb7hLLcWOr9jLPB0RkspkTcr4ky7lTo6Lt5oAz1O7EKGnzy1gjhJ844Lz0TsCs
	 Co5vcWFVgmgxYO/GuuhTA20Avtb6QAIWX/odXcHOag40tKS5bAzlJuqz0zhpua9HBUICB
	 O3Wr/FGl/MnzeE8Mb1V8EYvlpZy7+l+iwiaQxhW1jrvrliloGg0bq6XXttn/hiJeYPqPJ
	 c4vMHzkmO4RXA8QscN7xDADPODnf21ok2KatTI+lAtTKx74ELNKbvO1SZDhI0Ften4Ksk
	 LvOofzEINXXJVzrxHD+CZ+Jz5FRZv2XNbJvmgI9LuF37MX53RpO5kmJ7zfUaU2QiYog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OmFB8njk;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65A460A5BE6
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A65A460A5BE6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OmFB8njk
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso1163325e9.0
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260540; x=1797865340; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pF9GpYAmoeVzHs9yugZwosuBnlVT4Fi6FgEzGSFHQlI=;
        b=OmFB8njkQTOoRQU9zhJ1ICEhqmogyGTXo1uY4GEo6T4uOPYlO3tV/gTH95Cr3ceEWv
         JVSDM5WeG+r3RNtun4Yl+zK0rd1dNZN8VlvPmyahvpug1KaRu8t0bL8dIQ6E/kEBe8N+
         mIubkPShyx9WoH+NVEoBxtD9i8Jonm6szbDTf7uLRLh9q0ntuwNFzSVv8qCK+nBekxkL
         YBT/bsQ67+NWhDTznEko5m8ugue/0ekCLKgunbzOqlPQRdft9p56fgvb2SaJPYzgAo7q
         iEFCbqzCH1mEX9WXD/rMWTZfNddIy4s2rE591kbKr2MBs6GuHCa3yvaEP3AS7bl6KL8b
         gyJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260540; x=1797865340;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pF9GpYAmoeVzHs9yugZwosuBnlVT4Fi6FgEzGSFHQlI=;
        b=E9r2PFnQYrI9ILM24XKvHmZ1mfTfdo3cRfPelxsh/sCrScDaNNxHqpjtuG8409vWfT
         Rh7zir2uoEP+tnIUCMTv6VN8KDqA5H6P5ax3/NcPSWUu95CUqjR2rVbgvKedfeuIN7fj
         KJ5HmVrNgl2oihpAKXUyg20+p626p6ORyh+ys/tW3pHlJr0bls79U+UVNkyYcW1PhUKG
         YP+7G4Pcesy0zj0XnXU6KmFRdkIGa/FEOaqtZjsWuK+DuGsdaY9pIzcHZCdinpy4AA+8
         oumedFAYl18eS4Gyu9hYiC9/WbiyU44oh5OY0mGG3A/d+iXLmBDXHRIDzU2n7tNwjrF6
         2fHA==
X-Gm-Message-State: APuU4Z8v/QKstWXwWKsgJJMgEWBb2UmNzrGli70XsyqqkosKVk5+AUPh
	Mcu93AjuIQGBb6/JdVTgQyn0hFbkbc1h+c45Ukldg9RzxuhZUbpVr7aQE1mt9hCQLYsJL3qBO1l
	YVt2y
X-Gm-Gg: AZFdTZcGePR5YRvH6wR4yTKugxBPZG0guOGzrAhOvkRZJe5OwjfxeLvbYwA0pBSoQYY
	/AD0Wo2kIR+t4U+XyFswwj2f+NTFb+tD9P0NAyoKmn9+qrhysQTqLvuVougbrGDmKhpOxw6yiTv
	xDjxfvgDc8Drn3jgUYTRRSoKo4nLPjcfvaXvt4b8wbdS3F0OJcqdJ3NGu0RQkNhec/dj1RjivWY
	9Q4jGdh7dMTKgYrX8jF51ve2q+opxhqkXTh/6CfjM0O34AFiiCIdp6zberGxoeb6JOXAF0dW3X7
	U2J9+/JVNbNQecucIp53R3aqhI/g8Ka3mTTwUe4mTkHsqTLOie2ond6st17uS1pmzg6bhjxv2EH
	PnLHGPME6vWhLVxoC/cdMMcpZ5DbwXGNlGtURQKfSk7zsGuarRvK+ifH7P+JZrv8npY+hZSWZX3
	RlBX2Wf5lCpEkN6VkhGifFlv/sDhoTwvfq6lz+cCZpHxauvVvd/PCxVdUo7F+7oQ0LKibVS35LN
	2ZFKCA8skMLNCDn8mYhyqnCwlUTnMG/VAmdwtclFf2cTyVVEaIzx6VkZi2B7FN0KB2Fzi9xuHpw
	XIGLZSgB5qFW+3IRjA7R7ppyPG+Ol3GbAAxvlN2xSlGw1PhTv1jwKw==
X-Received: by 2002:a05:600c:4fc2:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bd896af817mr5561385e9.14.1797260539488;
        Mon, 14 Dec 2026 07:02:19 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:18 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:20 +0000
Subject: [PATCH v3 15/36] perf cs-etm: Always enable Perf event timestamps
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
Message-Id: <20261214-james-coresight-jit-v3-15-ded477841da5@linaro.org>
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

We still need MMAP timestamps in per-thread mode for overlapping mmaps,
so always enable them. Also update the comment above to reflect the fact
that Coresight timestamps are on by default, -T just gives more frequent
ones.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 498f63b5ee6e..9b853a4651fe 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -479,9 +479,9 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	}
 
 	/*
-	 * When the option '--timestamp' or '-T' is enabled, the PERF_SAMPLE_TIME
-	 * bit is set for all events.  In this case, always enable Arm CoreSight
-	 * timestamp tracing.
+	 * When the Perf option '--timestamp' or '-T' is enabled, expect that
+	 * the user also wants more frequent Coresight timestamps than only
+	 * context packet ones.
 	 */
 	if (opts->sample_time_set)
 		evsel__set_config_if_unset(cs_etm_evsel, "timestamp", DEFAULT_TS);
@@ -495,8 +495,11 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	evsel->core.attr.freq = 0;
 	evsel->core.attr.sample_period = 1;
 
-	/* In per-cpu case, always need the time of mmap events etc */
-	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus))
+	/*
+	 * Need the time of AUX, mmap and sched events etc. Set it on all events
+	 * so that they're all ordered together.
+	 */
+	evlist__for_each_entry(evlist, evsel)
 		evsel__set_sample_bit(evsel, TIME);
 
 	err = cs_etm_validate_config(cs_etm_pmu, cs_etm_evsel);

-- 
2.43.0

