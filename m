Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381662;
	b=YNmlnIdhrxGUEJBUCl+OxWJ6/XtsZAsa0zL7Rn5bfwAjWmUlA9MaYbiWyxREXJBInvnL
	 ekFx9t0mv1y7ir4WDsqgc37BGzaQj4GMW4Z5tjkrGMbqRtqHhOKoWYTG0ioi9qXbTYkui
	 neaVSXgIBa243HsuCSbeEhMmD4Q/NUxK78w3YtNYHoA+dJXokzDZjOM+dmqsffLz1WrkO
	 Ogg6hf37dexPCMvOKY3P1f6nK+X2ryIDbRgqSt1Ov0TPp7FcTdwj6s+pGAv3n/PNkul8y
	 jWgTEHH6ls6Le6i66ntdPro2y7HW3FpA1AVVWKpHMaxcuhjDJoWLdgypaTMxL5fUPqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381662;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BmZtzwqynO9SvmR/FOJyJKHXyc1QMAyuwe00W1dDrB4=;
	b=ymLm1YPkCOSVEbNXQTJzgLi2MeTNRW+MiZAsMsev6/bNPgBGCCRiou8qrWilA1+N0RcR
	 DS1vanx0XwK/ytK/6C7OnTtmcKhe+g9M9MteNnEltf03au4mu1jmLevcnWLrYEqacaqQn
	 IwILAiSjyVzlk6maSGmsDArOodLjR2Qwn+GCd60Y516b9JrbmwZTPyIBcxKeOXtvi3E7Z
	 d3Tnc5EVWdUFAELT/XGUsfQlPrMPq5Ql1AK1hjKJFRVVtr6TWeesgPvfdtCDjKy9okjKu
	 H13LUbkO+Desu6bdMYRP7fYyLxdfHG67uGNDoC8GFZsRoAhxVh5X9DAXR3dTa47xWRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GGp57NUl;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DF4606A31D;
	Wed, 16 Dec 2026 00:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9DF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GGp57NUl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381662; x=1828917662;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=BmZtzwqynO9SvmR/FOJyJKHXyc1QMAyuwe00W1dDrB4=;
  b=GGp57NUlMW7T3OvYJRJ8rRnkPNy+MXAbP1xcpWMX2QVK+thn/JacLXza
   N9sZngXs75ex8+mrVfx7HfKt9RItKEY7nQhN6Ey1uNuDja1jEnwCKx6Bk
   rOWmfbi7ME/duvy0cZHI6DXr6H+MHYnwTrpumlQ0R1bt/g8e4yoxZhtz6
   distM6bicXNe9vrptskSJFGl8Nf2S4kjB7KQWjH1myQEJ3jaLX3lXr6Sv
   9PXrH1UfIRDZnaZz46gLL91ihdzHMX9IaEc2xEvu29sfRFy43+fq9KrUE
   U0OaG15PM+WHzu+GxRS8K9hDOngGk7HlUVfvhEylWBiCpTuZq7XNqHorS
   g==;
X-CSE-ConnectionGUID: MdHDbJTpQLmrs/JMqrxr2Q==
X-CSE-MsgGUID: 4zJyFINER3ypVDGZwDWipA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6373227"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6373227"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:41:01 -0800
X-CSE-ConnectionGUID: jSHfE0URQb6YCQ7A+4wbmQ==
X-CSE-MsgGUID: Z6P0FOSaQgeiCAmZ0cr78A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="16948373"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:40:58 -0800
Message-ID: <bc913aed-04b0-4efa-9e18-80e1aed47365@linux.intel.com>
Date: Wed, 16 Dec 2026 08:40:55 +0800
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
Subject: Re: [PATCH v2 10/14] perf/x86/intel/uncore: Drop redundant
 SPR_UNCORE_PCI_COMMON_FORMAT()
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261215193523.985078-1-zide.chen@intel.com>
 <20261215193523.985078-11-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261215193523.985078-11-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/16/2026 3:35 AM, Zide Chen wrote:
> All discovered PCI types automatically inherit ctl_offs8 = 1 from
> uncore_update_uncore_type().
>
> Because spr_uncore_m3upi is the only type using
> SPR_UNCORE_PCI_COMMON_FORMAT() that bypasses discovery, assign
> ctl_offs8 explicitly on spr_uncore_m3upi (matching spr_uncore_upi),
> switch discovered types to SPR_UNCORE_COMMON_FORMAT(), and drop
> SPR_UNCORE_PCI_COMMON_FORMAT().
>
> No functional change intended.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
> v2:
> - New patch in v2, split out from dropping spr_uncore_pci_ops. (Sashiko)
> ---
>  arch/x86/events/intel/uncore_snbep.c | 19 ++++++++-----------
>  1 file changed, 8 insertions(+), 11 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 0c4aa7d4bec7..b5f8d621f6f0 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -5938,12 +5938,8 @@ static struct intel_uncore_type spr_uncore_imc = {
>  	.event_descs		= spr_uncore_imc_events,
>  };
>  
> -#define SPR_UNCORE_PCI_COMMON_FORMAT()			\
> -	SPR_UNCORE_COMMON_FORMAT(),			\
> -	.ctl_offs8		= 1
> -
>  static struct intel_uncore_type spr_uncore_m2m = {
> -	SPR_UNCORE_PCI_COMMON_FORMAT(),
> +	SPR_UNCORE_COMMON_FORMAT(),
>  	.name			= "m2m",
>  };
>  
> @@ -6088,7 +6084,8 @@ static struct intel_uncore_type spr_uncore_upi = {
>  };
>  
>  static struct intel_uncore_type spr_uncore_m3upi = {
> -	SPR_UNCORE_PCI_COMMON_FORMAT(),
> +	SPR_UNCORE_COMMON_FORMAT(),
> +	.ctl_offs8		= 1,
>  	.ops			= &intel_generic_uncore_pci_ops,
>  	.name			= "m3upi",
>  	.type_id		= UNCORE_SPR_M3UPI,
> @@ -6500,22 +6497,22 @@ static struct intel_uncore_type gnr_uncore_imc = {
>  };
>  
>  static struct intel_uncore_type gnr_uncore_pciex8 = {
> -	SPR_UNCORE_PCI_COMMON_FORMAT(),
> +	SPR_UNCORE_COMMON_FORMAT(),
>  	.name			= "pciex8",
>  };
>  
>  static struct intel_uncore_type gnr_uncore_pciex16 = {
> -	SPR_UNCORE_PCI_COMMON_FORMAT(),
> +	SPR_UNCORE_COMMON_FORMAT(),
>  	.name			= "pciex16",
>  };
>  
>  static struct intel_uncore_type gnr_uncore_upi = {
> -	SPR_UNCORE_PCI_COMMON_FORMAT(),
> +	SPR_UNCORE_COMMON_FORMAT(),
>  	.name			= "upi",
>  };
>  
>  static struct intel_uncore_type gnr_uncore_b2upi = {
> -	SPR_UNCORE_PCI_COMMON_FORMAT(),
> +	SPR_UNCORE_COMMON_FORMAT(),
>  	.name			= "b2upi",
>  };
>  
> @@ -6525,7 +6522,7 @@ static struct intel_uncore_type gnr_uncore_b2hot = {
>  };
>  
>  static struct intel_uncore_type gnr_uncore_b2cmi = {
> -	SPR_UNCORE_PCI_COMMON_FORMAT(),
> +	SPR_UNCORE_COMMON_FORMAT(),
>  	.name			= "b2cmi",
>  };
>  
