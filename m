Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648389;
	b=XWiC9MR27gOx1q2MsP5tbN//JrRedqdyTdOaHxTSxGC1pDU+4wslLuBwGlNHyrlojPeH
	 ypCE3Uxt1DJTfXFyPgQ/3nI7m+xLVJ3Lf/tMTUqAj2JrWLaVGh/bYqay+0xf/ot4Khjyp
	 wrMkvX77HVn8xlPD7x9Od6ezWXJnt/6JBkJT1XsJSDFIY3H8pCOsoOz7SXMq5odZQoiG2
	 7s9WueBlZKuOq9zey1ehOsP1qCWi3jt5Al3Q1jaN7qdG1o2xyhBV6Q3XnBIIZrw71qUL3
	 MSiBPdWbmDF9+5DFzu6RltynkawIgoWdLeSWxiQmSRbTXyBpaEO7KGuncr/LnqKa7sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648389;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kSen0wmCLqZNQqyL3E0JYoX7TX7FDsrRRRE2DUh4cEU=;
	b=5UIL8z/PL+dz8aemxD4lr5j1adkb0n+meQy+6FmDm+kCEdkmoHj3Pr7oZFjzxyxv/JVW
	 GNvunAGM2zmNBhGAetySQudsXBPEeau24oBu8mcx3MehcjMYHZVi/H349GKGy8ZGppXob
	 vXHENMmdaNXcx0hNy8BS5IQ72pWADrwGzR4YnDdNY+uHtzpDD5l9ObWG4/23oJEwW+jzb
	 G76Pjp7AW7zvJcEqBjYQBs6h6HnUUpGEMnweQ0xyJbwDyPELoTMq6/9FccDj8nfz6F2ED
	 osdEKFT/1uomORE9wJeSHqdeC3a29pd9h/cgVKAVUYgCihqdDbicBrkNCjQuowHFeqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nlNMi0rC;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF9D60A263A;
	Wed, 30 Dec 2026 16:33:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF9D60A263A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nlNMi0rC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648388; x=1830184388;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=kSen0wmCLqZNQqyL3E0JYoX7TX7FDsrRRRE2DUh4cEU=;
  b=nlNMi0rC3AwRi/TSeYPHVMxwiDh/hG3mOMtBXTm2cDzafAThyBsnfNh4
   vR+b7gC6GMFpQXEgTU0MbaACtUiyKatTKLUxD6+WVjXrvZ3Zf0eDzEqaH
   HtBWhc93Q/hkFMFblr4bbtpdI20+ss4WScLLr4nlu8EvTCbPU65Ulkrlt
   QrW9lFtiMG2KS7lwEoqjdhWXkqbplVE1P9MA/7jOocPAquRtS/WRBKrl4
   DMbOQXYTq17xtzOJacygwiOKa09a59VoKjo+tnmsnWCab+zN6z5z5Ner0
   Tnb8/FJIpPAshb5khZ5/TWiSYRiYGz63m61aUTKKnw6Y7aQKrx984rSbw
   g==;
X-CSE-ConnectionGUID: bTMgHmuVQOqx50ZSdJPoYQ==
X-CSE-MsgGUID: PsM+wIzZTxKVOUUrBAGtUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492689"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492689"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:07 -0800
X-CSE-ConnectionGUID: Wm6DCzjqRW2HLsH9jS019w==
X-CSE-MsgGUID: G8Z0GAsiS0Kl8j6ThWYFkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690436"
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
Subject: [PATCH v2 15/23] perf/x86/intel/uncore: Use uncore_die_is_valid() helper
Date: Wed, 30 Dec 2026 09:20:09 -0700
Message-ID: <20261230162017.511945-16-zide.chen@intel.com>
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

Use uncore_die_is_valid() to replace the open-coded bounds check in
uncore_discovery_pci() and the unsigned comparison in
uncore_pmu_to_box(). This simplifies uncore_pmu_to_box() and makes
the die bounds check more readable.

No functional change intended.

Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore.c           | 8 ++------
 arch/x86/events/intel/uncore_discovery.c | 2 +-
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
index 8dec1f56933a..ee2a5d9af9fc 100644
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

