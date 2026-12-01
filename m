Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085968;
	b=DzeBNlU0ZJAJw+UKVaOb7bdaqv3GYSo7ByksSVBVvYlR7eWx4dgJuFlebrS8XG3Caxri
	 pi4aIegMtOrzgsEzg9lyCmHiPJJdY0HvwKnsI05E2jSU1GgVJ+Eui6Idbn0H28a41SK4f
	 wITN1iQpkGPMhypv9DczJiBnGiCp39LVXRoyGKDNxIj8f1zGMdVxl2wUWXnt03VpfO3D7
	 ALHf4OgWU+j77kv1wYD5NaQ1UbdGtwxgY8z8jU7tXhcC3lMinI/j7dtQ4UazSBvnO4xAM
	 TsiHAX2zJFkaVqjnXRKYihb8s46deyyOyX30cEjwWc+v7mEBvN0cFmqVs/A6nIBPEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085968;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FKq9WEGnbpURaveAkyuFl3WexN+QrnkFzjz+UFcdgoA=;
	b=358aHMUCJk5VtCvPqHBi/rboM1Z+3faW4Zbe5oId04RzZ1eDgfx1kk8DUiKQHiRIvIaC
	 XCihjo922gZTYHKM2UxFGSbfGa5LdV3b6bN4jfSh8sm41uaLKNMhsrtYWQCDCe8gOcKjL
	 /9/brD6HvCSf2dyAMVsONC9bl+/lDIHipcg66jcq/IWQOdHLhrSzaas6fL0/yl1oZQX4Z
	 IVAoC5VRfzkhmjLAOvookQ+2gs27yV+W3tuIWVWEpm98NoqUXSEKkdrmInYAWKMF2S+DE
	 JRdLG+7mhoV5/qj3aHhPBCE8nVEjVdok/FqRhkBN6Fzvj6Syek5eyZ8hxGgvRIwpXTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DtjBAKIZ;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D78C606A31A;
	Tue,  1 Dec 2026 00:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D78C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DtjBAKIZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796085968; x=1827621968;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=FKq9WEGnbpURaveAkyuFl3WexN+QrnkFzjz+UFcdgoA=;
  b=DtjBAKIZEwyPF4UJePwvWFTTVH9nFnUwF6mlS2okfUhDUeHvLxZp2K2l
   3qyOzv6pi4HYi3VRh5W12JXSAywW4WILnpmn8JYYjT1ZY3mCxKCGr089E
   Hhg6gLpZLleFkaErGg3+JZb93UJ1JLUpfKsBs3MU2O1wZAtj5o0IRQ/cN
   MwHL00zVFo5clQhNWLXKnERszSZlI+BBN0P3ZsGP3DjASwXWnrsF76e/Q
   SbJtxJfmadWPEg1r/NHIVRt23QIxLdcvnWQ3+VyGnoWIqlAmEURwfbFse
   gv9bZkeVyT7PTcHaNoLKaEy7or+VrBqlM4Atp46l2kD+vASooCfyfD9FC
   g==;
X-CSE-ConnectionGUID: eK60Scz8RciZqqSTBYq8/g==
X-CSE-MsgGUID: j76AH4JyRzaxJVQEFV7fgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4845984"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4845984"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:46:08 -0800
X-CSE-ConnectionGUID: 3qwxLAUiRLC0szbgyos27A==
X-CSE-MsgGUID: Ov7G/LZEQoax8paCrxmdkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13678665"
Received: from spr.sh.intel.com ([10.112.229.196])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 16:46:01 -0800
From: Dapeng Mi <dapeng1.mi@linux.intel.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Andi Kleen <ak@linux.intel.com>,
	Eranian Stephane <eranian@google.com>
Cc: linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Dapeng Mi <dapeng1.mi@intel.com>,
	Zide Chen <zide.chen@intel.com>,
	Falcon Thomas <thomas.falcon@intel.com>,
	Xudong Hao <xudong.hao@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: [Patch v2 08/16] perf/x86/intel: Limit PEBS counter iteration to valid array bounds
Date: Tue,  1 Dec 2026 08:37:00 +0800
Message-Id: <20261201003708.1806748-9-dapeng1.mi@linux.intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
References: <20261201003708.1806748-1-dapeng1.mi@linux.intel.com>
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

__intel_pmu_handle_{,last_}pebs_record() iterate counter indexes up to
X86_PMC_IDX_MAX (64), while counts[] and *last[] are sized only for
INTEL_PMC_IDX_FIXED + MAX_FIXED_PEBS_EVENTS (48) entries.

If pebs_status were ever to contain bits above the highest valid PEBS
counter index, the loop could access those arrays out of bounds.
Although that should not happen in practice, limit the iteration bound
to INTEL_PMC_IDX_FIXED + MAX_FIXED_PEBS_EVENTS to match the array
sizes and keep the code consistent.

Fixes: 722e42e45c2f ("perf/x86: Support counter mask")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/ds.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/ds.c b/arch/x86/events/intel/ds.c
index bc9a4ad7ec80..aa799a022966 100644
--- a/arch/x86/events/intel/ds.c
+++ b/arch/x86/events/intel/ds.c
@@ -3239,7 +3239,8 @@ __intel_pmu_handle_pebs_record(struct pt_regs *iregs,
 	struct perf_event *event;
 	int bit;
 
-	for_each_set_bit(bit, (unsigned long *)&pebs_status, X86_PMC_IDX_MAX) {
+	for_each_set_bit(bit, (unsigned long *)&pebs_status,
+			 INTEL_PMC_IDX_FIXED + MAX_FIXED_PEBS_EVENTS) {
 		event = cpuc->events[bit];
 
 		if (WARN_ON_ONCE(!event) ||
@@ -3268,7 +3269,8 @@ __intel_pmu_handle_last_pebs_record(struct pt_regs *iregs,
 	bool handled = false;
 	int bit;
 
-	for_each_set_bit(bit, (unsigned long *)&mask, X86_PMC_IDX_MAX) {
+	for_each_set_bit(bit, (unsigned long *)&mask,
+			 INTEL_PMC_IDX_FIXED + MAX_FIXED_PEBS_EVENTS) {
 		if (!counts[bit])
 			continue;
 
-- 
2.34.1

