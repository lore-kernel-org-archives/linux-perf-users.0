Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687700;
	b=CgnH4RvMcI/VRpg9NXulY3ml3ViGUmUq65tQUK4Q3410MEQbzB8xA+ukBgIoV2yXtVvx
	 /QrHzQMEgLlRPZlM9Xf0p6bYKTk0nY5ZXUBxyI8m01o8rcT4PdLE9TghXcUagBVQhBFbR
	 xQHMja0mS9wDXWzFn7vTyw3ev1v3iZlweo6TD+0GMPxoXp81W+iaQnWs+2xMbUO0wF7gs
	 hpGCC+py6Pwi/9rzPktv/k21kzSvNP/fHZcJT2xLggXpATaHUYh6sPazU/BTELQMHP5rR
	 l1UJLkO3pneN6bLfppee8L5CtwZjuEoEMUGtuq5vslLiniAJsilKQ3PhH2Sy0SWrmxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687700;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0+dzfeIbCw2wiYm7FYZ6uzhK3WGImqQ5T982fKfQQuE=;
	b=F/3QqvMpaLZdiy+dAwMvmzd9rrnoyZnDBMV3R6IahTJC/LLzJ3OkhfCpvU1BGXzNtdHd
	 27LSJEhcoK9wPUdGheg6anO3x3MWL38nG+v+FId544Gg2/RWGbTmTstJ6LGVlR0ic6Vqh
	 TAtXJjOGCxDkXJFZVjVQQ6LCs8r1X9wRAA0LZrb1ld6Ah6WiGGhC/Gv2omh8NVTHHLZ/p
	 RNcwOAfkN1eS9PgNCjIAeIB2IesS2Oe6XI5UuK2dHPGWdh4J4NcXiug9xQBUz7C5VaG+s
	 bVW3Lv2LrvkGR8WlIITlX+5+vOPJmjG9roaCgpVlES3YoTNwUas/V+zJesogHqJMmJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cydPhOBF;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB4B606A691;
	Thu, 31 Dec 2026 03:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DB4B606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cydPhOBF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798687701; x=1830223701;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0+dzfeIbCw2wiYm7FYZ6uzhK3WGImqQ5T982fKfQQuE=;
  b=cydPhOBFzwtfXJ+sj2RRLc+Pkzu3m7UQiSNypDE30KfKz73aQR0t/Y+L
   ArhnNNZZNXdXvv+wBEzAmYclYWwCQL+ItJQcMaIA4z6u/YMi3zx1cq2TY
   GrwvtuvPFCav6aL6d0CekjWC8SvMhpH8Dh3V12F1qEkkdhzXG+6zRKvQI
   fT8nGE+NaXIGkFPHpLoJIqTw/HFM6HKNx0seA4xBSR1qUOc4y6qutSDA3
   XaCfE+DKhmkOw4Q5hwOiBARFI6C8Jy9oViyaiPtpuIxhZcmxoMK0f93Qt
   imKYK9fxzNjQOtu7xVFS4WOcZ/QIO66KJ2cPfHwuddPRJwKaScu17Kzn8
   w==;
X-CSE-ConnectionGUID: 6Ksg1eXGToOS0A9qo/11rg==
X-CSE-MsgGUID: oNngeDhKTT+IRFYDJJ1tHg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522509"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522509"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:20 -0800
X-CSE-ConnectionGUID: dd+v9GyCRXe7I1yjC1cmBQ==
X-CSE-MsgGUID: XdiFoKvxT/WBJt/w+qLOCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21153137"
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
Subject: [PATCH 4/7] perf/x86/intel/uncore: Check MCHBAR enable bit in IMC init
Date: Wed, 30 Dec 2026 20:16:30 -0700
Message-ID: <20261231031634.538052-5-zide.chen@intel.com>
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

If bit 0 (MCHBAREN) of MCHBAR is cleared, the BAR is disabled and does
not claim any memory. Accessing it anyway could return bogus counts or
trigger bus errors.

The Tiger Lake and later path already checks the enable bit of MCHBAR,
and of SAFBAR on Lunar Lake, but the older client IMC path does not.

Check bit 0 of MCHBAR and return -ENODEV with a warning if the BAR is
disabled.

Fixes: b9e1ab6d4c05 ("perf/x86/uncore: add SNB/IVB/HSW client uncore memory controller support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snb.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
index 3c7428cc979b..39e3658b03d5 100644
--- a/arch/x86/events/intel/uncore_snb.c
+++ b/arch/x86/events/intel/uncore_snb.c
@@ -892,6 +892,11 @@ static int snb_uncore_imc_init_box(struct intel_uncore_box *box)
 	u32 pci_dword;
 
 	pci_read_config_dword(pdev, where, &pci_dword);
+	if (!(pci_dword & BIT(0))) {
+		pr_warn("perf uncore: BAR 0x%x is disabled. Failed to map %s counters.\n",
+			where, type->name);
+		return -ENODEV;
+	}
 	addr = pci_dword;
 
 #ifdef CONFIG_PHYS_ADDR_T_64BIT
-- 
2.56.1

