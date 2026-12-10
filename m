Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919964;
	b=uKRj7Fuz/eBNHTow+fmU6v1bjpz5TBx4E9K7ugLt7eRNsTLQuurhEXCnRkME6PZUNJxH
	 IhUbgqlZTalTDT+E7I2ERgmMSu1iCrVOeBlxv2Sttzg8BaWXj+T6WI3zad5NOPfRW6+zV
	 iiILIlA596lXSDapZZyK4mInLvUIEof6nmjCnofnHd/uHlpaD6Ge7WhcaDrslPy4jMZVf
	 n9g0v8DKjORjbSOR+zbldsMtNLUNgOgA147Eimtc4HYyU28N27R/RfxIKgBl3G4trBVDO
	 /IlzmtcEMe81nN3Yetwn74VCgFq/xI4mGePQFj4jaEJ+0pgnrc1h84q+sm8/oTvSOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=C6QwT2YMWEj/+FPOZ3iHSM4LhBWzaDMTU9J7FGp1hoo=;
	b=v+oWP5ytDoTfyVqzfYDvRymqvLkCQq8QZR9jVQLwqfr0I/tNTjSHy1hgHCVwXJhtOr05
	 EGIVgf16cZgJDNrPceIYiOLQ273+DVSwFkSWoTHwwPjJXvQwZktus3Ep+OrR1cnMYwnDP
	 FhYWGnIaPxJVGUJfOma+/t1OYgMpsJ4EicLBBoDCKDXN+CuniwKwExkY38f+7Idju5O3L
	 W7JyuypuE2FVr6OzkZoWVhF7X1Cx3d9mB2qqDkl5eiH2ixv/8RdjsDXDO7gyK15Ps7WzB
	 GuLlniNTt7OqcWquWPzNJ3poN4XiqoxLJqB01v6hn4Ee2OhOQwXLqOwIyoKHU5311rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O8f5Bgo7;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3B9606A68E
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3B9606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O8f5Bgo7
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so18197915e9.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796919962; x=1797524762; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6QwT2YMWEj/+FPOZ3iHSM4LhBWzaDMTU9J7FGp1hoo=;
        b=O8f5Bgo71aX/vAfSKXpdQD1BVHjFE8xHZFS+FFwnOYdm7giuI+VFcsgNl7Sp8ZNS53
         +RET7BMIx1+5fvQdCUcUnWm+kWclJjA7PGFlUcApvFBv3+rvF9sGS5uPi2/oOB0NHoV0
         LWocIXviIzaOeg2JyTqXoxtePE/TFtqOh0HGNfOCVVoiwm4ObT0+Ae2PnuNjM0o9XQ0o
         Onr6HwFnKWVfyFM9o+ucfHOUWN/IEF/uK/V0+VB7Nm7ES7KHZ5TNISvMtBQ6RIs1bbUY
         uKgMp/uZtAjo9T9INz1AW4jjbz+MjnGEYEeeWi+mWyYiuiD2b8AjIhPcPikr8hKiKCBw
         yasQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919962; x=1797524762;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6QwT2YMWEj/+FPOZ3iHSM4LhBWzaDMTU9J7FGp1hoo=;
        b=dzC4SVe8Tj1xBIgenwkPnXZ+l9+Mwy/1EA1W+ShmVdG6R4N8QlIfz7qH4df7qW2D/H
         IBKHzHs4DRvLC+5S9oD8xS+/FjtsOfhZqM02JyvehsM7MYMWLvhuRkOqQR0CHEYzefLm
         W9LwymYmNEbrUjMzZ0IFRAUXi8vx+oxFRP87akFXsIQY/ZUnDQCQB0yt/fmDRYr/lHY9
         Ea+lhfbIsKcJ+OrfQ1soBwUEEHMKE0E+Q9Loyn5eVNc9Dg005UU4bvQ+UzjMhVy+05C1
         PthJDd6b/s0FdKoVXhnlFoYl7xIU5eoXMnCSWMbIpTJ5H6hxmbxMQZF6J369phnLUUIy
         /uyg==
X-Gm-Message-State: APuU4Z8WUMFS4uvgioYqYCa4g0sFb0qsmC3qqVH1Sxd8opDXYMn86n55
	AGHWmrQ4nOYxy0PYn1MsPFGA9tTUrYea4zDOh+f62UZf7PzreMmy4NcbeisGPzN4/MA=
X-Gm-Gg: AZFdTZc2UMmbgNjXC87CoigP82NQlWiY5DjgyBe7TFlxnCLz5+Ew2PkeqKhbhEsyU6X
	mqRG22VwZmL7tXrvJUIqRYGLswSUx4qcAkEqiNTgsvY8JECoXypP6cH/epeAEHYN7rJK1sNivXl
	Ln1E1nbqbzK8c4OsIObbuV0Z98pcF074VhWC4nxZiT13URW+z62ef8D5PCJJSr5f60lTNPH/vOI
	ms9uqXSnOuXQwWmK3zao0vyRxYUpXl2mMyWzkzl8oYDZ6M4rmnY9Lui+zLltc4G/XLoRVFUCIre
	Z6Jlw86oiGl6d7xxswS8ewAX9q/xnQqiVKMsmf6qjeTzLAU9+4mNlR3Y/KzauS+oxkJv3SjzHWk
	KEHPTflIheOvFCeMKHMQHJNWu04nxX8iu2iiEB4qWIYbw99UMjM0UGAnIFwuW2KLPx3vV0cPIGC
	F/Xbf0bchAogE5xt8MAyyfY3ROiIcDEHo1LzLDnlP9oRniPWTJMvTvgg71vSX6Ua68nhPk3Oon2
	1v7EgN0STK9HFNrJ+MRFksSkMfxJB0xl0cLf015mm1LJpaB5LgqNrtmSvklk1Q2kJSLSK5daQkc
	Gz5pWPleqmDEjjD/OgeV8+a/GMFLpKFzLgFIzZb1UKSQYadgA171jw==
X-Received: by 2002:a05:600c:354c:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bc0ed1dec9mr135864505e9.12.1796919962004;
        Thu, 10 Dec 2026 08:26:02 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be58casm14402434f8f.17.2026.12.10.08.26.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:26:01 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Thu, 10 Dec 2026 16:25:26 +0000
Subject: [PATCH v2 06/35] perf cs-etm: Don't read past the end of the map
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
Message-Id: <20261210-james-coresight-jit-v2-6-981dc795deb0@linaro.org>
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

OpenCSD caches instruction memory one page size at a time. Perf reads
this requested size from the file on disk without limiting it to the end
of the map, so the page can contain ELF metadata from the file that
wasn't mapped. If a subsequent read for a different .so file falls into
this range, then it won't be decoded properly.

Fix it by clamping the read size to the end of the map. Now when OpenCSD
requests an address outside of that range, Perf will load the next .so
file rather than OpenCSD using the mis-cached data.

Fixes: c9a01a11dfe6 ("perf tools: Add support for decoding CoreSight trace data")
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

