Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718511;
	b=jHooCFBMxMysmNE8U3wF2gtKXOtXgmkq2t+dQTxCjIkBhc6s4XfCm+XvaLvKY05BH73+
	 J9/lnRcV3pWX3KcQhYlKH+SgTTkD1/uqQUZ5kERhLLoSBQLWNWBLIZhKRPeygxlHQRMDN
	 2P1rovZnfTup1bbVS1ZbkLJSWI0Hx+jJIX97thwxEap3FI9EMENGU6xIMaRL2vD6HfUXB
	 v7Xo0Nv0FAmy7Bv3HetYIwcyzDqI/YpYJblWs26ksHuIRYPQik5PBpNILCSVxWe195+e3
	 QMdt5+MM4GH7uhKXdvC4UWlX6zN64BAORRUglIEvJUpCT4RA5hMvKQ8Zhz9BtI+4+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718511;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JciEEvGMVroAlg2OhVFtAG+hPdyUjXLBrsDiDv7dDxo=;
	b=3cvpGpw1lzlgVmGK55NiRguwhFjb3BDzU4q8gQtbN69Zn1hqixErEUoY4KUSeF3rlKy9
	 dlKaDmvmlcfXUFHik3Okkk0caTWsP2zBWW0P+RsAetM69kV2cE0ptrdJaz+s6bEbT1II8
	 RW/swSfkukmt01jCYxW2ghnufpQqI5xgVq9j//h7tgerKc3w3aO6sQL0z4Uhdpf6aDLem
	 ELiWoVbR7JPdMpg/AENNjiOQnMfei+L0wsvvmVQAMfBwzdzLIH98vOj+DjTYcqjkNZOuO
	 djXBTxq8fLZu/ivFSOjjCZpHJpuTRvFDVMGb8e8gImywniNXd9gzQM06WtevcNDKQQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="AdB/eVT3";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86014606A32F;
	Tue,  8 Dec 2026 08:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86014606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AdB/eVT3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796718511; x=1828254511;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=JciEEvGMVroAlg2OhVFtAG+hPdyUjXLBrsDiDv7dDxo=;
  b=AdB/eVT3Z/3ISLILFoc6Fo8kLMpBU9yYYlw1oMb7CZdvl4ZKe5GsQfLk
   sDVJmJiqm7B/GDejlaI2JUP87CBm0U2IZaqPZri5NC2w7ANFkj7nad4Pl
   rAYA1yLg5MKZE5VuYv5Jyq2iBVHfG99nthXvlmnNErhVUbinpHHyvffNG
   FvQVK7jba18KjDYn+yDZZP9Jy1zXQnWEGLf6bVCL0lLz6YQ4oY0crgGLQ
   R9KUzoSC939otw/P9lNVgMtxVOnwc0hEV2/n7PBuNq/xSOXj3oXuxj0bs
   xGTrIkVRkBl7YGFxroE/i0BPpcy2iVjjVYYWP6lHy/cJkuFXDPXWSX4Ji
   w==;
