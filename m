Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716938;
	b=G5Vub1YTAc8pj0YEt3qXm0HCJ+zTw13+DK5njqvZ7lsg9hy9CCqKwylLkOUqR/rxeAix
	 MQ4dn9eklO0J6JYzsjNSqR3lQMQPLikDYG6Zj3KU1l22F5kez7/5VdYBrQRgirMfg0Wgk
	 xfLHIgqnu1aprl30a1A5bFkuVEXWr3XD+zLP2lQlMV9rsINeRhNnLtxmq53JJ38vHx6DP
	 FYI4IzRdVIdfAT1BNIeIq2XrGskgei1Pf8LnsfDcRB9fOHXlnNgbHtIWiOdqUkCdKjVA4
	 tEGoZQjg7qDHKellYSp8XDsypaAwNDSWh8QfXx4devBGlKzMPAJv+V8pncJSFE0Hlqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716938;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3BxuNXGr6H0pi4KKQsSUKOgaNfS+Vg8BzzkzgbXty1o=;
	b=VDppWXTNEAP18oDbX4y18N7C0JYv5SikdhbM+wA+NgYXXrqYp8Ka62aT0pQHEH0JLNkg
	 8ew1eqmPxDIdSdwl7y2E/8AKLiJz0E8yded4UJSnQ76P46a1QFLHBbPnYSXM76MKQmsj0
	 FHD3bTrEUVcxxGE4h2x5ZJdE+2B6+NAOQ4a7d0QoiTr2773EgjQ5bGaBjnb/TAZR9zT7v
	 MPymnu9LU1P8sxgeJ4s8CuMTSAi+4xEAnhCugsNJ09D+fs2l1YK8xQdPBh64c9/HRjDGw
	 qg3keyMGI3zPh1Bkvdp8wT5fETwCRbl+WPkj89rRiwizVj1ti03+oZgYIXe6V5bLvIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H1dkjdbH;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B2A606A31D;
	Tue,  8 Dec 2026 08:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H1dkjdbH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716938; x=1828252938;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=3BxuNXGr6H0pi4KKQsSUKOgaNfS+Vg8BzzkzgbXty1o=;
  b=H1dkjdbHTObyb9m+xuRFTGaRlKf5Koju+D6tJFUP8sgHK1+v7vAE4tji
   mrvkE9AcS2IDRbp5BC0LOQCHohJdOgCFvvNs+oOFhglypMTNw8vOranbq
   EndZfEt4VHwB36eIb/tI++1JwTEvkd0aJyVfC23sDFrCsG9IuaD8YHa5K
   DzuILE71wQw6gbNuBL9+vkiJxGYPAjMtDBvcGhuSf9OJdsBdRjhVSG5Xx
   vwKJW1/6WpXW/c063RudZ1t/sttQ1w1ReoWDku8ElF9SUpcOsy1ZtPAMc
   gxWrO7LqppRMu+EhhcyTh2irUyf1Tf5HVAvZ6o/9hzvmvsjdbWZO88bQ9
   g==;
