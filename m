Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043378;
	b=FdCWFvWORrEj4v2ZWk8gVQJJd9xIZ4V6jhaUOwg/cj1w+H1CbAZFvZEU7UqHSG/eamTe
	 zohNBIBChjy/JD/p42ipAL1Nf6N7yJbbdK+Zzb1gZHWzYYq1z8KblqVW/9YIGJ2FIi7uG
	 sRV4dYDirch6L6URm1m/pJzEMmEY7CMrrWRlF/ho6ZBiqeOBPd/Z1uliySugO/ZhrOn1V
	 vBCVaXjF9uP6aJbt6c63RXyQzwU2/sM1YVGlZGtNn6N52erOs4P2X2l5t+1nkLPPISo1v
	 NvCFoZ3zhAEt/lC5fHxQnkBBIGgB96A8DmqTdo1bpzDPR3jjife0Cj3+zikZDTjbd5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=;
	b=gbVbAGey3ml95Ato7+luCPoMFxIYHxOmj2hHZ7RmbTkmqJ+gVnTgb2Fzrxi69vVvRYl9
	 f9sWqmwQnD0w+XWfEMSoqAEf4L+02Se5sw3H2+nIKEcvq/MvA/SEIpH55enN4yyqHRu2d
	 67VQn/cEe9G1g/IfvE7iGWCksrwFFnR8IBmUPaOhqa5sBwKlL3vT2mzDYCsxoCx3ecB1+
	 r8ATjDGVuYJHRiJEi4WPNPoGCngOqFQVZXdEEwpUhZVPWxygDI46THiys5r2EyMxJs4CQ
	 TvSZS9pieIKGxKFziZPrJsjZnBnRee2V3HGywimhJptBEIpSm09ZcWpWVReDVkxG54g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ocH7Gj21;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0135760A2628
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 12:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0135760A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ocH7Gj21
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so89176495e9.0
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 04:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796043376; x=1796648176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=;
        b=ocH7Gj21GBU7awmdWSN96SLoM18rDJmrrml1vEuDz6x1eORAYJWhz+bSkzcC+8kfEP
         7fh1YOE12UxOPr6be9wZSCgCsDKBuB15Fvdp43JEiybzyRL74NBL+SmzrKBIlJ+EPOHG
         zOdMHEvqAtNlS/gOb58Xh4jv2r38NZCZIriUQSBon09PDmhKRIcfZn8Tbg3K/HslrQUC
         h80AYV0+ve0LKN/wIRvsI1EntlClKMAUGcQIWgvcl1MtDqQSPCcxo6mWGO5wCbeQpNaK
         fFioq43wAnZ6PkzCZCAmxSZCwyuTid3N9GJAvB3Ri6x7XqL3evSmwTt+d78flwb18mZJ
         /GVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043376; x=1796648176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LDGW2PzKqylSGzY9gBLLlmAS1Z0CWhTe51DqpZd+N74=;
        b=rrCFhBFn/Ku2cEBNJymAnnFtUKEYTLZKaJ98W10tgjO9S1QZG8+YcqfWkYMtjQF9AW
         AUpT/3Jjnk6c8MRDNFJXvliRj+Tz4V3UY2DlzCb2oU/YK6lq0A6BmVwffRSpXa62CSS+
         pY6hs7Sxpui/IqXCkY/DjgEQbmrT7ddDBouihfgwsqjrDjOaLuHQb4pLmizpbQglVhJz
         GcD/hTkU6E57M652FPCz/Xzy6qRTx81q5Wd+tbTYjYMvDqzWLR9oBUKR7yc4af8HpHwj
         V9Dp0cJRFKZb318uBHAOdPcypI84sSo+nV9sYFaRzdduRev9KesD6Mgj4lEIH38zipgy
         ldcQ==
