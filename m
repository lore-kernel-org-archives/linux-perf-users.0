Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260532;
	b=gX0in9XM8YUPxq9wBThnCaq1pNVcLGVrURmDpuEttVoD0st3ZLCX2j/oNNvdVXNKZzWh
	 k5ZutdjTHLSFYJU/KgfeFeaVa/S4fXv7poMguOUxlJpGiblGhPMqCaTAR8v1bW2jcCHZJ
	 sPNY3KnHeXBGMy1OYisp6q2LM4altbZXqkwdGWKXtU8lnX+sFbR9+xwlIxAJynHSLh4oI
	 B72d04muMnECp7weq6xwreOAj2TNvL8W0bWw0PMOyuXIubP5+gCDF2nmVkPUHAJxj3w3P
	 u2s00bwELMWDlccywQggI4tcxaXHpwAFV19y6n7pLPPhX1MN3dT+l0XNp/DduGGrmpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=eiyG2wOkGKC7RSHpgDxABxZAmgBaseDeEaKxFKeWTCU=;
	b=2GuokbKKBhLKBVckZOdPkQq0fJioiSYQU+bEvMqyQGyYMGZ4ClKLmZxjXBmYppflhsJU
	 FScvOpVqtV4fx0Abf6gxerbWBJ2rT08l/0a1IMN0QauXf8SSF3Wx4I6f68rkMm+MsXh/e
	 IrEFu6oiGsyTHWElnHCrhA1bn/pBjIBZCTs+eCeuPpC9D1LcV0e1hX116IDxKTRYL5Bxi
	 76f3efAF+TesXzgB5zU8eVWXRkfOOikrIrVJKVdf87eeJCTNWsPmJfBVf7Gj/ypigcaUd
	 i9pDVpjG3Rp9YY+yiod6xgmPqrznFmdTmInQjsvQ+sVIrIWVMOwDBfrWtp2hdct0YaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZwVgaEgX;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F79660A2616
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F79660A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZwVgaEgX
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2030614f8f.3
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797260530; x=1797865330; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiyG2wOkGKC7RSHpgDxABxZAmgBaseDeEaKxFKeWTCU=;
        b=ZwVgaEgXSMSMgG0DKNdJTWZu3MeE+VjolAcXqkNCALluYVIfotTb+u2oAaK9/Ap7sW
         5LIWc1kQnhHMI/blE9qGIbtY8MbSVVsZ5D3W7/BAEMvR5XFiC4voOetwnU2Nskl3gfEz
         t/V2wTaJ/2mobhXHY7QoRqpRvr8pwbIEuy7yA1sethePWRs+t7jGozNW1U41PBs/Lr/z
         lnpDPn8wRNgXfGK4dpmkhbQ5+YRg/qvAiUK6zickeNpJc2hA5QHNqfTvYkw7WehPakJK
         rJRVY03RxdbVD73YzOaMtmLOhHdPqbj6A5u6zY8A/J1yw3d8N2t2Jvxl31cX6UbmCv6D
         R+EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260530; x=1797865330;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eiyG2wOkGKC7RSHpgDxABxZAmgBaseDeEaKxFKeWTCU=;
        b=jp3hDaZw1eIJ/xdc37/jUZ/r/fYArIolCmUfEeylu4mc3C8tJQnmacunsyx9XvJqy4
         p4gWe3G65fJO6Tpw/fOmrdkPHfMjrAQPta7WpJh9jDeWbNMeeztm7+iCdLK36Y0oS5Js
         v8XkYPLPBw/ot3IOr4GMTPi90qq81aqBv9jZoWZH+rBPcpo9dYyzRhurwVlgr4nSO6kQ
         BuNFWBbeIHFQS/SR48rrEc4dlbgPRb3YUzgl/kTtlLPHkb3MgMAFOObKg5hYTluKWSVR
         29SHrokOO9qsRh/1qJ+gZ2TCtWMIv0svwOpGGKFMqJrFbckDxMBU7b6TmXZWovNALb7A
         0wyA==
