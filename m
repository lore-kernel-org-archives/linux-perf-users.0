Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648386;
	b=5l/tqLV28/zo50x+tnJT0FNBqdKqSm5pjzMLsa2tPlmcpaWrijekoXDxp5RxWsYlqurg
	 P7nwNoY/R77Qp0ruPAcJ0LHbdzn4f9YK1ufVJANnuh3guXE/7e+Lj6BsgxYDEe1RnwRqh
	 M+4vXoj465zbUJW4EBb7ZbtFD3fEDYgP0/8ms2piLfX6btfWSXmQyOx6Kjw5UTR2SbpLX
	 5BaRSG6crXhQEKqyh0Z6eJ8J66KxALfFwhyuYPFaZMN1c8pqUfRcEMzNpGBvV/HwWcopM
	 wVWmaV9UlTaKpfl0TpN8N9bi4ESyxZ5S8k0qoMyPrrIJf3a4GtJMPoss9Zj1SNyMK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648386;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aOsgU7EXzNYLR1W7sSHh0y3I3IJi3OvU8YWcbRUs+ME=;
	b=rJqwbaK/QlAyqsOs+FoYZCL1v4SNiRDqkhNdwtvd57qOJV/qlz0FF3QUq7HbL2OLdx7D
	 GpF7Llh6LLhR8sEspxBnGPvSOaxwEFNl8WoiBaO0MSwKSFB9qs9aJwME8chednZWip9gr
	 XA4cvsBuTA2KFCpGcfyYgZ7QOFQWmGNJdCAvwjlg9LaL6MqmQmDthHv/3EuA+6bVFyhzt
	 X64UA9O4CPUEJqHsnkHtyNIV8HdcvHGoBLZWoySa8GXK+8av6mlCxieEKj/5Ru+iEoKvB
	 kCM/nlJ2q/SZQ1It2moNMQG2zD3t4IKt2LSYI2asKkbiIu3OjZfrJpBID5ussDE8CBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TzkLUCyM;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E303F60A2618;
	Wed, 30 Dec 2026 16:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E303F60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TzkLUCyM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648386; x=1830184386;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=aOsgU7EXzNYLR1W7sSHh0y3I3IJi3OvU8YWcbRUs+ME=;
  b=TzkLUCyMEN4QCYglyUUpK9xYqrWtBMmFDZXmL5pMkhI8J8Mhi2ZSFkK+
   CdDANTuK9hTBZeVWm1+SnP7B8mHGZvCMR0ck+fLycrabyuKFO0lymNwxd
   dIpoEVVfVVPAF+c455sZx3PXtBKINJc6MawRtneUTnVnE3r/3wwqDQepl
   EUB8ZNLOoHuzhZeXQ7VjmlqqPO1iVXQOM40G6CVojtpZeygY4994d2fIj
   bvNAR4/8fjsgaGP7DDlLXS6mZuraVcntTkdPBLlbxuUj64EC0lUnzvV3p
   Vo+oopkywSCi6XgajYAuDck8oPyOGGGM1AMC6IpopCkl18Os7A1/OdotD
   w==;
X-CSE-ConnectionGUID: eVYvQpWgTe+7B1q0ZBz67Q==
X-CSE-MsgGUID: 4vufGoSBR92RzAQrZw9eUg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492680"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492680"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:05 -0800
X-CSE-ConnectionGUID: SITfB2GrRRmdHgTC4+sOyQ==
X-CSE-MsgGUID: QzRUZaASSIWfIfybaNAMjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690424"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:04 -0800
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
Subject: [PATCH v2 11/23] perf/x86/intel/uncore: Fix DMR free-running box bounds check
Date: Wed, 30 Dec 2026 09:20:05 -0700
Message-ID: <20261230162017.511945-12-zide.chen@intel.com>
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

DMR IIO free-running num_boxes is determined dynamically from the
discovery table, while dmr_iio_freerunning_box_offsets[] has a fixed
size of four entries. If the discovery table reports a larger box count,
indexing the array would exceed its bounds.

As a safeguard, cap the discovered num_boxes at the array size in
dmr_uncore_mmio_init(), and check pmu_idx directly against the array size
in dmr_uncore_freerunning_init_box().

Fixes: d8987048f665 ("perf/x86/intel/uncore: Support IIO free-running counters on DMR")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Avoid repeating the full array name in the second paragraph (sashiko).
- Use "free-running" instead of "freerunning" to be consistent with
  the existing code.
---
 arch/x86/events/intel/uncore_snbep.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 4a29befb0783..caab7e88adce 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -6828,7 +6828,7 @@ static int dmr_uncore_freerunning_init_box(struct intel_uncore_box *box)
 	struct intel_uncore_type *type = box->pmu->type;
 	u64 mmio_base;
 
-	if (box->pmu->pmu_idx >= type->num_boxes)
+	if (box->pmu->pmu_idx >= ARRAY_SIZE(dmr_iio_freerunning_box_offsets))
 		return -ENODEV;
 
 	mmio_base = DMR_IMH1_HIOP_MMIO_BASE;
@@ -6946,6 +6946,8 @@ void dmr_uncore_mmio_init(void)
 	uncore_types_set_ctl_offs8(uncore_mmio_uncores);
 
 	dmr_uncore_iio_free_running.num_boxes =
-		uncore_type_max_boxes(uncore_mmio_uncores, UNCORE_DMR_ITC);
+		min_t(unsigned int,
+		      uncore_type_max_boxes(uncore_mmio_uncores, UNCORE_DMR_ITC),
+		      ARRAY_SIZE(dmr_iio_freerunning_box_offsets));
 }
 /* end of DMR uncore support */
-- 
2.56.1

