Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987843;
	b=wLDckJoza6HZWjZTW6gZsYibFRrcdbeV8w6V4ZpoR1qOzsRMqa/I1UMTMF3PxR3AeIzU
	 oUE+tcUowNE45vd1fE1NeHYaQ6cNfKHT+m6rGTxoe7v57cvWDzFZnRWeqU8liMFdNqNRw
	 AxRUloCnpHM2xjE6jeRjKi5MEd7l5xYmtBntZS4e843Oxv1Wnem9M0Fkyql0LFOVn7rf5
	 ae6jylkR2N57YWQTm1s8DG2/yTL6iED969mqi4D2pCrvzQav1it/FEFgGOjeEbahTzFVu
	 BhDvNdQPeV/JVrzGFhyJL+EKX3OcFtqRuLFRcw/8ifa76gQ0E94KDObNhbt3BT5Tq+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987843;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=s7iFfNoOMj2oxs2Oe3z1Ps3PSJ4WbJIs/9+drE0hkPM=;
	b=MpiOpPwmSCfZFpLr0TQ9Z1g+hbbMLcnL2gfZ8e5wtSt/6FXyCSzTsX0Yo4CZkbnv4+4g
	 MWzOVtyb2RQQmmEp0RTzKfPVE0fXwEYqrWi19Zk+/d1DBzfMaBjozpU4W2cq2bQu296Li
	 ndfJMhN7Ai10MSwzbIaXgLxLooKjXN6YfRI2vKpPQxYMU5kQc5RpkZOyMNurvCwtAaFey
	 lkJHlexv5xIpl4FKGSOuN9TeJQxPrO8+iIbbxlXbimTLbbK/kaR7GQK5i007gNTAFBFoY
	 UXIsUfbsyNwGsMpMbTftgIoXHGj+TDJ8ea+rtrWs4GZ6/gLjVC6eskAMdhP1Vt+o+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IA9mB8uF;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E941D606A31A;
	Wed, 23 Dec 2026 01:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E941D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IA9mB8uF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797987843; x=1829523843;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=s7iFfNoOMj2oxs2Oe3z1Ps3PSJ4WbJIs/9+drE0hkPM=;
  b=IA9mB8uFRwoOLX+nDQbHlbxk3K8js93TfIzS8gDEJEjolD6hOTev5Qrj
   7IaX0K4917qIDmrF47TLUp23VbpsXjNGZZBL5mpPWvtSKx75qCAXXVM/z
   Fup221aXsu+8P9uFs3nx3jAYle3gVQHmfcyj06370Y/9II/YcyMo4APhh
   hh8aFoVMxfMdphMTEhVBCrffQUsALK+G/VAe8J9JmSI22yCdH3Dwhy1A0
   cz/aAg6SbRMxZ72yNLo/T50XU2cGB4GDSCzCCc43z6E+OVi/Pml1YQf8z
   G8fIHl1t/wldxIHVsg+oF+wWuEBTOESPtAW92XGeQuDtN4dDnZ+ZtqXdQ
   w==;
