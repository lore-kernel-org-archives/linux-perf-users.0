Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719451;
	b=kjeD0S4hQbGz3UHNo+LTkCjsX4wx1ldk7nvoEonM60/dt6DAqwkdK6RLy1ebpITJD4uS
	 f8mK3nf16gRA5vpAWG8vT6OKsmS3g5+yxoa60gnyvVVUenIeL0YOhvmK/LruPaXv0rR+S
	 kDzApV520Y8YmX3YawVS7EFye5Y1UuEvchAp1DTvHwVvORtybG8ZlR3uqtKqngINteh53
	 66jGg3pq3xr+H+lwW6R9td4gF0V3j6kgiAYpBkEQxMUjVrmuKuuUz/fs3mlpm7KvOlnSi
	 VSEbfkbZ9uWkLa3nKE8bCwiVcqkGiobs9VeEt4ocQD7ywZxZQzThPaosPovHFWQSzdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719451;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0D5blA+J/l51TGCVdIKzbgxCWmtl4PNv+VkvU0p1B7o=;
	b=jOyjyndvMda0GMD2ro2RUQ9V42oO1jbEVCnhgmEkZW08ekjLa/ItbEbQp00O8vnwR7si
	 ER3wKFG99C2jM4X5SofBrd3xPCoMjSxYwDlW20m+5q8OfPkDde4wYMj3fOi1nKf1rh3lZ
	 Jjg7fA2anW7ymWKlGPU/5qNQ5M377ZBvTw778D8/rHxXPjAVXVb06+dRLpp2PTKwQ/v6T
	 iQq+ES04Hjl2rLvnGD6OOkiHGpqPcrZgl4yhxNxdAxrdnhr+pd6yj2j4JK0qjwz2aVwwM
	 ehi+qdyyXPftxJPPQ7a+Eze5yg//cPAUuW2RcaoVWQn+RVKMfEoyPWz5ZJLvEG1HnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MlLiUCpC;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48834606A687;
	Tue,  8 Dec 2026 08:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48834606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MlLiUCpC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796719451; x=1828255451;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=0D5blA+J/l51TGCVdIKzbgxCWmtl4PNv+VkvU0p1B7o=;
  b=MlLiUCpCtbE3XniONgv0WoRm3zLLgcjBuUJ8Idq5OxZBjUG+NgxaPhWb
   mfg3LZSOLDKjtP1x45pHkI/2Kh/7tzv3BW1Ftl+l5lCdIZoydCDGwDdlF
   K10gWPZYilVdc66+KUJMlHO9Uk7NzWQf4GEC0X/YANt1j4JJCo2Qlkd5w
   htDieWhJHNiXXcuw8KdeXtkMejNN6vyrBetWVHHUhUsHC5nQJ2tq/PuLS
   spG0q3XBTUZr+ZBTCnrEut+gqdJNUIISas7oxWHAfStQ2zhHNU8igrCXR
   SRguyjyaZncuko2XGrIM5HZIOmDZTDLXx9jQ1X7OT43aPNaSTB6PJrqlB
   g==;
