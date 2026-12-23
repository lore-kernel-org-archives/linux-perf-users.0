Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986367;
	b=5p0NPBg2hp1e7TQyLN+AT07bIhUhtYDlkb3f+8AzPHe2IZc/3D/XjSRG2Ii8v6lCFaqW
	 jSLwffHh2EnySodssAjQ3PSTfupSv4UbyePsEDUgDRZ2khU7fNFXh/s9J47laitG6EHeO
	 knzFRtTm2VtjpGWqn/MoyHNBHo4MVjrCpP7wFdEmrggqer4Z8BKVMx9HRUWo4ptJZoNm6
	 F4x+Nbk3f+LhikVi+dtkIZJvoVydFyW8xBLrpL0887guI5T5N7h5g7sOk7u1NSfwfYJ+8
	 yhDdBbb4wJMzy+6FQAqRSOW9hEia5Vwas4ZBrlkaq05zzTbz3zeWKC4k2yesJkbzLiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986367;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=DXvxeBqTzfOEM4BinK6OX06h9Qa9QwHZXK5C8FwrVu0=;
	b=YaymeG5+BPAoxGEvWPpuK+qGvygShGXMEECvz79zs0fVZEUU1OTrZtrcedABu1QgcWti
	 83f8MyFw+6aLVLkUKJ71rFsSaL8V8kgxdac18IhADRw0eYBTbDZRoqDtchH1NmvnUTcY1
	 jDLXEHzpD+ScVkvRisryKoPQbPJAAL/jPQhUgFrOEm5eqs/Pb8P5vYvjIPYh6/jARxsUH
	 1TStCI7JZIOPEQ3sDEA8Km/jXxBK207Qe/EHYveJqH3QpZ2RxcB0Te+t415wtHo15T7f7
	 xmhP12wWRe9bdX9pJehKtuRSbcRIXA0HKeKMESf9ybM6kqwK5ex7H2HahlFLjvuYj2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZJTCMjo4;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A5B606A31A;
	Wed, 23 Dec 2026 00:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZJTCMjo4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797986367; x=1829522367;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=DXvxeBqTzfOEM4BinK6OX06h9Qa9QwHZXK5C8FwrVu0=;
  b=ZJTCMjo40LJzLUo6JYQAKrz7QfMe0IwpLuDz54/4Lazevmnnr54KXD0P
   SZnGRBtfVlSTQhmp5S4N0YAVFA0r6AEKOnwoQ3Ea10wxHgPyfZOle73jl
   ggScBoCG+JJ/gm/Y91bInuaDDp5BBSlQv5v28W27Vx3wkQJCO/pOHHOdW
   dmLjATKqUyyN0J81NPLSLvA2KlAJcj+ZnXWRiqZoWSvSz2iI7ksV8GWBh
   /tQemiTyLI6gdhpzBymqueQdTXT8BNJBcfXieUQy0aOvDr469uYePqVxH
   wmnVQuw6h4qKbZMgwtQJgC4QX+geW0GYRjXsRagPehAOREmqXUaJfGwWD
   Q==;
