Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563444;
	b=YtlmA5rEmzwuVmGrV/+CE1mqOp0jJrUxWczSgzQV58ttcDAWElKR8F9PhN+n7gzY3fNt
	 yoJ/ScTFllvrCSI4cnO+yxLv3/iprNS0p8COUEpsojSbwsOI1kOpM5FIdo1TuuHseIa3R
	 40z5YIVRkOh0StKUpuAT6ZwQrJUkbEIe+331JlDJRUNmuF2DdrXLJO20ZsQzYsKy7QRKx
	 x06q0EfqeEgPlAUrDV3aGijKZC9AxQ2aR1xaxBmXYRwRIsdthEXHbfNoaoUvFyQ98labv
	 iwaA4NsjJMIkNFQXXwaNK0Yzz6dlM4xIeCnqmitFjj68+8ulAA2L8AZKau0Y+mLe7Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563444;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dY5hdqO7e4Lv2K7lk2Ytiu73+Y2TYv268jrdRLtFNq4=;
	b=EGnp4OPmH27gN0iQdMNlTXohMf4BDCwi+gBHi3qnjropY8iMAb/kcXw1bB6O59m1/wqL
	 3Q/R+4n2eRgaK2iEOdd3+3PycYuXMqocNMrSZ7NkKRuUhcdCC6nFR31yuE+tpQ6c8HoTL
	 uBUHtBN4dXGRRc/aZh2PxmjDtAAn2fVM3ILLfPVzvyiI2SYbWjyZAKGpLId5NI9v9jyHC
	 3z9PEOYZ89aR7PM/7vkY3EuWWskNImp6ppoln+GCMsS33rOIBC72IX3uDofZA8wn1q7ps
	 5F0UO9G1wU1WhgHF3MXou4PauqZdvzT/hv0w/Sjw67UlsLZ4sqxf6oPC9YCk1CC00lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Au6pO5R5;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4413606A689;
	Fri, 18 Dec 2026 03:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4413606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Au6pO5R5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563444; x=1829099444;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=dY5hdqO7e4Lv2K7lk2Ytiu73+Y2TYv268jrdRLtFNq4=;
  b=Au6pO5R5RtMEfSPa+XNW0lgM92692YMh5g+0Nin6MzbAdHN9QKc4frBx
   Cg2PIamz2Dzql8Ztr0jPoiOfUwdWYhfsxlitwoIAy+mp35JyIf94U2wmk
   2TUgEdBhZRFDisLmG3GXtfG6d00ezP538I0GlUBQtDMDB/V0d4HJfgdyD
   hfyLcv3zbazJFsTvy+nrtbociaer2LMVg7oISMxeLdIWAbHwp9487CWMy
   U9No4CvABB5fq/09aFBqSL9GFwbBDwvX1ZnhFOwxE6Ola0WQFj0e0veR3
   c76RGO0lwbuWGlVC3dmXoiVbcPwMZESafh2NjPZKmmvxelObLmRb+7TEH
   w==;
X-CSE-ConnectionGUID: U3vukx0wSx+bzV0X5prJSw==
X-CSE-MsgGUID: MBMspXsNQu6dOfXlq17B9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845451"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845451"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:34 -0800
X-CSE-ConnectionGUID: 4Ndd6JFgTTKsC4byis0cug==
X-CSE-MsgGUID: GOGOjUslT1OE0UekhD01IQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627770"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:33 -0800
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
Subject: [PATCH 05/23] perf/x86/intel/uncore: Fix SNR and ICX CHA filter_tid format
Date: Thu, 17 Dec 2026 19:58:21 -0700
Message-ID: <20261218025839.6536-6-zide.chen@intel.com>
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

On SNR and ICX, the CHA filter_tid field in FILTER0 is 9 bits wide
(bits 0-8), matching SKX_CHA_MSR_PMON_BOX_FILTER_TID (0x1ff). However,
snr_uncore_cha_formats_attr defined it with filter_tid5 (config1:0-9),
which exposes an invalid tenth bit.

Update the format attribute to use filter_tid4 (config1:0-8) to match
the hardware specification.

Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 626cc4ed063d..37933f94c278 100644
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

