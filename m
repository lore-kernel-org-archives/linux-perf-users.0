Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673152;
	b=5LUASOoMNVOYeHLhSFmvXGjQjrmDZIYITalXfOvEk+yMgGNd/SHxA/Fq6NOIM9nGFBTy
	 z94ptnFP/LcEnPNgFeoUL2BPanZ2HZ0wi4avhmd9TdTZIfdFj5MSlohqQNFtgdhOOZQMV
	 kUEhZuMGLqtAihnrQJm205B14X410sGxopQOgEWilHcwKmlnagNOAq3g7xI+BGqRvfCvE
	 GdKrZViCXTJS6MHFYual719PfdUT9VtVpcbvLD1u7dEG90skGZMFU1wWX49nYo9RqQAkc
	 lJt005aZB8HA2ZtLGdhd6/PXdLNJkw1C6gxyqaBlJvuyRhEQOBr3AfBRYEe6fLhpVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673152;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=DXz93vY5b1+dGgeSdZ8bwcA3o4s5oIyUld2V1xLjzJc=;
	b=PnQb8+Eg8qZeni/TQEh6rbuxnTM0jtGu1/WHkSbsiClbhyl6iBuYnFIi/RELDtEzOZJu
	 mXMS0ef89mwQ3b7aenhTEPWNzbrD9DkfYTA+/7lpUnAQO/+2wm01YEkzBlmTrh0BUuls/
	 EN3e8zHYEOl2I35IIF5fhYrj2WoyudFJA7+rteGAZSiceEmw9rkJB22AtEiegknobgsVJ
	 km+mxju8gPl9rNfUv2ve14GEPHPPxto5kfUVLmEJPuRgrvcAwK4hpxH0MkKMNCtqy7yEZ
	 xiNAFrmhjOHWFrufDc7sg4xs+UijjOgX2XB38XucGdOgoC5LrHkkNJrLWcwwUFxg/1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nXm6VgXU;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 249BD606A32D;
	Mon,  7 Dec 2026 19:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 249BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nXm6VgXU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796673152; x=1828209152;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DXz93vY5b1+dGgeSdZ8bwcA3o4s5oIyUld2V1xLjzJc=;
  b=nXm6VgXUvWafS7nVOAdhnZA+7s66SogXW6DziZ9mJzpv66jD+Mn3fGD3
   d/1GtbBRYs9r7jrEF0Y6PqUs18x/aYPDN/L9z1AqSEgan8ZXNMxZ6hQeU
   eOyn1mztk7CtbMaJWLLcxVOwCDk/fBzYtI/oR4DV+q56ghp4zj/vrotnB
   92Ga3pVZIksWEmIDWkk23iS5WnBPjaGH/2YSOFIhJXVeocAQb60WTJvlq
   gc+HROSMLQtV/dJZ4QBE16cPP6Y/MOFJuYWyzmOYNeyogFjaRWA+sF8vj
   N5+qlljHADtxT2jyu7viyAfbxH3D5vHBVr3FXQ4VVEf06LWk7pOBOsKhC
   w==;
X-CSE-ConnectionGUID: cPpFpC3XQ8+S9zSEWb23WA==
X-CSE-MsgGUID: J/mSdH5sTfeFTmrT3uUriA==
X-IronPort-AV: E=Sophos;i="6.29,84,1794873600"; 
   d="scan'208";a="36139929"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:52:31 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:8386]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.42.230:2525] with esmtp (Farcaster)
 id c98efd49-4b16-4db7-92d6-ca4c10e3b9bb; Mon, 7 Dec 2026 19:52:31 +0000 (UTC)
X-Farcaster-Flow-ID: c98efd49-4b16-4db7-92d6-ca4c10e3b9bb
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 7 Dec 2026 19:52:31 +0000
Received: from u34cccd802f2d52.amazon.com (10.252.141.14) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 7 Dec 2026 19:52:28 +0000
From: Haris Okanovic <harisokn@amazon.com>
To: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
CC: Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
	<jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
	<adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-perf-users@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <harisokn@amazon.com>
Subject: [PATCH v2 2/3] perf/core: Allow userspace to select a device PMU's CPU
Date: Mon, 7 Dec 2026 13:52:05 -0600
Message-ID: <20261207195206.1641865-3-harisokn@amazon.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207195206.1641865-1-harisokn@amazon.com>
References: <20261207195206.1641865-1-harisokn@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

perf core picks the CPU a "device" PMU (PERF_PMU_SCOPE_DEVICE) is
counted on when the PMU registers, and perf_try_init_event() then binds
every event to it. That choice is only revisited on CPU hotplug and
there is no way for users to set it explicitly, so in practice the PMU
stays wherever it was first placed.

All of the PMU's recurring work therefore lands on one CPU. This is
problematic on systems which reserve particular CPUs for latency
sensitive work or confine background activity to a chosen set of
housekeeping CPUs.

Make the 'cpumask' attribute writable for device scope, allowing users
to rebind PMU devices outside of hotplug by writing an arbitrary CPU
set. The same migration rules apply: user chosen CPU sets must contain
an online CPU that's accepted by the PMU driver's filter. Writes fail
with -ENODEV when none of the given CPUs satisfy these constraints.

The attribute expresses a preference rather than a guarantee. Hotplug
may still move the PMU, e.g. when the user chosen CPU is offlined.

Signed-off-by: Haris Okanovic <harisokn@amazon.com>
---
 kernel/events/core.c | 46 +++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 11c50b686764c..62fe9510b7108 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12967,7 +12967,40 @@ static ssize_t cpumask_show(struct device *dev, struct device_attribute *attr,
 	return 0;
 }
 
-static DEVICE_ATTR_RO(cpumask);
+/*
+ * Move a device PMU to one of the CPUs written here. The PMU gets the final
+ * say: the write fails if it cannot be counted on any of them.
+ */
+static ssize_t cpumask_store(struct device *dev, struct device_attribute *attr,
+			     const char *buf, size_t count)
+{
+	struct pmu *pmu = dev_get_drvdata(dev);
+	cpumask_var_t requested;
+	ssize_t ret;
+
+	if (pmu->scope != PERF_PMU_SCOPE_DEVICE)
+		return -EOPNOTSUPP;
+
+	if (!zalloc_cpumask_var(&requested, GFP_KERNEL))
+		return -ENOMEM;
+
+	ret = cpulist_parse(buf, requested);
+	if (ret)
+		goto out;
+
+	mutex_lock(&pmus_lock);
+	ret = perf_pmu_set_cpu(pmu, requested);
+	mutex_unlock(&pmus_lock);
+
+	if (!ret)
+		ret = count;
+out:
+	free_cpumask_var(requested);
+
+	return ret;
+}
+
+static DEVICE_ATTR_RW(cpumask);
 
 static struct attribute *pmu_dev_attrs[] = {
 	&dev_attr_type.attr,
@@ -12986,8 +13019,15 @@ static umode_t pmu_dev_is_visible(struct kobject *kobj, struct attribute *a, int
 		return 0;
 
 	/* cpumask */
-	if (n == 3 && pmu->scope == PERF_PMU_SCOPE_NONE)
-		return 0;
+	if (n == 3) {
+		/* Writable, the core picks the CPU. See cpumask_store(). */
+		if (pmu->scope == PERF_PMU_SCOPE_DEVICE)
+			return a->mode;
+		if (pmu->scope == PERF_PMU_SCOPE_NONE)
+			return 0;
+		/* A scope cpumask follows the CPU topology, read-only. */
+		return 0444;
+	}
 
 	return a->mode;
 }
-- 
Haris Okanovic
AWS Graviton

