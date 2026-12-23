Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988751;
	b=1dNtRQhAjHi1Jkvb0gIHyeYzC/N35AMfMbi/szaLJgQPlRFRNiO6gfFcYiIcZzKvLz7b
	 QQNlAcCQ5chdDDUi2UmMsKMSTd6RRKNlPK2nrSbA8Eb+TWgRy1IgxQTdo1VPMmLUkU/e7
	 RKfwJj3C7IDajmRO+IYrC4dvOLg+PeeZni5Uz7lkesFs5q/anWPkmeZYMQ4QvGogmh6QV
	 9sTYZ9xX3MhHL3nPVbFO7ERlKG5+oOGuAGXy3N6WOsO+ayRdJzD+0/l0f0grRjUOCki4K
	 IRi5rxYXy8YNqrc0QEFJJ7l2sXBO2m8w6rqcntGc/ZAxYe/SPPd+XKFPLwlRwCNyYbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988751;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2ALjXRtDzxB0uCE0p0o162MP/7n4FfLTQsDfoai1CC0=;
	b=S2l6zW6xv7lEBM8mV3nE3f9w27IF1BPeS7+23QSVTkkE5JLCo8E4ShhQn2OBoAp8/cF0
	 4uaZ5qjzlK0Hz2Rz1U19+p5jp53Tabc3EkDUg1ePcr68mYr+n8eqRdK4jhmrPcJxyri1M
	 9r68a7Dlm1pgf5VtHdb3BxmAGVNgkY5Eg2KKD6wSEQcNqxqb3QSvNcOvNA0DqSOuLPR3+
	 cHgEcT247xOnqWz9MdWP+yYz3GnOi937UcCGUsuLGAcYpevHwtgaUzCq3CCI17OWHwEDV
	 7h4kThkTGfkOAWdpPy6D8QMDCDPEh6XOfJWDsdCBqGX4nsbch88B6+oU+1qxBHiHWfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ajiyq949;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DC3606A31A;
	Wed, 23 Dec 2026 01:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13DC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ajiyq949
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797988751; x=1829524751;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=2ALjXRtDzxB0uCE0p0o162MP/7n4FfLTQsDfoai1CC0=;
  b=Ajiyq949ArCpb4PvNQlLWy3hplECb6HUzKVGNT5JOU21q6LJ/ShX01oa
   mq5GIsAGREmkvE/4nHa3E6/fvFtqtfAc5oEFy06AjTNxUbq9ewT1GWK5B
   Cu2HT2rVJ0bH7yX0XINFTa7VQGiUxnY7JXcXiQzTKFRU4MKSuiYj6P8z4
   xwiU7P9MyxL9siF9sJa+lomFVKSdjTXWfiI/3tEIFuf0iVJDdrmF/pPsB
   yEsfVTzdTWIhtwZuudLScPLj/wkZVKhia/P8gJsgEyUymEj3Dj/QDkfsE
   HtSs14H/NSB6vJT4XY2IE6ZYYlVSo/lV5EwQvaaI/SH0NuTzPl9v8i0bz
   g==;
