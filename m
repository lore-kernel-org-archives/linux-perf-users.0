Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848996;
	b=vfCJ1q7avTn0K+2hj8yHH8HwbriERJAXJE5CSrt3q2/If+PRqfT1Yq85RaDfYdtk/S6V
	 x9R976ybjITjCZeul5xhMm5v62wnoiHZDvY/dHG5yC/EUz7hTABb6ir7SwA6HxnH54qcx
	 iF9//w+jB0xy5Q9yvtgvTIPc8adzUMl8Z+FTHEkyZ+MMkRWo6lDH1BZj1k5thXf5vdz2u
	 iuTcIBV8u5yRNzSCuwHVUtAuOkrG4eMA9zSlu0JYNjB5gw76hScoQUcMoiDQRs5xOeVkj
	 ntnZCvuJDt7LC9qc+bJK2ufVbndb4v5oTjlbDuCr9hbAuxOcdyKN7ctYCfIkFhvZMLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848996;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=CndI8Ocfhv4Jx+VEGtGwpVLeyGidnmfcZu5w+/OzBmA=;
	b=D/YFZ0NcwIFCQh/QwDCFDi5cUmIy0wieg1pBPjUkoOPM1byRLE8aggCI2BfAuVvhhywD
	 QZK2k1orafeXKEfUZIRxosGT9sNJv0tIn7hEEEWDe0wrwwAzgI0+7daodCZZnial4774u
	 g/BCTacgL9kMIu03KUAeBbHhEORJ6Spt+oLZyg1iBNV2o3Ym7LtA+Lexs8o9tPcCbvK3z
	 U6PlwrNwevXPftv0qmTjpAkm+usImhweNMxxyITXBvaFk0/UCR+f3rYvbX/vUjLkSKgz7
	 B+BdLRRU6IpA7qVJ8lBsOHnMFj3Fz2kO7a3/mg+599Dpq9Mbkd/kUqt4dqyYcVRbnXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AP6TVfAk;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25125606A33C;
	Wed,  9 Dec 2026 20:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25125606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=AP6TVfAk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796848996; x=1828384996;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=CndI8Ocfhv4Jx+VEGtGwpVLeyGidnmfcZu5w+/OzBmA=;
  b=AP6TVfAkpCADB0QT7ND9cjEMtwwhZJfcoctTf4/BDl7+8DLePY5LJpqq
   79w/9XHhnt1+PpDhIf7WC6ZZBrsJHOTlNgLhz0UDBmWs/TtxAXzKqcFeB
   BmkIj8BqFX+v2YDW60AVjZFVDpc+WwwGoP7qF02pF0D/CCKgyYS7eYjL1
   T6QzFkZrT1dmOhvXnVCkDZnG4yB6pdg8u1G6CDgbx1sdnZkga54q8VoB+
   xNG0wCupeW3TeOjH2mDN+Yu1YYcgP1G3IgWKBgihjq6Z8sNVCuiHd0dnG
   nJxJzW9TaG9pUrig8hgOO2LnMYOW8yeQMTWDXv0Q13kUDefOOEsShXj/i
   g==;
X-CSE-ConnectionGUID: Q6226asqTgS1o5Mt2+b3cQ==
X-CSE-MsgGUID: SZan9Ak5TDyUH+NGQxIvEQ==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36430363"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:43:15 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:6479]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id 1360434d-34ff-4b98-a46d-ed063de1b1d6; Wed, 9 Dec 2026 20:43:15 +0000 (UTC)
X-Farcaster-Flow-ID: 1360434d-34ff-4b98-a46d-ed063de1b1d6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 20:43:15 +0000
Received: from u34cccd802f2d52.amazon.com (10.106.239.16) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 20:43:12 +0000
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
Subject: [PATCH v4 2/3] perf/core: Allow userspace to select a device PMU's CPU
Date: Wed, 9 Dec 2026 14:42:22 -0600
Message-ID: <20261209204223.2830795-3-harisokn@amazon.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209204223.2830795-1-harisokn@amazon.com>
References: <20261209204223.2830795-1-harisokn@amazon.com>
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
 kernel/events/core.c | 68 ++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 65 insertions(+), 3 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index cd39c8e48f64e..ce89e7a175681 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -19,6 +19,7 @@
 #include <linux/hash.h>
 #include <linux/tick.h>
 #include <linux/sysfs.h>
+#include <linux/delay.h>
 #include <linux/dcache.h>
 #include <linux/percpu.h>
 #include <linux/ptrace.h>
@@ -48,6 +49,7 @@
 #include <linux/parser.h>
 #include <linux/sched/clock.h>
 #include <linux/sched/mm.h>
+#include <linux/sched/signal.h>
 #include <linux/proc_ns.h>
 #include <linux/mount.h>
 #include <linux/min_heap.h>
@@ -12982,7 +12984,60 @@ static ssize_t cpumask_show(struct device *dev, struct device_attribute *attr,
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
+	 * Never wait for pmus_lock here: this write holds the attribute's
+	 * kernfs active reference while perf_pmu_register() holds pmus_lock
+	 * across pmu_dev_alloc(). Drop the reference and retry.
+	 */
+	if (!mutex_trylock(&pmus_lock)) {
+		usleep_range(5000, 10000); /* avoid busy looping */
+		ret = restart_syscall();
+		goto out;
+	}
+
+	/*
+	 * The PMU may have been unregistered, or have failed to register,
+	 * since this attribute was opened. Nor is there any point in moving
+	 * one while the system is shutting down.
+	 */
+	if (READ_ONCE(perf_shutting_down) ||
+	    idr_find(&pmu_idr, pmu->type) != pmu)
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
@@ -13001,8 +13056,15 @@ static umode_t pmu_dev_is_visible(struct kobject *kobj, struct attribute *a, int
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