X-Forwarded-Encrypted: i=1; AL+hErFQz8JaVB4v7WtuyPMsYIQusbkLl4W0h3KfKvnsMN4e0aJ95j5B+1cgJUAgONYY5F7eCV2JSTntAu19JFNY6hQY@vger.kernel.org
X-Gm-Message-State: APuU4Z8kxwDMy4EG+MnJAmlPnIqwbIqXEckqEwK3DBT4ueehoI1Bo8Yn
	k7d/z9D/65oh3OXZmN1R6eKaZ0BllrjVlmiDOK8AKl/Bnua6RVHRO+KP4qHg3jPeSto=
X-Gm-Gg: AZFdTZcVp+A7U9rpY9QomraYye8gyshIVJ5BLxEjhEjizPbIuNoakGjOj46ZNRw01hF
	6IY+4Gwc4i8uyPv1+4Qq3t4a6q88P/AomAds9/HKfYPyO8w72PUhIuOYBrjxurAM9Q+ziaGXfAM
	jFD473x7Mky4DBKY0dxwkiGylnX/2JI4NAAQMe3JmOwwOY51Jh3Z5p6XDj/aJlipzeErsU3J5QD
	MQ5IaEtzV1Gw8yRT8mkD2LqyGSukSzPQc6+C+8AmQzRe6pwlyz6+2TwLyCxkRvbl2e+MmgKHyyY
	H3Q18F+hOy4psIRLMYlHkn+Vb6m9Df097YeNKsPj0UzVSpVGYMa6Ygq4K+dT/bttEeTW3LcfA3E
	V1nsUtey2MImSRHChC/a8bk/RV8BHfb1o4n3XlLJo4T7QxwUzWUV6b4oKVuSZVgYWnBTvm4+lxD
	mZrGeHn3MwHhTzVq6jF2SizhLOv8LaWT2KQWz811/ZFUx/i7wqItFMkpEUmgbZptBNddf3Jjm0u
	PMO29bVNmcgDQQqgn9gVwgKHQ7FVBDeY2WbRtTrP9pJwbqduYLOHgGTQ09VSvT5TF9VpTOOhs4I
	0itPPFYbgNY7ZkjSiwwakYSC9BcTlmcz
X-Received: by 2002:a05:600c:a11:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bb88812c92mr698234405e9.18.1796043376370;
        Mon, 30 Nov 2026 04:56:16 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1458014745e9.14.2026.11.30.04.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:56:16 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 12:55:26 +0000
Subject: [PATCH v5 14/19] perf cs-etm: Don't print missing buffers in
 snapshot mode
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
Message-Id: <20261130-james-cs-unformatted-per-thread-fix-v5-14-f1bcc4d18c9b@linaro.org>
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

The driver produces lots of AUX records for trace data that was never
captured in snapshot mode. Downgrade this to a pr_debug3 message as it's
only an error in normal mode.

Reviewed-by: Leo Yan <leo.yan@arm.com>
Tested-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 66a2dbc856ac..a75b550f1267 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -3380,6 +3380,9 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	struct perf_sample sample;
 	int ret;
 	struct auxtrace_index_entry *ent;
+	struct cs_etm_auxtrace *etm = container_of(session->auxtrace,
+						   struct cs_etm_auxtrace,
+						   auxtrace);
 	struct auxtrace_index *auxtrace_index;
 	struct evsel *evsel;
 	size_t i;
@@ -3433,8 +3436,10 @@ static int cs_etm__queue_aux_records_cb(struct perf_session *session, union perf
 	 * don't exit with an error because it will still be possible to decode other aux records.
 	 */
 	if (!found) {
-		pr_err("CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
-		       " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
+		int level = etm->snapshot_mode ? 3 : 0;
+
+		pr_debugN(level, "CS ETM: Couldn't find auxtrace buffer for aux_offset: %#"PRI_lx64
+			  " tid: %d cpu: %d\n", event->aux.aux_offset, sample.tid, sample.cpu);
 	}
 	ret = 0;
 out:

-- 
2.43.0