X-CSE-ConnectionGUID: zCmA0cg1QoubBTD18FmFiQ==
X-CSE-MsgGUID: MI0wQ+yeSCW2Gt69rZb6Jg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7142625"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7142625"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:19:10 -0800
X-CSE-ConnectionGUID: GpFA0aZWTG+izJpbNlWYNg==
X-CSE-MsgGUID: PSXm1uBoQ9izs4MKoKIUtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19480170"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:19:08 -0800
Message-ID: <5e44e20f-e8c9-45a3-b9c9-b6709e54dee9@linux.intel.com>
Date: Wed, 23 Dec 2026 09:19:05 +0800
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
Subject: Re: [PATCH 09/23] perf/x86/intel/uncore: Do not clobber SPR CHA
 shared filter
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-10-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-10-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> When disabling an event with an extra register configured,
> spr_uncore_msr_disable_event() zeroes the filter MSR
> (SPR_C0_MSR_PMON_BOX_FILTER0) without checking whether sibling events
> on the same box are still using it. This silently clobbers the filter
> for active sibling events that are still counting.
>
> Disabling the event control MSR is sufficient to stop the counter.
> Make intel_generic_uncore_msr_disable_event() non-static and reuse
> it, and drop the now redundant spr_uncore_msr_disable_event().
>
> Fixes: 949b11381f81 ("perf/x86/intel/uncore: Add Sapphire Rapids server CHA support")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_discovery.c |  4 ++--
>  arch/x86/events/intel/uncore_discovery.h |  2 ++
>  arch/x86/events/intel/uncore_snbep.c     | 14 +-------------
>  3 files changed, 5 insertions(+), 15 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
> index 7790901c10c2..48843c0a5363 100644
> --- a/arch/x86/events/intel/uncore_discovery.c
> +++ b/arch/x86/events/intel/uncore_discovery.c
> @@ -523,8 +523,8 @@ static void intel_generic_uncore_msr_enable_event(struct intel_uncore_box *box,
>  	wrmsrq(hwc->config_base, hwc->config);
>  }
>  
> -static void intel_generic_uncore_msr_disable_event(struct intel_uncore_box *box,
> -					     struct perf_event *event)
> +void intel_generic_uncore_msr_disable_event(struct intel_uncore_box *box,
> +					    struct perf_event *event)
>  {
>  	struct hw_perf_event *hwc = &event->hw;
>  
> diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/intel/uncore_discovery.h
> index e588694a6c80..828536ee52b6 100644
> --- a/arch/x86/events/intel/uncore_discovery.h
> +++ b/arch/x86/events/intel/uncore_discovery.h
> @@ -152,6 +152,8 @@ void intel_uncore_generic_uncore_mmio_init(void);
>  int intel_generic_uncore_msr_init_box(struct intel_uncore_box *box);
>  void intel_generic_uncore_msr_disable_box(struct intel_uncore_box *box);
>  void intel_generic_uncore_msr_enable_box(struct intel_uncore_box *box);
> +void intel_generic_uncore_msr_disable_event(struct intel_uncore_box *box,
> +					    struct perf_event *event);
>  extern struct intel_uncore_ops intel_generic_uncore_msr_ops;
>  
>  int intel_generic_uncore_mmio_init_box(struct intel_uncore_box *box);
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index d9eb268a7520..da100234d64a 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -5696,18 +5696,6 @@ static void spr_uncore_msr_enable_event(struct intel_uncore_box *box,
>  	wrmsrq(hwc->config_base, hwc->config);
>  }
>  
> -static void spr_uncore_msr_disable_event(struct intel_uncore_box *box,
> -					 struct perf_event *event)
> -{
> -	struct hw_perf_event *hwc = &event->hw;
> -	struct hw_perf_event_extra *reg1 = &hwc->extra_reg;
> -
> -	if (reg1->idx != EXTRA_REG_NONE)
> -		wrmsrq(reg1->reg, 0);
> -
> -	wrmsrq(hwc->config_base, 0);
> -}
> -
>  static int spr_cha_hw_config(struct intel_uncore_box *box, struct perf_event *event)
>  {
>  	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
> @@ -5729,7 +5717,7 @@ static struct intel_uncore_ops spr_uncore_chabox_ops = {
>  	.init_box		= intel_generic_uncore_msr_init_box,
>  	.disable_box		= intel_generic_uncore_msr_disable_box,
>  	.enable_box		= intel_generic_uncore_msr_enable_box,
> -	.disable_event		= spr_uncore_msr_disable_event,
> +	.disable_event		= intel_generic_uncore_msr_disable_event,
>  	.enable_event		= spr_uncore_msr_enable_event,
>  	.read_counter		= uncore_msr_read_counter,
>  	.hw_config		= spr_cha_hw_config,
