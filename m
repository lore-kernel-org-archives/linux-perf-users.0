Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381408;
	b=cGmDVNUUHzF91xC93LmoRKk8Cna2JtX7HCv4RScRL/rxr+rn6uIx1slapbVPgjO8rWtX
	 AkyJ/XcAG7c8j7S1hloLNqRpBeOqapnPW2687KMTQzAO9eYoq/bLmGsHFLGTmjy+a1H4H
	 2Hk3ImpFKp5Z+X3jTxgZJhqp2rLLGXPTyetL+hUs6T6x1WAmu9eqQRJiTtgFPMXf6RwzA
	 VHnYcGM48aYWJd2qtXTopMlyJFap7eQcXLpkDiMBDNjc2SZMl37qTq+AoWm3xHNETDFiK
	 dLuzYb9rv45epL/1Qo3hSylUuIyONV/csCmO383JP6XJkCUX2CTkHv0uB2UHNpJchPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381408;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aFq9HvipkFybxUvSfx17aSinXHiIxZ9/2hjgG1Wbuzg=;
	b=Z1klTcqWNPB+tfXLROcL0kQFgolAF8Bc61O3hQb2CmpnuRvQrC7KsqxM7YNLfEp1/DTC
	 rbsnoWEXlYjqKMjidC2MqIq+MOKMMYaTLR/P72zAh4tMDs4wM4S/xjlTtLu1B+F9a8rI0
	 eI8jUHbqYcKHLJjJ2XtZIlHFJ8zcmYUlFRUyRdYrTEsY4H2sNB6SwLwsd/Tbys/97zc4L
	 0KBnjRYXHb0cG+46pQE/hrdXkwRpjHN4EH+1RTbt/PUXhMgzVQYfVnwlwg0eOBkK2ooVe
	 6B7myRGjE5uESIvm7DyXyFHjUeA5FoVZLd+Y4iJRFKZi2nz4mT74E5XDZfSgzVIP8jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bZBjS1wx;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FB6606A32E;
	Wed, 16 Dec 2026 00:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FB6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bZBjS1wx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381409; x=1828917409;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=aFq9HvipkFybxUvSfx17aSinXHiIxZ9/2hjgG1Wbuzg=;
  b=bZBjS1wxVIy71hfnFOVRKg65CtLi8t6Sy07mSHr0U8bBdTFUBEOJziUu
   8QjLYB4yK0Fi3u6YRxOzW+++TLy1BwHG6MWsS8i3wO+78KYxEZGVZfvGR
   2EADNKCJ/hVdNXKMZvS9pGSCOoKtinqrYZCc7fM+QY639W/jaEUgVMe+X
   cRPwqClViLKibBvSmjRrzfY6gIjjdcfVUTS5a++Szz2jPpXiLb7CWllfQ
   wqtmITCKVZzro33H5gupFFc+LdXlsFhw6laDHYByDlEYPma8sWhoOh7PU
   7KTeDBB+h8lQGIzkEWcfvVwMjKsxRp0gFDQLy8KgGY8ARNYweI+BDRpX3
   w==;
X-CSE-ConnectionGUID: QBU8TEDLQC+Qq5Rfvm63Dw==
X-CSE-MsgGUID: 6kucaZySRo6PDupy7hmEzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6372844"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6372844"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:36:48 -0800
X-CSE-ConnectionGUID: ONxGRBm9RDy5KSE+I4ebow==
X-CSE-MsgGUID: idGaoLxTSMOqnCWbLbdxhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="16947965"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:36:45 -0800
Message-ID: <a689968c-c95d-4a86-b3e6-8685210fd629@linux.intel.com>
Date: Wed, 16 Dec 2026 08:36:42 +0800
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
Subject: Re: [PATCH v2 07/14] perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC
 and HBM event formats
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261215193523.985078-1-zide.chen@intel.com>
 <20261215193523.985078-8-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261215193523.985078-8-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/16/2026 3:35 AM, Zide Chen wrote:
> IMC on SPR/EMR/GNR/SRF and HBM on SPR have only 32-bit counter control
> registers. However, their types inherited SPR_UNCORE_COMMON_FORMAT() or
> SPR_UNCORE_MMIO_COMMON_FORMAT(), erroneously setting event_mask_ext and
> exposing non-existent extended umask bits 32-55 in sysfs.
>
> The generic discovery defaults (event_mask, ops, and format_group) are
> already suitable for these uncore types. Let them inherit the defaults
> with event_mask_ext left zeroed, assign .attr_update directly and drop
> the now-redundant SPR_UNCORE_MMIO_COMMON_FORMAT().
>
> This narrows the sysfs umask attribute from "config:8-15,32-55" to
> "config:8-15" to match hardware specs.
>
> Fixes: 85f2e30f987e ("perf/x86/intel/uncore: Add Sapphire Rapids server IMC support")
> Fixes: f8a86a9bb5f7 ("perf/x86/intel/uncore: Support HBM and CXL PMON counters")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
> v2:
> - Drop SPR_UNCORE_MMIO_COMMON_FORMAT() completely and let the types
>   inherit generic discovery defaults. (Sashiko)
> ---
>  arch/x86/events/intel/uncore_snbep.c | 9 +++------
>  1 file changed, 3 insertions(+), 6 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 48ee74bc27ec..6f02bed9bb97 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -5929,12 +5929,9 @@ static struct uncore_event_desc spr_uncore_imc_events[] = {
>  	{ /* end: all zeroes */ },
>  };
>  
> -#define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
> -	SPR_UNCORE_COMMON_FORMAT()
> -
>  static struct intel_uncore_type spr_uncore_imc = {
> -	SPR_UNCORE_MMIO_COMMON_FORMAT(),
>  	.name			= "imc",
> +	.attr_update		= uncore_alias_groups,
>  	.fixed_ctr_bits		= 48,
>  	.fixed_ctr		= SNR_IMC_MMIO_PMON_FIXED_CTR,
>  	.fixed_ctl		= SNR_IMC_MMIO_PMON_FIXED_CTL,
> @@ -6027,8 +6024,8 @@ static struct intel_uncore_type spr_uncore_cxldp = {
>  };
>  
>  static struct intel_uncore_type spr_uncore_hbm = {
> -	SPR_UNCORE_COMMON_FORMAT(),
>  	.name			= "hbm",
> +	.attr_update		= uncore_alias_groups,
>  };
>  
>  #define UNCORE_SPR_NUM_UNCORE_TYPES		15
> @@ -6513,8 +6510,8 @@ static struct uncore_event_desc gnr_uncore_imc_events[] = {
>  };
>  
>  static struct intel_uncore_type gnr_uncore_imc = {
> -	SPR_UNCORE_MMIO_COMMON_FORMAT(),
>  	.name			= "imc",
> +	.attr_update		= uncore_alias_groups,
>  	.fixed_ctr_bits		= 48,
>  	.fixed_ctr		= SNR_IMC_MMIO_PMON_FIXED_CTR,
>  	.fixed_ctl		= SNR_IMC_MMIO_PMON_FIXED_CTL,