X-CSE-ConnectionGUID: ysa6zYPWQjCTvOI+jX9qpw==
X-CSE-MsgGUID: Inh6mZBARVCHHAEXWaQebQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7073753"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7073753"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:39:25 -0800
X-CSE-ConnectionGUID: Ka3ML4ASTx6SyNzBnPebVw==
X-CSE-MsgGUID: Pyppggm7T6yBQpiuBiwReg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="16925072"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 16:39:22 -0800
Message-ID: <9d2b7384-8d0a-4311-a6a6-dccd69d50b7a@linux.intel.com>
Date: Wed, 23 Dec 2026 08:39:19 +0800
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
Subject: Re: [PATCH 03/23] perf/x86/intel/uncore: Avoid signed shifts into bit
 31
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-4-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-4-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/18/2026 10:58 AM, Zide Chen wrote:
> SNBEP_PCU_MSR_PMON_CTL_OCC_EDGE_DET, SKX_PMON_CTL_TRESH_MASK,
> IVBEP_U_PMON_GLOBAL_FRZ_ALL, and NHMEX_U_PMON_GLOBAL_FRZ_ALL shift a
> signed 1 or 0xff into bit 31, which is undefined behavior in signed
> arithmetic. Use unsigned constants (1U / 0xffU) so the shifts stay
> in unsigned arithmetic.
>
> The 16-bit mask in nhmex_mbox_hw_config() has the same problem: it
> shifts a signed 0xffff into the sign bit when reg_idx is 1. Use
> 0xffffU there as well.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_nhmex.c | 4 ++--
>  arch/x86/events/intel/uncore_snbep.c | 6 +++---
>  2 files changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_nhmex.c b/arch/x86/events/intel/uncore_nhmex.c
> index 7a6855281102..4c9578020c1e 100644
> --- a/arch/x86/events/intel/uncore_nhmex.c
> +++ b/arch/x86/events/intel/uncore_nhmex.c
> @@ -28,7 +28,7 @@
>  #define NHMEX_U_PMON_GLOBAL_PMI_CORE_SEL	0x0000001e
>  #define NHMEX_U_PMON_GLOBAL_EN_ALL		(1 << 28)
>  #define NHMEX_U_PMON_GLOBAL_RST_ALL		(1 << 29)
> -#define NHMEX_U_PMON_GLOBAL_FRZ_ALL		(1 << 31)
> +#define NHMEX_U_PMON_GLOBAL_FRZ_ALL		(1U << 31)
>  
>  #define NHMEX_U_PMON_RAW_EVENT_MASK		\
>  		(NHMEX_PMON_CTL_EV_SEL_MASK |	\
> @@ -795,7 +795,7 @@ static int nhmex_mbox_hw_config(struct intel_uncore_box *box, struct perf_event
>  			return -EINVAL;
>  
>  		reg1->idx &= ~(0xff << (reg_idx * 8));
> -		reg1->reg &= ~(0xffff << (reg_idx * 16));
> +		reg1->reg &= ~(0xffffU << (reg_idx * 16));
>  		reg1->idx |= nhmex_mbox_extra_reg_idx(er) << (reg_idx * 8);
>  		reg1->reg |= msr << (reg_idx * 16);
>  		reg1->config = event->attr.config1;
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 4d6f92a196ad..cd2676bb76ed 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -49,7 +49,7 @@
>  #define SNBEP_PCU_MSR_PMON_CTL_OCC_SEL_MASK	0x0000c000
>  #define SNBEP_PCU_MSR_PMON_CTL_TRESH_MASK	0x1f000000
>  #define SNBEP_PCU_MSR_PMON_CTL_OCC_INVERT	(1 << 30)
> -#define SNBEP_PCU_MSR_PMON_CTL_OCC_EDGE_DET	(1 << 31)
> +#define SNBEP_PCU_MSR_PMON_CTL_OCC_EDGE_DET	(1U << 31)
>  #define SNBEP_PCU_MSR_PMON_RAW_EVENT_MASK	\
>  				(SNBEP_PMON_CTL_EV_SEL_MASK | \
>  				 SNBEP_PCU_MSR_PMON_CTL_OCC_SEL_MASK | \
> @@ -126,7 +126,7 @@
>  					 SNBEP_PMON_CTL_TRESH_MASK)
>  /* IVBEP Ubox */
>  #define IVBEP_U_MSR_PMON_GLOBAL_CTL		0xc00
> -#define IVBEP_U_PMON_GLOBAL_FRZ_ALL		(1 << 31)
> +#define IVBEP_U_PMON_GLOBAL_FRZ_ALL		(1U << 31)
>  #define IVBEP_U_PMON_GLOBAL_UNFRZ_ALL		(1 << 29)
>  
>  #define IVBEP_U_MSR_PMON_RAW_EVENT_MASK	\
> @@ -321,7 +321,7 @@
>  #define SKX_IIO0_MSR_PMON_BOX_CTL	0xa40
>  #define SKX_IIO_MSR_OFFSET		0x20
>  
> -#define SKX_PMON_CTL_TRESH_MASK		(0xff << 24)
> +#define SKX_PMON_CTL_TRESH_MASK		(0xffU << 24)
>  #define SKX_PMON_CTL_TRESH_MASK_EXT	(0xf)
>  #define SKX_PMON_CTL_CH_MASK		(0xff << 4)
>  #define SKX_PMON_CTL_FC_MASK		(0x7 << 12)
