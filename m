Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797989347;
	b=xLp2baldi9Pqhr3tUmV/8dbvHpQ1LhA/i/zdHLKq/nBIWN1nv/GDV+XomApDdCzP+PB7
	 z8IP6KNs8R0eAn5hsNGADgoyYBR8/Hs2hjh7FR4Tr2nFVixFCMCyqynxVRvuKppPc6QcV
	 x/q4l49NHxx7Z3NaKkIv8CzGwHZFip5FV0UYFnjqiZxUHSHQvRxW7vCDAqN1R9kDjJCfu
	 IMdCLTQwdK6Ocrw4J7JNv6jmrr+IpGuhQSjAB7ykr3spFNsbiqTZJ8u4SMmI9OrcAX1gD
	 YZBxz0RNatuwrk+4EMWJJ0KJYNh1XQAdklqtTdvLDFjtwj4KKKXia4tF0FukJHE3Q2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797989347;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=r2IOz6R7WTwNf9pGeqOcs0gv1XGL7m/xJkxEgTZA+Pg=;
	b=Aj7VIOLfOq5BJQXKnjT9FCMfShKq778iKpOrrFyu+CNHH3Uges7jBG6J44iA0eK/U7Gl
	 cyaNNV3HJMAb5blaOOD7UURDjFl3V6aKIUUS+WGDgFIghQitm2tdRvdr2qWwaeD5Knss8
	 GPtbC+RRuM9vyUk3OcPKoZ2mHqu/NqYCqdpsDe/ds0VV+LpqbBrsuJzfp+goKhQ/UIwd3
	 MsZUDqEhVN3xgK8cCBa9SlaowpBvFauApP85JmpQFLzVeQBgx+J5rOLXqt9yd0IVaDpjc
	 3lcoEpMEezB5DsXk88Ofwmp727RAS+SJG7Cb7F+SrcUC+9ekF6ywUQU82U3CnbFBl+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O2xDIpqF;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD598606A31A;
	Wed, 23 Dec 2026 01:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD598606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O2xDIpqF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797989347; x=1829525347;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=r2IOz6R7WTwNf9pGeqOcs0gv1XGL7m/xJkxEgTZA+Pg=;
  b=O2xDIpqFcQjWpWplpaKzs5Kg/q6fMDg7FWCoHcRLRv4zTtv81QRcq0ag
   zKo/foCYBUtCL3ERCTW1rJC4fTFNMEYZPBJ54ARErmEnLFzROEzunxito
   9IrDrzrvge3/XssrDZQznS75ff4AzdkUMmyFVRyZBBDqMza7RYmlyvWnn
   hJ939/B9iy2FSkxAOYfVlodqoYxqg0QpipZSEZy/XxXQB2njaVfMgaIGY
   KIbg3yVkxydZ8w3UxppO8oSk56GtZj3fILmpqq0Dgjq13z+C3Me4O9K2W
   PCte6YLlYUKUkar0THjfYk8NzmuJ4Ch2TeymrjALwAYF25xMREQjinrvY
   w==;
X-CSE-ConnectionGUID: Lk6br4sqQ3+yVOoPTZ/bXg==
X-CSE-MsgGUID: O4Ew7Q6tR7ymPti9p/AFVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7143092"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7143092"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:29:06 -0800
X-CSE-ConnectionGUID: Y7gkHqaGStag9ck3wS2xbw==
X-CSE-MsgGUID: vieZtelRTRSM+b2MfDQMLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="16013337"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 17:29:03 -0800
Message-ID: <ad5270f5-f3fe-46d9-8858-fbf0dc129ac5@linux.intel.com>
Date: Wed, 23 Dec 2026 09:29:01 +0800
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
Subject: Re: [PATCH 12/23] perf/x86/intel/uncore: Fix uncore_type_max_boxes()
 calculation
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-13-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-13-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> On SPR, GNR, and DMR, uncore_type_max_boxes() sets the number of
> free-running boxes to the highest discovered unit ID plus one.
>
> However, it has two bugs:
> - If type->boxes is NULL, rb_first() causes a NULL pointer dereference.
> - If type->boxes is empty, returning max + 1 creates a phantom box.
>
> Bail out when there is no unit tree, and track num_boxes as unit->id + 1
> while scanning so an empty tree naturally returns 0.
>
> Fixes: b1d9ea2e1ca4 ("perf/x86/uncore: Apply the unit control RB tree to MSR uncore units")
> Fixes: 0378c93a92e2 ("perf/x86/intel/uncore: Support IIO free-running counters on Sapphire Rapids server")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 06e329891d31..db574e1304a3 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -6183,10 +6183,10 @@ static int uncore_type_max_boxes(struct intel_uncore_type **types,
>  	struct intel_uncore_discovery_unit *unit;
>  	struct intel_uncore_type *type;
>  	struct rb_node *node;
> -	int max = 0;
> +	int num_boxes = 0;
>  
>  	type = uncore_find_type_by_id(types, type_id);
> -	if (!type)
> +	if (!type || !type->boxes)
>  		return 0;
>  
>  	for (node = rb_first(type->boxes); node; node = rb_next(node)) {
> @@ -6196,10 +6196,11 @@ static int uncore_type_max_boxes(struct intel_uncore_type **types,
>  		 * on DMR IMH2, the unit id starts from 0x8000,
>  		 * and we don't need to count it.
>  		 */
> -		if ((unit->id > max) && (unit->id < 0x8000))
> -			max = unit->id;
> +		if (unit->id < 0x8000)
> +			num_boxes = max_t(int, num_boxes, unit->id + 1);
>  	}
> -	return max + 1;
> +
> +	return num_boxes;
>  }
>  
>  #define SPR_MSR_UNC_CBO_CONFIG		0x2FFE
