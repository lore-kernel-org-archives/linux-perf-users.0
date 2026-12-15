Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364045;
	b=4onuOxg+4eH9Oa7CkrqxCR8B+LhjiamCOPUGdRqMc54F3paZ7uwyXGmStE0KiX+PC0Ts
	 Cch809Kn6K9A155GFylEwSImCFruYsUdN/3MVwDxHOga7RbFd6o3ZZDzQDtKeUjP6TVSC
	 AdZtolmWTFwYJaR5e5JSC4n/QcIXPCdLgDuSPZWU0hJbWU80aE8mCJ9OmaGpi070n6Wxe
	 50gLr2N+sJ4f8xVHvf0V0ewC6+zXEgPfxKvisDPdbvJF+fTIdSNo++zUg4C4hWJaINyvi
	 UH4fUO/dWyUWPIbwdStuONgW/K9t/s5x85ss16vOn3uA/FqMFvmdfoVIepK2H64bqxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364045;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7nzwAo0qldrYt1CoLkO2k+BEoWP5Fm8Wz3D08IKHbls=;
	b=UuXhHKXrxJExFOS4aeWbwzqoYHpLZavuMQs5fFc+alRotihy7/wcQaOYejliuC/uHgxi
	 qh/D7JBWw9XeRATHZ4nZVA8OdBY7rQRwF5Xw5qpzgM682EuMfqDYIuouC3HSjJCTGyNhp
	 q5IfSM8dQMsYNwlomI720sgN3tnBjpItpEfFaYk0sLkJ7NCUIiaXiCzjlLRwUFsApr/Ds
	 SrAEMQyb6YJjcPPEYgeV43U6gjK8L4Iycfy82usp+vh+cP3SEUqquEI3z6DlUQletLs7n
	 nyr+b2L1sWTA4vL6QMfdQpgBFpMayon86v/u7guF9RyISiJX/CVBw8kOnLBsc3Y5e2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="jg+PBB/Q";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD241606A33C;
	Tue, 15 Dec 2026 19:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD241606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jg+PBB/Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364045; x=1828900045;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DMZTdxASCL0cIaU3Cvs4J7IeTt3zAZBDDPeVOKmt/28=;
  b=jg+PBB/Qd/xSfmAzAMkZDDjH871S/rdnwg5H1n9XBJu1VueAM2Ib9W1a
   g82B7rTytMQNxiFC25nVhAN0/B3wiBnh/6hZIbhIJKS1y/tkYA/O52EOu
   /qSwTYTRfpspOAUL75u6L8g+sVqJe6iXxuR5Y4JnFydqKbSW9A/2pLQnn
   sjICAF/3E5nRU+HgKM4bQeAwhesfEHBAWVDkIeVqIhodUvx5tfXD94uUc
   RrLHKbdlJYYnYEr7GFkr1ZxuWRkwUEzcSbb9pD1mP1zG6O31Csn78XjeM
   ZbXGYXKd+lEkTcFaMnMn1Mzq/gnQ2Yj2AukSt2wEEryjz/ce4HGEZFT44
   g==;
X-CSE-ConnectionGUID: 7GM7f0KTSR+OreRgfR2ApA==
X-CSE-MsgGUID: ZQCx0fZ/SqyGDiFrqaSzAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="144209"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="144209"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:22 -0800
X-CSE-ConnectionGUID: UGZUl5y4T2GYEsr+qh6e7g==
X-CSE-MsgGUID: BJpwfruYTGCdzFoy+sk2kQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17056761"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:21 -0800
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
Subject: [PATCH v2 05/14] perf/x86/intel/uncore: Fix DMR MMIO counter control stride
Date: Tue, 15 Dec 2026 12:35:14 -0700
Message-ID: <20261215193523.985078-6-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215193523.985078-1-zide.chen@intel.com>
References: <20261215193523.985078-1-zide.chen@intel.com>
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

Unlike Sapphire Rapids and Granite Rapids, where MMIO counter control
registers are a mix of 32-bit (4-byte stride, e.g. IMC) and 64-bit
(8-byte stride, e.g. CXL) layouts, all Diamond Rapids MMIO uncore units
use 64-bit counter control registers spaced 8 bytes apart.

Because DMR MMIO types do not set ctl_offs8, uncore_pci_event_ctl()
addresses counter control registers with a 4-byte stride instead of 8.
As a result, counter 1's configuration is written to the upper 32 bits
of counter 0's control register, leaving counter 1 unprogrammed and
corrupting counter 0.

Rather than defining dozens of static intel_uncore_type structures
solely to set .ctl_offs8 = 1, introduce uncore_types_set_ctl_offs8()
to set the flag across an uncore type array.

Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond Rapids")
Fixes: 66e2075426f3 ("perf/x86/intel/uncore: Add CBB PMON support for Diamond Rapids")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
v2:
- Collected Reviewed-by tag from Dapeng Mi.
---
 arch/x86/events/intel/uncore_snbep.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 755876b0dbbd..c543228db841 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -7071,6 +7071,15 @@ int dmr_uncore_pci_init(void)
 	return 0;
 }
 
+static void uncore_types_set_ctl_offs8(struct intel_uncore_type **types)
+{
+	if (!types)
+		return;
+
+	for (; *types; types++)
+		(*types)->ctl_offs8 = 1;
+}
+
 void dmr_uncore_mmio_init(void)
 {
 	uncore_mmio_uncores = uncore_get_uncores(UNCORE_ACCESS_MMIO,
@@ -7079,6 +7088,8 @@ void dmr_uncore_mmio_init(void)
 						UNCORE_DMR_NUM_UNCORE_TYPES,
 						dmr_uncores);
 
+	uncore_types_set_ctl_offs8(uncore_mmio_uncores);
+
 	dmr_uncore_iio_free_running.num_boxes =
 		uncore_type_max_boxes(uncore_mmio_uncores, UNCORE_DMR_ITC);
 }
-- 
2.56.1

