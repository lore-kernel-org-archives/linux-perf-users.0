Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687700;
	b=t7n/hY5etcesVQz486z5RUcL0gKJShOfZ8dEKz+VR4Uc4fl+XUajPgybYFpH+U7sJnfa
	 UM7o3LON+VeEz0pQNreqbEl+Mz2aHDJ/t1KowvCFWXGr8nXN0y9GgnUddqro89FI/MVm0
	 NnmxX1YKZObjHfK8Fnw3uGTL5hpse1RPOqP9b9Zqhjf3a/WKRwhYV9DcNUbK/Bb/rloA4
	 kAQfk1PDqGow/x48FfKnsxI7emEteIh4kmStftSZF2JQ0DY3Hb70yIeBqm1goUd/0iU/Y
	 eJPqlV5tGwbFveJlQc4TYRqlvNHBTkyzfOCSYqJGsUmBAIndOAkSs7q55Lq75iVlHyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687700;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8fWIPxeDgRLZqVqnERYWAEj58wzmKFi70+EHRdSADBg=;
	b=2pPswTCi3SLJo/CW9ulNFRd52XGBTF+HQMxpwvq+Vpj43aSxwdLxpnm6QYr43oWzkY17
	 Ph65rZ0rBTWfMKLMny9R4OCxuM94GbSc3I0ppm+RPIldjWtctVtacaSeHvIw3MJqIX3hV
	 IWLJ69mF2Gj3fdyD/6BTtzLZNCzu0DszGnsayp1as36/AULJZVqArLchvbtnKR6449uFk
	 ZheY4uxugk8Tc4+KQRndRTPsP+gHI+DL1tHVlTAz0zEPzFhan9UyNSC9Fo9EJ19BmJQsY
	 vWMkP3rKtSTPHBWwuHZ/lv5/mXhIPY/lBuE2MGuJ1neQp1oRmOY88vdSz+JTTwyW0rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PCCsblbI;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5CA606A68C;
	Thu, 31 Dec 2026 03:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5CA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PCCsblbI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798687700; x=1830223700;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8fWIPxeDgRLZqVqnERYWAEj58wzmKFi70+EHRdSADBg=;
  b=PCCsblbIy+gXE5hbNwXOZJdo3oTUGG2gOiEQ3oq8pmrzP5qKFqCSkBUw
   8BPLWu3OLC0N/H3n6okZND1Z1/AE1pWcGS/kqdluH91IKIe+hU4ol8gsG
   WlmlgKwFwiMDa1v4qLk0/Mj7r+gmSm0wDqRiDN/BCyGwkpmoH4UYKifFd
   ZxQdSIZmrdxcBsyuoMXXFZ3+MjRkSrwpXzyG2I+kQIMYcuroscHMfBNLD
   8KQ+CpMa5fKjuzOnXDgohBe4ndHHOXLh/U2XL7iFcxrmIVmYSY3f6lfyj
   5uQFQ/n1/OyyUqOw0/iyK1l8xEhFHb3wR66PKH+v4WpSOQilHnE3MMVsg
   A==;
X-CSE-ConnectionGUID: l65cMqdSTducZZHl85zn/Q==
X-CSE-MsgGUID: emS/fE4fRgGA3VLrgnsPTw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522504"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522504"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:19 -0800
X-CSE-ConnectionGUID: j5/usdgVQfOSxa6lLlo1GA==
X-CSE-MsgGUID: BxLgfN3+TUe6Jb9pNcV2MQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21153129"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:19 -0800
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
Subject: [PATCH 3/7] perf/x86/intel/uncore: Fix IMC BAR truncation on 32-bit PAE
Date: Wed, 30 Dec 2026 20:16:29 -0700
Message-ID: <20261231031634.538052-4-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231031634.538052-1-zide.chen@intel.com>
References: <20261231031634.538052-1-zide.chen@intel.com>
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

On 32-bit PAE kernels, ~(PAGE_SIZE - 1) evaluates to a 32-bit unsigned
long. Masking a 64-bit resource_size_t address zero-extends the mask
and clears bits 63:32, truncating addresses mapped above 4 GiB.

Use PAGE_ALIGN_DOWN() to preserve the full 64-bit resource_size_t
address width.

Fixes: b9e1ab6d4c05 ("perf/x86/uncore: add SNB/IVB/HSW client uncore memory controller support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
index 18d3da131d9e..3c7428cc979b 100644
--- a/arch/x86/events/intel/uncore_snb.c
+++ b/arch/x86/events/intel/uncore_snb.c
@@ -899,7 +899,7 @@ static int snb_uncore_imc_init_box(struct intel_uncore_box *box)
 	addr |= ((resource_size_t)pci_dword << 32);
 #endif
 
-	addr &= ~(PAGE_SIZE - 1);
+	addr = PAGE_ALIGN_DOWN(addr);
 
 	box->io_addr = ioremap(addr, type->mmio_map_size);
 	if (!box->io_addr) {
-- 
2.56.1

