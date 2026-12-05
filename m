Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441671;
	b=Y+9KNjTXzH3BGZRZawELimYzT1aFlOjp+KjTKlsaPquMHiTu2yPfFunmUb1c1sIhMFJm
	 qd+KTG70K4WW0CJepCWgGGu363zZWXKAkw0GZUaXYsO1GW6Xgeb8yUTFq4pvDc9sUFn3/
	 MHixgRuUPmzXRXAoYSAehFedTR2cqlYjZAebwie07NXZygLfTN8qPymea8cJF+rGrxKCc
	 9OOFMnu0Tqq2SGeaTDePK/uwQuwXfWPp6RBOcSG/meEpd7dzWg7UuL0+GYpG+NAXhNWMV
	 2hBWftwNNQUiAIgug/SUNsIunpZ7Pi4o91cEpW3C8lN5uS7bATsKGg61aHO+v/7SOPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441671;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vufx+kYbb/0jvp+KzKv6kGP+h4HscCp7SlZx7TCQdrw=;
	b=ua+Ne/7ZhMnom2+GkiVDZkh6nfYE9OzG9T57jUosUMAu83gDuGWG3BQtef/QrpVmjn5Z
	 bQitzKQnQNWlOQAfluicU33bzOFPA0MZyCwuZQaaF0g7/6k+uJkQ8CkX4O/xZXqFRs3RH
	 eP1uyVCY2uyw5x8UxuJlQtc5l0LRLtkPNCD3m/s7hiNzkyBCF50dE6k645oLeDU4EeyK8
	 BrE+oLMRPhH2k27+zTzqWSk5wGCdrY2mEZaNCGa9btaiCXnQ3tYGZDtKT29mx8UDOePLm
	 I5HEUCwFTGQEWpKLsdh/izx99s+AGlObTo1vUDIusjixrXNiub7Zkgd68Dl5sGTia+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UuhO9Ko0;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8EA606A6B9;
	Sat,  5 Dec 2026 03:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A8EA606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UuhO9Ko0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796441672; x=1827977672;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Vufx+kYbb/0jvp+KzKv6kGP+h4HscCp7SlZx7TCQdrw=;
  b=UuhO9Ko0Jd13D+8Rdlm8yfQfJrcY0Fz9vGcs/YQjQbgsBZftmM8efT13
   VSfZBVb7Fb0C70qrFlbDzP8LOJ0RN0CSOj2ygEvtytz2NtKn1pnILH8no
   HwF/XhnQYqs4wmyFrwW19hYS5nsvGVNamA+fhNVgBGyqjTshyEbj3qzts
   ig2JAqJ+gRAkKw/1WcxxgVr8HN0+Rzclll8D6/AM4Dhgnnss9Ol2apn8c
   fziadHEzxuC3qTLuPhOv+3fYt+c7AQgO97oAC1UIqipgT8txtb3F03izd
   XOvNIViOYgzdXvRiPlQyX6YSpBmlZSirEiqkyWKuBe6Y3nPmVducmJzvd
   A==;
X-CSE-ConnectionGUID: pZJU8d+RQbePdDo0WgeSNA==
X-CSE-MsgGUID: pHv4Lz0rRjKu9aDAhzsMgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5439747"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5439747"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:31 -0800
X-CSE-ConnectionGUID: WBSurxu3QMiyhHDXlSKIVA==
X-CSE-MsgGUID: NlJlfHCgTlmYJpuGEevrRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14787715"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:34:30 -0800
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
Subject: [PATCH 12/12] perf/x86/intel/uncore: Fix DMR IMC threshold field
Date: Fri,  4 Dec 2026 20:22:53 -0700
Message-ID: <20261205032253.258646-13-zide.chen@intel.com>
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

The DMR IMC threshold format (RES_THRESHOLD, EDS 23.3.51) should be
a 9-bit field spanning bits 24-32. Currently it is defined as thresh10,
erroneously overlapping bit 23 (inv).

Fix this by defining thresh9_3 (config:24-32) and setting
event_mask_ext so that bit 32 is not masked off by perf.

This is a user-visible change to the sysfs format ABI: the "thresh"
attribute changes from "config:23-32" to "config:24-32".

Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond Rapids")
Signed-off-by: Zide Chen <zide.chen@intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index 4e93b185790e..a3352d8dd752 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -480,6 +480,7 @@
 #define DMR_CXLCM_EVENT_MASK_EXT		0xf
 #define DMR_HAMVF_EVENT_MASK_EXT		0xffffffff
 #define DMR_PCIE4_EVENT_MASK_EXT		0xffffff
+#define DMR_IMC_EVENT_MASK_EXT			0x1
 
 #define UNCORE_DMR_ITC				0x30
 
@@ -503,7 +504,7 @@ DEFINE_UNCORE_FORMAT_ATTR(tid_en2, tid_en, "config:16");
 DEFINE_UNCORE_FORMAT_ATTR(inv, inv, "config:23");
 DEFINE_UNCORE_FORMAT_ATTR(inv2, inv, "config:21");
 DEFINE_UNCORE_FORMAT_ATTR(thresh_ext, thresh_ext, "config:32-35");
-DEFINE_UNCORE_FORMAT_ATTR(thresh10, thresh, "config:23-32");
+DEFINE_UNCORE_FORMAT_ATTR(thresh9_3, thresh, "config:24-32");
 DEFINE_UNCORE_FORMAT_ATTR(thresh9_2, thresh, "config:23-31");
 DEFINE_UNCORE_FORMAT_ATTR(thresh9, thresh, "config:24-35");
 DEFINE_UNCORE_FORMAT_ATTR(thresh8, thresh, "config:24-31");
@@ -6511,7 +6512,7 @@ static struct attribute *dmr_imc_uncore_formats_attr[] = {
 	&format_attr_umask.attr,
 	&format_attr_edge.attr,
 	&format_attr_inv.attr,
-	&format_attr_thresh10.attr,
+	&format_attr_thresh9_3.attr,
 	NULL,
 };
 
@@ -6525,6 +6526,7 @@ static struct intel_uncore_type dmr_uncore_imc = {
 	.fixed_ctr_bits		= 48,
 	.fixed_ctr		= DMR_IMC_PMON_FIXED_CTR,
 	.fixed_ctl		= DMR_IMC_PMON_FIXED_CTL,
+	.event_mask_ext		= DMR_IMC_EVENT_MASK_EXT,
 	.format_group		= &dmr_imc_uncore_format_group,
 	.attr_update		= uncore_alias_groups,
 };
-- 
2.56.1

