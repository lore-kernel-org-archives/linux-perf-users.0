Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563447;
	b=RJvr2fZr4y8TKwku985GcD2R2abuDaKM44B3zMqphLIjz/e7c3ps3GE+M8wQlIsN3QTw
	 iNneHByMmufwJPLQbb5AamV2pN8EJUjCoBWRr7yyc/OWcfCHn9HnJhmljtTQ0lkwwtmHW
	 Nhn/RZ4CpVDICpkVzTy/Lo5CMCXpuQEiSv/cli1ryoGhdJdgzh5KwkJXC8vmZD8zfIRf2
	 2U63qB/dOCyE7WwPG1x/9A9wGelA3Ot6EPJKBm+JWQqgZdA00n+qVgkNST8ab/uY3oSkx
	 bJm9qfn+eQ4LXTqu/jSHZdilAXRciCECd49a8n8RDhoxWTcF6IwnA/aZmrXmOAfoU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563447;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eEFLsEqtFhBRc9aY8vZKbcdgd0cbbJa3Fg9QXXvVz20=;
	b=rOBOj+eLq/N8QXlbcStDY3qeBO+sI77AQc28Ogql8xcYEytv7s5sQ4EwTopdwn3Gxt4+
	 7Z9bskFOnsUsa9pgW1J6mVznzw102siCK5nBgeRwxdnMxUyfhkkeKeq9yetKRsfN/5/oU
	 spUUSHxJdbheh0EnD38eAh227h8X5U0RuO5jggO+lS7fV7KPxvLY37CKBdJVMKmHVup7S
	 fYT76hh+8zWP6ktIYlWUWgE589cnIptBlxRytsB7XocCmiJKLPp51LpJT4QDP2dAtd2qO
	 QlzpCMu4P/XWgbcsnaQVvt4SJTpy7GC99MhzwiCAgrRxYUbnCBd3XoGBHjgq4KfXQOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="YUF/NFDx";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E946606A69B;
	Fri, 18 Dec 2026 03:10:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E946606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YUF/NFDx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563447; x=1829099447;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eEFLsEqtFhBRc9aY8vZKbcdgd0cbbJa3Fg9QXXvVz20=;
  b=YUF/NFDxIyq7THZO7P0Nz7H9bpCg/HeYqqpCFE/COr9eiqWAjT288QsM
   WyE+E9qkCZLTNqscn0beGushYs/jphPkR7+N5uwDmPHNq8n4tujEAXbSh
   ZV6Qk1t4hIIrhF/rppuBLjoHDhYQwwCM/zD1BCOz1R1ckfUyeLhRuojM7
   AL62+7Wkn42AmS4n2m0JFWiBZgREKKgk/SuO6p3ljyMna+kwPlL87HZiA
   826P9kqHinu1b55XL5cP8Q7A8zZWOEolejW5mw7x7KPJN4hA1wpNhw9Yj
   QlLpJMieZ0/Vh0THZwJqx/dI0l16TcvyJKZdASvlHo2tor4NQRo/OtHgy
   g==;
X-CSE-ConnectionGUID: E5fpvSG2QOWlMweFbMNAuQ==
X-CSE-MsgGUID: SEJhoxY4TeujkMsenWXTnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845538"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845538"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:40 -0800
X-CSE-ConnectionGUID: WytO4AAXRFqBzcK5WIp6TA==
X-CSE-MsgGUID: 8rkz1gLFQsO4EFJJejC2DA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627836"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:39 -0800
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
Subject: [PATCH 22/23] perf/x86/intel/uncore: Drop redundant CBOX ops for Panther Lake
Date: Thu, 17 Dec 2026 19:58:38 -0700
Message-ID: <20261218025839.6536-23-zide.chen@intel.com>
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

Panther Lake lists mtl_uncore_cncu at the beginning of ptl_msr_uncores[],
whose init callback mtl_uncore_msr_init_box() already enables uncore
global control through the cNCU box_ctl register (MSR 0x240e).

There is no longer a need to rely on lnl_uncore_msr_ops to write the
global enable bit from CBOX box 0. Drop the redundant CBOX ops override
in ptl_uncore_cpu_init().

Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snb.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
index 15e48b13b568..822497edb141 100644
--- a/arch/x86/events/intel/uncore_snb.c
+++ b/arch/x86/events/intel/uncore_snb.c
@@ -2000,7 +2000,6 @@ static struct intel_uncore_type *ptl_msr_uncores[] = {
 void ptl_uncore_cpu_init(void)
 {
 	mtl_uncore_cbox.num_boxes = 6;
-	mtl_uncore_cbox.ops = &lnl_uncore_msr_ops;
 
 	mtl_uncore_cncu.num_counters = 2;
 	mtl_uncore_cncu.num_boxes = 2;
-- 
2.56.1

