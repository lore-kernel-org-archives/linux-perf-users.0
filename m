Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687700;
	b=ukhqzckvd3OxZn6AQpqxdBGs7GhgCmK1BN1ORCVyxF09q8HiEYvaB1+HS5Qv4G4iO0zW
	 vEmXCsmK9Cpw2FBLmUX0gUIlPFmrirWwqKVVj6xpLYCq+Yn6FDa1XyJZSRcgORX0IbNqS
	 JjRwCIVxBeKz0gMUE1+5Z4P60oZvryLb6I4NXWiPr0N4kCxmU/JIYmZGfW8/nR1lIqAYo
	 8dFAJ7AA+xCTa7dWD7YtsaXr9aYkOveg6Z7fhwNdMJIrrHoJ2wKQpFDnagEIgV5e/WSLf
	 X8KaP0wtSKYyxJ/SoGKLmre+QsZJAKcRRdcgj5UKuUrJ4p/dgGXTa4qtuleuAC5CmZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687700;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1lZtYntorhEV953aOu3KaCIf+CWgqhBLb4+4qU/yOlg=;
	b=5ClvgPdfUeVLOBO9XEvDgAUdTyGi9FIQec38Io7Dxbh8gMxHwxQFUYTNdyDJT4nA1NjY
	 9ju5l7HZcOM8pc/YQkZltDbErJNanU97NG3DuvBb/m/y9X+zrjqIl8F4I77bVqv57HfOM
	 P9Wl60wQn7LlwE1AOwBq5HZMpMY31h/sDCOOwrA0hvMtahmJLvTcTxj4Y2wjKnB2XQDQU
	 nMLO3Pa4Ng6z0fvJzUmeuRYPM3yu6hkwNNP4t6f0HeuVfmAF1C2t73hw2Kiyw9f+0/bSr
	 /x1aWgXrT64Xfz80iPFWpmabb4zDGTXVuiNmDhNwyc1nfV+pBwf1HzZyq4T9gcJlCoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AjFBoNFi;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EE0606A689;
	Thu, 31 Dec 2026 03:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EE0606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AjFBoNFi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798687700; x=1830223700;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1lZtYntorhEV953aOu3KaCIf+CWgqhBLb4+4qU/yOlg=;
  b=AjFBoNFiqlQRafGMJ9N9MSbXciiJxLIv5/Kk598Tfrgb3QKqAwNBBvHA
   AI8tXulbBYOCnV3DDdgbOqOy7AxMnWOLAPicprhOX6rlc7Punkg1GWjvn
   xu3RAK9hZg6QgTCgk2mQKkbwCoUPnpzfeGCPHk2KxUV4Ygf13ok/317qr
   b3sxvmAfuZSmtHveIILvAwu+rMu1bgWfdNN0FfsbkZ3K1otwuown8a08e
   eJw5N6e7UyK0/K5FU1D0XciJQJkaoFvMd76XlLKyEmy93S5v9RvJE36im
   Arc8c8KXvDocjpOdZHDk/RC7dMtoDj8STD9gxlOzOXzW9Xz9UvlLnBTV0
   g==;
X-CSE-ConnectionGUID: kJxoGjGrTL2HlBX6CLlwag==
X-CSE-MsgGUID: yP5prXGUSP2Q9yeIbGKMyw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522502"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522502"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:19 -0800
X-CSE-ConnectionGUID: scPZ36i3RNOVpSuvCpYidA==
X-CSE-MsgGUID: osUEVAnNSxqzcILkSfaCvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21153123"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:18 -0800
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
Subject: [PATCH 2/7] perf/x86/intel/uncore: Fix MMIO address wrap on negative step
Date: Wed, 30 Dec 2026 20:16:28 -0700
Message-ID: <20261231031634.538052-3-zide.chen@intel.com>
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

The MMIO address of each box is the BAR plus a fixed base offset plus
a per-box step multiplied by the PMU index.

With a negative step (-4096 on Lunar Lake HBO), step * pmu_idx is
added to the low dword of the BAR before the high dword is merged
in. If the low dword is smaller than the magnitude of that product,
the 32-bit sum wraps below zero. Adding base_offset then carries
into bit 32, mapping 4 GiB past the registers.

Assemble the 64-bit BAR first, and cast step to s64 so the negative
offset sign-extends properly before adding base_offset.

Fixes: 9bd7dfe3a526 ("perf/x86/intel/uncore: Add Lunar Lake support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
index 055131c508ff..18d3da131d9e 100644
--- a/arch/x86/events/intel/uncore_snb.c
+++ b/arch/x86/events/intel/uncore_snb.c
@@ -1569,14 +1569,14 @@ uncore_get_box_mmio_addr(struct intel_uncore_box *box,
 		goto out;
 	}
 	bar &= ~BIT(0);
-	addr = (resource_size_t)(bar + step * pmu->pmu_idx);
+	addr = bar;
 
 #ifdef CONFIG_PHYS_ADDR_T_64BIT
 	pci_read_config_dword(pdev, bar_offset + 4, &bar);
 	addr |= ((resource_size_t)bar << 32);
 #endif
 
-	addr += base_offset;
+	addr += base_offset + (s64)step * pmu->pmu_idx;
 	box->io_addr = ioremap(addr, type->mmio_map_size);
 	if (!box->io_addr) {
 		ret = -ENOMEM;
-- 
2.56.1

