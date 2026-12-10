Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919975;
	b=n/t/v0lEGzt0e6B1aMIE7Sn0l88AuBqSb8/dq/h3zPjZm+DeT57E0WLoutoe7GCKlGQh
	 h+/uWxIz+AKZrO2V7gw7szEplIyJ6EeHnmV4j6wcZ41HsRWetQaYZdSKI+Ieh2I5XjhLr
	 N2C3AZVWvd4G76sm4RWnG9f161iKG5v5gIfc7J9qEEXVfxdqdfERH6wzoDTZta3Mys6s7
	 zVJh+QcIbLdyl6sUPR2zOPQ44pVrwC2Gq8hhPLP/2K8k4DFj8l3DXFleEUEAZ77ErH7Z0
	 YNRxSkKuNEzMFTveAbrIxvNgeSAnS4hJ216i1TvSYxq1dRXPnpVaT8ABSYmP/o7BLvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=LgJ8rjvYkBYBkoWffggbcRDgyGHjF5UUVD3pCXNPiIQ=;
	b=PHtevkUHcrzAkHtdApOxFsZrajCqDmBpNSaTvhPGdry6285GwOk2+s/n63ckj4vKd7w6
	 OUvQeMX5Ej6nAbSyPA9kxt2QebpRCpGLu/tQxGMswpH8yEn9GL3PuCbWXLbIVoudz0LK3
	 53lmD7I5ufL+hKI2VPfjUzamp/+Z+rLYbZi4KvDXiYK19thWLlnBZ4Jz+TNjYCpLIYHXi
	 H0kOAYtjgPiaq9tDFLW9+w6Qr+cR7NVZXFyLkXl+qx2rJDxFga3/x2TiFs1AD1/3/ORfC
	 1m/vWkDQG5WN/5D5bvlTIOoUkXcNzsjmfgZqHX99/Q8UBP2u1MdHBZ2vLk1J45UcUrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W8Qx99IF;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EA3606A68D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3EA3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W8Qx99IF
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so18199795e9.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919973; x=1797524773; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LgJ8rjvYkBYBkoWffggbcRDgyGHjF5UUVD3pCXNPiIQ=;
        b=W8Qx99IFCWG/JWck7Z0bR/cYJffTBe7oxg7KKT6iixEJHnenCFPzsyOcHAMjCqYVmV
         6+xTgAkffWrJ6Av5i8I8u8iX2VtFlS5jzgEqaHWllJa1sI0aA24Nb6+nOX92LODcWLuO
         DGxRA/CItsd/z9Hk1RI8npt23pl6upqzs7msABJF1NdJoG8o3D06dJ1zPrdgKpwHYDA/
         H4md+dSNUb7kZ5mQo2042fw30LvYJqaoGmR9M51oBYcAoNiPsDHJUItHfH7H7d75woDT
         6HwyDnB4DXYS5fKgw8eCds0tZXsH7uQ++jnzLfu/Pgl3X5riYI5fWidWpfWq6ig5ohpz
         lF5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919973; x=1797524773;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LgJ8rjvYkBYBkoWffggbcRDgyGHjF5UUVD3pCXNPiIQ=;
        b=jYljrmMiO2kvqcw0cwGWulU+WkhuqUxCcQnxQOqbk4OExCl5mCR7Dk3/Fk7Cpo0Pvo
         urjBEsFl5iIoHHkJCnQSBp613PPPSaTX23+/9hMKk/6Y+v8ai4bQgI9LJtUdOeFkgaTp
         MTQIfIA5owSO+K1jT1HGPUPN0VyNYKzk2f7IJe8O3Bj37K7f8Jyy/lYsRr6dbu2puiPV
         bMlfAurCotNSA/QtdeU5/gpv6JFV1o3oW2KvG76tjAgdvMw9b4Ta4ZBDypfLuDAhYX3r
         6SbjwpdyQ8+BFKniy3Y41V4u2VMkF1f2Pw8o9H7WMa2lqyMtw7wsoABf08Qyva3OR7fF
         zPpA==
X-Gm-Message-State: APuU4Z/7esO82bk8yRI2IgR+Mu/QDZcspxfq4EoolPJHqwmtGO6zP0BJ
	1rLepi+i9HgwmWKbPcc9oPtsHao2HAVAvKDnH5IrSDFbZE7GPYYayRkLV+DG6v3N5YQ=
X-Gm-Gg: AZFdTZdIkMdUUiOT8DDIXyFvj38JHnKmwBYnUsZSe4R6vIh228dCggKYrCzaT8IuR1c
	uyg/UGkjp46JH0KCinSsbs2tJwslrJJbnmIlHJPFCr3lkq4BHJ/MZADyhfwermFe3TrJng2k8pJ
	aR/nj8ujSclZLHN+c0Ep05kuJohXO/2APxW9vVRzLjyNK7EbT8gVsxxmFalJghZX6q97wvNotTY
	j0iwT18hZlf0EfnVvQlDWx6Yb/72s3BeMs9iziZCe17cnNHZmxOmeqyWlHGMf2l9f/dlN8XHLQQ
	q3/bPLSciJ1LWkjyjyKUYsojdABfurBUz30rS5MJBt3IKzkWHbQ4J8B+7gcjBmXUXD3vusyVmvG
	MY1obytzexKf2V1Gl6n+vaxARg/HHCf+bzTwRSltJMEOw7Gt4DEAYVbbuoNfKBdv1iJpLTw3ECP
	3oLEbtqIG7vYN0XBpzoYVO3sWv/DCc8CSHoYuRTLofxCXLo6svM/QVRVWMaGjy18n7VAVJLMA0u
	KKpbu9aqZJBSsgZNO0wHKZtoM4u6K5Dl1tJzhIWmJGnNbKsoxWCxSAHQrQuNdyNrqyjp0a5pp5k
	PxgsrENB7rWojm9QBQz9FYeQgN0N0Bqi
X-Received: by 2002:a05:600c:c4a7:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bc0ed3913bmr124547795e9.31.1796919973212;
        Thu, 10 Dec 2026 08:26:13 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:12 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:35 +0000
Subject: [PATCH v2 15/35] perf cs-etm: Always enable Perf event timestamps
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
Message-Id: <20261210-james-coresight-jit-v2-15-981dc795deb0@linaro.org>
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

We still need MMAP timestamps in per-thread mode for overlapping mmaps,
so always enable them. Also update the comment above to reflect the fact
that Coresight timestamps are on by default, -T just gives more frequent
ones.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/arch/arm/util/cs-etm.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
index 5a64c17cf254..28aaaabf36bc 100644
--- a/tools/perf/arch/arm/util/cs-etm.c
+++ b/tools/perf/arch/arm/util/cs-etm.c
@@ -456,6 +456,9 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	 */
 	evsel__set_sample_bit(cs_etm_evsel, CPU);
 
+	/* Need the time of AUX events */
+	evsel__set_sample_bit(cs_etm_evsel, TIME);
+
 	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus)) {
 		/*
 		 * Timestamps are required to interleave samples from different
@@ -479,9 +482,9 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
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
@@ -495,9 +498,8 @@ static int cs_etm_recording_options(struct auxtrace_record *itr,
 	evsel->core.attr.freq = 0;
 	evsel->core.attr.sample_period = 1;
 
-	/* In per-cpu case, always need the time of mmap events etc */
-	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus))
-		evsel__set_sample_bit(evsel, TIME);
+	/* Need the time of mmap and sched events etc */
+	evsel__set_sample_bit(evsel, TIME);
 
 	err = cs_etm_validate_config(cs_etm_pmu, cs_etm_evsel);
 out:

-- 
2.43.0