X-Gm-Message-State: APuU4Z9kpzm+Jdmcjct2wwvuvbyOVIOm/ER+NBrHKsniJN0cyEseIp9N
	z9SXU3cW4DV7d7wWF3NemQUgKzXfjJRU8NZO0Xra3v3V1RiOWowZ5EKuDUebJvAo8rPzmMdy3l6
	Ru6gX
X-Gm-Gg: AZFdTZe3l2vUxBc+x46HLkjWP3CqoAm60sDccfUyu/nl0pYlSd6lp6cF7xshadrm4ci
	XX7ok6xpD/cI31pIbfPIarYA1FfH2/8dv0W/hNtv+KQa1WJW90amTDOQW6zgXYakEb7lHVr2Wua
	U1PQ/PwHxxO2BFYxH6hQbNKVmRiwhLH8utQ+MYQUreD7r4df6h2iGE/b9wKivXGy2ndbQ40KFFs
	0LE9uPG38gTnd01jRkuGJp4kGmlkfYxohNPo6IeDk7Z70q2QsT+V1b6JMtW2e9GpZH2KUODbQGU
	HlKTfCkCEQ56BvZd/aqUTFUflo2QYYxvhelnJyZ49ltWbYWwh9FVCaxbHduQj+72NE/ktBNZvUu
	0M1fADhRF3aKlTBsQJbicRZa/uWSvg/8KL/t35UByGyw0NSZcaOhJPC0zdTAyLPcFyhzce3Lps3
	oSC8rZFsqk53eI9m8VPFTJtIXDgZ3utIYwRE3BKqCRhRziCB47oMZNF9VT2fB0gqE2ez4crjbAe
	E8vNk5m8O1HXc6Zgn4F97yPFyUgzv8Ba8PxYgz9evIDWSHUEn4HXP8Xv6w/ruTS0yp1EyeJ2mWO
	GWbby/6ARHdI/amKd+Qwrdi8e2aZLTHF
X-Received: by 2002:a05:600c:3e0d:b0:4bc:2616:6f91 with SMTP id 5b1f17b1804b1-4bc34d6468amr136515955e9.25.1797260530016;
        Mon, 14 Dec 2026 07:02:10 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm4641255e9.10.2026.12.14.07.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:02:09 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 14 Dec 2026 15:01:11 +0000
Subject: [PATCH v3 06/36] perf cs-etm: Don't read past the end of the map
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
Message-Id: <20261214-james-coresight-jit-v3-6-ded477841da5@linaro.org>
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

OpenCSD caches instruction memory one page size at a time. Perf reads
this requested size from the file on disk without limiting it to the end
of the map, so the page can contain ELF metadata from the file that
wasn't mapped. If a subsequent read for a different .so file falls into
this range, then it won't be decoded properly.

Fix it by clamping the read size to the end of the map. Now when OpenCSD
requests an address outside of that range, Perf will load the next .so
file rather than OpenCSD using the mis-cached data.

Fixes: 20d9c478b01a ("pert tools: Add queue management functionality")
Signed-off-by: James Clark <james.clark@linaro.org>
---
 tools/perf/util/cs-etm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
index 0bc54c281ad4..0cc525e88b06 100644
--- a/tools/perf/util/cs-etm.c
+++ b/tools/perf/util/cs-etm.c
@@ -1215,6 +1215,12 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
 
 	map__load(al.map);
 
+	/*
+	 * Clamp to the map size to avoid putting unmapped ELF file data from
+	 * the .so into OpenCSD's cache as map data.
+	 */
+	size = min_t(u64, size, map__end(al.map) - address);
+
 	len = dso__data_read_offset(dso, maps__machine(thread__maps(thread)),
 				    offset, buffer, size);
 

-- 
2.43.0

