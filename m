Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289348;
	b=afHEIg+0cSkDdsy4ws5YNntFm1oRCRoCJk3pZnsAePtAzqlQ/PzzHrvesJFkZKU6nL4i
	 3hDml2nwWOMqlhnTaNC1wULpAPlygAiM57mJrSTovTq1W6EzWeMv5Yco0r9kIE6YNXqA0
	 ABIWSCipEt9rSyg/P/YkrVfOUNiC8vaESXEfXjq1Y2TPxEpbfuUmlJRBz4TSLwRtm19nQ
	 pkX0n3U79TmWmrVxlpjA2M/h2HGmOsZ4XOwiW61X/vogSAYna3on9KIw0KELdDSDAEFbE
	 rAe4uLeiGBT1rQkx6qHFRtKcDZ2u15VKVEb7EZ0NJgC/VOK1iUkCqmb2wEY5EkPEkDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9P9H0RlPi5Q4kPu0sRcLHkdv1BgTrVHHSrBxC6E9xoY=;
	b=zd1jWTR8IFBbxllb/CIAOUqxr/+7nKRRHOyAubJH7ecBhUm2CqTxatRGWr38hj6mxj1z
	 6BNG8rzVnFTYLtzOwU+VVB84txrIIqdfXGQ8i5UAOIHGNV/j149F5rFT/0cA3j66ATsOh
	 tqlb73IQMra4pGWfFOQRfK9IOk1kQIdrOz79bN0hESgNeaOjX+76bNUrDS7LLpzHsfvQX
	 DW5QMCdzYaGvis/hjDHaKYxgdfrk05uCB7XzV1Kx8X9CfcNAMDouCrZ0vsJbjGRwdaXlx
	 kh4zn31tReNUpEVUK8MSwG5f28B7js7NTJKCBmg0rSjEFox4XNdmPYzSI5HlXDeW9vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ctshao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BjfP0DAI;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1149F606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 23:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1149F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ctshao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BjfP0DAI
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71c17d920f9so170068eaf.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797289347; x=1797894147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9P9H0RlPi5Q4kPu0sRcLHkdv1BgTrVHHSrBxC6E9xoY=;
        b=BjfP0DAI0U87pSBVL/Wpd8xNkMy367LzwO35V3ptwAdC86jGNz42/tFReQhUafL5Ic
         cF906WkxcVXwDmCJw6RVsc1vPuBjqoWRBkDvYxWqTK9T3O7OLTdmbIeMZCACQgB7h0I8
         Db7CFGqbXstTmTu0jy48qH2meJru06kLvmoyIumUj6KeRM+tgMe6YyLtfkMh6uSqgnud
         9Qtj0ZbiS5u0n7LAPVtnuoMasmIUJSns+76biX9Y+FcS5dvjt+zswzo7hnYKMr3akCAX
         N6a0/coEUNFtZ4FNzjc9aY4XFbQUQMvsq1Xr72vnwcg852i5sJc2AqB574mpV82/RzWI
         h7oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289347; x=1797894147;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9P9H0RlPi5Q4kPu0sRcLHkdv1BgTrVHHSrBxC6E9xoY=;
        b=QK2u74v45WoX8dsl+p7RSYOfxlyyTMduKKHi/W3OeDIej6lS2Ub8QxBdlBPzL0V+dW
         uHJlM+fkLYNq6RjUxGd7OB8QMRQBB492mYiXQSozG8n3eHshwDeT08cVRedsVizGpUgr
         7MU5cz1NbprJmGAo2UNMkHfFZrPs+zUXiu7CRaqfnO2kbeJ6bvDUKevgxqUZRwh7b/Io
         hRIor/5Rs2dcWTJ0klvU5Lk/v0aGJOETiX+4pUbREjiA/KMjckcOsGUP9hs3dMAlRXce
         c5eWexrm+VajSS3ulH7hojoD/2KeHcbb5/iBM2IHIDhkW+Hxe1tW6KRMVucl8DYxhTAN
         sWWg==
X-Forwarded-Encrypted: i=1; AL+hErEfUswCQ/A1UvjwHApPfWvkMRQGByysvubKYMgB42r10o/enBVtmAJ6qfQYVlI0sNp+jBhs7BbKSNYwgx3r5MM9@vger.kernel.org
X-Gm-Message-State: APuU4Z9OtASzjUNxH6r0FylV/zBBn/FkjcGF5XVu+ol3obEKEbjUjBPX
	EAspMW7fC1m2kOoLaR1yzV4G+dYN104o9wYHWE6vv0G75cZGS0MzZw9oU7bq1R4vSffQgx+ToNM
	228q3Vg==
