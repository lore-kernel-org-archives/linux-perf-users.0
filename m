Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993687;
	b=qpsnUSjt1WiH1zPKWv8eODCNL/m+3dbWYs4xd7Ts8sqb05C1KpgDYo06/PCmOEJbHSyd
	 35B5Qmx1DIuV1PCy4/NH5htjoakGASWL0JJ9dgbff8fEu+y+x0UffxUaI6Ys54LvB8cih
	 i4ABm7/421qSHJ6DUGsbwbLsRWwtlq/v9Kbi45zYd69+HQte+ItAmTAXZ0Tpbla+3ilzk
	 QEyCIrxZbi36DHkcxlCRcfDEaILoAVboMGyk/Y4icBgFpbkRIS9ndcS/kro2M5mNtn3Zy
	 Qr8mqS9u1zpwV2FTZMOEuFxJ0VWtTOFxu06KF7jBUu4zMAmMIpGt9zyLntHgOHwd5PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993687;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ij2LFOfJWq4INacUv/okhHyt9EdFmlpfx7nNvgVM3w4=;
	b=OFvimFzjArm/AkRNDsK7934JOQhUfI3WrzitDRCsg/4cgH8nn2qs7O38cvLFwufQ6025
	 b/mrt2MUP1SkeV2zmaMnQWINoCChRo2+WNtEtomJBkh5+EjAkZquuWZnRHeOOXOYcjw27
	 71A5ZFjCCM7rZG/684nbU3htBVbHSUhOymEBTX/37wh8OgLgx+0TnxnFoPRB1xX/oQry6
	 aPem4cUzKzfIjGjUEMzfuOIAhsdHXwneyYWA2GmYMDrlhqi/GBJSNy2NihZJaXx+pT4Ld
	 5OfnsAv6BQ66R3LiOLcZ5c7V5K157+FdcBMi6Axsh+Q1saIj2DXlW13I6hIeNyo5lJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kxzAO4km;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA29C606A333;
	Wed, 23 Dec 2026 02:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA29C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kxzAO4km
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797993687; x=1829529687;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=Ij2LFOfJWq4INacUv/okhHyt9EdFmlpfx7nNvgVM3w4=;
  b=kxzAO4kmuG2ORwnRP0j1KSmXrFH1tFYk4gvRf/XUGD0NyDN1Uro8eFUl
   ZsA8BriZ+KEMZb9ZcGM423Ok9nYotIsb71graOQFk5Cml4276bJkGZ/53
   JTIs0ZpkW2DCrH9CoAncbqLSQ2OxC3chdRYj9KNcFQ2AmiXH7FTHPSWq9
   ANrWXf74K0b1pT1X3HCbt03YEJ5w57Bfk51TGiTAkB4yt+071HLWtLWkl
   G6sRzopoyzP8E4GgctqhD3a7sVlFf6niRkjHJbR/trjW93FinWjpH0Tk3
   uBW7LEaH+4vCLjeMdsTGIjrxCEW5KMWc5OlYTnlZZw+7LTFHG8joBQWcq
   A==;
X-CSE-ConnectionGUID: BrbNzQQ2SSesSgki0TKGzA==
X-CSE-MsgGUID: odx8xRh8RhCQPEhlNyfqoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6997944"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6997944"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:41:26 -0800
X-CSE-ConnectionGUID: 3Y1WxTngTR+jyFI3mJmALQ==
X-CSE-MsgGUID: 6kQe3zDMRGmDpdHKbu9EIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="18916183"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:41:22 -0800
Message-ID: <c890f074-4015-4cb8-84fe-075f952c6151@linux.intel.com>
Date: Wed, 23 Dec 2026 10:41:20 +0800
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
Subject: Re: [PATCH 22/23] perf/x86/intel/uncore: Drop redundant CBOX ops for
 Panther Lake
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-23-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-23-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> Panther Lake lists mtl_uncore_cncu at the beginning of ptl_msr_uncores[],
> whose init callback mtl_uncore_msr_init_box() already enables uncore
> global control through the cNCU box_ctl register (MSR 0x240e).
>
> There is no longer a need to rely on lnl_uncore_msr_ops to write the
> global enable bit from CBOX box 0. Drop the redundant CBOX ops override
> in ptl_uncore_cpu_init().
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snb.c | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/arch/x86/events/intel/uncore_snb.c b/arch/x86/events/intel/uncore_snb.c
> index 15e48b13b568..822497edb141 100644
> --- a/arch/x86/events/intel/uncore_snb.c
> +++ b/arch/x86/events/intel/uncore_snb.c
> @@ -2000,7 +2000,6 @@ static struct intel_uncore_type *ptl_msr_uncores[] = {
>  void ptl_uncore_cpu_init(void)
>  {
>  	mtl_uncore_cbox.num_boxes = 6;
> -	mtl_uncore_cbox.ops = &lnl_uncore_msr_ops;
>  
>  	mtl_uncore_cncu.num_counters = 2;
>  	mtl_uncore_cncu.num_boxes = 2;
