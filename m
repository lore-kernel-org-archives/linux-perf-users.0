Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716424;
	b=JUsrbx2H1VHMB1WVB5kK9MSeSnPJZVc91mpuOCbWf65w4ubKXSHEHmqpL0KYe+UwZgoz
	 qrGXMojdAmZL+hEwW92Vr/3QHCiPosWLmGQe7x6FbCFawF6QSrMfbdZx9rnKuY7CaqFjg
	 w2P/IKmwGBxd9aR2OJU549ngvWgxKV5gExBO6SyUwErWRzXY1LcT5pnar98oHhIFHsfxb
	 5w8WZnUHUrhGfzOhEEtzSOd5bV01EJtNKd4eMO4mj04PQQB5tL8fUfL7RCDeAe5KJNkMJ
	 i9Bfwcg4/TkkDtn+bJ2v9MG8VZZxtKr3XZCbG045k9BsYZCA68QqmoirCDjPhnUshXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716424;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=F3/ZVcql6ZTJOQEF1J0E6cdVXT6gE3Z0L2MYoCG4bCk=;
	b=W41dMHGnrPgLoLNK6xnhFnWY5ZDWHTMs4ybNyXqcLbxQAJ6gAQmVVUoi5A2WvoOzx3s1
	 8Ov8XtMVL5sJp9N5n1GOlrT/V63FP0UIUX8nE1/zPMv2/3OuRlmSlWDeYIxTuirYGJJD/
	 j1XeEEPpiCPDAeOUXpaR1V73I4y1VT8sdxTyZ8ikN5ai48A1F4FUNUhh1G/EjYj9mEz3M
	 MHuT8OzbYMwG4FF0vvOa+g4lYsthlQR4UY/6r9AVHzXMmrmtx2LOhBFMAC+ECIMvlPWJr
	 COgapBp7xFdJ5nZ9D525+/EDG2wHnixyBcm5tUI5tAUdagwFhMCQTIXvFAN3/c5sRhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kcUUDfRP;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3B4606A31D;
	Tue,  8 Dec 2026 07:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B3B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kcUUDfRP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796716424; x=1828252424;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=F3/ZVcql6ZTJOQEF1J0E6cdVXT6gE3Z0L2MYoCG4bCk=;
  b=kcUUDfRPx9uk+BjiERqFZfrv9CwHI81R2zdV4vTSPIb26nNANXd7vPXI
   P0/ekmbSuhK9hUU+z4JI49cZl4P/KPJYkKVnGy0TQUG5WOZihfOa73AxS
   xBOxZyekLhZ3xVirsHZDN9hkY0ibt/tSE4FY9ZQiqA3sdW3U85Ag3OtBt
   4iTsPoNnchAKc/egQe2jPnLBAKu8oxW4ZoMHoC3cWFtg33whYz3sO6TDg
   F4id9NKzH6aEd623uLWAHbBzRm4sVUdIXY1WNkfIrO5JFgOj+X+H5OvzS
   kdzg+WN5BLiTV/eVw3J6rlADo1aZcQFHQ2SduCS1PJJW86hKGRSl93z5o
   Q==;
X-CSE-ConnectionGUID: hNcEMXCWSc6ZbsjLAmTI7g==
X-CSE-MsgGUID: Fb/dETuuTV2Zz4j6AhwDwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5508548"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5508548"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:53:43 -0800
X-CSE-ConnectionGUID: c9WWiQduQ3qyqSDVKIuzfg==
X-CSE-MsgGUID: eHHcp4LsRs+K5kLSRx+krw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15382624"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 23:53:41 -0800
Message-ID: <5bd7188f-dce4-4335-ae3c-62fc8bde65ee@linux.intel.com>
Date: Tue, 8 Dec 2026 15:53:38 +0800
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
Subject: Re: [PATCH 04/12] perf/x86/intel/uncore: Fix DMR MMIO counter control
 stride
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-5-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205032253.258646-5-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/5/2026 11:22 AM, Zide Chen wrote:
> Unlike Sapphire Rapids and Granite Rapids, where MMIO counter control
> registers are a mix of 32-bit (4-byte stride, e.g. IMC) and 64-bit
> (8-byte stride, e.g. CXL) layouts, all Diamond Rapids MMIO uncore units
> use 64-bit counter control registers spaced 8 bytes apart.
>
> Because DMR MMIO types do not set ctl_offs8, uncore_pci_event_ctl()
> addresses counter control registers with a 4-byte stride instead of 8.
> As a result, counter 1's configuration is written to the upper 32 bits
> of counter 0's control register, leaving counter 1 unprogrammed and
> corrupting counter 0.
>
> Rather than defining dozens of static intel_uncore_type structures
> solely to set .ctl_offs8 = 1, introduce uncore_types_set_ctl_offs8()
> to set the flag across an uncore type array.
>
> Fixes: 6daf2c35b835 ("perf/x86/intel/uncore: Add IMH PMON support for Diamond Rapids")
> Fixes: 66e2075426f3 ("perf/x86/intel/uncore: Add CBB PMON support for Diamond Rapids")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index e0be7a35baec..e73c028c9415 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -6991,6 +6991,15 @@ int dmr_uncore_pci_init(void)
>  	return 0;
>  }
>  
> +static void uncore_types_set_ctl_offs8(struct intel_uncore_type **types)
> +{
> +	if (!types)
> +		return;
> +
> +	for (; *types; types++)
> +		(*types)->ctl_offs8 = 1;
> +}
> +
>  void dmr_uncore_mmio_init(void)
>  {
>  	uncore_mmio_uncores = uncore_get_uncores(UNCORE_ACCESS_MMIO,
> @@ -6999,6 +7008,8 @@ void dmr_uncore_mmio_init(void)
>  						UNCORE_DMR_NUM_UNCORE_TYPES,
>  						dmr_uncores);
>  
> +	uncore_types_set_ctl_offs8(uncore_mmio_uncores);
> +
>  	dmr_uncore_iio_free_running.num_boxes =
>  		uncore_type_max_boxes(uncore_mmio_uncores, UNCORE_DMR_ITC);
>  }
