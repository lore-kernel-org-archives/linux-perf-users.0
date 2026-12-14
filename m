Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252760;
	b=sDc68CK9NceAr4c7pt7J92xyZbHpN+rT7XRUEXMkmW7RYARmi4DBFLmUi4U2qj7HDQzz
	 SGGqHbQ17GrWEDmkTxbPlKit9u0ZCFd5mssWZklgRsrwbz37KFf2swlZBa1A2sY/Mknen
	 UDSNNTDhCQjvnMkTOMAytjgDrSGiH6GOtxHnd734pBE4zlC/7vEUHoTEbBTdrM8bH2PGy
	 lE3JZpPwACQ8CAdBFx3XL8kpcLieoarWGB/KZYgMfEjRkhou8YN2OMYnO8Dn+uMdob+1T
	 fSkbuYmcCobEchtD6g/e2HmxW8c2cryXV35yRoW3lwlmfN16Pmw28jRE6NU796Jsstw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U0YHdyo5xkk8RDtHSD24GxXKm7bIsSvqmW0utzHZeoE=;
	b=EpqQOVjvwga8JAttn5eVxH0VJfp5v6k6obTx5BTgOUV9vlE5oXd6WhW5i7hXEQ5DYoW3
	 b+wp4DxIQrN5Q07L6yp1snzBgXavW53xvNOw9Nh3PXjDcXmHvc3rjk9pUM7DVHN0Lr0Rh
	 1AzSEEesV2Qgi3esYFd2ywOhIE6yMzArEPmQ3tKXj/rCjCJ/HIpl8kwy6ZT4isuckVC35
	 VrPNMokR/zY0XncKdvm4LP3jsgvXSTkGXc0plXg8oMXUaNkh/E8kFM1EMAL0tXo5ZBIAa
	 +DlaDWF8YfiH0oNFBhMTq8c9g/XvcqTlhb68spLgnRk5U1hEhppLRSMZ+duS8JD4vew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnLv6JO2;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF20606A329
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 12:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF20606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rnLv6JO2
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b863a0a63cso1651083a91.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 04:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252760; x=1797857560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U0YHdyo5xkk8RDtHSD24GxXKm7bIsSvqmW0utzHZeoE=;
        b=rnLv6JO2XaXEIPVDZtP/3UfukZUWsI3Z6eqfqkgvrX//mSzk4RfcKQMufH3suZF9Ky
         zSvtU6Ss3Lo221rabk0WpcpnI90v0Q21eKjWz6VbahLFjh6vTwBD1SRL84WPsVRZAKWH
         k0c9OpZYlcxXylaCMWw1V7pnN44sUWXaKRp4STDyeRrUvWXy6IVqj8a1zhmskHo4t7co
         9RLuCBLBwDa3DBj/dvcBtfp+lsV6A5M1+6t5IfA57WcxpY3uN5wS92FwJJWDgwiSSmUl
         juVgI4hNa3oT7P8d4S2GsS9+B7Byt+wdr5wVfsfDw51AzDrC6fiSGWVKuE9ZOWgueU9d
         17ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252760; x=1797857560;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U0YHdyo5xkk8RDtHSD24GxXKm7bIsSvqmW0utzHZeoE=;
        b=TO0NZIocdbWw6Uunh8dSbGZKyZDmBWJADVI2rgcQNou8mFgHxh8t0GZXhHm7OcQXwf
         fDBBfXnOBsknCZ9NPo3tU6MZ9ozlHSP4Ro2ObOIeZYxUoGJq721b63jdumafNjecviPr
         2DOQuZWtmO2UkfKM8XOJii4emvozc89KdKHZvr1yZdd+ssDzyCRXVI/hFbungNG+rCka
         7hxnTinV6NFjw1nMdZFjIXy1bsf1R10vnN5G6q2L9h0mStjCnsKuYb/EgDYa9qP2vn/n
         SeFxNOpOUHRR5DCu5RWuU+xE2iOxUqHXF+ul1/EIHxQVkbGGPvR759Uu3erdPwWPwCus
         q28A==
