Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717885;
	b=YCOqGuwkLOAeloZxgKh3/dgNXDPstN4YSFwh8I/OW+nQGFiA7+E50dxd09O+muOn4WCD
	 rOKo1PXEWp9hlkit5zxJtmpy1sRwrYko1/tI7bB6l3M3jG0c1epFEQlnif6IhYqjO5e8H
	 dtgpcL8BP3EDwECmOY7aIcxol3/nEikfJ24jgyFbX1+aXTsiyjLRTOFC/2AqPgf/HPHgN
	 sUuFEY8HKAG1QDoFYWfusXfLPBJQVAzq2O9CK9us4JtYkI0Ovs7OUvdPu39ecd2Eg5Dzx
	 9ze+bk8JzT/brGNuoL6gSLZUfHdFrofjHzXGU1pzEiTx3Ju6nHBEsHiTZ4AFHG7B4eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717885;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=T1HHdYNrQPi/C4Cr4ch539H6rQHZ2DDCqw3I4jQrnhA=;
	b=h/UcYfayeXBdLvuYkSU+ibrux7VPTt/skBd6O47LX+mST7mQhEDAVqiaFW/rKDGTo/w6
	 44URCwGNMQd0SxfSR2qqq0j/e9hn5M24yNt8cDqeT5ZY2T6ynFDfMABOHYyoi7faQUsEP
	 YaG1XIrBNMWOAnchZOAmi1F1IrwYIDDp/wOS3vY8eQUZqZQT4JrYez77xG1LkYmZ3RXhV
	 MihJvZzk1NvS9gu+bXRK4UrGvAv/rdoKI3am0B/LVFQWyHaDGbUTqZiQRB0C06EgYlksd
	 L0+DpXcDrK+X+Ir6/tkXZosSMGiZiWl5VKgVGKxD9ExABr5LnIZU0QdxXZSFvyv3gxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mNSrJvCn;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FD0606A31D;
	Tue,  8 Dec 2026 08:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FD0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mNSrJvCn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796717885; x=1828253885;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=T1HHdYNrQPi/C4Cr4ch539H6rQHZ2DDCqw3I4jQrnhA=;
  b=mNSrJvCnAac56kTsUEo5pGKYardHQbCsDZRVRuFAdfD+V8mGR/kqDC5W
   E3BCdADeNaANjBTBYH2ckQyve7lo47JoDHPUflDverkkIimWgIwWfCxZo
   tB9Pu9XX6aPyQohMwe8SIPJ3VfXrtDDkCv0WRiwT17eKROb7QFtQJaOrM
   O+WVjhwxkek7m52tGJ1laSz61hrvI2mC8Jk7sCdsuBd1ch4fp3q+P4C6q
   ICqjw94EwDKDI8WSfIQY6LjgZ+Ddpu6NWRpDq746IjOUnHn1jFIesN7J6
   zabhYSw3lH5buRjYDO4trdewxuy7P8UfygzabkB4jhnmMyZpUWF2AO5ao
   Q==;
X-CSE-ConnectionGUID: ftZMcdrZS+aYFAg/q1YP1A==
X-CSE-MsgGUID: miUaX9RHRRmQ6rgFme4k7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5655552"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5655552"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:18:00 -0800
X-CSE-ConnectionGUID: 2AzVo5boTBe5U5iIbTt3Mw==
X-CSE-MsgGUID: 5snAyjDFR0Wq0EjFikEXpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15173162"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:17:51 -0800
Message-ID: <e3963c84-ca6d-4bb5-9f86-f18819335919@linux.intel.com>
Date: Tue, 8 Dec 2026 16:17:49 +0800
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
Subject: Re: [PATCH 06/12] perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and
 HBM event formats
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261205032253.258646-1-zide.chen@intel.com>
 <20261205032253.258646-7-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261205032253.258646-7-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I'm good on the changes, but Sashiko gave some optimization suggestions, It
makes sense. Please check.

On 12/5/2026 11:22 AM, Zide Chen wrote:
> IMC on SPR/EMR/GNR/SRF and HBM on SPR have only 32-bit counter control
> registers with an 8-bit umask. However, their types inherited
> SPR_UNCORE_COMMON_FORMAT(), erroneously setting event_mask_ext and
> exposing non-existent extended umask bits 32-55 in sysfs.
>
> Redefine SPR_UNCORE_MMIO_COMMON_FORMAT() using skx_uncore_format_group
> without event_mask_ext, and switch spr_uncore_hbm to use it. This
> narrows the sysfs umask attribute from "config:8-15,32-55" to
> "config:8-15" to match hardware specs.
>
> Fixes: 85f2e30f987e ("perf/x86/intel/uncore: Add Sapphire Rapids server IMC support")
> Fixes: f8a86a9bb5f7 ("perf/x86/intel/uncore: Support HBM and CXL PMON counters")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 9e164beb32c5..14232ef4f77b 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -5926,8 +5926,11 @@ static struct uncore_event_desc spr_uncore_imc_events[] = {
>  	{ /* end: all zeroes */ },
>  };
>  
> +/* 32-bit MMIO counter control registers (4-byte stride, no upper dword) */
>  #define SPR_UNCORE_MMIO_COMMON_FORMAT()				\
> -	SPR_UNCORE_COMMON_FORMAT()
> +	.event_mask		= SNBEP_PMON_RAW_EVENT_MASK,	\
> +	.format_group		= &skx_uncore_format_group,	\
> +	.attr_update		= uncore_alias_groups
>  
>  static struct intel_uncore_type spr_uncore_imc = {
>  	SPR_UNCORE_MMIO_COMMON_FORMAT(),
> @@ -6024,7 +6027,7 @@ static struct intel_uncore_type spr_uncore_cxldp = {
>  };
>  
>  static struct intel_uncore_type spr_uncore_hbm = {
> -	SPR_UNCORE_COMMON_FORMAT(),
> +	SPR_UNCORE_MMIO_COMMON_FORMAT(),
>  	.name			= "hbm",
>  };
>  
