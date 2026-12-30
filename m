Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648383;
	b=jKVli3H9DQBfbmE1KK6XtFSiv1aYvjCJ69jlVJrPO9lSOz4YCg1VOJKEoCj8bI4GJRsO
	 v6DCsfnXLv4cwRBfcnulwarrM4RlPC3ods/IlcMF8pxJ0BCTUI2g54i6gxPFueIYBeYHD
	 x7Xv1WKofWsReKCmZRVxgEK1I9G6h2vvnhUSmAXR0B1Kwsus1x5KxsRRTS15pHLYAXm1J
	 r2oqg+nSpDdlvonoZKuDSarCRNOfOdw0dnqfSMmeVSv3kFnnMY3RAeSGeWsMy7+YhPWNk
	 /6HV+RQbdGRJGSb4ACf7c12kI1Cv4SzwD5/2fQ3hrjMN9dZTcWaArnvkEO8REQ9uPgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648383;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HHK1/1EU5LeXyNqaEJpb79k9Mdbql8CJQMBv40a6y/8=;
	b=SDFxgOHssGcfN4szSHHaKswGLzVBehPUxtylEaVddaJfVrIh/GWQcVZQS8FePvqsFgMt
	 dgNu2P32r6TVoTCTKj4Batzkd/tIcKv2A5RMvZna/HiTJDdIyc4CTJ1Z5RiPWs0wP5r10
	 2lcCVi0npQWksPd2/tLk42+K0pdeQB2vCj3AJbc9+4JgPhaiGIFOPIuXKxE7tQcezKuNS
	 GAoEzANUc6TVWekoOcP6Zw3nOgabEGr78IKX0+Du9cT3YE8gUiXGeC/ZkEEbp3pqAxaBb
	 l2OyGfDhv6Svkv5KIIXvk2djQbDi1JSiKsI36XNy3jlj1dK5zT8HGu5lSqx4lIFuMrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDYjyXHu;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 082AC606A689;
	Wed, 30 Dec 2026 16:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 082AC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDYjyXHu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648383; x=1830184383;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HHK1/1EU5LeXyNqaEJpb79k9Mdbql8CJQMBv40a6y/8=;
  b=gDYjyXHutwz7BKqElfBqJuOcjSFOFuWW81QeC2jor+ffk4jyvce7aA/7
   MDXNirgYMojFE59Iy/E7girFl69WCJ0KH/PZVQbmb1ruWpfBIOs9A9KiO
   PwThYe/E0rIgPZC68laX7wbLOiHb2DAmtNHYbPM+y4UD007Xk2K1m6S7+
   YKWOn5vyhtRB+7iq/hhzqeVJK49hNmKcXUqjEFMd4Iv4F9NOGZcjgj686
   3nYamRKkDr40OgjTtWZyvn8jbPkRqdKmrBZlS46x+LZq54N0WOJpXufwy
   vZJm79OpRGAsUvq88dJ1yHRg2kRdgGZKhzkQiDi3X1s6X+VA9+l8s6ZXt
   g==;
X-CSE-ConnectionGUID: deOH8aJ3RZ22jJIS541xhQ==
X-CSE-MsgGUID: 7nDO2xS8QqKc+PpfhfSQ8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492660"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492660"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:03 -0800
X-CSE-ConnectionGUID: poJFH9GLQEyPanewZxq/yg==
X-CSE-MsgGUID: d8kAYETKQ6aFammUro+s2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690392"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:01 -0800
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
Subject: [PATCH v2 02/23] perf/x86/intel/uncore: Fix SKX PCU threshold format and event mask
Date: Wed, 30 Dec 2026 09:19:56 -0700
Message-ID: <20261230162017.511945-3-zide.chen@intel.com>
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

skx_uncore_pcu mistakenly used thresh8 (config:24-31) instead of thresh6
(config:24-29), overlapping occ_invert (bit 30) and occ_edge_det (bit 31).
In addition, its event_mask was set to SNBEP_PCU_MSR_PMON_RAW_EVENT_MASK,
which silently dropped umask bits 8-13 and threshold bit 29.

Because snr_uncore_pcu shares skx_uncore_pcu_format_group (and ICX
directly reuses skx_uncore_pcu), Snow Ridge and Ice Lake server are
similarly affected by the invalid threshold format.

Use the correct 6-bit threshold format and the full raw event mask.

Fixes: bab4e569e80c ("perf/x86/intel/uncore: Fix Skylake server PCU PMU event format")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index f9d7a579373b..4d6f92a196ad 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4069,7 +4069,7 @@ static struct attribute *skx_uncore_pcu_formats_attr[] = {
 	&format_attr_umask.attr,
 	&format_attr_edge.attr,
 	&format_attr_inv.attr,
-	&format_attr_thresh8.attr,
+	&format_attr_thresh6.attr,
 	&format_attr_occ_invert.attr,
 	&format_attr_occ_edge_det.attr,
 	&format_attr_filter_band0.attr,
@@ -4098,7 +4098,7 @@ static struct intel_uncore_type skx_uncore_pcu = {
 	.perf_ctr_bits		= 48,
 	.perf_ctr		= HSWEP_PCU_MSR_PMON_CTR0,
 	.event_ctl		= HSWEP_PCU_MSR_PMON_CTL0,
-	.event_mask		= SNBEP_PCU_MSR_PMON_RAW_EVENT_MASK,
+	.event_mask		= SNBEP_PMON_RAW_EVENT_MASK,
 	.box_ctl		= HSWEP_PCU_MSR_PMON_BOX_CTL,
 	.num_shared_regs	= 1,
 	.ops			= &skx_uncore_pcu_ops,
-- 
2.56.1