X-Forwarded-Encrypted: i=1; AL+hErE/wFF1OjDE56s36it6iwtsgDcfLpDauBCUkny18XbTLWePG1XILrXswRrbYBIVrCGe1PZ9otHlrolYQVp6oh9D@vger.kernel.org
X-Gm-Message-State: AB4q+uG5XEH9rWKh1QnoJL0UxAfkrsv8oUwXtHb8J4YSDHIhBjrQE+kq
	9mT4HuSMp3WtOLs8CNV3AaTxw13zoOws8TzsMB6X4OlE8m7flEhhpQcs
X-Gm-Gg: AZFdTZcRHG0Pe+wAC+mSqXORlhKD4TZvRO7fZtR3wgOO64jhqS5Ux3LxpX5WnPSOlBK
	NUgd6xfQDlGkC1hrUIhuQ4yoi3OJF4wz+smeNaWi5aSV8I8BcIqKkcePjqqechbYiAZZlvaIkPO
	hwjeSWLaqabJo/2sD9OZSU2X4229+55cj1qYTKaxOZfaHvf5nhI8pjl643pwWYfqqUavjmUAHWF
	IbqpWOhSKWlIU3JQ6TbvDk0NOB7g+J7s95/Zo+SiCZpkIhE7UhXG1EvFgeNfN+dg5tDbBWZHjoi
	C9RR3BYeIX70vWQQ5GZvFsnefSvhTde2EQmwCoY23Vae1sJ9jpOW7vl9KatMC9Dm68ybkffGP5S
	+uoFSEl0sPgs2CXRfaNzTOuu24hjnnuZQGROJagk2ULNrTDdFzl/ji+sICo19KELEhLOJuc5vX+
	giFw7fGEoLcHuVB9Gp31UFM6sbs3jyDbzTD3pztG2hcYtr3Dg7891vByAq2JPmih/h6yk2TYl8i
	J0PjtLfjgKmQCWscgDRZAtIVbAzqLubxcfZUn5XN+9SHyQ5HysDZ/p01gNy3paOUB7r9BwcQbiv
	sdx1F5s+yrLOohu9tjJpbeHrKdqBpTDPn+8lXXtQP6Cx0mAdGTSKvgisZQ==
X-Received: by 2002:a17:90b:388b:b0:3ac:7c52:fae5 with SMTP id 98e67ed59e1d1-3b8ea0267b3mr4710269a91.50.1797252759651;
        Mon, 14 Dec 2026 04:52:39 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.213])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm16810635a91.13.2026.12.14.04.52.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:52:39 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: Hari Bathini <hbathini@linux.vnet.ibm.com>,
	Tejun Heo <tj@kernel.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	Qing Wang <wangqing7171@gmail.com>
Subject: [PATCH] perf/core: Fix missing namespace and cgroup sideband records
Date: Mon, 14 Dec 2026 20:52:23 +0800
Message-Id: <20261214125223.3150-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a per-CPU event opened with pid = -1 and cpu >= 0 requests only
namespace or cgroup records but never added to the per-CPU sideband
list. It therefore misses those records.

Fix it by adding attr.namespaces and attr.cgroup to is_sb_event().

Fixes: e422267322cd ("perf: Add PERF_RECORD_NAMESPACES to include namespaces related info")
Fixes: 96aaab686505 ("perf/core: Add PERF_RECORD_CGROUP event")
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
---
 kernel/events/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..47b6f16e1260 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5366,7 +5366,8 @@ static bool is_sb_event(struct perf_event *event)
 	    attr->comm || attr->comm_exec ||
 	    attr->task || attr->ksymbol ||
 	    attr->context_switch || attr->text_poke ||
-	    attr->bpf_event || attr->defer_output)
+	    attr->bpf_event || attr->defer_output ||
+	    attr->namespaces || attr->cgroup)
 		return true;
 
 	return false;
-- 
2.34.1