X-CSE-ConnectionGUID: q5PJsywIRumDylafq1adBQ==
X-CSE-MsgGUID: CgBjWF3wS5uk7E0HNZyuaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5657373"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5657373"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:44:10 -0800
X-CSE-ConnectionGUID: ARAgit7iRwef6xgq/SvHpA==
X-CSE-MsgGUID: kdewPnFTSM6CUKL9hP5l0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14932819"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:44:07 -0800
Message-ID: <836f23f3-0e3d-4c60-877a-c3a6f38b1c46@linux.intel.com>
Date: Tue, 8 Dec 2026 16:44:04 +0800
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
Subject: Re: [PATCH 08/12] perf/x86/intel/uncore: Drop spr_uncore_pci_ops for
 generic PCI
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-9-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205032253.258646-9-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/5/2026 11:22 AM, Zide Chen wrote:
> Now that generic discovery PCI ops support 64-bit control registers,
> spr_uncore_pci_ops is redundant and can be replaced with the generic
> PCI ops.
>
> Because SPR UPI and M3UPI bypass uncore_update_uncore_type() and do
> not inherit default ops automatically, make generic_uncore_pci_ops
> global so that these extra types can assign it explicitly.
>
> Opportunistically, rename it to intel_generic_uncore_pci_ops to match
> the generic discovery naming convention.
>
> No functional change intended.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_discovery.c |  4 ++--
>  arch/x86/events/intel/uncore_discovery.h |  1 +
>  arch/x86/events/intel/uncore_snbep.c     | 23 ++---------------------
>  3 files changed, 5 insertions(+), 23 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
> index 07df52e2e265..8e4053d7bbd9 100644
> --- a/arch/x86/events/intel/uncore_discovery.c
> +++ b/arch/x86/events/intel/uncore_discovery.c
> @@ -633,7 +633,7 @@ u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
>  	return count;
>  }
>  
> -static struct intel_uncore_ops generic_uncore_pci_ops = {
> +struct intel_uncore_ops intel_generic_uncore_pci_ops = {
>  	.init_box	= intel_generic_uncore_pci_init_box,
>  	.disable_box	= intel_generic_uncore_pci_disable_box,
>  	.enable_box	= intel_generic_uncore_pci_enable_box,
> @@ -743,7 +743,7 @@ static bool uncore_update_uncore_type(enum uncore_access_type type_id,
>  		uncore->ops = &generic_uncore_msr_ops;
>  		break;
>  	case UNCORE_ACCESS_PCI:
> -		uncore->ops = &generic_uncore_pci_ops;
> +		uncore->ops = &intel_generic_uncore_pci_ops;
>  		uncore->ctl_offs8 = 1;
>  		break;
>  	case UNCORE_ACCESS_MMIO:
> diff --git a/arch/x86/events/intel/uncore_discovery.h b/arch/x86/events/intel/uncore_discovery.h
> index 58746f9868a7..04778b1c22a9 100644
> --- a/arch/x86/events/intel/uncore_discovery.h
> +++ b/arch/x86/events/intel/uncore_discovery.h
> @@ -168,6 +168,7 @@ void intel_generic_uncore_pci_disable_event(struct intel_uncore_box *box,
>  					    struct perf_event *event);
>  u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
>  					  struct perf_event *event);
> +extern struct intel_uncore_ops intel_generic_uncore_pci_ops;
>  
>  struct intel_uncore_type **
>  intel_uncore_generic_init_uncores(enum uncore_access_type type_id, int num_extra);
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 14232ef4f77b..0b8057d142c1 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -5941,29 +5941,10 @@ static struct intel_uncore_type spr_uncore_imc = {
>  	.event_descs		= spr_uncore_imc_events,
>  };
>  
> -static void spr_uncore_pci_enable_event(struct intel_uncore_box *box,
> -					struct perf_event *event)
> -{
> -	struct pci_dev *pdev = box->pci_dev;
> -	struct hw_perf_event *hwc = &event->hw;
> -
> -	pci_write_config_dword(pdev, hwc->config_base + 4, (u32)(hwc->config >> 32));
> -	pci_write_config_dword(pdev, hwc->config_base, (u32)hwc->config);
> -}
> -
> -static struct intel_uncore_ops spr_uncore_pci_ops = {
> -	.init_box		= intel_generic_uncore_pci_init_box,
> -	.disable_box		= intel_generic_uncore_pci_disable_box,
> -	.enable_box		= intel_generic_uncore_pci_enable_box,
> -	.disable_event		= intel_generic_uncore_pci_disable_event,
> -	.enable_event		= spr_uncore_pci_enable_event,
> -	.read_counter		= intel_generic_uncore_pci_read_counter,
> -};
> -
>  #define SPR_UNCORE_PCI_COMMON_FORMAT()			\
>  	SPR_UNCORE_COMMON_FORMAT(),			\
>  	.ctl_offs8		= 1,			\
> -	.ops			= &spr_uncore_pci_ops
> +	.ops			= &intel_generic_uncore_pci_ops
>  
>  static struct intel_uncore_type spr_uncore_m2m = {
>  	SPR_UNCORE_PCI_COMMON_FORMAT(),
> @@ -6093,7 +6074,7 @@ static struct intel_uncore_type spr_uncore_upi = {
>  	.event_mask_ext		= SPR_RAW_EVENT_MASK_EXT,
>  	.format_group		= &spr_uncore_raw_format_group,
>  	.ctl_offs8		= 1,
> -	.ops			= &spr_uncore_pci_ops,
> +	.ops			= &intel_generic_uncore_pci_ops,
>  	.name			= "upi",
>  	.attr_update		= spr_upi_attr_update,
>  	.get_topology		= spr_upi_get_topology,
