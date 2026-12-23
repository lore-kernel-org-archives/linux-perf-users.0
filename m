Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992804;
	b=Qiof/Ksd5L/561dozLhiIa8Wi89fxV12cmIYE3hEiuRYnq8ol5isr+1paJSi4dH8Vh8t
	 SU0hJMxL6CfWtdCGkHQ3zJfkYkNV3GWjPaUg6EWOngVpwdiTY6j+zbLck8pH8eaR52VIl
	 cLqUBhifFl4EhFuAqLWxqrrr4Vz201CyR12UjFNhNPtZJwKDl+rtcrn9bqsOQZLedG++Q
	 NkR+5C0zTmW5fnHn6en+nc3tm44fNR0VGsmkmcV0iqpNF9+YSPk9yDgtHVT/zpy2kct2L
	 iC8s1cshFMVugNlS3cBOru8IJSNiIMNSmndZaSKYFyWP+C0+l29saJ9eKpyt3LxuUfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992804;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FEa6nm9W8LM8NRHzVlD1L3h4n3737Qq/ZlGXTkBf6LQ=;
	b=f0cwXp+DWXwa+sCVZ4OA10u7epM4J+W2hsv88Rr8h61qDKPEUfRY7vU7+1JBm1dFRxIO
	 ffzZrMqjzoKNE6V9GAckKuRLEeHY/OH7dwvOxPjujGgu4mlYtmLu+GSACkxhNKg5l1b0H
	 aqlCSECTraHqWy7fkiWKUtpQCYB49r8K81vLvu2DGGiwly6IWO2AWsHKO5AfpwDo7jW1L
	 Qs6WN/5VpOMVmM9hXuy8/GfzlbxFrNUXNk2Fp4psCPY9+E+BrTfV9USSkNU5+HdQYmxPd
	 hMpxW79EMElnDjazTzkfi/ME11nXtRYVGciSR/BGod2DsVAw6P9M2ydnx/ZvctpG4cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LPl8ByBq;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FEB606A31A;
	Wed, 23 Dec 2026 02:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5FEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LPl8ByBq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797992804; x=1829528804;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=HJZel2h/lQ7WoPd3hmsiaJOLkRwR3cP5Fn8VvnGavkI=;
  b=LPl8ByBqD2Vm4p70P1MRzYx+I3Doeh5KDpuyu6msnaRfN/2Nqr4QBBLf
   wnQO4gj6TsT6kAZKMtFby3alNfg49+WDJssbmyjg7JieiClW7q/VdewQL
   nsTajmQVKPlavBIFtEl/59GWIqWGuhw/AkmZQjfFViOkZLopq+JYFESrV
   37kLTP5MS89jJuper0ZIjq1OwlDR5fA3oPciCwrGoB+Ploi7/Omqhsihu
   870+bZJ+WG9yg5Pf4Ro3yUj6T3wJwNXYUoUmmqMwEx95s1cNvn/uQ1zeN
   aaR87arHeotF89RD1h6oTcVGe5d9qXYhr2NDXA1+mL8RLWrxENiiBIvHt
   Q==;
X-CSE-ConnectionGUID: zoFlOtR2SvuDpfwHqWz8rw==
X-CSE-MsgGUID: /HIpiWzHSyy7tHCegxcsDw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1864724"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="1864724"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:26:43 -0800
X-CSE-ConnectionGUID: o0AtrqhRSlaHMW77NEo6CA==
X-CSE-MsgGUID: hSiPM7N6RCazlq088hts3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="16944362"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:26:41 -0800
Message-ID: <00c0b7d6-5054-4396-815f-454f1d493381@linux.intel.com>
Date: Wed, 23 Dec 2026 10:26:38 +0800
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
Subject: Re: [PATCH 20/23] perf/x86/intel/uncore: Reject generic events on
 fixed-only PMUs
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-21-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-21-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


On 12/18/2026 10:58 AM, Zide Chen wrote:
> Fixed-counter-only PMUs do not define event_ctl registers.
>
> When userspace requests UNCORE_FIXED_EVENT (e.g. clockticks), the driver
> follows the dedicated fixed-counter path, which functions properly.
>
> However, if a generic event is requested on such a PMU, the driver
> evaluates the control and counter register offsets to 0x0. Depending
> on the access type (MSR, MMIO or PCI), accessing register offset 0
> causes unexpected behavior, and it may misleadingly report a count
> of zero.
>
> Since fixed counters cannot be programmed for generic events, reject
> generic events with -EINVAL on PMUs that have a fixed counter but no
> event_ctl.
>
> With this fix, scheduling a generic event on a fixed-only PMU:
>   # perf stat -e uncore_clock/event=0x01/ -- sleep 1
>   Error:
>   No supported events found.
>
> Fixes: 6e394376ee89 ("perf/x86/intel/uncore: Add Intel Icelake uncore support")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
> index f0cb66a655dd..2b8c64101e69 100644
> --- a/arch/x86/events/intel/uncore.c
> +++ b/arch/x86/events/intel/uncore.c
> @@ -811,6 +811,9 @@ static int uncore_pmu_event_init(struct perf_event *event)
>  		 */
>  		event->hw.event_base = uncore_freerunning_counter(box, event);
>  	} else {
> +		if (pmu->type->fixed_ctl && !pmu->type->event_ctl)
> +			return -EINVAL;

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


> +
>  		hwc->config = event->attr.config &
>  			      (pmu->type->event_mask | ((u64)pmu->type->event_mask_ext << 32));
>  		if (pmu->type->ops->hw_config) {
