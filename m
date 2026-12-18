Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563446;
	b=tFNzNYT99YtAS/GHYyZ1+1+gN//ytpklixIbgUnErV/glHXgHsl0v0tfyOZAnucnknnV
	 hTpol6vxb9o5Wnn09yKn/Ta61YzEPzOHFq7QglGedRw22rbwP73XZC272w8UIbLDbx/o5
	 J49gmmHK3RqoW/CF7Pp5ZVd96KdiSv3Zjj3H2MmCQCvvRPJSen4IqinpwTkgDqRyBRska
	 qWtKMl/2rs0PTO9x9RyZMaRNZKAZs5qtWGLZESUyEXjaDa6pIcUTrfm4SwRmNpv13hLPk
	 N6sZjOyVXh9ENJnRb2lbm9DI7vtoJ9yhSkLCOCAzamXiRf8wEw2wCMotrl2NNnbIiZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563446;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f6IeM982+2D55Sm1p8TFLiCkM8n9toi7E0JRlpXlM78=;
	b=1etahrKk1Z/oAEWa9cTgIWJsMSbKeSwSfB0og1EutHeMNn4XH22WaGcWY1w9dMOGlnpu
	 Rbz2VHNQSmqz5Gir+U2iAUzKsSNgcZpK5r+PfkF3WQhg8541rkt2zViy3NgeCXqVzE3RE
	 sDLMZhHnpLD+e5MbGOh61aY/4auFeeqa9xGFUTldz8JhojVh4kT77ZXSHwGuHflfXGvuv
	 8xjL9WoNDK49QrwU1ZRTmOqi88/yKepd6kv2F6cLLMzAqyHUpOEB8rFmyco+oVsqFRowV
	 oo8huZckDBLfU8xnQgFACtHelwspo/qjS2mfJTHHlDBOWcsj6imyz245SgCyUvXrrqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="c/MoCriE";
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2840760A2633;
	Fri, 18 Dec 2026 03:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2840760A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c/MoCriE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797563446; x=1829099446;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=f6IeM982+2D55Sm1p8TFLiCkM8n9toi7E0JRlpXlM78=;
  b=c/MoCriEbbCnsLpsr/iTuxovieNAGFgAEc39Emw9LQokPqyjCjM2azEI
   NR6v9YLxrubzGJB+hvqQfwE96w0F0fS7SvgaOy6oJuAqROsg7qg0Zf6Tm
   Ee1isJ466DcQwN2Ab6I3va4R7KMS9X1l9Hgc+w7+Fed5rHsh0PozkjkEX
   tTXWiFbodoxnaMri9sS5xONSZr8nJPISCc6hLTcC1W7iXijMYLZ3Fcml/
   CCFoBW0PzPj1CYbMINci0AWib9Z7VnpCSMvEJR+9KrASiLM1Ro8o5NnIV
   jmpBo+1Z/CnfjxV4UHmuK/+sQJezgzrqmE4u92KTckn24k1YD3n9tfv7B
   A==;
X-CSE-ConnectionGUID: Q8NxV5WJSSOgy5FJ7bwZ4g==
X-CSE-MsgGUID: 3wU0BiLgRvqqdclrHm4YSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6845518"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6845518"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:39 -0800
X-CSE-ConnectionGUID: sI8FAbbZT1Sz9l/pyhEUvQ==
X-CSE-MsgGUID: LGaWRDP4TJGVb0PQdg46nQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18627821"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 19:10:38 -0800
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
Subject: [PATCH 18/23] perf/x86/intel/uncore: Fix pmu_alloc_topology() cleanup
Date: Thu, 17 Dec 2026 19:58:34 -0700
Message-ID: <20261218025839.6536-19-zide.chen@intel.com>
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

In pmu_alloc_topology(), an allocation failure of topology[die] jumps to
the cleanup label with topology[die] still NULL, causing an immediate
NULL pointer dereference when unwinding topology[die][idx].

Check topology[die] is non-NULL before freeing its entries to fix this
theoretical bug.

Fixes: 4d13be8ab5d4 ("perf/x86/intel/uncore: Generalize IIO topology support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index bd63d4071c84..ce34cc8e5c7a 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -3771,6 +3771,9 @@ static int pmu_alloc_topology(struct intel_uncore_type *type, int topology_type)
 	return 0;
 clear:
 	for (; die >= 0; die--) {
+		if (!topology[die])
+			continue;
+
 		for (idx = 0; idx < type->num_boxes; idx++)
 			kfree(topology[die][idx].untyped);
 		kfree(topology[die]);
-- 
2.56.1