X-Received: from ioru1.prod.google.com ([2002:a5d:83c1:0:b0:9c7:85f4:7637])
 (user=ctshao job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:f00e:b0:70b:9806:c916
 with SMTP id 006d021491bc7-71c623b68f0mr6748949eaf.51.1797289346599; Mon, 14
 Dec 2026 15:02:26 -0800 (PST)
Date: Mon, 14 Dec 2026 15:02:14 -0800
In-Reply-To: <20261208003233.2129953-1-ctshao@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208003233.2129953-1-ctshao@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214230214.1487114-1-ctshao@google.com>
Subject: [PATCH v2] perf vendor events arm64: Add Tegra410 UCF SLC read
 hit/miss metrics
From: Chun-Tse Shao <ctshao@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Besar Wicaksono <bwicaksono@nvidia.com>, Stephane Eranian <eranian@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, John Garry <john.garry@linux.dev>, 
	Will Deacon <will@kernel.org>, James Clark <james.clark@linaro.org>, 
	Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@linux.dev>, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Chun-Tse Shao <ctshao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Add L3 (System Level Cache, SLC) inbound read access rate, hit ratio,
and miss ratio metrics to NVIDIA Tegra410's uncore-ucf.json using
UCF_SLC_ACCESS_RD and UCF_SLC_HIT_RD. On Tegra410, the SLC in the
Unified Coherence Fabric (UCF) serves as the per-socket unified L3
cache.

The metrics are placed in MetricGroup "UCF_SLC;l3":

  ucf_slc_rd_access_rate: Inbound read requests per second to SLC (L3).
  ucf_slc_rd_hit_ratio: Inbound read hit ratio to SLC (L3) (%).
  ucf_slc_rd_miss_ratio: Inbound read miss ratio to SLC (L3) (%).

Clamp the denominator of ucf_slc_rd_hit_ratio and ucf_slc_rd_miss_ratio
to max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) so hit ratio stays <=3D 100% and
miss ratio stays >=3D 0% under counter multiplexing or boundary skew,
while keeping ucf_slc_rd_access_rate on the single event
UCF_SLC_ACCESS_RD.

Signed-off-by: Chun-Tse Shao <ctshao@google.com>
---
Changes in v2:
- Rename ucf_slc_rd_accesses to ucf_slc_rd_access_rate and change its
  ScaleUnit from "1accesses per sec" to "1requests per sec" (Besar).
- Rename ucf_slc_rd_hit_rate and ucf_slc_rd_miss_rate to
  ucf_slc_rd_hit_ratio and ucf_slc_rd_miss_ratio (Besar).
- Clarify BriefDescription and PublicDescription to specify inbound read
  requests to the SLC (L3 cache) (Besar).

v1: https://lore.kernel.org/linux-perf-users/20261208003233.2129953-1-ctsha=
o@google.com/

 .../arch/arm64/nvidia/t410/uncore-ucf.json    | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json b=
/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
index 9cb964f7c53d..6e81834c14f7 100644
--- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
+++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
@@ -760,5 +760,32 @@
         "BriefDescription": "Average SLC-to-memory write bandwidth for rem=
ote memory, for traffic initiated by a remote socket.",
         "PublicDescription": "Average SLC-to-memory write bandwidth for re=
mote memory, for traffic initiated by a remote socket. Includes write-backs=
, attributed as described for UCF_SLC_WB. Data-bearing snoop responses to e=
victions by a home SLC in another socket or a connected GPU's GL2 are not c=
ounted (see UCF_SLC_WB).",
         "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_access_rate",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(UCF_SLC_ACCESS_RD, duration_time)",
+        "ScaleUnit": "1requests per sec",
+        "BriefDescription": "Average rate of inbound read requests to the =
SLC (L3 cache).",
+        "PublicDescription": "Average rate of inbound read requests to the=
 SLC (L3 cache), in requests per second, across all sources and destination=
s. On Tegra410, the SLC in the UCF serves as the per-socket unified L3 cach=
e.",
+        "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_hit_ratio",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_=
SLC_HIT_RD))",
+        "ScaleUnit": "100%",
+        "BriefDescription": "Hit ratio of inbound read requests to the SLC=
 (L3 cache).",
+        "PublicDescription": "Percentage of inbound read requests across a=
ll sources and destinations that hit in the SLC (L3 cache) or in a peer req=
uester cache.",
+        "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_miss_ratio",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) - UC=
F_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD))",
+        "ScaleUnit": "100%",
+        "BriefDescription": "Miss ratio of inbound read requests to the SL=
C (L3 cache).",
+        "PublicDescription": "Percentage of inbound read requests across a=
ll sources and destinations that miss in the SLC (L3 cache) and peer reques=
ter caches.",
+        "Unit": "nvidia_ucf_pmu_"
     }
 ]
--=20
2.56.1.987.g2ec0ab4260-goog

