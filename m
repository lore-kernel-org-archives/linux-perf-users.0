Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872927;
	b=CrSfcp6CqhH1zffZ5DlpAbnlJmyGASqInYlfuqexdzra/ziizfpErc6YM8wEE96U9byG
	 lw+B2JTPg/Wv0s1PqYeS70IfXT9VZIsKTZQr5WaHtVfD+MaTzb66NvRxcdBMLnx7Nk+J2
	 JXhmdVWrfol3H9g0HYUJn0Fftt8ulrRxO5LkMCtfgOZtiFD3agODVjHLiQxRa6hGD6487
	 ou3XfP7CalipGI0XIIN/ddvzK54PKXACGy8J1AjXuOuRTAY1MiBwQeL2jkms2vFJc7Wgu
	 IP61Q6PR1zclIevpM0OUiIIoGfpTQJbW1Ta6ef2U4zNdjikq34lf8qCA9XTErFbogKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872927;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwMeOVtmLvo201HVzW6i9ZD1ATJ7QMNCmOleLpWKniA=;
	b=zdxSO7gwmj+Zfu3+RR1IrrTGnx2aQvTmL+2tHHJsXButDgoKvzix0NWUQR4UU2zV8b+I
	 pYFl3t3vxfUqifWgdV1fdfmRmX5uDgDiRAWaheOewROH32+6TZuiQyiTcShLS36JQbCCJ
	 U+eCQn9DKGtLVaOH2XGq7vujpkFoMS3VNdgqC3M6KzJ7HtTsSaWUEMH+SVkx3rpCecnM0
	 2VtW5UUGGR4x/CkKb1cAmrNgJlM/OAHxanHuYjRTx325yKSoRZYlO0+jT/tvbj2aRaccn
	 D5HHkrTc59LLDOC176/m+sDcJFgAC5wBpfStgTqmlNHFLrGiHOsYHpGvJu3d02UPs8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jdTl65J4;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E70606A681;
	Thu, 10 Dec 2026 03:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E70606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jdTl65J4
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796872922; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=uwMeOVtmLvo201HVzW6i9ZD1ATJ7QMNCmOleLpWKniA=;
	b=jdTl65J4pdy0VjjX2dLnr/ZaoDWTyj9U7o3uqQsGKsZ60pDvMQe8Rs3AdZAxqI+VYDjEbk1p1gt+y9Yl0owBJ3Yj1p0g9ZTZSKwAT9gHae/YOQyXUnx/+uwe2TfIHMQ5Pr2HOK//OEFOlWIMfelxbf8t8M4dH/2VJKByWJSiCCw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=20;SR=0;TI=SMTPD_---0XGvNbV0_1796872912;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGvNbV0_1796872912 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 11:22:00 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: acme@kernel.org,
	namhyung@kernel.org,
	will@kernel.org,
	bwicaksono@nvidia.com
Cc: john.garry@linux.dev,
	james.clark@linaro.org,
	mike.leach@arm.com,
	leo.yan@linux.dev,
	peterz@infradead.org,
	mingo@redhat.com,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	sauravsc@amazon.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] perf vendor events arm64: Fix Tegra410 load average latency
Date: Thu, 10 Dec 2026 11:21:49 +0800
Message-ID: <20261210032150.559129-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

The load_average_latency metric divides the number of outstanding loads per
cycle by MEM_ACCESS, which includes both reads and writes. Since the numerator
tracks only loads, stores incorrectly reduce the computed load latency.

Use MEM_ACCESS_RD as the denominator so the metric divides outstanding loads
by the number of load accesses. For example, 100 outstanding-load cycles from
80 loads and 20 stores currently produces 1.0 instead of 1.25 cycles.

Qoder, an AI coding assistant, identified the metric inconsistency during
review and helped develop and validate this fix.

Fixes: 86ff690f45cc ("perf vendor events arm64: Add Tegra410 Olympus PMU events")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json b/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json
index 59474ccb7417..af71ec6f90da 100644
--- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json
+++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json
@@ -630,7 +630,7 @@
     },
     {
         "MetricName": "load_average_latency",
-        "MetricExpr": "MEM_ACCESS_RD_PERCYC / MEM_ACCESS",
+        "MetricExpr": "MEM_ACCESS_RD_PERCYC / MEM_ACCESS_RD",
         "BriefDescription": "This metric measures the average latency of Load operations in CPU cycles.",
         "ScaleUnit": "1CPU cycles",
         "MetricGroup": "Average_Latency"

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.47.3

