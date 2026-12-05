Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441671;
	b=iW2z3FtkDzUaguanTo4smdMj7xUTcVun3MIi4m7yth1tp8JWRQxz/n4hq2WdgaTXoe+L
	 XpFsXFmAyq3cU9kH0BZPXDQF5eyG02RXD1uZRrNi9gRR7GuH2o3CS/w0xhGfm0E0fBZNx
	 QeR9Ezvz0z35cKFzqeyhLhl01PyQkemkUskV5qxUFD+cppsaZDNuScigpFfOnF4z/kV1x
	 hyalE6YzD2ignm4OEtdbcnQgRYDV6paJU27VAkSBD8lwcXvts4UGvS2/7A76eTexU3nPo
	 6Z6/h43BDFTjfarAtulx96kpr3q1UMeB4tGiYFgNrZypnJwLzMuxIB+PqSF0oGP7f6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441671;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wyB2Q22c9MW+gYktgR3Iu8kyS9inTORSDKWGHzXeIxw=;
	b=M1qCsBLLAuI+eozVSXxVQe4YYy395BR4T0o4o10sPVf/6giqnqmSnKTb+Kuf2tLHvJT6
	 3NLM0vdnYVmu1AqZfc/2SEoM2oyNIx9NFkDOi2nv8e1phvQayVjg4e7zpmTmvNK6aPAfL
	 9MiQbD0NyMuCUnMVYgMRXZZycVvy47cinw1ol6SO+EBRR/q9ydSlRmVUo4eI3VNBG9WsW
	 UWDmzsFs9wHGiM/ycOhDH680uQLn7f4n+dcXSy8fIApoKKkW0/sDQoiYIj89Gg292bJAx
	 SLydXtHNYj4+OAFFwo7yQCwssE9pTKQOSb+M4oj8I9wWtzgm8K6uJDQfEXb1wBpTsNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZPoGelz4;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59DC606A32F;
	Sat,  5 Dec 2026 03:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B59DC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZPoGelz4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796441671; x=1827977671;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wyB2Q22c9MW+gYktgR3Iu8kyS9inTORSDKWGHzXeIxw=;
  b=ZPoGelz4E2qnzlujB6RM9PLD2OJ/B0LrAZmk/oKcbR/Dh22zBN04S2e/
   xHPDgSIqbOWMXq/Q4eek/NoIG1LvsuO/lW80Cyn+5HgIQ4jFQU0AoQYBo
   DkiNLxKKIJFFfJ6/kOVnaf9fw49shxP+PNEV2ytf/QzlbSLAVmIeaLhrP
   3UlVq8nKMN100qp2C2hOpAWzkZMksZXl+pKbpZlb7bjUZEhI78M0QTBCu
   3aognn2LmSYBQa+XRE6yDPMacN71BYCxnN9J2wlq8JXEdEhoNGBcjUsbe
   YKJskV3iQv46fPiaZCeiVHexn7RoFZ87jETgeGQbEUbNX9fnaWyQYsIkP
   w==;
X-CSE-ConnectionGUID: 3mMUOn1DRoOaHaZ3pfm86w==
X-CSE-MsgGUID: oQvDcCSWT1KOFnP36zN56g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5439732"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5439732"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:30 -0800
X-CSE-ConnectionGUID: p0Yihi69QUmWfpTIzrbLAg==
X-CSE-MsgGUID: /rAnYtJ3QNKZC2og0ZDGhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14787705"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:29 -0800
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
Subject: [PATCH 09/12] perf/x86/intel/uncore: Fix SKX/SNR/ICX PCI extended umask truncation
Date: Fri,  4 Dec 2026 20:22:50 -0700
Message-ID: <20261205032253.258646-10-zide.chen@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205032253.258646-1-zide.chen@intel.com>
References: <20261205032253.258646-1-zide.chen@intel.com>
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

{icx,skx}_uncore_upi and {icx,snr}_uncore_m2m set event_mask_ext, but
the callbacks snbep_uncore_pci_{enable,disable}_event() only write the
lower config dword. As a result, extended umask bits are silently
dropped on enable and left uncleared on disable.

For example, on Ice Lake Server, the UNC_M2M_IMC_READS.TO_PMM event
(event=0x37, umask=0x0720) loses its filter, and the hardware counts
all reads instead of only PMM reads:

  # perf stat -a -e uncore_m2m_0/event=0x37,umask=0x0720/ -- sleep 1

Use uncore_pci_{write,clear}_event_ctl() to program and clear the upper
dword at config_base + 4.

Writing 0 to the lower dword on disable stops the counter by clearing
the enable bit (bit 22), matching generic discovery and other uncore
disable callbacks.

Fixes: cd34cd97b7b4 ("perf/x86/intel/uncore: Add Skylake server uncore support")
Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 0b8057d142c1..3f6fd636829a 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -604,18 +604,14 @@ static void snbep_uncore_pci_enable_box(struct intel_uncore_box *box)
 
 static void snbep_uncore_pci_enable_event(struct intel_uncore_box *box, struct perf_event *event)
 {
-	struct pci_dev *pdev = box->pci_dev;
 	struct hw_perf_event *hwc = &event->hw;
 
-	pci_write_config_dword(pdev, hwc->config_base, hwc->config | SNBEP_PMON_CTL_EN);
+	uncore_pci_write_event_ctl(box, hwc, hwc->config | SNBEP_PMON_CTL_EN);
 }
 
 static void snbep_uncore_pci_disable_event(struct intel_uncore_box *box, struct perf_event *event)
 {
-	struct pci_dev *pdev = box->pci_dev;
-	struct hw_perf_event *hwc = &event->hw;
-
-	pci_write_config_dword(pdev, hwc->config_base, hwc->config);
+	uncore_pci_clear_event_ctl(box, &event->hw);
 }
 
 static u64 snbep_uncore_pci_read_counter(struct intel_uncore_box *box, struct perf_event *event)
-- 
2.56.1

