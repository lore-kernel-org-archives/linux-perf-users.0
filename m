Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987399;
	b=maKZyptOn2G2v5SrUx+xZqvQyUJp2W0kBHngdGjvDHMWuDOXpnwfJuVDoJfkiloKVYdt
	 piODL1tjIhljAKQ9dT2+XXUoUgP1kd3buAdQBsBQ7uZhwEVqDcLN7eOGIUpINtslY/ejN
	 OHe2/V2M57oHi1tUlFGLixefhmxKtP2wH3eoqexccyF5GCThQg/vy02X3N4FCzXhlTBKo
	 wV37GhJv9Q3MHCqRnFvn44BLPGuVQixDfyYzQi5pRBL/c1xpW9rYn6Gt7kiR6r77MLoQg
	 BVjH0P8WCRwUBkAOeeF7H9R8U+VdJ7ngb+1tsKrJkX941zemRBw+OdPxqXvmBzlVxvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987399;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=U/Jdkl7zypZniePmJ7lRjoSCjQOTuCdUygbnVvcK2Ts=;
	b=zrszklhzhytGi0dX4rvwRipLXHGj2uI+KHlW355Hsz+9sOB343k0P1CHYaekgS/eRis8
	 LfDXndgf+9N6KmY49QiP6NS5nCeOxUDuujT0PdH+ALp6NJ0tooKiv0Om8hWmfPLvWu+Gt
	 CGb8fnvPheZUSveWqky05clh6Ys2BXPX6dV2H/Qmt9geadK+Wk5x1zblb+B53i0Kg19a4
	 tddfpgZYJk4PL7eggmhspsHVw4Ijj+f5X5fXp0PA10uzzdOxprQYQG88MDeQpQUaJ0+5o
	 jbv1ehYGmssPEbLFYCYsfGz60ZEPfttKxNzTECyT58c4SFPAOXyERW58WXTP4T3FfXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="JnFdho/Q";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82956606A333;
	Wed, 23 Dec 2026 00:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82956606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JnFdho/Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797987399; x=1829523399;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=U/Jdkl7zypZniePmJ7lRjoSCjQOTuCdUygbnVvcK2Ts=;
  b=JnFdho/QP2+4mmUJ5nLY9p7K1ojIKuEJth2ALov/D+5V11ByiZZzTQOq
   WbXlTmKO21jTDijs3ckRv7gcnBc0MLt6Dx7jolTCaAsU2vkR98DRdb7xF
   zsZkOA2R+e9kjWEAdZ6m5gvMA42EJ/4lxjp4NJr25H9GXqEtCdduWbZB7
   EC0cZiBwUUSMN9xSCUbmD+YIdC/t0J8TO3nBxa8R9Gec4o7TjrgZjpDC6
   Seq8FkZI9RoF52SdxEOGjJF8TJ4VUM3LVL5qk9DPWBTjjtcuPqvhltnfl
   84Lz+MKSeint+qUZZqEN7KA53R4Ya2AS8Hy834YqcGb8+1uPUsG5diqtw
   g==;
X-CSE-ConnectionGUID: lO/flioRT826xIPdfvKiBg==
X-CSE-MsgGUID: l9UCtpI2Q1uckoHgQaH0aw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6987015"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6987015"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:56:27 -0800
X-CSE-ConnectionGUID: C+bFgbI6TnK36hWKNq6uRw==
X-CSE-MsgGUID: MGzTtesRTEuqgFuXmXKwcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19421614"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:56:22 -0800
Message-ID: <def8137b-91c4-4734-8a10-0e432d1ed06a@linux.intel.com>
Date: Wed, 23 Dec 2026 08:56:19 +0800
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
Subject: Re: [PATCH 06/23] perf/x86/intel/uncore: Program SNR CHA FILTER0 only
 on tid_en
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-7-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-7-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> In snr_cha_hw_config(), FILTER0 is programmed unconditionally even when
> tid_en is 0. As a result, events that do not use thread filtering write
> their config1 into FILTER0 on enable, issuing redundant WRMSRs and
> clobbering the active TID filter of sibling events on the same box.
>
> Only program FILTER0 when TID filtering is requested.
>
> Fixes: 210cc5f9db7a ("perf/x86/intel/uncore: Add uncore support for Snow Ridge server")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 37933f94c278..1dd0707b6de5 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -4528,10 +4528,12 @@ static int snr_cha_hw_config(struct intel_uncore_box *box, struct perf_event *ev
>  {
>  	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
>  
> -	reg1->reg = SNR_C0_MSR_PMON_BOX_FILTER0 +
> -		    box->pmu->type->msr_offset * box->pmu->pmu_idx;
> -	reg1->config = event->attr.config1 & SKX_CHA_MSR_PMON_BOX_FILTER_TID;
> -	reg1->idx = 0;
> +	if (event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN) {
> +		reg1->reg = SNR_C0_MSR_PMON_BOX_FILTER0 +
> +			    box->pmu->type->msr_offset * box->pmu->pmu_idx;
> +		reg1->config = event->attr.config1 & SKX_CHA_MSR_PMON_BOX_FILTER_TID;
> +		reg1->idx = 0;
> +	}
>  
>  	return 0;
>  }
