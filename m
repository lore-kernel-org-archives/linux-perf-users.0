Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919989;
	b=Nrq3/lzOHDEEzczfBpNPQm4Y1JcxIEbxsUQnCZNSITBiHC+uRwAsptMx7d3P4ZJP3Mje
	 ig7W0LuG4FRTBDgjOjmfE69XxggKOpB06ZU3izoaYtuKj29tyVMN+W0IZmv++ZsvMVXat
	 ShiTMYeeNVMYeiU1yLs/A88mpDVeFXfgUE5Oko6EqnIC2gOGxqGZvILhm2NMhGHvITvNQ
	 BMpUsYi6A4ZsEOQWciqk+i6IQXdy1bbweFx+YvmXR2JjbI85oQvju0yKrG7Poe2oFEdpR
	 LE4led0aarCU1YNTf5XiKp4WJdzcTU97gCBRRZeNCUT2aTFcvu8u22J6VU3YgWUVGLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=psoG7bsx6wpkqdpDHxmXnhYkVbWqlkCyXNn5mB1Rsp8=;
	b=DLmmadDCgeqcH97HU+PT995pZsMXxOPvdFdf6GdwEJjWTtnKeUeMXkWzlkL+GAhKMYmj
	 WdBfIDYU/c4HF3ZZ7oPPcGVOTMKQxJ+E0N57t8C1+zRrnCDBrr8Cf1eMM+Zq2FTn4FUp3
	 W9Iwa7vbqlqtoS0lRmqLZRts1cOAIUxXDNFgHdaaSZ9qVdQlh+/B/g/SPvyNBqmu5eL+2
	 vcIT+qxGBu3xxrK/51FeJGEYTCRfhDJW2mKs+N+e6Ex0s0IKzUXQecL26pvuq1unBrBm1
	 4m8iNROOUygHlIea04uL4yHUK4nAzE1fzmbSPqhRSXtCLkCo4rRE7yURKuBCye2mp5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=csbWRrVA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1F460A2612
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C1F460A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=csbWRrVA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so1463581f8f.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919988; x=1797524788; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=psoG7bsx6wpkqdpDHxmXnhYkVbWqlkCyXNn5mB1Rsp8=;
        b=csbWRrVAPp2MsS3nvGZ0RWtCp4fhB4AQRieVAK7UsBWFxDIbQKTa3ku05Qka9GSzlW
         0GJQHp+L3/K3LS/CCJ2g7nDz69mrqwsbJ9/5r9mU3x959gYHNBRRh6zOuHoq2Cv/ZaJ6
         Crwrhs58dt54cc4jyAmXBYGJ5ddN/e4kVwrRBNk0JWi1V8HpL0MnMI5hgQMxbzxGxXya
         udrmFD88nrqwUz19iO7uSxAXqk860EUiCrybLgLLSL+feNkRn8WNlOUoY86rI/VL0VDO
         +bpNAtW5xi/JdFsWPj8OjxtQMyRy1MDMZ+/mrTpuWIJaNuv6UgErgW8lD09K+akl1RKq
         nIYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919988; x=1797524788;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=psoG7bsx6wpkqdpDHxmXnhYkVbWqlkCyXNn5mB1Rsp8=;
        b=qOWOjvb1Q/tjwRktWDP5vZzB+vVZpGwFZh9gRvl9L1roY+2hnPdOxUnFB8P89F1pgc
         xyljXge31sghRjiXiJosyPBmqGOoT3B9LZS6nNBalRXDF+UHWRq37npTCI9Je1Ew5Jch
         vkRZ6FeTMdedCv0JEU633zGzj4DkVpYLXgcBV0PX8sN8BVLp9HeYz+KQLBAOMqEPenjh
         ad6rQbmzyOHT+4I+c9KIZOe5tLdJqa0aGpHYWBfJBv/xT/rbKJ4BlBxjTvv0tf5ogjqm
         HwloJ6U7Hqyh2dyeyF46FeKvShbgqsa065PEkAr2+rHLtAAVTJs+tCfKCxh/SGnALBah
         0bkQ==
X-Gm-Message-State: AB4q+uHfSfQk330tlahz3NTKHSiJTi/WBoFSO4oChzBeSVZec2JZSp3m
	zW+F2Z6koznieceKpPhcrM9UwYg1rLkSI9EFtebICeftU4aQdZkdjyc69GxNfr1b5EU=
