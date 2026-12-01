Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085919;
	b=LumcZNgdyAfitAhVi5mg9ec3A93iZ3a9tSuGj+QxZV4gAoO01wClTbZ+CHEoINfWWF3o
	 tNs7J4ZgWZhZ7UJ2qz94ECUucwElIR5FspHIIR7BfDFiHlV5JV8gND8Sigr8WAL4ddpEb
	 ch9sCAOeTqMqlJEjTGl63oBIGBuF8XQk097r3fBK1aeh7DFqzDo2GJTAr2NIGVVU9WFVy
	 EOu3nDwRiv8/hiB5w2PY6WSH/VEahfzn54cJcJ/0lQBCpyNrJJMZnliYYCWONyfM020C3
	 FsTiegmS2hGIZeir8v5This+ixyCBOWFfwDs3rKpwS3mnYRtC6E/7VXqxCEcdplTFFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085919;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NveyXkooRyItrU0cQB6yKkzDXQ70iYElLltOojZWHOI=;
	b=NXD6LyvHGusTK67vyAaXmVQS2VVHIq2PVEsJ7eFb4REEqq1aDnhlVPtMrQT8IhishbIZ
	 oO7h1rZ5dbpECONW5Jg1l7kAgfKMcXpDjdbMdoghn48AQmfsZjA0mgTlLwtvDFEgm4gfB
	 5kFhUQif7Me4ViFr2OIAe2IZaoiYLN36G0Hm19vEksYyxMcOYgHLciwEVTUvIT1QqS94k
	 jszdm2nnwwi09GkAky8q3fyOh0qjXE06SswL+6h9D+dBuDkh6bqocdrgDq0nKuCxlzmAp
	 LcXEDwvbTD4AvjUQOZqxJtUxOCfeYwAgqPLjbR1rqGrGMQlNUPTZv4uF43rEgGeDhiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XNS2Vqx2;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB57606A320;
	Tue,  1 Dec 2026 00:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB57606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XNS2Vqx2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796085920; x=1827621920;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NveyXkooRyItrU0cQB6yKkzDXQ70iYElLltOojZWHOI=;
  b=XNS2Vqx2T51zME1PkaPdLVJikf4iTKkx/o91VMEUome/A5aSXo19hOfn
   rcS9cIFSF4K45sbL3BuJrtskrGjOAezhKCwxBtGUQt4U5BiQXM7kYRexK
   SUKAttx7H+TKl/Quo4K9AdJQuo/Ku1CC9Fdz9V6r5ppXvn2IffpgsKojh
   zFZ05dEo6kDjOTmQMdZ8bTexg4N5e2BSOA7+bqnp4iyS9D/CzvRzChqR6
   3TOyciCwSnueaAgO2MYAoLqasL74W+nf9ruSwGWNyqo90Rzwmg0QpkeNQ
   +3iRAXaSnnoXzuV8+CVSI4jGav7UPgRUExfNdf1Jbu/9ZFCW2Bx8BreI9
   g==;
X-CSE-ConnectionGUID: PtsT1fkDQ9CZ4xmebCUGRg==
X-CSE-MsgGUID: AXIsYi+FQWKfIVEKVEeiMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4845879"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4845879"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 16:45:20 -0800
X-CSE-ConnectionGUID: Zqr32fD8SdGl3Jh5rY5/WA==
X-CSE-MsgGUID: S4hJX0M0T7iy2OxVM9CSiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13678350"
Received: from spr.sh.intel.com ([10.112.229.196])
  by fmviesa010.fm.intel.com with ESMTP; 30 Nov 2026 16:45:13 -0800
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
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [Patch v2 01/16] perf/x86/intel: Reject BTS events when BTS is not active
Date: Tue,  1 Dec 2026 08:36:53 +0800
Message-Id: <20261201003708.1806748-2-dapeng1.mi@linux.intel.com>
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

The BTS buffer is allocated by alloc_bts_buffer() during
x86_reserve_hardware(). If both the BTS and PEBS buffer allocations
fail, the DS area is released and cpuc->ds is set to NULL, with
x86_pmu.bts_active staying 0.

Currently bts_event_init() doesn't check bts_active, so a BTS event can
be created successfully even though the BTS buffer is unusable. When
the event is started, bts_event_start() and bts_config_buffer()
unconditionally dereference the NULL cpuc->ds pointer, causing a kernel
oops.

Fix it by rejecting BTS event creation with -ENODEV when BTS is not
active.

Fixes: 8062382c8dbe ("perf/x86/intel/bts: Add BTS PMU driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3e9e2ec1-5f5c-45ca-b48b-117978a3e841
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/bts.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/events/intel/bts.c b/arch/x86/events/intel/bts.c
index 5849392cf26d..d871799e4f79 100644
--- a/arch/x86/events/intel/bts.c
+++ b/arch/x86/events/intel/bts.c
@@ -586,6 +586,11 @@ static int bts_event_init(struct perf_event *event)
 		return ret;
 	}
 
+	if (!x86_pmu.bts_active) {
+		bts_event_destroy(event);
+		return -ENODEV;
+	}
+
 	event->destroy = bts_event_destroy;
 
 	return 0;
-- 
2.34.1

