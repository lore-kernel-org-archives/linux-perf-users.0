Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689957;
	b=Be835mmx9mg2cE/NSvRbqjgnaWPKpciAebQnFqq7Qroin5Yw9BgYkgCfsWvrHTbbOL9b
	 PErHFzAaSxOFgls5K6yPYUA6RbKH75T7U+Wa32KR7xBDz+82KpdNSK11+vyIFBy5GSwux
	 7btOueM3o+dhHGLaKER0nYP8xT+x8yH2rjGwToPW4OAxvCS5TfZp7dmZgeyiSTUuVgW5u
	 W3ceFxoJHOWl9VEUsCOW/WcJdLOQpu02s8SZ/CVxKP2Dg8sLf5zhxnz9RBGaHTFRaHRG5
	 6XW+dyF3kFMlNryqyyIIhHkP0idCwsDcLaFbfLKVmVZV1kpscZJUkQ5eWixqhKqRuJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=UdCSgDUL3mYpRRXqGeY1iOS4Z4mMkp1d5VWggD1p+9s=;
	b=feg65WtBcuUG84QUHGWZ3aCIiMFj7Cbx453M0a7q74cJVGiW9Whk1hA6aVUIeSqDUK3r
	 e+jzhtvEeiz1S5e9V1X7XBstlLhrWgLN/txHV2xcolxgBOnOY9Kb1qDeMQ4V4wyE1k+MU
	 K0SRYQG0lgObCNypaIQrGFCwvEEHngi4RTJStuNuCk1xbW5xvtLXPUMw62rzMlA7PeBWy
	 nTIig+vubf4XvBH3nJLGl1OQgMYrICTmlPRdUofrl/KMGZ9xWEQ2qBHU8NTthy0SEZWRW
	 BGG7SFwmr5Rm6MPshTTLvrtPv12Go6asgHnrrN4IUR81RLiEe1gF4SyVPVxp9KMJ/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ctshao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ltGoZUIa;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A55F606A695
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 00:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A55F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ctshao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ltGoZUIa
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4dab94dc3e7so5216912b6e.0
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 16:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796689956; x=1797294756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UdCSgDUL3mYpRRXqGeY1iOS4Z4mMkp1d5VWggD1p+9s=;
        b=ltGoZUIafopjyjZH2nxTkyDNhlwc4d9norRln7+jB1qk733vm8bDAUwlcwt6XVPBUq
         2aKHX6/xfJGZ43gtQsVAbw3z0j4z0jjlqo0othT7DxMlNap/X+ORSBq+p1lmV6RlqjYR
         7VubXTLMnOV+d4xwLsP3a9jIZ+4DPD28t0jg7m73vDPXjh1RA/UPQP6Rs9eOPATMzVNS
         dJhMUMlhpZAXVu6odqVXZIx5PmQ2GSezb9NYWKS8UJBlnrotsoIlTWLZaN/2ckW/3VFZ
         SLyt2QWT3eliwWELUO7JpuIE5jl4KvXQ/ao4kMLJmmO9ryK4RmrQJVCdf+zpfzlZk1qv
         OHzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689956; x=1797294756;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UdCSgDUL3mYpRRXqGeY1iOS4Z4mMkp1d5VWggD1p+9s=;
        b=QYoIY8lT5WjRKfZ8W3bBtvzLn+n0UNPWwUO67WTwe7AyUmbS9/hiroKsnSDZP9Ld9Z
         XtSZ6+XuMtTA156XQ53Uae0fu+RHbAHoY2cY1Jn0am3UdL0tkpi9PJ4YYhaCqhiq3uhi
         M9drDCf9APJeu/YkunoFBMSwk4pU+lRQ5MIfDpAxqoJdJfd+tXNinaml9gnUrdAVa/lL
         HzFdfae0rfXxlOj7FytEXVQgxbmKnfxDXgtXtOXo2GyWYbpEJYxlOF/j0UhJhg8SqIiC
         +cFPPDR2LhEOWEnIOuyVtGCM51beLl1dnho0JLii818gBm0JCZKZ7Q9DEG/l3yejFwAX
         Jf6Q==