X-Gm-Gg: AZFdTZcDHu9daZVvEzhb2q+dIsq4qvz4ae3ChLGm4cWzUQ+HwA7zQG9igVi4P5j1zG4
	GThRaSKPOqIEbbO903zv2sMDIFMfk1OaEY1KyXe5/pc0EZU4Dsz8lfLnMdV4Xw57fGfMiaLaZ95
	OQ1GclfgXvlDbAWJ6df8pIC0F6DTze7JmKTiN3ORRk24mMlNGDebD49VImlhtQ4cKiKbvthAf1Q
	XGAlN2aIXmWnxMLxVoqNxnWHUa716vsc4NFZU4gHfQPQJrYxwWmfihfNm1KKgkwPnNC53yJf/mO
	xcgJuvnlzJNeSdlhadM9fUVz7OpeZhkn5gxmHJ2V6BLNWWOtTsjCQJesL2KQobBlrYzCNlQLZJN
	ZdtKiXFhMU10CFbDuuY6/klSvMKmfQEC7Ud/HsdaBqUzdHnzIfZoeg8nCO2obXr/gBZowzszZyN
	T9bS+JRBMtn340HzADtN557hHL7A/4DfaeqaQEvankmChGdCUMiu+raoD+rOUWnzvIeffZqD9gp
	tgNaIiDcPX8VMAuK3NhSnwYVHYh6CEUj6W7mfh/j9FYwp5+LbqaQJytTdtdGFyKizY92Sxa60yR
	pSLJhslvmQ3NtpIfrSaTMfATWe8KXDEI
X-Received: by 2002:a05:6000:38a:b0:48d:ff0d:cfa5 with SMTP id ffacd0b85a97d-4e049317223mr11961488f8f.47.1796919987996;
        Thu, 10 Dec 2026 08:26:27 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:27 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:49 +0000
Subject: [PATCH v2 29/35] perf cs-etm: Invalidate OpenCSD's cache on MMAPs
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
Message-Id: <20261210-james-coresight-jit-v2-29-981dc795deb0@linaro.org>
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

OpenCSD caches instruction bytes, but with a JIT runtime a new jitdump
mmap can replace code at a cached address without changing the context,
so subsequent decoding can use stale instructions.

Invalidate the decoder's caches on MMAPs when virtual timestamps
are enabled. Without virtual timestamps there's no proper ordering so
this wouldn't increase accuracy. This is unlikely to cause any
significant increase in overhead because MMAPs should be relatively rare
and OpenCSD invalidates the cache on context switches anyway.

Use the cache invalidation operation that was added in OpenCSD 1.9.0.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.c |  9 +++++++
 tools/perf/util/cs-etm-decoder/cs-etm-decoder.h |  1 +
 tools/perf/util/cs-etm.c                        | 36 +++++++++++++++++++++++--
 3 files changed, 44 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
index f7d61f85c853..752fb11e7253 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
@@ -74,6 +74,15 @@ int cs_etm_decoder__add_mem_access_cb(struct cs_etm_decoder *decoder,
 	return 0;
 }
 
+int cs_etm_decoder__invalidate_cache(struct cs_etm_decoder *decoder)
+{
+	if (ocsd_dt_set_mem_acc_cacheing(decoder->dcd_tree,
+					 OCSD_MEM_ACC_CACHE_INVALIDATE, 0, 0))
+		return -1;
+
+	return 0;
+}
+
 static int cs_etm_decoder__reset(struct cs_etm_decoder *decoder)
 {
 	ocsd_datapath_resp_t dp_ret;
diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
index 663e3bbb2e2c..f058bd9b5ef7 100644
--- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
+++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.h
@@ -103,6 +103,7 @@ int cs_etm_decoder__add_mem_access_cb(struct cs_etm_decoder *decoder,
 				      u64 start, u64 end,
 				      cs_etm_mem_cb_type cb_func);
 
+int cs_etm_decoder__invalidate_cache(struct cs_etm_decoder *decoder);
 
 const char *cs_etm_decoder__get_name(struct cs_etm_decoder *decoder);
 
diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index f8a2b3eaa730..15657d7d8b44 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -2675,6 +2675,25 @@ static int cs_etm__process_switch(struct cs_etm_auxtrace *etm,
 	return cs_etm__associate_tid(etm, sample->pid, sample->tid);
 }
 
+static int cs_etm__invalidate_cache(struct cs_etm_auxtrace *etm)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < etm->queues.nr_queues; i++) {
+		struct cs_etm_queue *etmq = etm->queues.queue_array[i].priv;
+
+		if (!etmq || !etmq->decoder)
+			continue;
+
+		ret = cs_etm_decoder__invalidate_cache(etmq->decoder);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int cs_etm__process_event(struct perf_session *session,
 				 union perf_event *event,
 				 struct perf_sample *sample,
@@ -2716,8 +2735,21 @@ static int cs_etm__process_event(struct perf_session *session,
 		break;
 	}
 
-	if (sample->time && sample->time != (u64)-1)
-		return cs_etm__pop_heap(etm, sample->time);
+	if (sample->time && sample->time != (u64)-1) {
+		ret = cs_etm__pop_heap(etm, sample->time);
+		if (ret)
+			return ret;
+	}
+
+	/*
+	 * Invalidate _after_ popping and decoding. Perf only updates the map
+	 * after returning from this function, so that way decoding doesn't pull
+	 * the old map back into the cache again.
+	 */
+	if (etm->has_virtual_ts &&
+	    (event->header.type == PERF_RECORD_MMAP ||
+	     event->header.type == PERF_RECORD_MMAP2))
+		return cs_etm__invalidate_cache(etm);
 
 	return 0;
 }

-- 
2.43.0

