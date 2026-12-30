Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648390;
	b=10ozW9IrUBEroXFEn1hanxwrZY9j1KulZv3JX6pwgduLDe/Rf+pH95U2GRKsEijcHDur
	 VS7FfRsp9anmIZpxvq5HzBTfYkJrImUMlzRzkBNXJU30iY0YloykXjo8JBrSXDlJo7Xcc
	 w3g7ZUccJv0wrR5z952sx79NZNa9YdHzlVlLsYBWpeJXYgi2w7EK6s1Gb4jBLcXwFei27
	 W4GPsa8IyLZYYBYckm4aSCfiSJeye5Bzeepj2dhP7jHyn5Orx9cBpzVBXHfYbvIYav4BG
	 E+eGdlxpJHjTKxBOLTPdAcpVEmrHuK1QdV2o2Cu1ZKpr0o5iG/yjV0TZafmsjRhs07A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648390;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GJKdf/Jd9e95wBBxrqdr8QWeDX6D/xsc0zsJnc96BmQ=;
	b=5jHfuhwh2TopC6OH/vBJPBwGziknXMsq5ngrK/qUNDXNEk6i87FpjgdbGrP1OCdWHtKL
	 8U0YGkXfKfB65nF9hDfDGdycbvf4KpAbYAxVBqWPgb6cVo9Bqpkh5r5rQUUqHhcRxO/UV
	 2UUuj3zmT7sKqD3aNjToRpirqChcv5XAbG9WpdKA6Rr9AGGB9HvlwPl6YLhUO4DJ9pr14
	 RYS+H7+GeUGg9p1pVk8r8kXCR85eKED7WhdLiTCSNRWGxRSZKNlmAqwaqMQCwfXnLUJhJ
	 FOqARI6FGthlwtC7LGsPIRjiTGy2rpaAPskbNebujibUli6lTPPu3Z9fP0bNk78hrEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zi39SJFz;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96469606A6A3;
	Wed, 30 Dec 2026 16:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96469606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zi39SJFz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648390; x=1830184390;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=GJKdf/Jd9e95wBBxrqdr8QWeDX6D/xsc0zsJnc96BmQ=;
  b=Zi39SJFzGex04fNhs5zyLiBAoF+JDUXhYV9nkg6LW3e+Vjf98d2BRciY
   TO94NUzpYEatdChVdCBw+CyrHpBuFbaha0in9G2Np9LGF5bItZkIZUjzL
   eoOLZ2RTar4hDW7ayr+mTPjSkNB7yoRGJdqzifh9eZi293vpxnVg1Ttp7
   /p+Rd4y0qP73XH0sezerLOoXdWPI2HwB6KAN1XSuCUg0lm33USd6F6uhF
   JpFLCDOZLb2i7f2OLNQLsonOHzpdLOjp3p0yskRXuNpZitGu2ueotp1kW
   m+lWDCSCsTZhN99M5+cKLIDI8QHnSj/c9dJkxGt1aLlWqp2i6+pC+shcB
   w==;
X-CSE-ConnectionGUID: n4ZPqkR2Q+CgTjGToxuL0w==
X-CSE-MsgGUID: ZnVb1x45S7Ck9hATOTn4hA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492694"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492694"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:07 -0800
X-CSE-ConnectionGUID: 1l/JmWHbR7mZ7QoJCiCYvw==
X-CSE-MsgGUID: 6h6Bzh+EQPikF8DR15NIUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690442"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:06 -0800
From: Zide Chen <zide.chen@intel.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Andi Kleen <ak@linux.intel.com>,
	Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Zide Chen <zide.chen@intel.com>
Subject: [PATCH v2 16/23] perf/x86/intel/uncore: Hide unpopulated IIO topology attributes
Date: Wed, 30 Dec 2026 09:20:10 -0700
Message-ID: <20261230162017.511945-17-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230162017.511945-1-zide.chen@intel.com>
References: <20261230162017.511945-1-zide.chen@intel.com>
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

In pmu_iio_mapping_visible(), if an IIO stack or die is unpopulated,
pmu_topology() should return NULL. However:

1. The visibility check evaluates to attr->mode when pmut is NULL,
   exposing die* files for unpopulated stacks with bogus 0000:00 PCI
   mappings.

2. Zero-initialized topology entries leave pmu_idx == 0, falsely
   matching uncore_iio_0 on unpopulated dies/stacks and exposing
   die* files reporting 0000:00.

Initialize pmu_idx to -1 in pmu_alloc_topology() so unpopulated entries
return NULL from pmu_topology(), and hide the attribute when pmut is
NULL or points to an invalid bus.

Fixes: 4d13be8ab5d4 ("perf/x86/intel/uncore: Generalize IIO topology support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Reordered ahead of "perf/x86/intel/uncore: Skip offline dies in
  topology discovery" to prevent intermediate commits from exposing
  bogus 0000:00 attributes for skipped dies (sashiko).
---
 arch/x86/events/intel/uncore_snbep.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 627c500673ea..789364031618 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -3696,7 +3696,10 @@ pmu_iio_mapping_visible(struct kobject *kobj, struct attribute *attr,
 	struct intel_uncore_pmu *pmu = dev_to_uncore_pmu(kobj_to_dev(kobj));
 	struct intel_uncore_topology *pmut = pmu_topology(pmu, die);
 
-	return (pmut && !pmut->iio->pci_bus_no && pmu->pmu_idx != zero_bus_pmu) ? 0 : attr->mode;
+	if (!pmut || (!pmut->iio->pci_bus_no && pmu->pmu_idx != zero_bus_pmu))
+		return 0;
+
+	return attr->mode;
 }
 
 static umode_t
@@ -3759,6 +3762,8 @@ static int pmu_alloc_topology(struct intel_uncore_type *type, int topology_type)
 		if (!topology[die])
 			goto clear;
 		for (idx = 0; idx < type->num_boxes; idx++) {
+			/* 0 is a valid pmu_idx, so mark the entry as unpopulated */
+			topology[die][idx].pmu_idx = -1;
 			topology[die][idx].untyped = kcalloc(type->num_boxes,
 							     topology_size[topology_type],
 							     GFP_KERNEL);
-- 
2.56.1

