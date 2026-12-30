Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648384;
	b=h7Wi1X2ZM2RMNNfPPZSx7j5T5Q9ALW4/f6VjRWchUFa8PODw63zecF6pkxC+o+8MvtQu
	 LHK8gL8hv34NCuHdNFonsV1dEb6akovnfVSQJBPM3z9GX8DcMT6d7BcfBkFNPT0kO81sd
	 +D1X1TLg3LGa7bRyRDfMQzyVWbdGDCyNezuBody+QRT3HHZ/0lQjDBOirUJxgDa+h1JVP
	 WHF6UKIGvnxdrSJsSZo5a1z3M1x1mjruJvCUxQJG58Jaag3fdAez2dpG0rw+DSRc/5WQy
	 ucvjtCTttOGQUYniDrLM4KDVZiNTFGUNdp3BbpfT1i/6KzeEwE/PC6e8jb10LCVEpGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648384;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vOLU5U8aFEfthfpmg25OyCkbYoQsKoXqBfN2o95QZOI=;
	b=W21kq5oyDfg+VMR0IFH4N544D1kAN2alKspKzPOz+feFSEUcUjY2Wkyls2VD9VmIEVAU
	 pAf48J7RrqWwUJtgCH68u4TUTpRBgS3UOKexjp5TpMh3W8bVSOOMJ+cP2dBqDQWyJAt2M
	 r4qXl1EDX2lg0wQ8U8h73bbwK78AzSGaI3jNXF/ugAYOIwo7Re690VGPGr9dsOGkhaFwA
	 l8K1pH1R9at7PZVlsBs6xLKsR/RiGf3whVFBM8VsT+P3t9hNVypqmH3sRjyDf3Isj3qOF
	 IIhLzD56eOIBACTyAC6FLmov1iRF0KddGRVilZzc5maWdyToGuj+JK18RfDb7+rDMdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ce9sbLVj;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF21606A68C;
	Wed, 30 Dec 2026 16:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF21606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ce9sbLVj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648384; x=1830184384;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vOLU5U8aFEfthfpmg25OyCkbYoQsKoXqBfN2o95QZOI=;
  b=Ce9sbLVjORhlf85Zvzn80PQPyUhhj4SsyyMwPXt8HYV87gUV1bZLWYXt
   J32qyAIO3rBOHQ04jvB37Kec7pLhoYTXZA/DV9YehHlKN76Gt4EzfyZRX
   jPDp+JNNlDmq/azYT8r7lu3XkGneTiXunrErS5a8mHm4OGdw7LD3nnt1B
   e+NUoqJBnC6q8YIsnsxjdGd/v9yRP5zUOt1W3xFFRG/hzvsSJTkTrNHXv
   zepOwq46tSoYiSXJUCDw4hxvqP0eSLWphBBFqXwhR2tMAi5BXI7zcdx3k
   4mG/zbTdWNovLjY12HbNtQogimeufY8bk+gRcRT0MkcOODudYJ2pFbmDR
   Q==;
X-CSE-ConnectionGUID: A99O5ctyTemTf26//CgbDA==
X-CSE-MsgGUID: R+hJXFzORUKv3OSznPosvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492668"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492668"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:03 -0800
X-CSE-ConnectionGUID: 8/gPr4OrRKmLOgCOYrdb2g==
X-CSE-MsgGUID: 58PAjDnQSoOTG0ovq7dQ4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690404"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:02 -0800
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
Subject: [PATCH v2 05/23] perf/x86/intel/uncore: Fix SNR and ICX CHA filter_tid format
Date: Wed, 30 Dec 2026 09:19:59 -0700
Message-ID: <20261230162017.511945-6-zide.chen@intel.com>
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

On SNR and ICX, the CHA filter_tid field in FILTER0 is 9 bits wide
(bits 0-8), matching SKX_CHA_MSR_PMON_BOX_FILTER_TID (0x1ff). However,
snr_uncore_cha_formats_attr defined it with filter_tid5 (config1:0-9),
which exposes an invalid tenth bit.

Update the format attribute to use filter_tid4 (config1:0-8) to match
the hardware specification.

Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 1c2ae3d58df0..a21c733133ac 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4516,7 +4516,7 @@ static struct attribute *snr_uncore_cha_formats_attr[] = {
 	&format_attr_tid_en.attr,
 	&format_attr_inv.attr,
 	&format_attr_thresh8.attr,
-	&format_attr_filter_tid5.attr,
+	&format_attr_filter_tid4.attr,
 	NULL,
 };
 static const struct attribute_group snr_uncore_chabox_format_group = {
-- 
2.56.1

