Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563446;
	b=gfWESNeRBKTJg+MpAYl+oKUdr5glJHejUl7eMTGBDC5X4H8E7mDACtCGGziuqWyNYaFz
	 M8tKY1CFH4LM/f3RPQxw7CxAmIj8XVDduizwQfCoymHGcPgE33wIpB1y9WeolaSeA/QLu
	 7HLG5OXvM4EC1owhzZSIF54Kpklbyf+fNh8+eNYamCiyYoFbfJ0JaQgUfHOLRzeLOLgNf
	 iXXqWkYev2LNZON5ki1Rb04asbo2Tl1ozdaHr5htPVJ2jMcUPDDps7pneNwGFqbxvRKdg
	 jhPNUCTfhbaPDTvrxesTN3mNakD7yMoE58/QWfLflhMNf9TFd2sXIUerjnB7OwvLtew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563446;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=acAmWd+M0q430IrxTvrIORcWJWoqX2lAodlrV5VEuXU=;
	b=juXnJ98FoD+Am/P97G6NaKsLL8sj2KHNUOfjVEUinFtU4WagFacxl6IEgVPVROx5XX+4
	 j2xnyu40reqdZLU6JC2YWxY5ZinJ2nRvoHMEbZaD0iG4h4bBDv5LEE0ErJM+s5PjA0YWj
	 IPbH7Nm9/ccqPAa1xO7LqgdHv1poP8HexxC2bdhj5wzSXrXLUx+zhEm1BYEL1L9744II5
	 Qf0FfpxIrX4/xLTGBokb6PDUlEPb8PwV7lGOZlGwVpkV1OksjYAxPI/dQ5GG3B514WhnH
	 CQB7CWlkEBl8kgFWljwUNVmDCEdwKKaLSs6Iz08N3b5woOSKOYazkVH3zXnBGi8uYOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b9N4h27y;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F2A60A2638;
	Fri, 18 Dec 2026 03:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F2A60A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b9N4h27y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563446; x=1829099446;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=acAmWd+M0q430IrxTvrIORcWJWoqX2lAodlrV5VEuXU=;
  b=b9N4h27y8f1Y0FSIqOjuW7ywwQ+kCw7uUikaAMWwOEVogO9oqy6F7U36
   V7b+QsZxqZx4SxBbKBODAuaPIAeEUL7NyU45P5SbU86gWRaWkIq71SOGv
   dUAcw9SOIsi/fnX/aLpFUGiTq0Rbqf7Z8GXWtA92j9xMmnKU9YZPizNIg
   oOzsDiZ+FXwxN4KK/SamSrTGhfBFvohPR1cls15MzhfiUfMcPSXFaUHWw
   cHXu26d1pEMJ70PXqAhNGlA06161wuzWX+AGahizAvGoGZ0ld5ibjKJrU
   m6/NIGMBUa8Ff0ezyt9/32oUab11jrndtPrAn+e88MZEnzbSq8Qsx7otb
   w==;
X-CSE-ConnectionGUID: USpK1FJuQgSh70M0NOqWRQ==
X-CSE-MsgGUID: GSxEroGNSI2XC0+GxEdsBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845523"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845523"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:39 -0800
X-CSE-ConnectionGUID: mDXTe4zURQKJcKUyvRwTdg==
X-CSE-MsgGUID: WIVZLdGsRd6xaGh6OwSt6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627826"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:38 -0800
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
Subject: [PATCH 19/23] perf/x86/intel/uncore: Fix untyped topology allocation size
Date: Thu, 17 Dec 2026 19:58:35 -0700
Message-ID: <20261218025839.6536-20-zide.chen@intel.com>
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

In pmu_alloc_topology(), the inner loop allocates each untyped entry with
kcalloc(type->num_boxes, ...), unnecessarily allocating num_boxes
instances for a single struct. Switch the allocation to kzalloc().

Fixes: 4d13be8ab5d4 ("perf/x86/intel/uncore: Generalize IIO topology support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index ce34cc8e5c7a..8d147cb92880 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -3758,8 +3758,7 @@ static int pmu_alloc_topology(struct intel_uncore_type *type, int topology_type)
 			goto clear;
 		for (idx = 0; idx < type->num_boxes; idx++) {
 			topology[die][idx].pmu_idx = -1;
-			topology[die][idx].untyped = kcalloc(type->num_boxes,
-							     topology_size[topology_type],
+			topology[die][idx].untyped = kzalloc(topology_size[topology_type],
 							     GFP_KERNEL);
 			if (!topology[die][idx].untyped)
 				goto clear;
-- 
2.56.1