X-CSE-ConnectionGUID: C4ABbgVPQFyQgR57+1NF/g==
X-CSE-MsgGUID: hUCp5mH9RSi0f1EPnIoztA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6962779"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6962779"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:04:02 -0800
X-CSE-ConnectionGUID: WAZnpYEtS5eOb6/gpNm76w==
X-CSE-MsgGUID: 8qYqaeBUTfmkgbkGty1Cgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="21119192"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:03:59 -0800
Message-ID: <855ca9a1-f165-455a-be0d-6db4dbf1b073@linux.intel.com>
Date: Wed, 23 Dec 2026 09:03:57 +0800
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
Subject: Re: [PATCH 07/23] perf/x86/intel/uncore: Consolidate ICX CHA ops onto
 SNR CHA ops
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-8-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-8-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/18/2026 10:58 AM, Zide Chen wrote:
> ICX implemented a dedicated icx_cha_hw_config() and
> icx_uncore_chabox_ops solely to index icx_cha_msr_offsets[]. However,
> uncore_msr_box_ctl() already handles both scalar msr_offset (SNR) and
> array msr_offsets (ICX), and ICX uses the exact same +5 offset from
> BOX_CTL to FILTER0 as SNR.
>
> Derive FILTER0 dynamically from uncore_msr_box_ctl(box) in
> snr_cha_hw_config(), consolidate ICX onto snr_uncore_chabox_ops, and
> drop the redundant icx_cha_hw_config(), icx_uncore_chabox_ops, and
> ICX_C34_MSR_PMON_BOX_FILTER0 definition.
>
> No functional change intended.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 33 ++++------------------------
>  1 file changed, 4 insertions(+), 29 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 1dd0707b6de5..a77c86c7a3fb 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -425,7 +425,6 @@
>  #define ICX_C34_MSR_PMON_CTR0			0xb68
>  #define ICX_C34_MSR_PMON_CTL0			0xb61
>  #define ICX_C34_MSR_PMON_BOX_CTL		0xb60
> -#define ICX_C34_MSR_PMON_BOX_FILTER0		0xb65
>  
>  /* ICX IIO */
>  #define ICX_IIO_MSR_PMON_CTL0			0xa58
> @@ -4529,8 +4528,9 @@ static int snr_cha_hw_config(struct intel_uncore_box *box, struct perf_event *ev
>  	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
>  
>  	if (event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN) {
> -		reg1->reg = SNR_C0_MSR_PMON_BOX_FILTER0 +
> -			    box->pmu->type->msr_offset * box->pmu->pmu_idx;
> +		/* On both SNR and ICX, FILTER0 is located at BOX_CTL + 5. */
> +		reg1->reg = uncore_msr_box_ctl(box) +
> +			    (SNR_C0_MSR_PMON_BOX_FILTER0 - SNR_CHA_MSR_PMON_BOX_CTL);
>  		reg1->config = event->attr.config1 & SKX_CHA_MSR_PMON_BOX_FILTER_TID;
>  		reg1->idx = 0;
>  	}
> @@ -5139,31 +5139,6 @@ static u64 icx_cha_msr_offsets[] = {
>  	0x1c,  0x2a,  0x38,  0x46,
>  };
>  
> -static int icx_cha_hw_config(struct intel_uncore_box *box, struct perf_event *event)
> -{
> -	struct hw_perf_event_extra *reg1 = &event->hw.extra_reg;
> -	bool tie_en = !!(event->hw.config & SNBEP_CBO_PMON_CTL_TID_EN);
> -
> -	if (tie_en) {
> -		reg1->reg = ICX_C34_MSR_PMON_BOX_FILTER0 +
> -			    icx_cha_msr_offsets[box->pmu->pmu_idx];
> -		reg1->config = event->attr.config1 & SKX_CHA_MSR_PMON_BOX_FILTER_TID;
> -		reg1->idx = 0;
> -	}
> -
> -	return 0;
> -}
> -
> -static struct intel_uncore_ops icx_uncore_chabox_ops = {
> -	.init_box		= ivbep_uncore_msr_init_box,
> -	.disable_box		= snbep_uncore_msr_disable_box,
> -	.enable_box		= snbep_uncore_msr_enable_box,
> -	.disable_event		= snbep_uncore_msr_disable_event,
> -	.enable_event		= snr_cha_enable_event,
> -	.read_counter		= uncore_msr_read_counter,
> -	.hw_config		= icx_cha_hw_config,
> -};
> -
>  static struct intel_uncore_type icx_uncore_chabox = {
>  	.name			= "cha",
>  	.num_counters		= 4,
> @@ -5175,7 +5150,7 @@ static struct intel_uncore_type icx_uncore_chabox = {
>  	.event_mask		= HSWEP_S_MSR_PMON_RAW_EVENT_MASK,
>  	.event_mask_ext		= SNR_CHA_RAW_EVENT_MASK_EXT,
>  	.constraints		= skx_uncore_chabox_constraints,
> -	.ops			= &icx_uncore_chabox_ops,
> +	.ops			= &snr_uncore_chabox_ops,
>  	.format_group		= &snr_uncore_chabox_format_group,
>  };
>  
