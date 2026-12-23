Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991430;
	b=PEJZvGw9zq1jCJwR2uYWEEaGrPFyvfFPJJgXb4tCe01ML0yRnl/zvwwCZiXMaxXqd781
	 YGjNebhaj2R8znnNKoquRsXvOoPhd/rluozkCfnZaa5SKIwTh3KiwaCbqgKUCmA3FwykN
	 t2IDaL/saNxHsovBOUcRkfXsg0xtgwxegeOC5TKIF3nJavmNwaNU1vLjUBO992ZjLU3L2
	 CaHSgMRxAY48GpidR/BPAV2BFYr8FwoVBnJ6nhejg1nz1AqReICTHIixrpm/NzSborclX
	 NhuIUSOOwtxeSvqroT3NGtCpkY43c5XxColZoxaZSfR3CVJILNKlMM6UOYS7lcvF+cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991430;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BYIqri0uau0zySzA3msRCqlR3EFvge51K8S++GV/a+g=;
	b=HlTFSb7gipXDvAOkgMvFjzNTJvOc/UNoqhtjwrT17xYW/q7JaQLtGo/68dhZinKcOxfu
	 wJVbv/cr47x8FVV6db9OsIU+/+RXRQ/WOKaeVunRuUudOGTGRojaqFXlB6Wd2xa18bG24
	 ihssvpRoaKT10efcOhYMA9n6vT5oeBPBu5uoaHRQXAGLdCOBeOb+eMmk0o0sRYLiwOC33
	 /UNvyMonHtdtWJHk2l+9AlOae19sRFSrSDBcGiEPRCyd3EnwmpK47OTIBjDH8puiqF8AN
	 UQo9l0vx9SbrupRJ43GgkMU1nS5lnbg/UCY56KcnVqDqV664KeXTa2bCERq59u4MAKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PP4yDK8W;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA35F606A68E;
	Wed, 23 Dec 2026 02:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA35F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PP4yDK8W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797991430; x=1829527430;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=BYIqri0uau0zySzA3msRCqlR3EFvge51K8S++GV/a+g=;
  b=PP4yDK8WjOla7qQgzfi5vu/j+gCpluOlssgQzl8TPgQmTa3ms5jFdvMj
   rI3OyO7g26aXH/TFO6yFmhA6OuOGixeKH27aS4BKkuvA+sHytrayMAMSK
   wx2MuMHR59zVx9+n4C5oKivZRTDtShcwE9GzgWPY7ZZT3+DuBasJSsrTA
   3hkG2YyV2pH/9RySwEW6pXU3iBwEpsEFMfUG+H/N9jUoPs7/6xs3h81ps
   cH786M2q/0z6TeB62ih2ysA/R2Ym+oPf1Q3N3FDWsDqg2fjRj1le9OAPG
   f9JGxDSzS/Q4l/JmJq+oh6SNpPGioNcC8gHNALgU1P6PBb105GqYm/S5y
   Q==;
X-CSE-ConnectionGUID: 7Xni7S+UThSe1OELi5JUvA==
X-CSE-MsgGUID: cGvA3vIAQgWleb+dEQ90TA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6965727"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6965727"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:03:49 -0800
X-CSE-ConnectionGUID: tu43by0YTsqBzUKDgPsAgA==
X-CSE-MsgGUID: y79lLC6MQlGBAlSunX57fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19342380"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:03:46 -0800
Message-ID: <2b22a4be-3510-45f7-9704-0fea8515ba5e@linux.intel.com>
Date: Wed, 23 Dec 2026 10:03:43 +0800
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
Subject: Re: [PATCH 17/23] perf/x86/intel/uncore: Hide unpopulated IIO
 topology attributes
To: Zide Chen <zide.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: Chun-Tse Shao <ctshao@google.com>, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org
References: <20261218025839.6536-1-zide.chen@intel.com>
 <20261218025839.6536-18-zide.chen@intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261218025839.6536-18-zide.chen@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>


On 12/18/2026 10:58 AM, Zide Chen wrote:
> In pmu_iio_mapping_visible(), if an IIO stack or die is unpopulated,
> pmu_topology() should return NULL. However:
>
> 1. The visibility check evaluates to attr->mode when pmut is NULL,
>    exposing die* files for unpopulated stacks with bogus 0000:00 PCI
>    mappings.
>
> 2. Zero-initialized topology entries leave pmu_idx == 0, falsely
>    matching uncore_iio_0 on skipped offline dies and exposing die*
>    files reporting 0000:00.
>
> Initialize pmu_idx to -1 in pmu_alloc_topology() so unpopulated entries
> return NULL from pmu_topology(), and hide the attribute when pmut is
> NULL or points to an invalid bus.
>
> Fixes: 4d13be8ab5d4 ("perf/x86/intel/uncore: Generalize IIO topology support")
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> ---
>  arch/x86/events/intel/uncore_snbep.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/arch/x86/events/intel/uncore_snbep.c b/arch/x86/events/intel/uncore_snbep.c
> index 2096c30ede23..bd63d4071c84 100644
> --- a/arch/x86/events/intel/uncore_snbep.c
> +++ b/arch/x86/events/intel/uncore_snbep.c
> @@ -3691,7 +3691,10 @@ pmu_iio_mapping_visible(struct kobject *kobj, struct attribute *attr,
>  	struct intel_uncore_pmu *pmu = dev_to_uncore_pmu(kobj_to_dev(kobj));
>  	struct intel_uncore_topology *pmut = pmu_topology(pmu, die);
>  
> -	return (pmut && !pmut->iio->pci_bus_no && pmu->pmu_idx != zero_bus_pmu) ? 0 : attr->mode;
> +	if (!pmut || (!pmut->iio->pci_bus_no && pmu->pmu_idx != zero_bus_pmu))
> +		return 0;
> +
> +	return attr->mode;
>  }
>  
>  static umode_t
> @@ -3754,6 +3757,7 @@ static int pmu_alloc_topology(struct intel_uncore_type *type, int topology_type)
>  		if (!topology[die])
>  			goto clear;
>  		for (idx = 0; idx < type->num_boxes; idx++) {
> +			topology[die][idx].pmu_idx = -1;
>  			topology[die][idx].untyped = kcalloc(type->num_boxes,
>  							     topology_size[topology_type],
>  							     GFP_KERNEL);
