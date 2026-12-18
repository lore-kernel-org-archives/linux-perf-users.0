Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563446;
	b=MVPNmALE+9K6xacskPOYnC9XZZr6XFqYYamVk6SOyp1USM2bGvS1QhO7cWibWNjD+0kL
	 DhcNkjnRej192QeiDkKnTZmPs65x19DIWZ1M6MFT2mc8MntIyhC6pfTnRADIcXNnDrzb1
	 aweBH3tdqx1+xaaCV8ztpDb4I/vy6Imv7+Jhr/WdMIL5jp66iiXHUC6FBL9OWud0f9Cde
	 Wf+am8IPN61WfOTgWB4foYotW++cbH837nu5TFXUQ6CXiDvNnOFzgBdO0QxS6bGrjgD8Y
	 Uhs96bLdtc8QQhsEZ9092+NxBXFyzmnHWn0/yAJEpuRx3XiaN5qqyXwN2uhvuRhfvSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563446;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dD02gY/MEI+2LhitsVym1clivDZHZVcRlSkYR9BSZ1o=;
	b=Z9gQowUSwdLxvDfwgritT/+ZXURG/aWci2LWxYLImHzigGXbfa+T9LEoOzRx3wETjUwg
	 asZSC6W5FYvrUyRia3wsRForZodYSPWVRqh1fjiRm5/Td3LqPj9UhFkrJCaox95txP8dt
	 hS7INIgheyYDe2gK2I/PNCXRbVdduyUv4Qt8cm30vq2GPcE0II4HSG7S7hF+OXo9DCtVG
	 UMxmRJgcINsr8k52XOQ14qM5P4s7OpqTKNPWF726pwShF0CfC/Nv8t1Vhu+mWOmjtgsXr
	 eteR3Gwlu1+OPhG7O/83JNYD7/tRodljzGtdoHkNSXW4E7jtAPdLYPtQu6FGdaCNoFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="M/WpAoJU";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29AC60A2620;
	Fri, 18 Dec 2026 03:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29AC60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M/WpAoJU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563446; x=1829099446;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dD02gY/MEI+2LhitsVym1clivDZHZVcRlSkYR9BSZ1o=;
  b=M/WpAoJUl1V4ZLBTonwHaSPQe42u0LPi54WPZua9Vv30vlEdE9SPG6Zl
   mbMTuXlo0185mpxFCvVP7lZ3F7j/Gbpe3nN/JjGx8m/26Jm2DOxcm3hKT
   ompK0lEc/etEac763GiaBImTfdXWq4/1Tk8kEel5AkNpCBlkdXrrTqKiY
   aA8c/4gBWAu11w23Ij6UpXwCEDHkZpFM4xP97OcRm5CBwZ2MtR27q9nCv
   bI9jXKQTnBCJWQJo6cmQdFoboD6WkdQSbQ4Qti50QI+qmHrnYPAuM3G3z
   C1HlkGchRzIWMvX6rORQ6SH4Ks6xpfGpZ/yBlGT8vt4Pp1NPUBUctgnIV
   Q==;
X-CSE-ConnectionGUID: rs+ENgJ8RRC5pktlskRmaA==
X-CSE-MsgGUID: Nh7ldT0xS36W1c82Dq44NA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845503"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845503"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:37 -0800
X-CSE-ConnectionGUID: fepax74BSFm7rXcERCwB1w==
X-CSE-MsgGUID: CShAGRjARjuJp9RKcx/O8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627806"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:36 -0800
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
Subject: [PATCH 15/23] perf/x86/intel/uncore: Use uncore_die_is_valid() helper
Date: Thu, 17 Dec 2026 19:58:31 -0700
Message-ID: <20261218025839.6536-16-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218025839.6536-1-zide.chen@intel.com>
References: <20261218025839.6536-1-zide.chen@intel.com>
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

Use uncore_die_is_valid() to replace the open-coded bounds check in
uncore_discovery_pci() and the unsigned comparison in
uncore_pmu_to_box(). This simplifies uncore_pmu_to_box() and makes
the die bounds check more readable.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore.c           | 8 ++------
 arch/x86/events/intel/uncore_discovery.c | 2 +-
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
index 13e59695b7ab..f0cb66a655dd 100644
--- a/arch/x86/events/intel/uncore.c
+++ b/arch/x86/events/intel/uncore.c
@@ -164,13 +164,9 @@ ssize_t uncore_event_show(struct device *dev,
 
 struct intel_uncore_box *uncore_pmu_to_box(struct intel_uncore_pmu *pmu, int cpu)
 {
-	unsigned int dieid = topology_logical_die_id(cpu);
+	int dieid = topology_logical_die_id(cpu);
 
-	/*
-	 * The unsigned check also catches the '-1' return value for non
-	 * existent mappings in the topology map.
-	 */
-	return dieid < uncore_max_dies() ? pmu->boxes[dieid] : NULL;
+	return uncore_die_is_valid(dieid) ? pmu->boxes[dieid] : NULL;
 }
 
 u64 uncore_msr_read_counter(struct intel_uncore_box *box, struct perf_event *event)
diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
index 48843c0a5363..b82988851062 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -371,7 +371,7 @@ static bool uncore_discovery_pci(struct uncore_discovery_domain *domain)
 				     (val & UNCORE_DISCOVERY_DVSEC2_BIR_MASK) * UNCORE_DISCOVERY_BIR_STEP;
 
 			die = get_device_die_id(dev);
-			if ((die < 0) || (die >= uncore_max_dies()))
+			if (!uncore_die_is_valid(die))
 				continue;
 
 			parse_discovery_table(domain, dev, die, bar_offset, &parsed);
-- 
2.56.1

