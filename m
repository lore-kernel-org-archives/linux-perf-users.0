Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648385;
	b=f4hWlp39cIiMKt5e2SJUvbnZR3jeMoog6xxtEBkt9hrMr/d+fpkbd7OStvm/ZWTYNY9z
	 O8ZxreApdxXtY/d9Ap6MTGlowlB0KSYCsdRF2+WE48Qi4/DdeLep0nQH+eDt8BOK5ORfz
	 Dpw7s9YOcYGTdFV7+/iVkVen/IIIxsskLjaW0H44CE+gyMW8bFhfeqMYYwZN/nZPFM0tq
	 pODj3wb+5JhWRDAQZoGY0D9+zBLEqNX6WhNN+En6J5FvX0Yps42FWLkkBBPPOtRTO+qBk
	 sS4DVW/IfUlGkNl0OkwMSg17L8gNakqJXuzwqQB+KdXJHEGKF6WERxRwbnGxSUoYh7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648385;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=77dPLyyf1m0kZEQLH0uqLroMa7aRQzKkYPaaoPNjpDw=;
	b=VMjN8w3evmJ6wR5EfL3TIzRz1nmm5S43P15pAFkC8V0xVQ3MrNuk4/Z4wnd66Qk0CV+L
	 Ai0JFiFlA3kctqFcaHfBz+We/y0uHQaHGzAHB9YILebGvDeL3vs/6Zaz94R5h7FjrK9mK
	 UND+EYxH+m1TtnkcHP4l9+0Jy9AKlyl2TZjCyyIhHexPWmCHDFMnfdFSB+oLiQxMZXku+
	 5v9Ik4C4r3wXuRb2AHh/ft2BSL5IEjf/TX4P/ffyUyn+vWtkRINIZS0YgKnqw3JiMKmYc
	 4bz5VWjksX/8uHmlXsmqKIRWCGkQrBwm+43MRirlVbJLGUu0f/xsdtYfrHAoE6M9hoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="hO/ca/E0";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13DE606A6B6;
	Wed, 30 Dec 2026 16:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13DE606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hO/ca/E0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648385; x=1830184385;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=77dPLyyf1m0kZEQLH0uqLroMa7aRQzKkYPaaoPNjpDw=;
  b=hO/ca/E0YePyabCmMRfe/XU7afMoZzO5s5VItT/ZlpujrhyjKpY3CpLj
   ymvZf+zxXwVqPEJGWjkLhZPtc51frmMajrmy4ljTvKMlfGOJr/wT+y4Z4
   o4XpOigywxSTBXuYW6DI3dtGanT4iRsJYY/mx3zeXNnbvmZFh8+ivYxOy
   ypfkVUsZs0UPBHIiEr3oiTsWx7qeGqn8kYvhy9SYUNFikxLisUvzGdmM2
   cSKB26VN3isLXV77uoutlh1T1D8nkcC07QO33GPui1g9nLrZBWqT9xgyV
   7cM5NkaHZeAgLfBVqA/hEKGO280QmbhKLAHjP5eP9J2cqrrUXyKbQs+jd
   Q==;
X-CSE-ConnectionGUID: PA2YxQv6THmkgVYdWISSxQ==
X-CSE-MsgGUID: ncrlBDVQQneTPQBhaoTZKA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7492673"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7492673"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:04 -0800
X-CSE-ConnectionGUID: eFFcU49tTUmTa8OlPIYoIQ==
X-CSE-MsgGUID: nKCe+NILS9K2xPoEgObsvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20690414"
Received: from 9cc2c43eec6b.jf.intel.com ([10.54.77.29])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:32:03 -0800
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
Subject: [PATCH v2 08/23] perf/x86/intel/uncore: Fix SNR and ICX CHA shared reg constraints
Date: Wed, 30 Dec 2026 09:20:02 -0700
Message-ID: <20261230162017.511945-9-zide.chen@intel.com>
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

On SNR and ICX, the CHA FILTER0 register is shared across all counters
within a box. Without specifying .num_shared_regs and constraint
callbacks, events with conflicting filter_tid can schedule concurrently
on the same box, corrupting each other's filter configuration.

Without this fix, the following command incorrectly succeeds with
events requesting conflicting TID filters on the same box:

  # E1='uncore_cha_0/event=0x0,tid_en=1,filter_tid=0x1/'
  # E2='uncore_cha_0/event=0x0,tid_en=1,filter_tid=0x2/'
  # perf stat -a -e "{$E1,$E2}" -- sleep 1

Track FILTER0 as a shared register and use generic uncore constraint
callbacks so conflicting TID filters are rejected.

Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
Fixes: 2b3b76b5ec67 ("perf/x86/intel/uncore: Add Ice Lake server uncore support")
Signed-off-by: Zide Chen <zide.chen@intel.com>
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
---
 arch/x86/events/intel/uncore_snbep.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
index d83f9f0e22e8..f6538ece0128 100644
--- a/arch/x86/events/intel/uncore_snbep.c
+++ b/arch/x86/events/intel/uncore_snbep.c
@@ -4558,6 +4558,8 @@ static struct intel_uncore_ops snr_uncore_chabox_ops = {
 	.enable_event		= snr_cha_enable_event,
 	.read_counter		= uncore_msr_read_counter,
 	.hw_config		= snr_cha_hw_config,
+	.get_constraint		= uncore_get_constraint,
+	.put_constraint		= uncore_put_constraint,
 };
 
 static struct intel_uncore_type snr_uncore_chabox = {
@@ -4571,6 +4573,7 @@ static struct intel_uncore_type snr_uncore_chabox = {
 	.msr_offset		= HSWEP_CBO_MSR_OFFSET,
 	.event_mask		= HSWEP_S_MSR_PMON_RAW_EVENT_MASK,
 	.event_mask_ext		= SNR_CHA_RAW_EVENT_MASK_EXT,
+	.num_shared_regs	= 1,
 	.ops			= &snr_uncore_chabox_ops,
 	.format_group		= &snr_uncore_chabox_format_group,
 };
@@ -5149,6 +5152,7 @@ static struct intel_uncore_type icx_uncore_chabox = {
 	.msr_offsets		= icx_cha_msr_offsets,
 	.event_mask		= HSWEP_S_MSR_PMON_RAW_EVENT_MASK,
 	.event_mask_ext		= SNR_CHA_RAW_EVENT_MASK_EXT,
+	.num_shared_regs	= 1,
 	.constraints		= skx_uncore_chabox_constraints,
 	.ops			= &snr_uncore_chabox_ops,
 	.format_group		= &snr_uncore_chabox_format_group,
-- 
2.56.1

