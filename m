Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563443;
	b=3929Aq5dPCHdVz1opWqKKKuGAMyHpicWNHDIqa+OyOYlS9gqbxaF/U/vJx9qDnYxkuLl
	 MgpTwUmnLcAYYFe+uDGaDQY0EObp39uPtFMbUrVE24t/1wRkPbN1z/emNsbzEdtX/bX7c
	 YhkAMsLt0/liJSYseOEDDvO5gmBvEtCpfaHwXT49xzmAxwMf/Aa99i72E1R5bwYiyEK8D
	 sLRgZbWFCJiBPL0CVBg4cOUZIstYoOuqrZNtM5dJalu64hjUAtkV7thvKEgShCtQxVGRP
	 p+/kaKTNqAmL3wmkBo3Z2BrUnnI35yiJemNITP+Qp5FrD7nPa9yglD8z558ScWCeY1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563443;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SZiETQHRxu+2bnZ+I+tihhC3jfw6ndpKTOOimuQiJ3Q=;
	b=Z5kyvCsXTiycfe35sUiBQ65LGqc5FVLXBpEYPxvVkWyMqL+NuxTfyZc5AGMDAsEKr+yY
	 RG1smYebyBori9Bc9CZ/V43S7P6OORD+5DlCMOmnA8v9btbGyI1J0hrPWr2CIpLlLfHa5
	 QIpeIeH1ibbbFuh0PUO2pSgzWFgWBjTPEI4g0k2Kvo05PSEQI/8Cr3Q+z2CYzX17R2Poo
	 fZbMtu5cJ1gQ989hqzd3cBuhuh2zEQL31G5Fie3vrrfodXNHxNZshSVwDgSE5jgXc0/8D
	 YQwnpcBnnBKVVeVDfo5tsjxIisjL3DWkSe63xhe+YwMTPk8wGEN26MOkrsSrngByoGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GZP+gG1K;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5A5606A32E;
	Fri, 18 Dec 2026 03:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB5A5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GZP+gG1K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563444; x=1829099444;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SZiETQHRxu+2bnZ+I+tihhC3jfw6ndpKTOOimuQiJ3Q=;
  b=GZP+gG1KctIuaXY8k2HMJs4/5lqLap7+hIQHXIOn6hdCAuV3TQO2Dwcm
   AsULNt1KVlHBC4zaV9JK9J3+dlWNFdhLXhDnkj4nKIHhFW/v727pT8pmv
   Px1cu0pB9adw5yZuEuWwcZGLr9Y7MJsxFY/HsmItvVbmoK1uwax6SowIp
   /NceYQqlJcI8Z8WNNOsub4PSSUtq3zdKJD6J+fMUTX0QWavX5dRO2ynr0
   7Lz/Tg7S2Iv358Jbn7QaQJ5xBFxYr3GKX8JxJEnXFqUpnxSeaX88OtA3b
   0K1cXuI03YEhDJjF8vQ81NpoRO04yz1nZSx0s7f1+EDnXqrJp8JRIXxvo
   Q==;
X-CSE-ConnectionGUID: uCben3FmSkWOI99Zn+2QmQ==
X-CSE-MsgGUID: DUH1dxDuSqyXH0KwWA+Ttg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845431"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845431"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:33 -0800
X-CSE-ConnectionGUID: piZtLs+eQQyvR3H6BG+L4A==
X-CSE-MsgGUID: oJnttjbOQ0Gsms5vByOyWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627756"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:32 -0800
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
Subject: [PATCH 01/23] perf/x86/intel/uncore: Fix PCU occ_edge format and add occ_edge_det
Date: Thu, 17 Dec 2026 19:58:17 -0700
Message-ID: <20261218025839.6536-2-zide.chen@intel.com>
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

