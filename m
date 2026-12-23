Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993338;
	b=GIr9R/A9jzTtFShed1nelZ8ENw6pIWe6fkmwL3nXnzDYBjxnmQlVu0mILub8OxnbtdrD
	 vxzHnj5HW+4Nzt2jxMQZWLGHpQr3lKC6tooTpS+LnTjmmGfsG2O/rCyvCukGspy/aJOzI
	 UOTVxzE/HcOUYIwk1/w/XRJpTZVrcXF1rjikUhweY5aj7kGO2Oc4vmUk/uhR7WE+cFjv/
	 5o+g+dxoElDyDQooAxWtYiY+gr11YwaIgXBhs0pCBgXsrjWorXow9A3QRKPjFmJ6PE371
	 SKE0suAJpvMadHWn79WBO/ANRDMZBYHEUAH4m64PRiKQ8qT+Dodo561IHWD+qdDOWzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993338;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Vh5v+jpO/+DXTVlY97cf0cJj651Z0AEprDvPovapyeE=;
	b=Nh6EHeH2dhB8+MymHoYOMsEhKmKrit1NaVf4/DTGRcuiQ4hv2H5Pa5BjEj2tlK8b4V4w
	 k/kusD6muHUudcmdfOotGKE3473SPz/OqEtM7n+5eygceEFw7qXicuuc5QRVcgl/wGS/3
	 Z8TuoJBn+CCK6ELQK0iK6HZHoELGLiKEQzGQufrPjiM8+7kR+257PWXxA+xmrQ6jUZQPp
	 JX7pjNDoeGOB+6n8hcM1tqxe+zv6d8Qs+dgqSLoHvTJOevTpbNwwDYnKg8kEIwVrFE9ci
	 5/OE7vru08LJ5R4EEeRNjn52iJgjwRDJUSnsy88mFS0RkK+R7W12S5qQaP85QbywOAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xo6EuaCA;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1658606A31A;
	Wed, 23 Dec 2026 02:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1658606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xo6EuaCA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797993338; x=1829529338;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Vh5v+jpO/+DXTVlY97cf0cJj651Z0AEprDvPovapyeE=;
  b=Xo6EuaCABKYapc+XW0hMkwJPOwnE/1DD59nyV9YdcOAUs7zXLn6K5sxf
   TyuEki6jTRSisWlQ4tBRP3RU5ilFfOdb6bxJP1p3qg0dN5duPjZZrX8Lp
   6EokWKcHjFeQchxncPwZHaWpBKfvhGMaGbW/4O4nxId7YY/+In1qssOF4
   70OtVGqYG0X75TBsjyJRBZNK+8Qr11cDzAFgRpKAFoJZJNOzCdKS/yufn
   z9jBLvxUbr2eKBIJQximTcpiqMCYYeHqbuqVl0FD4b3qn7r8m89LNrkxR
   +h2i6mZ9ByJRVZ33kP2YBdlCREZtTYPqhwDXJWRI+8bMwJclyaKZx5mI/
   Q==;
X-CSE-ConnectionGUID: OPZ2di5FQmKGZUrxLlCThg==
X-CSE-MsgGUID: MQ0W7/baQSinhGRyP8wUpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6713567"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6713567"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:35:38 -0800
X-CSE-ConnectionGUID: JqB5TSNMTQGv5/Ubwu6ctw==
X-CSE-MsgGUID: Q7/V1z5MQW2B2sbbe86IEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="21132342"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:35:34 -0800
Message-ID: <d1910582-75f0-4da1-9f86-67a956c922d4@linux.intel.com>
Date: Wed, 23 Dec 2026 10:35:31 +0800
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
Subject: Re: [PATCH 21/23] perf/x86/intel/uncore: Initialize global control
 PMUs first
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-22-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-22-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> Some client platforms have a global enable bit, and no uncore PMU can
> function until the uncore is globally enabled through the box_ctl of a
> designated PMU (such as cNCU or sNCU).
>
> PMUs are registered in array order. If PMUs without box_ctl are placed
> before the global control PMU, they are exposed to userspace while
> global control is still disabled.
>
> Theoretically, there is a short window during registration where
> perf_event_open() could start an event on an already-registered PMU
> while the hardware counter is still frozen.
>
> Move the cNCU and sNCU global control PMUs to the front of the Meteor
> Lake, Lunar Lake, Panther Lake, and Nova Lake uncore arrays so global
> control is enabled before other PMUs in each array are registered.
>
> Unlike discovery tables where array indices map to hardware unit IDs,
> the order of these static arrays does not otherwise matter because PMUs
> register independently by name.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snb.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
> index 055131c508ff..15e48b13b568 100644
> --- a/arch/x86/events/intel/uncore_snb.c
> +++ b/arch/x86/events/intel/uncore_snb.c
> @@ -756,13 +756,17 @@ static struct intel_uncore_type mtl_uncore_sncu = {
>  	.event_descs	= icl_uncore_events,
>  };
>  
> +/*
> + * Each uncore array must list its global control PMU (cNCU/sNCU) first
> + * to enable the uncore before other PMUs in the array are registered.
> + */
>  static struct intel_uncore_type *mtl_msr_uncores[] = {
> +	&mtl_uncore_cncu,
> +	&mtl_uncore_sncu,
>  	&mtl_uncore_cbox,
>  	&mtl_uncore_hac_arb,
>  	&mtl_uncore_arb,
>  	&mtl_uncore_hac_cbox,
> -	&mtl_uncore_cncu,
> -	&mtl_uncore_sncu,
>  	NULL
>  };
>  
> @@ -1879,9 +1883,9 @@ static struct intel_uncore_type lnl_uncore_sncu = {
>  };
>  
>  static struct intel_uncore_type *lnl_mmio_uncores[] = {
> -	&adl_uncore_imc,
> -	&lnl_uncore_hbo,
>  	&lnl_uncore_sncu,
> +	&adl_uncore_imc,
> +	&lnl_uncore_hbo,
>  	&adl_uncore_imc_free_running,
>  	NULL
>  };
> @@ -1986,10 +1990,10 @@ static struct intel_uncore_type ptl_uncore_santa = {
>  };
>  
>  static struct intel_uncore_type *ptl_msr_uncores[] = {
> +	&mtl_uncore_cncu,
>  	&mtl_uncore_cbox,
>  	&ptl_uncore_ia_core_bridge,
>  	&ptl_uncore_santa,
> -	&mtl_uncore_cncu,
>  	NULL
>  };
>  
> @@ -2011,9 +2015,9 @@ void ptl_uncore_cpu_init(void)
>  /* Nova Lake uncore support */
>  
>  static struct intel_uncore_type *nvl_msr_uncores[] = {
> +	&mtl_uncore_cncu,
>  	&mtl_uncore_cbox,
>  	&ptl_uncore_santa,
> -	&mtl_uncore_cncu,
>  	NULL
>  };
>  
