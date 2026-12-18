Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563445;
	b=5CqwWIyHHz+omCR1IRly9X1aH515htgQupNprGhb5ehTTzpA5aXBlS4gNN5esmKjNB03
	 zbcj0UXIEbuB+4Epg2cSKWqCaCcCBt3flhY5argy6c4D18fEPLDV2BfLmwh5GyJ37ZJfv
	 BBt0beh9y3mjwRtPVQOapN8hRD4e0zvaKqngA10idmKc31ymn2iyK3lBnrvAXO75eE4FP
	 9hRvVVoJ5BlSvBpm+CD10Qri/TqwT4+aApLe38UVSJk7tx06eF0TPxO3nrGbUegnfAPJS
	 yvJ/2e2LzeKeNBG7fFCKeRU8IIwypjJIOoDtg1yw+iOyu8KEQJYiQDUqhmxZlgLRsNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563445;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LgzxsdEyXnaeK1JvN0qjpDL+jQJ62AXz3xlNy5OyTWA=;
	b=sTszHZK7r+KBRdVBTgu/LqtXgRY0EDbEMjsEXNY7LLz1uAZb1xLF9h4rCZ012HK30Urb
	 90YwWzfd6g71Uz4PEWDZ2UffxrpWEMIV6tzLr/rEATMnNc0hAx4x0ZdH3BaOWMimeLJdO
	 iuWXbDSP1Df0xUoGP+klbhvCdfSVmldHtCN1SmimldrFZzSLJH3CTKYLD0CT41Kt/Qnao
	 w+j0PapcuT5+187v0yAarpcU81j5GNfZShYG80XU5j6CyVtr/kq3FgG4/NYNIJozpaQJN
	 B8DZxIYoqyyNuSF/JcKjpCCib8wC4j/fbH90kOxopgupoWNGV+qi9z8s42Lss2WovPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cuuF+ck4;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F01606A6B9;
	Fri, 18 Dec 2026 03:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F01606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cuuF+ck4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563445; x=1829099445;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=LgzxsdEyXnaeK1JvN0qjpDL+jQJ62AXz3xlNy5OyTWA=;
  b=cuuF+ck4pWvysaN1g/0ow8yds0f5wtNpF7qkcaKiqgzkXtlFDNKWMAbM
   ULtRrf0tkyrvFQIZwVhe3Rp74KQnj+mH/D/oG7/rVgiouZgLK8E+3OWET
   k9ElLetkqjappp/rd5/q0Hbu9isIDQMpPXHxeWCuBoI+8vJVivy5Ipv9I
   gW3u/aHiP18raasJx7frLlBxOjBc0WvhVikOBPe/i4tU69CpQC6z6df7x
   Vhp7XOU+NRiFbZeaX5JpZs+vhYQ25FrvO+Ur2tFVtwHKBONZ+9zjFAKWD
   cpyGA82KUCQBQDB9TunRMnZNM4gHJ3/5DlM2rY4p+RKh77Jch8l3XFSV8
   g==;
X-CSE-ConnectionGUID: FNpXHOnUS7a+EcUHG1EikQ==
X-CSE-MsgGUID: yYlCXEniRVG9GrtDAPnaBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845478"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845478"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:36 -0800
X-CSE-ConnectionGUID: Y73h/v6HRsuNxKZYY/Y6Uw==
X-CSE-MsgGUID: lvaj8YcOTYW8WK+MY3yY1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627789"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:35 -0800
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
Subject: [PATCH 10/23] perf/x86/intel/uncore: Fix DMR IMC fixed counter register offsets
Date: Thu, 17 Dec 2026 19:58:26 -0700
Message-ID: <20261218025839.6536-11-zide.chen@intel.com>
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

On Diamond Rapids, DMR_IMC_PMON_FIXED_CTR and DMR_IMC_PMON_FIXED_CTL were
inadvertently swapped. Relative to the box control register, the fixed
counter data register is at offset 0x10 and the control register is at
offset 0x18.

Swap the offsets to match the hardware layout so the fixed counter can
be properly configured and read.

Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond Rapids")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index da100234d64a..ab25db52b09e 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -483,8 +483,8 @@
 
 #define UNCORE_DMR_ITC				0x30
 
-#define DMR_IMC_PMON_FIXED_CTR			0x18
-#define DMR_IMC_PMON_FIXED_CTL			0x10
+#define DMR_IMC_PMON_FIXED_CTR			0x10
+#define DMR_IMC_PMON_FIXED_CTL			0x18
 
 DEFINE_UNCORE_FORMAT_ATTR(event, event, "config:0-7");
 DEFINE_UNCORE_FORMAT_ATTR(event2, event, "config:0-6");
-- 
2.56.1

