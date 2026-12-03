Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289762;
	b=Iemv7b8VvFY8kpVF5oz9obI9j8DZ8T+6MUWa3b/HWa2+QgHXoq51HXtIKb6dvlfCDeQH
	 H0ucGgXOZo5hVXW8xNlN8uN9CxhZRDCaHrc9fsPNe7bXlYBH7qxscG2HegeDx7yVz9xKM
	 ADKhqD8+dIFKXB6NzbeDhWXab71ZCcsfaPcKLfOXn+MHa1FKj6pXvCi9RpQXZyCisHrGs
	 cJbre/XAh0v0/VLK9yvoO06h6cFcCMj66y+4QimSAQxgIiZ+go9Yf4vkoghFCkPho2W6K
	 3weNYNk0MCTV2HVvrW1Tr5V0zPNGeUW+R6t440u75yDnwt3U8X5IiUpX90J/3dOZ3Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289762;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RkCK49s6+i6lAxYKFGpWEvCw38JCjcdXAzstllCn0x4=;
	b=fiqgeiH/u8olyHVvtn1V03l9vxk18J6IOjjpevP242kOGQPNQnkDM3VSWpVdU3EtRXm+
	 hdHFEh/teapm7+FA74tw2IdjhYxMD3/UM5R6qrkS4DLJZDyNKRoQlY02axLw5qySSEN+2
	 YIYipwTH9FtAqvLTsdc9LVZ+v7wpCcfGZC3udWbYJFRJn3noj6ll3pyyuh2S8NVaMf/vU
	 tgNUQ+AoVv+hJW2XrI4XIlPv7TUKjZtXOlIs4tZg0/E/ydLLrFwPtu6fNidxwZ/MvI00f
	 elSFnRuOT16/4UxN4jFmix45akfcdOg7xGZqmaCMNnsO1LEZs3s4HngbOb7KMeJRgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iDd1w8Tt;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02D2606A322;
	Thu,  3 Dec 2026 09:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02D2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iDd1w8Tt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796289762; x=1827825762;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=RkCK49s6+i6lAxYKFGpWEvCw38JCjcdXAzstllCn0x4=;
  b=iDd1w8Tt/Oq0AfcJRuGRRGHOWaGRCmOcXopsJGvEPeEYxQh5MBhdsVDZ
   JVnEL4nX0oSoBOgirNWgJ+7n/ThOt1fvDspPTuQXHbLWGecrFaPCU4B6S
   LeA/gRKj3m892lgCEBGLWLKuyXGfYERpdsOELFDW4a1QEqmI/Qv3q4b0H
   8OXCItocYVRIE+k8tczSJRoykGxBwmYKFk4GAPoKmac+nlxAoLkiSw4jQ
   JRkMmhXdsY+XMkQWkDCLSaKVmjEnb71wScKWZOUbA2qVenLd3VdxfFVL1
   JniWd8btUC7+kVhIg/bR0qV+Cx1ov3ys6+HoHyTZgtPTHHmoAcPFSIqRu
   w==;
X-CSE-ConnectionGUID: BnRlHBF2ShujJYDuzm5qZg==
X-CSE-MsgGUID: 3F7mLcj7QgabQCBxpTB9RA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5178667"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5178667"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:22:29 -0800
X-CSE-ConnectionGUID: s9nGYkmxRXGyQiJXLdyaEg==
X-CSE-MsgGUID: q5uNcG8cQIePSpnA8tuxhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13696461"
Received: from dapengmi-mobl1.ccr.corp.intel.com (HELO [10.124.241.239]) ([10.124.241.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:22:25 -0800
Message-ID: <62a74e24-153b-492d-b3bf-5b5500092085@linux.intel.com>
Date: Thu, 3 Dec 2026 17:22:22 +0800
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
Subject: Re: [PATCH 1/2] perf/core: Avoid NULL dereference in mux interval
 store
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Andi Kleen <ak@linux.intel.com>, Eranian Stephane <eranian@google.com>
Cc: linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 Dapeng Mi <dapeng1.mi@intel.com>, Zide Chen <zide.chen@intel.com>,
 Falcon Thomas <thomas.falcon@intel.com>, Xudong Hao <xudong.hao@intel.com>,
 Hanxiang Xu <xuhx@hust.edu.cn>
References: <20261102005905.2017784-1-dapeng1.mi@linux.intel.com>
Content-Language: en-US
From: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
In-Reply-To: <20261102005905.2017784-1-dapeng1.mi@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Peter,

Not sure if you have bandwidth review these 2 small patches? They fix two
issues on perf_pmu_register()/perf_pmu_free(). Thanks.


On 11/2/2026 8:59 AM, Dapeng Mi wrote:
> perf_pmu_register() currently exposes the PMU device and its attributes
> before the per-CPU perf_cpu_pmu_context (cpc) has been allocated and
> initialized. That allows a race where user space writes
> perf_event_mux_interval_ms before cpc is ready, and
> perf_event_mux_interval_ms_store() dereferences it unconditionally.
>
> Fix this by allocating and initializing the per-CPU PMU context before
> making the PMU attribute visible, and add a NULL check in
> perf_event_mux_interval_ms_store() to avoid dereferencing a missing cpc.
>
> Reported-by: Hanxiang Xu <xuhx@hust.edu.cn>
> Closes: https://lore.kernel.org/all/de936c3.1476b.1a162c34cec.Coremail.xuhx@hust.edu.cn/
> Fixes: 62b856397927 ("perf: Add sysfs entry to adjust multiplexing interval per PMU")
> Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
> ---
>  kernel/events/core.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
>
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 7cdd02dba4f1..e088c31534bc 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -12831,6 +12831,9 @@ perf_event_mux_interval_ms_store(struct device *dev,
>  	if (timer == pmu->hrtimer_interval_ms)
>  		return count;
>  
> +	if (!pmu->cpu_pmu_context)
> +		return -ENODEV;
> +
>  	mutex_lock(&mux_interval_mutex);
>  	pmu->hrtimer_interval_ms = timer;
>  
> @@ -13062,12 +13065,6 @@ int perf_pmu_register(struct pmu *_pmu, const char *name, int type)
>  	pmu->type = pmu_type.id;
>  	atomic_set(&pmu->exclusive_cnt, 0);
>  
> -	if (pmu_bus_running && !pmu->dev) {
> -		int ret = pmu_dev_alloc(pmu);
> -		if (ret)
> -			return ret;
> -	}
> -
>  	pmu->cpu_pmu_context = alloc_percpu(struct perf_cpu_pmu_context *);
>  	if (!pmu->cpu_pmu_context)
>  		return -ENOMEM;
> @@ -13086,6 +13083,12 @@ int perf_pmu_register(struct pmu *_pmu, const char *name, int type)
>  		__perf_mux_hrtimer_init(cpc, cpu);
>  	}
>  
> +	if (pmu_bus_running && !pmu->dev) {
> +		int ret = pmu_dev_alloc(pmu);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	if (!pmu->start_txn) {
>  		if (pmu->pmu_enable) {
>  			/*