X-Forwarded-Encrypted: i=1; AL+hErGjUAIjKXuEaGrYj5Yv2l6Xlm6ctb4bbUreHDhlXFljmLyxmcC6bS9BM71MXODCdl904k+tybMPAvqYn4YlwoKQ@vger.kernel.org
X-Gm-Message-State: APuU4Z96W1hEgnIUBnFYtmlq8jbET2IsrkN5E3Lr+CgkcNFLy2uoVJ7O
	X7GAzmSLOiZ2o3U1PQZygkfQETy6Q3kbTAKu8LkvAD93Y8KK1s3fuJxvI/XJzGMEKjiyrQ0ck6a
	fEgOOtw==
X-Received: from ioi24-n1.prod.google.com ([2002:a05:6602:c658:10b0:9ea:82ee:9a23])
 (user=ctshao job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:4f60:b0:572:f1d1:d6c2
 with SMTP id 5614622812f47-57f205e37a1mr13343876b6e.18.1796689955712; Mon, 07
 Dec 2026 16:32:35 -0800 (PST)
Date: Mon,  7 Dec 2026 16:32:33 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208003233.2129953-1-ctshao@google.com>
Subject: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read hit/miss metrics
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

Add L3 (System Level Cache, SLC) read access rate, hit rate, and miss
rate metrics to NVIDIA Tegra410's uncore-ucf.json using UCF_SLC_ACCESS_RD
and UCF_SLC_HIT_RD. On Tegra410, the SLC in the Unified Coherence Fabric
(UCF) serves as the per-socket unified L3 cache.

The metrics are placed in MetricGroup "UCF_SLC;l3":

  ucf_slc_rd_accesses: L3 (SLC) read accesses per second.
  ucf_slc_rd_hit_rate: L3 (SLC) read hit rate (%).
  ucf_slc_rd_miss_rate: L3 (SLC) read miss rate (%).

Clamp the denominator of ucf_slc_rd_hit_rate and ucf_slc_rd_miss_rate to
max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) so hit rate stays <=3D 100% and miss
rate stays >=3D 0% under counter multiplexing or boundary skew, while
keeping ucf_slc_rd_accesses on the single event UCF_SLC_ACCESS_RD.

Signed-off-by: Chun-Tse Shao <ctshao@google.com>
---
 .../arch/arm64/nvidia/t410/uncore-ucf.json    | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json b=
/tools/perf/pmu-events/arch/arm64/nvidia/t410/uncore-ucf.json
index 9cb964f7c53d..8df2498da49b 100644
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
+        "MetricName": "ucf_slc_rd_accesses",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(UCF_SLC_ACCESS_RD, duration_time)",
+        "ScaleUnit": "1accesses per sec",
+        "BriefDescription": "Average L3 (SLC) read accesses per second.",
+        "PublicDescription": "Average L3 (System Level Cache, SLC) read ac=
cesses per second across all sources and destinations. On Tegra410, the SLC=
 in the UCF serves as the per-socket unified L3 cache.",
+        "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_hit_rate",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(UCF_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_=
SLC_HIT_RD))",
+        "ScaleUnit": "100%",
+        "BriefDescription": "L3 (SLC) read hit rate.",
+        "PublicDescription": "Percentage of L3 (System Level Cache, SLC) r=
ead requests across all sources and destinations that hit in the SLC's L3 c=
ache or in a peer requester cache.",
+        "Unit": "nvidia_ucf_pmu_"
+    },
+    {
+        "MetricName": "ucf_slc_rd_miss_rate",
+        "MetricGroup": "UCF_SLC;l3",
+        "MetricExpr": "d_ratio(max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) - UC=
F_SLC_HIT_RD, max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD))",
+        "ScaleUnit": "100%",
+        "BriefDescription": "L3 (SLC) read miss rate.",
+        "PublicDescription": "Percentage of L3 (System Level Cache, SLC) r=
ead requests across all sources and destinations that miss in the SLC's L3 =
cache and peer requester caches.",
+        "Unit": "nvidia_ucf_pmu_"
     }
 ]
--
2.56.1.987.g2ec0ab4260-goog

