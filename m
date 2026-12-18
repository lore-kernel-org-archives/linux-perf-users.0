Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563445;
	b=upVLATKw3gTXR37I+qXhunUkdb0jQtdumMGOUMvknoawDVZyq4EAyeL4tBYh3NqkuUlG
	 gH0XmiIRnJerTYJ9liLQICNrAg2C3cGXjS3j8ywN921X+N1P6JdOT3cRUHNUPNUTgHNbw
	 HsSYviKZDsdS9UU3jCW77gwQGl+Cu/yuPzfUis2s3ygSumETkAakTNv7RSA/m0tprRTC8
	 a6cr0ougsBLitrImO7QQmcb4KF8mjK3+sCrVcXMxpq0r51fW5oBNE0Sk73Xrm5OenfG/i
	 z0hMnpB8XSxgDwnCT3F/gPOR3CUEzHrAMdsIW4y5Q9KI8A35GS8O4hY2Diay/dMNWiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563445;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PoYO0buiuKzCpgbDdtU35sova5TcnL7jSMBcApcAOrQ=;
	b=CsnQo8Ptn2ib+Qb7EYyfX706Nky+PmN0RHhEEGnG6gx4bk9W8peNftsyG048rCLSpUxK
	 JKJwwKjEVS+1loaQl6K753co6bblqMG+BuN88PiVZhl2th4v7Ipwnz+o0aN/B8BYnFSm3
	 oWkFO0QMlAok21QiGnWCXXHw1Q0+NQYN7ZOLRDwHf1Ghb+SWwpycK3JtlLnHMNLeS2AfD
	 FVlHxxVsF0qPtehJsSFF1C1Bm+coEL6DgNWH2F9x70HVW8nVDsKwo1ox/ra1IqklvHHoH
	 uAZOwRCrpgrF42GRNbO3dC01AcevMRAjEd7et6EIpf+WZHMyVS5WmomIiRah6S6TrXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=llyFXaRx;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A57360A260A;
	Fri, 18 Dec 2026 03:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A57360A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=llyFXaRx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563445; x=1829099445;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=PoYO0buiuKzCpgbDdtU35sova5TcnL7jSMBcApcAOrQ=;
  b=llyFXaRxPDj/g8ol8oxbHgY9CaUt3nU9PTCbi08VB0o0y57hktLLVVRw
   /rAdsPu9fuYR7YhRV8G9JdPNwScU2ERTqd1FYPp0eiq3/XyC02yPWuvw9
   I0wAjeQP/yx8zE2sZPkz+jgGF3HqzuVnwpE2guVn/aZSknd1e2gzK9eOt
   VIL3HMlavzBh3fZQNOj5/+qDitxgy//8x0Spv5ZPlyLjCCrX+CoFs+TZY
   Sh9OxfU0rPLI7XuMGB2mrmjofjm55GASZjQ7AnOW71GQUkNyKE4Lzz+9g
   1yjDrundi7gjmclquDljBIb3VUYvvGnotZFnYWM2EYSqzuok1vrzKSyF1
   Q==;
X-CSE-ConnectionGUID: sO1bHfpmQdaEedKmoMTxtw==
X-CSE-MsgGUID: uM0dXpmnRZanEMmhb5jLxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845488"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845488"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:36 -0800
X-CSE-ConnectionGUID: DKq27bkMQnSYOUbJwllv/A==
X-CSE-MsgGUID: j7N1IzrjSAi4pm56s3isTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627795"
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
Subject: [PATCH 12/23] perf/x86/intel/uncore: Fix uncore_type_max_boxes() calculation
Date: Thu, 17 Dec 2026 19:58:28 -0700
Message-ID: <20261218025839.6536-13-zide.chen@intel.com>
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

On SPR, GNR, and DMR, uncore_type_max_boxes() sets the number of
free-running boxes to the highest discovered unit ID plus one.

However, it has two bugs:
- If type->boxes is NULL, rb_first() causes a NULL pointer dereference.
- If type->boxes is empty, returning max + 1 creates a phantom box.

Bail out when there is no unit tree, and track num_boxes as unit->id + 1
while scanning so an empty tree naturally returns 0.

Fixes: b1d9ea2e1ca4 ("perf/x86/uncore: Apply the unit control RB tree to MSR uncore units")
Fixes: 0378c93a92e2 ("perf/x86/intel/uncore: Support IIO free-running counters on Sapphire Rapids server")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 06e329891d31..db574e1304a3 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -6183,10 +6183,10 @@ static int uncore_type_max_boxes(struct intel_uncore_type **types,
 	struct intel_uncore_discovery_unit *unit;
 	struct intel_uncore_type *type;
 	struct rb_node *node;
-	int max = 0;
+	int num_boxes = 0;
 
 	type = uncore_find_type_by_id(types, type_id);
-	if (!type)
+	if (!type || !type->boxes)
 		return 0;
 
 	for (node = rb_first(type->boxes); node; node = rb_next(node)) {
@@ -6196,10 +6196,11 @@ static int uncore_type_max_boxes(struct intel_uncore_type **types,
 		 * on DMR IMH2, the unit id starts from 0x8000,
 		 * and we don't need to count it.
 		 */
-		if ((unit->id > max) && (unit->id < 0x8000))
-			max = unit->id;
+		if (unit->id < 0x8000)
+			num_boxes = max_t(int, num_boxes, unit->id + 1);
 	}
-	return max + 1;
+
+	return num_boxes;
 }
 
 #define SPR_MSR_UNC_CBO_CONFIG		0x2FFE
-- 
2.56.1

