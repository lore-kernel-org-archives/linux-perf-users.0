Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985587;
	b=I/ozTWEPKUZo2B+4KhnWmQPfIzrLg8Uoj3B1MeFY44O3EVp+nQYZl0hbtKIboniyqL4G
	 zt1hazhU9NHlCLAGuO1u/EgZbN+mIIAiN0n4l+gZ7mYU28/2Ep55+KANBD1bhJbbK9cO8
	 wW6i/gw08atCA42An6+0a809zto85+5bL0FYPMntvvcWQBMUi9sUtRNY3Qs06j4JzFSTZ
	 kPGEnBbNgwRna8a2+wfAow3dAck1VPDw2KY+tvV0ApYpal8RMY+nAMDKIDXX6pa2kOqSl
	 hp/NGb9rg/2ynb3WvJ3e8kJKGhfjd6DgKGDl6szoCYCiAORNNMqSP/mnPeijB7/ppWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985587;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=L58Yo8+b/iPeWF3jWXJQd7L15d4yxMCvSKesCF6xOao=;
	b=aduy3g2QhBZTxFGHGHJZdtkwrgFaPDotyCUv8aNkZxIdg1/tH908vM0t/nTBJG7f0buO
	 za36c9FcYrE+93l8cXbdT82vj7SCkLwLj4LT/MmablU+O9O+xtci3Al01bSg1/1hzFZUg
	 j8Nt1MGUK3Mla6mhGm8L+0H3evbkEVSh4C47wQsGcaXVb+wgCZuKZMYBHc9278+/5+t5s
	 IL02xZc49Naky9QuHnBSZL21BUkGrx493G/1I8Nkedhq7ZXHEzGMdpyiNPiJChkgrApgF
	 +juSYuVmZ5AKmaFZrK81/TdJwfJKr0ey66rZKMrXNpmDZ2B86eT2zI58LyqjExz5YcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RoXsv5Dg;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C79606A334;
	Wed, 23 Dec 2026 00:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C79606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RoXsv5Dg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797985587; x=1829521587;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=L58Yo8+b/iPeWF3jWXJQd7L15d4yxMCvSKesCF6xOao=;
  b=RoXsv5DgHYUEE7H6GAK/HvsYQBmxE3mA/KCc9BgAikjm5E09aAomnSrJ
   rwpv3prWJ4Ay6wlYUHooQQNMJ7Vei3oiKTm0nu6G1KcJSZAbbnBbikJWc
   nZluxSOwHl7oxpkuP28WHCDVx5ruiRGciTUopsFErlA5fEv4QCBa+F/Rz
   eINonMJDnVZ1sqYJYQiu/sZAy0HmlbU9Fmoc+SmbgEb3tyKVsaIyL974L
   jbyW7uxUeXPV4iqFMVvDm4ZMnyUe9UvpobCeYHnRg3nPwbM01mN4C6xEw
   oGw5+nVGc760jw2e6DuoW89w5O4fHrWodXGQNk3XQI7LEF5C36Y1T7KIy
   Q==;
X-CSE-ConnectionGUID: GziM4bgPQsuA8CbZdd8JKQ==
X-CSE-MsgGUID: XuVPTTSdRD61IXHkNLp2OQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6987879"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6987879"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:26:26 -0800
X-CSE-ConnectionGUID: aHzuPMdzSGKzkltq1ru+Ig==
X-CSE-MsgGUID: +vtHFLM6R+ahG3GMrVqnJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="10743081"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:26:23 -0800
Message-ID: <6918b721-bd31-4a7b-9851-66f5dbb8be17@linux.intel.com>
Date: Wed, 23 Dec 2026 08:26:21 +0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/23] perf/x86/intel/uncore: Fix SKX PCU threshold format
 and event mask
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-3-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-3-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/18/2026 10:58 AM, Zide Chen wrote:
> skx_uncore_pcu mistakenly used thresh8 (config:24-31) instead of thresh6
> (config:24-29), overlapping occ_invert (bit 30) and occ_edge_det (bit 31).
> In addition, its event_mask was set to SNBEP_PCU_MSR_PMON_RAW_EVENT_MASK,
> which silently dropped umask bits 8-13 and threshold bit 29.
>
> Because snr_uncore_pcu shares skx_uncore_pcu_format_group (and ICX
> directly reuses skx_uncore_pcu), Snow Ridge and Ice Lake server are
> similarly affected by the invalid threshold format.
>
> Use the correct 6-bit threshold format and the full raw event mask.
>
> Fixes: bab4e569e80c ("perf/x86/intel/uncore: Fix Skylake server PCU PMU event format")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index f9d7a579373b..4d6f92a196ad 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -4069,7 +4069,7 @@ static struct attribute *skx_uncore_pcu_formats_attr[] = {
>  	&format_attr_umask.attr,
>  	&format_attr_edge.attr,
>  	&format_attr_inv.attr,
> -	&format_attr_thresh8.attr,
> +	&format_attr_thresh6.attr,
>  	&format_attr_occ_invert.attr,
>  	&format_attr_occ_edge_det.attr,
>  	&format_attr_filter_band0.attr,
> @@ -4098,7 +4098,7 @@ static struct intel_uncore_type skx_uncore_pcu = {
>  	.perf_ctr_bits		= 48,
>  	.perf_ctr		= HSWEP_PCU_MSR_PMON_CTR0,
>  	.event_ctl		= HSWEP_PCU_MSR_PMON_CTL0,
> -	.event_mask		= SNBEP_PCU_MSR_PMON_RAW_EVENT_MASK,
> +	.event_mask		= SNBEP_PMON_RAW_EVENT_MASK,
>  	.box_ctl		= HSWEP_PCU_MSR_PMON_BOX_CTL,
>  	.num_shared_regs	= 1,
>  	.ops			= &skx_uncore_pcu_ops,
