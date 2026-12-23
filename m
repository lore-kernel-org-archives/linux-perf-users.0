Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991796;
	b=ZethpxCbfrKBZQpj9g86cW5QoLmJsg4UlKCxP3+zazRXXOVcsnnF/DZiCjIhDOkKao3y
	 Hg4+UYsvd8OSY7UFGFvNsQr2asOjeqeiXk0YCGELnc+tlcagobnMRnPanmt6LbaoioAm6
	 nuUBVcf3s4WKdbdnaJF4W0FN5SuUHy+N23vDawpxxfXUJHgkP6fGpnT9/LMoqJLPn/euf
	 kHrgpASzokGkvOh2PcJamjNrGRoXrOlugmr++BP7ckUy5aDOTwhCbN98kruxZ6NVlBVGm
	 ul8ftsqtrxzb9m5UjIqNhJ69aMVj85I/3dqK0gSgMctYtvIAHeEBiwMvZfeFm/JUNTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991796;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qi4o8GDWXP95E9a2sN+VN5VNkqgVeoWPZtDuo7IQo5A=;
	b=EAJc1c258aRHMGsYL0Y8ZGxYqvts8MQJ1nwVJNbKnKSaZ5lei+lhS6bniRb6Min3pjJM
	 +p1kba/ZDmODjUuibJicftCdrOCNJiF4FgjoV+ednm22MXyD6z4BnK6Ex4E4UHByrjgi6
	 7KHuMKG8RSabMpaQnOEuTsn5HZrdKBa8k4QIXLBfaZzMl4581IN7XbUrsQCIKhy4WmXJ4
	 Sz5P+WEfrKgtJbMDb3JdSScv5Tpd77LA3xGyLLhFv3r9hOqMRBkKvalDjVnhIrsAhSplS
	 ULfOFUIhw3QknyOAJguGjFWO+bjy9PNgX+45VVamhEh3075/F8dwUZOt+zI3rVFUncg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="EhGLx8/z";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7416B606A687;
	Wed, 23 Dec 2026 02:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7416B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EhGLx8/z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797991795; x=1829527795;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=qi4o8GDWXP95E9a2sN+VN5VNkqgVeoWPZtDuo7IQo5A=;
  b=EhGLx8/zlSr+IqQ2XhN0DByvGuRb3lyh5r10NDlpc8W6SLvKp68ZHRT6
   wzS1r2Z2JOZipj49kUC9zIruqF/mpba2rpYmBRYdgtBli2NxVaVkWVbVU
   2Jgmp4JHLvY4yCUFjAIMq54uDMKYrkxyGnfKa3oawZcTYkJ3xftcqKPeQ
   XfV4rAq+TsquCJY066mfUwh1CG4vlvUCcrFW6SySfKcuq7udhpexwgcPY
   jKGJ34KrtjbJWqRCVYOebjT/X4c8fFiLkpdCqejki9fBnEqiBDpl1uyiu
   ZFQgjB+hxgxdqhZmLCMc1P0Pw1KPwgHKYoDf0Jwity5EcbjTOyN9nvHVG
   A==;
X-CSE-ConnectionGUID: vTUWdjJRRwqh+bHJ6+WRNw==
X-CSE-MsgGUID: 4uPtKv/wQyCSLAJK/SA5/g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6966412"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6966412"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:09:55 -0800
X-CSE-ConnectionGUID: yhPLLIxaRrG8GI7/Zrx3kA==
X-CSE-MsgGUID: 6HxNl8GzSiCof0KriiaePw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19343471"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:09:52 -0800
Message-ID: <0a0bf9dd-f131-418e-9ff6-4eb8cbf6c480@linux.intel.com>
Date: Wed, 23 Dec 2026 10:09:49 +0800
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
Subject: Re: [PATCH 18/23] perf/x86/intel/uncore: Fix pmu_alloc_topology()
 cleanup
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-19-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-19-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>

On 12/18/2026 10:58 AM, Zide Chen wrote:
> In pmu_alloc_topology(), an allocation failure of topology[die] jumps to
> the cleanup label with topology[die] still NULL, causing an immediate
> NULL pointer dereference when unwinding topology[die][idx].
>
> Check topology[die] is non-NULL before freeing its entries to fix this
> theoretical bug.
>
> Fixes: 4d13be8ab5d4 ("perf/x86/intel/uncore: Generalize IIO topology support")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index bd63d4071c84..ce34cc8e5c7a 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -3771,6 +3771,9 @@ static int pmu_alloc_topology(struct intel_uncore_type *type, int topology_type)
>  	return 0;
>  clear:
>  	for (; die >= 0; die--) {
> +		if (!topology[die])
> +			continue;
> +
>  		for (idx = 0; idx < type->num_boxes; idx++)
>  			kfree(topology[die][idx].untyped);
>  		kfree(topology[die]);
