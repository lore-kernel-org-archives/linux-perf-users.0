Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648391;
	b=Tl9BxkOVt1ss+Vx5ALu1JczJQr4yMsmtxu8j4OncSqNPYM+dlqqx51TyVDFyHa2ET8EJ
	 IkcDodjtLlV9fN/tAzQmU9US4BYv4G1haBY9pFa//0UQatuLGbArWhFgzDCA3sIFZQVIg
	 NjaOQ1Wzr9dRuMibsOLG0f+QfhpStcIeWGD/kP8SjEHBleoI7btb+grN7SXIR/01qYI/o
	 /QY1Ywkph6bci1wE4cAg0haVe2wXpt+/Ptlzkm8fnT0ffTCROJFTzUKpfec67SC5Sm8+x
	 mc7jwgUjdfNYHEy++QcInKtokKH37Id9ODiOMGQ7kQwXZhLIAQ9WvYgZXDjyaLtjLuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648391;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+M3HBG9Rmx9DKQxuPRwjOy0vWGkCjHKmI5vOODNQyOg=;
	b=jKijPji5vxWznEDcM1SnNsIwhHE4PhFAoElFrE4m6r0dxmCEJsxqi0sDtwrHidMzCWwY
	 KgwmMsKaD3GRukvjxNZef6NhrtGp8P+YqO6Y59djwy3IMKC4DVUCOQlPNJ6RM69TycMua
	 Eh0+o1s0My1P9P1419pO25dJNay2n8Zwd/GIqkP3Bb8d45eoPeMf27t+pVZyyAgRadPPo
	 5PQKA9OJCx5IgJeZIs+ZGxkRtSFW1o62eI5lZno0LS2OIWrbHPimKBjpETKZvTSB/TIFE
	 bKGLNFme6DNtkUYtSX4xEgS8+SoFxH0rXK6t8p+aYd9gj+6ooJlS/7/BU23kBif3pxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YxJsT8wO;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714F360A5BDC;
	Wed, 30 Dec 2026 16:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714F360A5BDC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YxJsT8wO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648391; x=1830184391;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+M3HBG9Rmx9DKQxuPRwjOy0vWGkCjHKmI5vOODNQyOg=;
  b=YxJsT8wOalreOd+DompayBx3ClFKRgE+bCUt3bO3WuA/qlTkbTwtc7E6
   9sjF69Vh9RV0l6JSAB224oggoYacYDXtEiTYM4tzQu72vdzRlGpsuhkjh
   5dKMGsZiQmH+zrkW7UVwYVV8ixACgcYRpGMzJGB4K8APrpqxY8uLdXxJh
   8i8FJMY/4ryfHmFTDZFmMyw02abG0obvopksRDpb4nx4Md9UDz/WZAoR2
   111vPegNHBsMdqEC/Zb28EdUJlt87fHxZQWqAgmnTUhz8HJRQnFvR65s0
   W9ug1mRWxNKk/U3VL9tHdg46R5RvFyavMK9CRd+EBns0iJbLpdEt5ival
   w==;
X-CSE-ConnectionGUID: 4zy0miDCQaS5036fBPqFow==
X-CSE-MsgGUID: kVGvtNNHSIiO0sJBBMvlog==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492700"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492700"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:08 -0800
X-CSE-ConnectionGUID: PiNfpga7Qd2GOCCnTi4bjw==
X-CSE-MsgGUID: a+2pea3VRfWN6g8AuDYSSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690451"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:07 -0800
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
Subject: [PATCH v2 19/23] perf/x86/intel/uncore: Fix untyped topology allocation size
Date: Wed, 30 Dec 2026 09:20:13 -0700
Message-ID: <20261230162017.511945-20-zide.chen@intel.com>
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

In pmu_alloc_topology(), the inner loop allocates each untyped entry with
kcalloc(type->num_boxes, ...), unnecessarily allocating num_boxes
instances for a single struct. Switch the allocation to kzalloc().

Fixes: 4d13be8ab5d4 ("perf/x86/intel/uncore: Generalize IIO topology support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 8b493016659e..e9db380ca885 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -3764,8 +3764,7 @@ static int pmu_alloc_topology(struct intel_uncore_type *type, int topology_type)
 		for (idx = 0; idx < type->num_boxes; idx++) {
 			/* 0 is a valid pmu_idx, so mark the entry as unpopulated */
 			topology[die][idx].pmu_idx = -1;
-			topology[die][idx].untyped = kcalloc(type->num_boxes,
-							     topology_size[topology_type],
+			topology[die][idx].untyped = kzalloc(topology_size[topology_type],
 							     GFP_KERNEL);
 			if (!topology[die][idx].untyped)
 				goto clear;
-- 
2.56.1

