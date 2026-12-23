Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992243;
	b=RrXn93dObHaTKRFGEysqsPyrNre3K9qcSnUAmwogq7mPIbfGnAJHIQRQ/waPZQMOGPxy
	 LZbdUudHVq0TPzBsjLh6ziv8IB4Y+Dqfn6rU35bLJBp/nfn5/Ur7dOJTH5sG7mSXyKBvd
	 D2nENgGImEp38SrV54arGsF6Mna13lLIatQo6OyrE0elaKrovt9rghGdh83JyJ7ouXxWg
	 cK64+S2bL7ud9EqufsbYW4DM80lebYSBlVsUx4ZoXqk5CL/v1t/VmjnMObduiaDzDq2MG
	 agYwJd86lmYejHRCSO/KbPi8QTY6H4WjO0QsX7FqxVwvX3b07G+ELFAuVrvjRIf2kPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992243;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+QzoqSyCNYLf+hbOv7Znd6veDlXt9hcoyPh2JxVrR78=;
	b=KmppLlJiFi1R3TBNxngKL0FzN6rjiRgLsO5yyJDCt5r/agztqcZ2+utu2aVX1XJSq7op
	 HcrOw9uLRFg3CzjV7OrRL6HKYtwP5LgFZySC1bMd/3N4IBi6eTYVgBr2yEaBKEXWQlOwX
	 MV6KWGD6wIw2a8FV9CQzQ3E/bHs1YfTDRTGNi9IKMcY6Q69TQgytehG97y105qpBzdj2L
	 HLW33UwN+OG9S8G9U4WYG4qRvOfiVx1ULddCiP3/ybV1GQUas/KFDyj85K1Z/tbew4AOl
	 vK38b4ron4pbWD7HCcsa8upY9vu1rXfN5zDQhZHT8LMp21/93Dil6T0nzh4gjPnM5Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D3lRjTa+;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5BA606A31A;
	Wed, 23 Dec 2026 02:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D3lRjTa+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797992243; x=1829528243;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=+QzoqSyCNYLf+hbOv7Znd6veDlXt9hcoyPh2JxVrR78=;
  b=D3lRjTa+NhAnxnMH0ZIWINAAhCFwbPLXpfqYaiqTSkas/kDFrILop/IK
   xum905ykbyp72LosdVAEO6i9hHwuQx7UWwCAJvBJajp+onWja0Abq/5h+
   dcTjLRV6LBeWSPdkb/aE4pjfQbuQ8sA0iOTBP2h3nrJQlYNqo9LvGzDpT
   s53JDKevbhwh5Y4wi+UZdcxvXu86l4AqjBDkXC0jrjcNWwfzURRAkFY6X
   A33qe7MC2LS6icBMDxVy1VFd4jTPuvTGQnpNIa3YXnbSUPPaWrWyR/kqz
   iFW2UO2j3jDR0iu0WtcPUjo6IFGWpI8OvPUMVrHwpMZupFmK3AYLhvsnG
   A==;
X-CSE-ConnectionGUID: uIFqvJWGRVGk2ECKM3Cxrw==
X-CSE-MsgGUID: 1XUpRSAwQD+i2hOMl0UokQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6712354"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6712354"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:17:22 -0800
X-CSE-ConnectionGUID: rh5xg9ZITY25I3rFsgiwCQ==
X-CSE-MsgGUID: t/0krurmSIucOpe0f8Oacg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="21128621"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:17:17 -0800
Message-ID: <4c376d41-6475-478a-a4d8-95cb8e6bb63b@linux.intel.com>
Date: Wed, 23 Dec 2026 10:17:13 +0800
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
Subject: Re: [PATCH 19/23] perf/x86/intel/uncore: Fix untyped topology
 allocation size
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-20-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-20-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> In pmu_alloc_topology(), the inner loop allocates each untyped entry with
> kcalloc(type->num_boxes, ...), unnecessarily allocating num_boxes
> instances for a single struct. Switch the allocation to kzalloc().
>
> Fixes: 4d13be8ab5d4 ("perf/x86/intel/uncore: Generalize IIO topology support")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index ce34cc8e5c7a..8d147cb92880 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -3758,8 +3758,7 @@ static int pmu_alloc_topology(struct intel_uncore_type *type, int topology_type)
>  			goto clear;
>  		for (idx = 0; idx < type->num_boxes; idx++) {
>  			topology[die][idx].pmu_idx = -1;
> -			topology[die][idx].untyped = kcalloc(type->num_boxes,
> -							     topology_size[topology_type],
> +			topology[die][idx].untyped = kzalloc(topology_size[topology_type],
>  							     GFP_KERNEL);
>  			if (!topology[die][idx].untyped)
>  				goto clear;
