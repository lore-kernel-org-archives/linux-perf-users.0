Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648383;
	b=OxwyBHTyPH5P4Xq3Rc6KBBDlTigAuy98QUYGzjtHq1jYchcN2yOdfpzMZvy+kdbVKuQj
	 f+hMdJnQ3M1XGvp6wcanMY8UapjqEsAIoCmGZCTVT+2nMEpDh2zVkgWch+6YfBkrw4/ZT
	 hrkSiFkjuCgk7xLKG6UEV6/krp+mQBYEsDqBaqTC1DxdMtvnfP1tK2VZW8v73mJi6hvPi
	 cy6GY1GqcTi1ksEQxLbKzRiuS7bkC3tos3JfbiNif3NOI/MyCDtT9ERntGI1m+UAPO7GE
	 6wfkO1WjZFid7AeTr68dDpDVc9AUgFOlOstIKq5TWihb1ld0EK5cUigh1kpDbX85yCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648383;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G24V9jvne7uHlRHgJKd2yMJ2x/aSsefYk5gySxTEEiM=;
	b=el6QGqVjbDhZaSaILUmknalcO0jjmGWktUy0DCRjVZZDWklAKlGoJWBKcQt+1u3g7G5X
	 dfwkXuTsMFjgduob4q/lgx1rNMEsAwWRUmzfHOOAZNhjUd7j7oYWfD2kMRDilVx1B1x7U
	 ERAcTtH6sZ4KZ5knpnE69QCiIYm4qMxAWAbgIowMrwjRI6m/TZPYZvklfUBpLQ+O0sOt2
	 NKzUSqflWDOSxqbXlD9dSpuYzHOFtpAIFJD3PVphjXHkFyypBoi25d9XVCYeGuVd3e6jW
	 BR8ryf6mz50hu1b7alVcGcwkmPVtqbnY4hnIdXwMAK7NGHpkaKFMN5t8P250OlJgg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jyC2w0bx;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B6B606A687;
	Wed, 30 Dec 2026 16:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B6B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jyC2w0bx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648383; x=1830184383;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=G24V9jvne7uHlRHgJKd2yMJ2x/aSsefYk5gySxTEEiM=;
  b=jyC2w0bxfH315t9aehMKUVcTqQGJnTnvKTI3MYtzUBsIfor92yYZ1oSx
   6BMsFGw+xnswMmYfkXlox3/YcQvk0/9dU6EMZSDhLNFzzE6Uamcgo8NoG
   PUoltMeaLey0zBeZVuaXHUyy1KYJ3nmnxPzeedojhtbrOcJlpPWyY7+0x
   E0sj3VpmaXR68b5rP9YTNogZyzo/obJYEJjkBcge87pEagkUotq/X7QQz
   bIXGRHfUvG+SJWcAfjcqltJIE6IMPTieIkLB2s/kvuawNHKcA5BPQ4dP5
   ZEvMIP+lgalME2jWkiTg6Bj6NKGpXFlHLAbqGd2UGvVEzpZGE0c268FWJ
   A==;
X-CSE-ConnectionGUID: OlHYONJPTryohG8j2GNxEg==
X-CSE-MsgGUID: 5fVlyccCS1Gr0qUE1jUlgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492659"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492659"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:02 -0800
X-CSE-ConnectionGUID: rBznQVMdQGGSQfXsdbiLRQ==
X-CSE-MsgGUID: ukP0SzLNQpqTxOovpouO1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690389"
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
Subject: [PATCH v2 01/23] perf/x86/intel/uncore: Fix PCU occ_edge format and add occ_edge_det
Date: Wed, 30 Dec 2026 09:19:55 -0700
Message-ID: <20261230162017.511945-2-zide.chen@intel.com>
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

In {snbep,ivbep}_uncore_pcu_formats_attr[] (shared by SNB-EP, IVB-EP,
HSW-EP, and BDX-EP), occ_edge was mistakenly defined with
"config:14-51" instead of "config:31".

In hardware specifications, bit 31 of PCU_MSR_PMON_CTL is named
occ_edge_det to distinguish it from the generic edge detect bit
(bit 18).  Later platforms (KNL, SKX, etc.) already expose this
field as occ_edge_det.

Fix occ_edge to cover bit 31 only, and add an occ_edge_det format
file (new ABI) so the spec name is available on all platforms. Keep
occ_edge as an alias so existing users keep working.

Fixes: 7c94ee2e0917 ("perf/x86: Add Intel Nehalem and Sandy Bridge-EP uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 26bac8b06eb1..f9d7a579373b 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -512,7 +512,7 @@ DEFINE_UNCORE_FORMAT_ATTR(thresh6, thresh, "config:24-29");
 DEFINE_UNCORE_FORMAT_ATTR(thresh5, thresh, "config:24-28");
 DEFINE_UNCORE_FORMAT_ATTR(occ_sel, occ_sel, "config:14-15");
 DEFINE_UNCORE_FORMAT_ATTR(occ_invert, occ_invert, "config:30");
-DEFINE_UNCORE_FORMAT_ATTR(occ_edge, occ_edge, "config:14-51");
+DEFINE_UNCORE_FORMAT_ATTR(occ_edge, occ_edge, "config:31");
 DEFINE_UNCORE_FORMAT_ATTR(occ_edge_det, occ_edge_det, "config:31");
 DEFINE_UNCORE_FORMAT_ATTR(port_en, port_en, "config:32-35");
 DEFINE_UNCORE_FORMAT_ATTR(rs3_sel, rs3_sel, "config:36");
@@ -732,6 +732,7 @@ static struct attribute *snbep_uncore_pcu_formats_attr[] = {
 	&format_attr_thresh5.attr,
 	&format_attr_occ_invert.attr,
 	&format_attr_occ_edge.attr,
+	&format_attr_occ_edge_det.attr,
 	&format_attr_filter_band0.attr,
 	&format_attr_filter_band1.attr,
 	&format_attr_filter_band2.attr,
@@ -1600,6 +1601,7 @@ static struct attribute *ivbep_uncore_pcu_formats_attr[] = {
 	&format_attr_thresh5.attr,
 	&format_attr_occ_invert.attr,
 	&format_attr_occ_edge.attr,
+	&format_attr_occ_edge_det.attr,
 	&format_attr_filter_band0.attr,
 	&format_attr_filter_band1.attr,
 	&format_attr_filter_band2.attr,
-- 
2.56.1