X-CSE-ConnectionGUID: EL/0aOBiSz+lrGwykG5A5w==
X-CSE-MsgGUID: 23IPur8oTVeLQSWqXvkzaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5506161"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5506161"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:02:17 -0800
X-CSE-ConnectionGUID: JYxYLPmMRQaDh1XfWZvaJw==
X-CSE-MsgGUID: n2N8t9xOS2OmP5ZIXlfliA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14796887"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:02:14 -0800
Message-ID: <2617fe5e-d596-42fe-84cd-4b52cb8eccaa@linux.intel.com>
Date: Tue, 8 Dec 2026 16:02:11 +0800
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
Subject: Re: [PATCH 05/12] perf/x86/intel/uncore: Drop spr_uncore_mmio_ops for
 generic MMIO
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-6-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205032253.258646-6-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/5/2026 11:22 AM, Zide Chen wrote:
> Under the discovery PMON architecture, programmable counters count as
> long as the box is unfrozen via the box control register and a valid
> event encoding is programmed.
>
> However, fixed counters have no event select or unit mask fields, and
> require the enable bit (GENERIC_PMON_CTL_EN, bit 22) to be set to
> start counting.
>
> Move fixed counter handling into intel_generic_uncore_mmio_enable_event(),
> making spr_uncore_mmio_enable_event() and spr_uncore_mmio_ops redundant.
> Because GENERIC_PMON_CTL_EN is the same bit (bit 22) as SNBEP_PMON_CTL_EN,
> IMC types behave exactly as before. Drop spr_uncore_mmio_ops and let IMC
> types inherit generic MMIO ops from discovery.
>
> No functional change intended.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_discovery.c |  5 +++++
>  arch/x86/events/intel/uncore_discovery.h |  1 +
>  arch/x86/events/intel/uncore_snbep.c     | 28 +-----------------------
>  3 files changed, 7 insertions(+), 27 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
> index 75fd3e52c540..979d3da466e3 100644
> --- a/arch/x86/events/intel/uncore_discovery.c
> +++ b/arch/x86/events/intel/uncore_discovery.c
> @@ -703,6 +703,11 @@ void intel_generic_uncore_mmio_enable_event(struct intel_uncore_box *box,
>  	if (!box->io_addr)
>  		return;
>  
> +	if (uncore_pmc_fixed(hwc->idx)) {
> +		writel(GENERIC_PMON_CTL_EN, box->io_addr + hwc->config_base);
> +		return;
> +	}
> +
>  	writel(hwc->config, box->io_addr + hwc->config_base);
>  }
>  
> diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/intel/uncore_discovery.h
> index 142e1b56cfc2..58746f9868a7 100644
> --- a/arch/x86/events/intel/uncore_discovery.h
> +++ b/arch/x86/events/intel/uncore_discovery.h
> @@ -50,6 +50,7 @@
>  #define GENERIC_PMON_CTL_EV_SEL_MASK	0x000000ff
>  #define GENERIC_PMON_CTL_UMASK_MASK	0x0000ff00
>  #define GENERIC_PMON_CTL_EDGE_DET	(1 << 18)
> +#define GENERIC_PMON_CTL_EN		(1 << 22)
>  #define GENERIC_PMON_CTL_INVERT		(1 << 23)
>  #define GENERIC_PMON_CTL_TRESH_MASK	0xff000000
>  #define GENERIC_PMON_RAW_EVENT_MASK	(GENERIC_PMON_CTL_EV_SEL_MASK | \
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index e73c028c9415..9e164beb32c5 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -5915,30 +5915,6 @@ static struct intel_uncore_type spr_uncore_pcu = {
>  	.attr_update		= uncore_alias_groups,
>  };
>  
> -static void spr_uncore_mmio_enable_event(struct intel_uncore_box *box,
> -					 struct perf_event *event)
> -{
> -	struct hw_perf_event *hwc = &event->hw;
> -
> -	if (!box->io_addr)
> -		return;
> -
> -	if (uncore_pmc_fixed(hwc->idx))
> -		writel(SNBEP_PMON_CTL_EN, box->io_addr + hwc->config_base);
> -	else
> -		writel(hwc->config, box->io_addr + hwc->config_base);
> -}
> -
> -static struct intel_uncore_ops spr_uncore_mmio_ops = {
> -	.init_box		= intel_generic_uncore_mmio_init_box,
> -	.exit_box		= uncore_mmio_exit_box,
> -	.disable_box		= intel_generic_uncore_mmio_disable_box,
> -	.enable_box		= intel_generic_uncore_mmio_enable_box,
> -	.disable_event		= intel_generic_uncore_mmio_disable_event,
> -	.enable_event		= spr_uncore_mmio_enable_event,
> -	.read_counter		= uncore_mmio_read_counter,
> -};
> -
>  static struct uncore_event_desc spr_uncore_imc_events[] = {
>  	INTEL_UNCORE_EVENT_DESC(clockticks,      "event=0x01,umask=0x00"),
>  	INTEL_UNCORE_EVENT_DESC(cas_count_read,  "event=0x05,umask=0xcf"),
> @@ -5951,8 +5927,7 @@ static struct uncore_event_desc spr_uncore_imc_events[] = {
>  };
>  
>  #define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
> -	SPR_UNCORE_COMMON_FORMAT(),				\
> -	.ops			= &spr_uncore_mmio_ops
> +	SPR_UNCORE_COMMON_FORMAT()
>  
>  static struct intel_uncore_type spr_uncore_imc = {
>  	SPR_UNCORE_MMIO_COMMON_FORMAT(),
> @@ -6639,7 +6614,6 @@ static struct intel_uncore_type dmr_uncore_imc = {
>  	.fixed_ctr_bits		= 48,
>  	.fixed_ctr		= DMR_IMC_PMON_FIXED_CTR,
>  	.fixed_ctl		= DMR_IMC_PMON_FIXED_CTL,
> -	.ops			= &spr_uncore_mmio_ops,
>  	.format_group		= &dmr_imc_uncore_format_group,
>  	.attr_update		= uncore_alias_groups,
>  };
