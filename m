Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085932;
	b=oA3Wj/w0H8Zk89Bv9Hkn0c4canWGqIbotM/vmzMezHG5QnRLAQJKxCnrhQ+xDyPSTQZI
	 zNxiycWqOJkmydIMAnfiQ/nd9AX0OEVwjCwurxrOfZrM3MFwEsZ9t7hfmwukw/NNqAHGV
	 hM4M4N1FaK7WZavK7qx1TrrJALDofHeWm8vLF/9yuZA8H6gEFHU5cdiQxY55K0e/hoYsk
	 noPCgqbAHB2ntMKLpaIRrbB/09OdKhzdOXf5M22+2KK0TUKBDrrZHyjLso7sOXSZwtc/S
	 SUUZZdGa48B2wXe91gY5Ucx5kiLtzM5kZsBK7gkxiGsBBQ6T4NBNAEw4Wc41wi5V/6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085932;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WtkS7OtFvmOUuZgUTxW0R8cUG1B6DF9WZ3KhxYlZUdg=;
	b=rFSlOZlAS93hAa4e+PzJHv3/O7a/Fyf6UfU0H1UxFHr1TkbP92V0IoBzOsQeA+8iu2tC
	 yZjGNFzh55nL1P8YjMo+/OzhfJvBZ8JcA3hz4skqDH3qb0K3UcGe3PuqC3MVR+S+YtGqF
	 /WCyB40UjPqlJ7+OKhsjQmpdT50OUMTrXAHNUeLqLJxd31guubr5QEiiwDZMCXDggObA5
	 JrjgiQb/YQ3HEILHcoBdcvrI9afQWS+PHLJCFvXxWNelm+XCBAwrwZ+Z6XVA2gpXleHiM
	 ezAZCjkDED/rahd5Pae23JBOrWqzOl6t2cU8H8nbum0MI1M6EVHP8L99ZOw8Swq2odw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kIj4E77Y;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFA2606A329;
	Tue,  1 Dec 2026 00:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEFA2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kIj4E77Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796085932; x=1827621932;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=WtkS7OtFvmOUuZgUTxW0R8cUG1B6DF9WZ3KhxYlZUdg=;
  b=kIj4E77Y4VcMBVvOh1UMPnvZ5ihVw7PQp/BOAPjHGMUoQ8d0CFydoLxo
   WSo0zCiC0atvvDxlI1TV9AltsG6S9Vfvkd9MnYDJzWiauZcTIgMr+SxPm
   mP0FBIa7KNSSKHwIc9kBOcGDk8c3VK4NntxLI4g1OoTEKxJhHfNIdnpVP
   oU7rmyLTSivBp7cuC2Nttd8JmzzTXvs2ltQvdqrqKHl7Qoaeeloqfga7o
   YtFPBrwUB/re0Ni6AQwM1YvZt+fdp4SszKji5LZIfn7mIcEh3VKEUTalR
   BdlvjNc/k9pimD3dlkIS5cJQzvglMY2SjOeavD5qZ5Q/vwLkX/fvquWH4
   A==;
X-CSE-ConnectionGUID: u6Uosg9iT5aEYWbzKfeqTA==
X-CSE-MsgGUID: LOYn5KVQSzKBeFZqvtqElA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4845914"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4845914"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:45:32 -0800
X-CSE-ConnectionGUID: d5Sio3HNRjqEbKIdTs/z7w==
X-CSE-MsgGUID: +a1mBRwAQHqnbkZcDbZ0/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13678426"
Received: from spr.sh.intel.com ([10.112.229.196])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 16:45:25 -0800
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
Subject: [Patch v2 03/16] perf/x86/intel: Guard leader sibling walk on nr_siblings
Date: Tue,  1 Dec 2026 08:36:55 +0800
Message-Id: <20261201003708.1806748-4-dapeng1.mi@linux.intel.com>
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

The leader event's ctx mutex is only held before calling
pmu->event_init() for sibling events, not for a newly-created group
leader.

The branch counters walk in intel_pmu_hw_config() calls
for_each_sibling_event() on the leader itself. At that point,
leader->ctx is not yet initialized, so the lockdep assertion in
for_each_sibling_event() can trigger WARN_ON_ONCE(), and the access to
leader->ctx is unsafe.

This loop is unnecessary when the event is the group leader, because the
leader has no siblings yet. Guard the iteration with leader->nr_siblings
before calling for_each_sibling_event().

Fixes: 33744916196b ("perf/x86/intel: Support branch counters logging")
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/core.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index e91b5fea5708..9fae7d83a6b4 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -5048,9 +5048,11 @@ static int intel_pmu_hw_config(struct perf_event *event)
 			return -EINVAL;
 		leader->hw.flags |= PERF_X86_EVENT_BRANCH_COUNTERS;
 
-		for_each_sibling_event(sibling, leader) {
-			if (intel_set_branch_counter_constr(sibling, &num))
-				return -EINVAL;
+		if (leader->nr_siblings) {
+			for_each_sibling_event(sibling, leader) {
+				if (intel_set_branch_counter_constr(sibling, &num))
+					return -EINVAL;
+			}
 		}
 
 		/* event isn't installed as a sibling yet. */
-- 
2.34.1

