Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771207;
	b=qn+9YesvX05PmLHMcsWhKy6q+IjpRLJiJpWjFhNifO143UpixVh5z5fJaUYqQfh8gVAw
	 rz5YrqjkzT/rMAeRdlNxyZkNEcIBJGOVw93LC1EJwkGnZJqHZcoOOG+idD+zzytJaRHv7
	 F7Iy7XGckgsv8ZmbTablfpQvfp4wZ41NsiHKXycdiTANUdXB9put98eJNBf7K2FiBCZH2
	 ZklgrbEQKRq4t/Ip9f01xFowiraQeDhIi0tOXPEolLXXlz+feBKJf5QGt4G5eb2G74AfI
	 R6PVOuAUFs7pUqS25cE2jXOFjJ25M6P6wEP9TFSEKTnrkI0GfJpYfG0fnLCNi1e3hVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771207;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=grjZgE7BonBXeYyMG+P84KYhOveUqx/QuLksuGed0mE=;
	b=20C7somU8lt4BpcOLRdHFLZAId/tnHZs7rLE+lrMvrVl3ggDVZ6tMPykN/oIfhF5jqZL
	 WnQn+h6NgQmNgboLhNgsm2F3JHphBe7iqIbWg+NgdAFVQ+PqTIeaOgXebjO4sy26cchhf
	 +nMLG/WIaKDJO6zbsFcY8BckdpFoGtc+Sla6W3t5r7a1stjh0yOhN2MNjHh3FlgvMJmdl
	 q7aaGtbZzqNyxcxLj4HafM50tphzOK9m2DphsWIYszkmvO00VgZr4jU9/dyvdTQZO0R68
	 BPTmactU0mmsWvCwODnJhrLDyQNBHGnmN/XQunBMv5262zCe2PywpvrjNXhWu90GAfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=s5dC0Pm7;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CE1606A330;
	Tue,  8 Dec 2026 23:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CE1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=s5dC0Pm7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796771206; x=1828307206;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=grjZgE7BonBXeYyMG+P84KYhOveUqx/QuLksuGed0mE=;
  b=s5dC0Pm7cjqpgvjM8a0UE91rz4it5nL5eeAXCs357XivTp5WElogMss/
   +nj46JvCUbpsnndNSGEHI262moYJuygM6wUvpz3z/LVXl6FVAZOSWc7aU
   3oRzSviKKkKphvx4FHOqlpJtQiI19UGo4usUJIIobn7kA5a7uzrVQH3d4
   1oEF3nSZVgslhtIMAPKQ7GJ4hZbSB8nQMzeHSdnaGj9nAAuUdwVfmsKJF
   SI6xi1u39S3PcYCrjkhOg0BifrOnonJx76WJ6FHnrfBu/SjWEvAaYrJS+
   77dK9iPrtWYClWZOfeHsi5kfUN15ZxxaM9VIB0Q+Ua3V01gRuaEvjT6zc
   w==;
X-CSE-ConnectionGUID: BAyUmO8WS1WxbDyF/5XzYQ==
X-CSE-MsgGUID: VdOeZ/R3TlSYhT/CvIRnZA==
X-IronPort-AV: E=Sophos;i="6.29,85,1794873600"; 
   d="scan'208";a="36199020"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 23:06:46 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:7752]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id c53a768f-470a-429c-87c3-d396886e871b; Tue, 8 Dec 2026 23:06:45 +0000 (UTC)
X-Farcaster-Flow-ID: c53a768f-470a-429c-87c3-d396886e871b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 23:06:45 +0000
Received: from u34cccd802f2d52.amazon.com (10.106.179.6) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 8 Dec 2026 23:06:43 +0000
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
Subject: [PATCH v3 2/3] perf/core: Allow userspace to select a device PMU's CPU
Date: Tue, 8 Dec 2026 17:06:14 -0600
Message-ID: <20261208230615.2475762-3-harisokn@amazon.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208230615.2475762-1-harisokn@amazon.com>
References: <20261208230615.2475762-1-harisokn@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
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
 kernel/events/core.c | 63 +++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 60 insertions(+), 3 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 872833dde6374..ac45cc22bb350 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12982,7 +12982,57 @@ static ssize_t cpumask_show(struct device *dev, struct device_attribute *attr,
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
+	/*
+	 * Try to acquire pmus_lock to avoid deadlock. This write holds
+	 * the attribute's kernfs active reference while perf_pmu_register()
+	 * holds pmus_lock across pmu_dev_alloc().
+	 */
+	if (!mutex_trylock(&pmus_lock)) {
+		ret = -EAGAIN;
+		goto out;
+	}
+
+	/*
+	 * The PMU may have been unregistered, or have failed to register,
+	 * since this attribute was opened.
+	 */
+	if (idr_find(&pmu_idr, pmu->type) != pmu)
+		ret = -ENODEV;
+	else
+		ret = perf_pmu_set_cpu(pmu, requested);
+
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
@@ -13001,8 +13051,15 @@ static umode_t pmu_dev_is_visible(struct kobject *kobj, struct attribute *a, int
 		return 0;
 
 	/* cpumask */
-	if (n == 3 && pmu->scope == PERF_PMU_SCOPE_NONE)
-		return 0;
+	if (n == 3) {
+		/* Writable; the core picks the CPU. See cpumask_store(). */
+		if (pmu->scope == PERF_PMU_SCOPE_DEVICE)
+			return a->mode;
+		if (pmu->scope == PERF_PMU_SCOPE_NONE)
+			return 0;
+		/* A scope cpumask follows the CPU topology; read-only. */
+		return 0444;
+	}
 
 	return a->mode;
 }
-- 
Haris Okanovic
AWS Graviton