X-CSE-ConnectionGUID: FDYpr3ZKSkqlm5dO0Y633w==
X-CSE-MsgGUID: d79kKeCPS6G9Cs5+IYcDHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5727978"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5727978"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:28:31 -0800
X-CSE-ConnectionGUID: 5tzjcZGpQEWf7JFF+qHKGQ==
X-CSE-MsgGUID: cWK/9TueRxapEi63IFOdjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16543497"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:28:26 -0800
Message-ID: <2090ab48-cd11-4d69-a713-c91898264ef0@linux.intel.com>
Date: Tue, 8 Dec 2026 16:28:22 +0800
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
Subject: Re: [PATCH 07/12] perf/x86/intel/uncore: Program upper dword in
 generic ops
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-8-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205032253.258646-8-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/5/2026 11:22 AM, Zide Chen wrote:
> Generic MMIO and PCI {enable,disable}_event() callbacks only write to
> the lower 32 bits of counter control registers, forcing extra custom
> ops to write to the upper 32 bits for types that support 64-bit
> registers.
>
> Add uncore_box_has_ext_event_ctl() to check whether a box supports
> upper control dwords: event_mask_ext indicates that the type supports
> it, while ctl_offs8 serves as a safety guard against clobbering
> neighboring registers on 4-byte stride units.
>
> Add uncore_{pci,mmio}_{write,clear}_event_ctl() helpers and use them
> in the generic PCI and MMIO ops to safely write and clear the upper 32
> bits.
>
> This allows custom ops like spr_uncore_pci_ops to be dropped, and
> 64-bit control registers to be handled in a generic way for any type
> that sets both ctl_offs8 and event_mask_ext.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore.h           | 46 ++++++++++++++++++++++++
>  arch/x86/events/intel/uncore_discovery.c | 14 +++-----
>  2 files changed, 50 insertions(+), 10 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore.h b/arch/x86/events/intel/uncore.h
> index c88949387b7c..449512cab817 100644
> --- a/arch/x86/events/intel/uncore.h
> +++ b/arch/x86/events/intel/uncore.h
> @@ -338,6 +338,52 @@ unsigned uncore_pci_perf_ctr(struct intel_uncore_box *box, int idx)
>  	return idx * 8 + box->pmu->type->perf_ctr;
>  }
>  
> +static inline bool uncore_box_has_ext_event_ctl(struct intel_uncore_box *box)
> +{
> +	return box->pmu->type->ctl_offs8 && box->pmu->type->event_mask_ext;
> +}
> +
> +static inline void uncore_pci_write_event_ctl(struct intel_uncore_box *box,
> +					      struct hw_perf_event *hwc, u64 config)
> +{
> +	/* Upper dword first so the counter does not use stale filters. */
> +	if (uncore_box_has_ext_event_ctl(box))
> +		pci_write_config_dword(box->pci_dev, hwc->config_base + 4,
> +				       upper_32_bits(config));
> +	pci_write_config_dword(box->pci_dev, hwc->config_base,
> +			       lower_32_bits(config));
> +}
> +
> +static inline void uncore_pci_clear_event_ctl(struct intel_uncore_box *box,
> +					      struct hw_perf_event *hwc)
> +{
> +	/* Stop the counter before clearing upper dword filters. */
> +	pci_write_config_dword(box->pci_dev, hwc->config_base, 0);
> +	if (uncore_box_has_ext_event_ctl(box))
> +		pci_write_config_dword(box->pci_dev, hwc->config_base + 4, 0);
> +}
> +
> +static inline void uncore_mmio_write_event_ctl(struct intel_uncore_box *box,
> +					       struct hw_perf_event *hwc, u64 config)
> +{
> +	/* Upper dword first so the counter does not use stale filters. */
> +	if (uncore_box_has_ext_event_ctl(box))
> +		writel(upper_32_bits(config),
> +		       box->io_addr + hwc->config_base + 4);
> +	writel(lower_32_bits(config), box->io_addr + hwc->config_base);
> +}
> +
> +static inline void uncore_mmio_clear_event_ctl(struct intel_uncore_box *box,
> +					       struct hw_perf_event *hwc)
> +{
> +	/* Stop the counter before clearing upper dword filters. */
> +	writel(0, box->io_addr + hwc->config_base);
> +
> +	/* Fixed counter controls are 32-bit with no upper dword filters. */
> +	if (!uncore_pmc_fixed(hwc->idx) && uncore_box_has_ext_event_ctl(box))
> +		writel(0, box->io_addr + hwc->config_base + 4);
> +}
> +
>  static inline unsigned uncore_msr_box_offset(struct intel_uncore_box *box)
>  {
>  	struct intel_uncore_pmu *pmu = box->pmu;
> diff --git a/arch/x86/events/intel/uncore_discovery.c b/arch/x86/events/intel/uncore_discovery.c
> index 979d3da466e3..07df52e2e265 100644
> --- a/arch/x86/events/intel/uncore_discovery.c
> +++ b/arch/x86/events/intel/uncore_discovery.c
> @@ -609,19 +609,15 @@ void intel_generic_uncore_pci_enable_box(struct intel_uncore_box *box)
>  static void intel_generic_uncore_pci_enable_event(struct intel_uncore_box *box,
>  					    struct perf_event *event)
>  {
> -	struct pci_dev *pdev = box->pci_dev;
>  	struct hw_perf_event *hwc = &event->hw;
>  
> -	pci_write_config_dword(pdev, hwc->config_base, hwc->config);
> +	uncore_pci_write_event_ctl(box, hwc, hwc->config);
>  }
>  
>  void intel_generic_uncore_pci_disable_event(struct intel_uncore_box *box,
>  					    struct perf_event *event)
>  {
> -	struct pci_dev *pdev = box->pci_dev;
> -	struct hw_perf_event *hwc = &event->hw;
> -
> -	pci_write_config_dword(pdev, hwc->config_base, 0);
> +	uncore_pci_clear_event_ctl(box, &event->hw);
>  }
>  
>  u64 intel_generic_uncore_pci_read_counter(struct intel_uncore_box *box,
> @@ -708,18 +704,16 @@ void intel_generic_uncore_mmio_enable_event(struct intel_uncore_box *box,
>  		return;
>  	}
>  
> -	writel(hwc->config, box->io_addr + hwc->config_base);
> +	uncore_mmio_write_event_ctl(box, hwc, hwc->config);
>  }
>  
>  void intel_generic_uncore_mmio_disable_event(struct intel_uncore_box *box,
>  					     struct perf_event *event)
>  {
> -	struct hw_perf_event *hwc = &event->hw;
> -
>  	if (!box->io_addr)
>  		return;
>  
> -	writel(0, box->io_addr + hwc->config_base);
> +	uncore_mmio_clear_event_ctl(box, &event->hw);
>  }
>  
>  static struct intel_uncore_ops generic_uncore_mmio_ops = {
