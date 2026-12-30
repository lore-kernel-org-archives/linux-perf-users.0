Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648388;
	b=T/J+jGUpdkhIfpqjv4Yw+TLNebyx4FFOF29F/hz5lhaaWSld7eaB9C+qOlbsY/SVYlcC
	 yxJEM5MiiUMj8ZTaXw4/yF0PsoG9U8XmzsPjTFpcyfHkCFC3x0ShoKHb9YxC9yGIOQVy5
	 R3ynGVWpidYYpoz1nzDXKemi2semA9LZgjxolLz68/LUN0aAJ/Z3tJX1SZX6JoI71j7WT
	 jzAjjTtqYSMySGIEhyifOa9VoCq6bH0DCCaar54bNFiHPtvzQ5QzEhNqKYzJpm3x75zL4
	 41pQHqDaLMryw6p2iunFwMCkmZSfWiha636MzNHOj/W3tVprSwcsIFe5xktwL6wHadw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648388;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8bbF6BSZgqTcCRh0zXMBDU6eDcyNtgEdnrO0oKWs1TM=;
	b=Cxm5V0qXbJQMAjomBbo+c74/p6aK7KdCaD90NK501NsMahx6hUNzuQYT+fKs4tKM9Z+B
	 N1p6fHsyF1jfzFKXALLamHxG+Zfm0ah7hv7ulDwO62uWbW1gIlUZVfF/ezqNCxjZQ59kW
	 sFuLgIU8r+Mt0oqjrZ6aP44BmgfgexG3biXzJI4sM6a/b0sCNo/Vni7XNhj8gCicO6LPi
	 ybcDVH+6iMonKOtzGUwUQ9SdVZp2tiB/QsMXSgqu1GN2zLNCuUOpYhFTnQFPFBSaM1Cvw
	 EuC6uGaW8sild2Fl2lSdIBZKMQhH8IOrY2TqBUrn5MSilh+7RHU8HvK2u01am0zAn3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="KgFk/aIP";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1A860A263B;
	Wed, 30 Dec 2026 16:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C1A860A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KgFk/aIP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648388; x=1830184388;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8bbF6BSZgqTcCRh0zXMBDU6eDcyNtgEdnrO0oKWs1TM=;
  b=KgFk/aIP1dcm1hMLVavKBNME/dGVtHmi24Yu8jbCb7ZaiM4od50CNhmI
   32KBgfn6MWQ8CGCOC7KNglypA5OwLiyC8rAiPWIZZfIs/F5mW8pi5c+57
   maIFwm7LhO/rF/48ofQQrEhClPwgVAg3Mx86APnjUE00G413KIEsvStFo
   6gyjuOyPbtDvr3HaWCJde6Fcms1i27TdBioAPvFmFWMldljGv2guofoEP
   0w+nNb7CXW5AMWGb08LI95ZVfPWgLAwDsDnm/MFT/jyxmz7tttBfGugt3
   pUSL8RyDCiFb7jU8kPyAnjyfW/Rz9MKSUXsyY/oBsTyWQwBStoWWXFAyo
   g==;
X-CSE-ConnectionGUID: Sy7lnGBfQcC5KBnBuffncw==
X-CSE-MsgGUID: HVybEusWQ4SKjopRZARgDw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492683"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492683"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:05 -0800
X-CSE-ConnectionGUID: 2GKGqwz7SSisD71xjbScFw==
X-CSE-MsgGUID: AhMnXSBOT8CBa66XVTmabw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690427"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:05 -0800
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
Subject: [PATCH v2 12/23] perf/x86/intel/uncore: Fix uncore_type_max_boxes() calculation
Date: Wed, 30 Dec 2026 09:20:06 -0700
Message-ID: <20261230162017.511945-13-zide.chen@intel.com>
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

On SPR, GNR, and DMR, uncore_type_max_boxes() sets the number of
free-running boxes to the highest discovered unit ID plus one.

However, it has two bugs:
- If type->boxes is NULL, rb_first() causes a NULL pointer dereference.
- If type->boxes is empty, returning max + 1 creates a phantom box.

Bail out when there is no unit tree, and track num_boxes as unit->id + 1
while scanning so an empty tree naturally returns 0.

Fixes: b1d9ea2e1ca4 ("perf/x86/uncore: Apply the unit control RB tree to MSR uncore units")
Fixes: 0378c93a92e2 ("perf/x86/intel/uncore: Support IIO free-running counters on Sapphire Rapids server")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index caab7e88adce..fa043b3a441d 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -6183,10 +6183,10 @@ static int uncore_type_max_boxes(struct intel_uncore_type **types,
 	struct intel_uncore_discovery_unit *unit;
 	struct intel_uncore_type *type;
 	struct rb_node *node;
-	int max = 0;
+	int num_boxes = 0;
 
 	type = uncore_find_type_by_id(types, type_id);
-	if (!type)
+	if (!type || !type->boxes)
 		return 0;
 
 	for (node = rb_first(type->boxes); node; node = rb_next(node)) {
@@ -6196,10 +6196,11 @@ static int uncore_type_max_boxes(struct intel_uncore_type **types,
 		 * on DMR IMH2, the unit id starts from 0x8000,
 		 * and we don't need to count it.
 		 */
-		if ((unit->id > max) && (unit->id < 0x8000))
-			max = unit->id;
+		if (unit->id < 0x8000)
+			num_boxes = max_t(int, num_boxes, unit->id + 1);
 	}
-	return max + 1;
+
+	return num_boxes;
 }
 
 #define SPR_MSR_UNC_CBO_CONFIG		0x2FFE
-- 
2.56.1

