Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687699;
	b=C0m0LZ9DxCOwZs5kcyd0qTYTtvvJfC19ESXnLrZzYAdvU6P3K+BhYsr/FJh7pRTAxxjw
	 Xx1hyHhRs6tp5jTVAHpXwmEd+WLhrlWfn5T+BEz0sAhAbTw7wl6KInu+GktaKk1OfjLIh
	 dDYuw+0tRc/yFyh1eVZamL528i14lZT3mI5Fif77UbU04VFXissl0xh5xVe2PQXrUn+lW
	 HlWsatqXuqmAdR1pb63BW3/pQ7DClaf4MitOlUclHx0yqBu92pDngO22bnpyGnSd8nRnR
	 7E1N8xYGsf5eYzOP0b9GgS4CIl3a4vkpYBJlAKJJOnKQ81RpvWUeyF5l3mVFu4KJF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687699;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RvTzOOhUiJRkLCvCvv89JvCcN2aN1oPvubkdWGAASzw=;
	b=SdvlJjis7dnjWrl83syt5NGUG41T6bKzd8uGy9agdVWo5ukA6MFQfh9qGqnudE/zDLhX
	 TaGfxocxCTtQXc0IQx1NK/httGzOIIQh1++/7730mEU9urzNbo5VB9KkgrUrmkYNouE2Q
	 RmZD08Yyy6cpRVUHJCr3YBIW4gnuhoPEio6WyjsmmhjwpU4WGY7K+fdyoy5vMF7TWBNrM
	 AYY/nquhat7T2ILJ8NG4NLwylTNQ0RYeizn7RcYYJ/g8PIduGdb2DJ6tyWmhipOb2QuxJ
	 5sAp4ruRrBXHsA7y9Kkv0yRVOWc892mzbaKT9wk1ANubmPqWMWMo/9nmfj6CW9jFcGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="QH/Y+MDR";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA23606A685;
	Thu, 31 Dec 2026 03:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA23606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QH/Y+MDR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798687700; x=1830223700;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=RvTzOOhUiJRkLCvCvv89JvCcN2aN1oPvubkdWGAASzw=;
  b=QH/Y+MDRdlPEFMNBtrsW43N4M6mtxVgLRdbW+iJzj7ma90i3J4sLKfpZ
   CXePrG/Y6XKDgy2ukKzLefT9eb0hask4Pifu5lGWpVn2MCfp+ubvtQ+nY
   0mRgycHLxR9sSNNI4llj+LTD+XMVJHNRAB8jKLbdd+X+RqmBJmpHLt9l7
   8SP1vHLtTzPBXlX33lO1n9OK/Sf2Coc/Rv6SaUp8zfP9cyAgY9d6SwGZt
   hUrXLZbtx5jaKdEwCYpIv3020BTYoMA5hjSEz1iflzZevcTq0KJJ4U2iH
   S+YOl/3rD5kX0eUlupn7R9C6FMfFzkspnRgSN5EAYkiXn7CS6NmNfXYuy
   w==;
X-CSE-ConnectionGUID: POVeKEsORlGUJdFry2+5BQ==
X-CSE-MsgGUID: pbMbFFZGTdS95POypDSaGg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7522493"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7522493"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 19:28:19 -0800
X-CSE-ConnectionGUID: YGShVtcSRGmCUnyDD5PCtQ==
X-CSE-MsgGUID: lmG9ilfeRAyDmeUIQaK1Xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21153118"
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
Subject: [PATCH 1/7] perf/x86/intel/uncore: Drop static specifier in MMIO init_box
Date: Wed, 30 Dec 2026 20:16:27 -0700
Message-ID: <20261231031634.538052-2-zide.chen@intel.com>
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

In intel_generic_uncore_mmio_init_box(), the local variable 'unit' was
mistakenly declared static. Because it is a purely temporary pointer
initialized on each invocation, declaring it static unnecessarily places
mutable state in .bss and breaks reentrancy.

Allocate 'unit' on the stack instead.

Fixes: 80580dae65b9 ("perf/x86/uncore: Apply the unit control RB tree to MMIO uncore units")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_discovery.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
index 7790901c10c2..3f05a4731712 100644
--- a/arch/x86/events/intel/uncore_discovery.c
+++ b/arch/x86/events/intel/uncore_discovery.c
@@ -648,8 +648,8 @@ struct intel_uncore_ops intel_generic_uncore_pci_ops = {
 
 int intel_generic_uncore_mmio_init_box(struct intel_uncore_box *box)
 {
-	static struct intel_uncore_discovery_unit *unit;
 	struct intel_uncore_type *type = box->pmu->type;
+	struct intel_uncore_discovery_unit *unit;
 	resource_size_t addr;
 
 	unit = intel_uncore_find_discovery_unit(type->boxes, box->dieid, box->pmu->pmu_idx);
-- 
2.56.1

