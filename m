Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050281;
	b=ZsaB154eA8WednAN6Q2hpYkUL2BPCpPlH2kduPomglOBNYVBxdTh3tF2esn43+Hz6FO4
	 8G/jmSKRQQWKVzyj+eKslEp/kThrVN7nMS6WarkEe/rufESrmgXMXoiX4CP+YbFJfB9BU
	 I9fJg9MBKHW/HSyYYevirnATBzO29n8g1C5DxwA1NUyOfrswnss9ZX14mlNab2f2E473V
	 Jlx5xDE/NeS9NLPUEIqnD6HNvScgEeKMZRsPjXgiw7FsrvNtNI5MpNGIFuqsx6NFFXL+a
	 ofZ6zFZa+oHUqXxhAUrLvvU9yrhMvntS+OR1oRG0cLX7oSqQowJbELU+MjVn10puY3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0q+2zGF3ZaDNNdS/5R2ywECjPvw4WCLjHyOA39Rbq88=;
	b=0n/0RMbhaPrtl/NNqKAp9lnHQ+LHbMtiEL3lsEBZisbJxjSU2nnPZ1wQ2Q29MwdLwtXC
	 nwrc5JSAPmtJQa0k7czegqVLUQpv60FlNcgnrJ9hRBSeu8Qxhp/lqOQNTPFR9SSfpE8yl
	 YkWvcMILEHLhh3dXRr2jIGbUubTwvPHXOw9+FYvb11kXu42pOHCduYnwV0D2mIRPUmIim
	 iawgeSAnr4NN3PQTkDSVPZwwaHMlMkkX2KvhmbjazGpo2tuTdDRZ+qqbzgNvg8xMVm6+s
	 MIfD+yYZFNMQ/GiMJYp3kr7WvBJNCfzMTzFllzj2L2czeOXnca9hbzhQ0iIJvhgkmeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Z5/Up0Lu";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D921606A329
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 14:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D921606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z5/Up0Lu
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a358881793so5609659f8f.0
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 06:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796050279; x=1796655079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0q+2zGF3ZaDNNdS/5R2ywECjPvw4WCLjHyOA39Rbq88=;
        b=Z5/Up0LuKjNweVArxkYkAjzJPqBLZXwu3n5SB3yrp0kwcg+jF9CL6Kfw+MF6NY60jl
         DO7oZxFHJKyEUMy4TLz/hrHOJAE6ydOveJXklfhzxTLTiBDWePDYbAgygV1PlJ7+5n/B
         AtvX3wQfAu14DwdPIAxffY9vfm4W1L5jeSXSuNVsA17iP0ujv54ygCZEGVJdYCeRyYY/
         HqYyFioHKvwCOg3YiIJNy8KiXkPguVduKvuqeGWl+kfOQErAu24jJOS7nu7GILRPSqp8
         DI5E57UHCv/73HMozmDovZwirp5DHGW7LlIras0MT79WyAOt7Fb1Q7mL1zkBevcZYAC8
         SRSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050279; x=1796655079;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0q+2zGF3ZaDNNdS/5R2ywECjPvw4WCLjHyOA39Rbq88=;
        b=EA6rhXC3n2gvUydZVfel++48AwesXSij8F56Ff5/PKL6Jz1bDgZBdCZxgfCdaOHsQ6
         GjxiIpZbiA/cx2FtmjeNjsgkskZTpxJVvUCY6loiXOMxBOykGmq2mGSWDRsYYx+mSu2f
         v/XkG8+wbBAnsUXwsvfUfYz54fd7Eoou8RgaQhUmsYu0bdjBJ6vyJTYku2OcDOQVvTRq
         nsxQLbUx/VRpEQznBS8mUk7XnfwteQxDBsrsage/IcOms1/hifYkmox2N1ODGbCZwpAr
         shRtV6SiHMEC5ZJiWUKAV/bKdlXJeXegcdcTCoIBFMHCxUGPBw199cXX605juONhj23Y
         kLAQ==
X-Forwarded-Encrypted: i=1; AL+hErHNYpsha2CGuGLurXBtjqLkhXRlXH9pLj9U224aRoy8brB0HpDbyTFZIQZ1fe4FrVfQxq/Ez25Se9rFdEJBnvJc@vger.kernel.org
X-Gm-Message-State: APuU4Z8a9bBQyH263UJeDrsgBU+m6OrJjEMeljk53Isum/TLRvSy3ivV
	n1mqzsibs4dyCvjUvZSyZBqLXu1hq7lGiy8lA87y3jAPLIp3Nft+AYPGVsu5EfHOTeI=
X-Gm-Gg: AZFdTZdY0Bj8V9JbkXdU/C44msiPKHSkKPm56mN4uWtwe9+8Sz62/U4MDohx9dEX4Lk
	WkZHXdJ3FgLiIOhlDsQtvwuVgxRTxyq/AzvPr+iy+4/4EoCH6K5aAdzEeOJH/jSrM3UaITD2Hfc
	76+KXObhTQApa3b4A5ZFOj7o4HRwgLTqrfM8gvi1/gNKgoIuaOqYYfyOvmrxcvBVW4Q6niami79
	WsMaaQS4GMsUgMzUFxXcRFpo9fkinjJLOU4uUS9cz+Gu/P1FnBuw6hZgQ61Y93wEXG5zX9Go+VB
	cZEYyHqLqgL9zCUk5Oh8JIkyUxxpy0/HuV1yHPfF5eic78zmmq9zsOzQB2JubXEovg5ap7IUivu
	iPbjQhLepItlTCzanvpAvC2pDLUq32GUM8zL0G/MU4fqSRurX4Wm+zSVYKOO3XbDT54Fcm6EyuU
	GhJpUts80EpcscBT0uue5yeZx9BJvXt3OEFuVVFBGbxRmviCd7HRJ6rso4z6os/MBr1IcXYNMua
	HLYF9RPH/ye0NCrq7A4wCkECFuIrKANkPLxmAx+cIVbTZabTAQbfLveISP8VyOd9ZoSNgJxVkit
	3ijXOPhZgb4/ohiRUQWnMDF4078c2r/HgA==
X-Received: by 2002:a05:6000:1848:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4c8802e4669mr2248847f8f.33.1796050279505;
        Mon, 30 Nov 2026 06:51:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm62144669f8f.22.2026.11.30.06.51.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 06:51:18 -0800 (PST)
Message-ID: <3dffa952-9430-4947-b2b9-9a826f1cc938@linaro.org>
Date: Mon, 30 Nov 2026 14:51:17 +0000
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
Subject: Re: [PATCH v2 2/2] perf: arm_spe: Validate the data source filter
 per-bit
To: Ping Li <leeonion.muyu@gmail.com>, Leo Yan <leo.yan@arm.com>
Cc: robh@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 will@kernel.org, mark.rutland@arm.com
References: <20261130061331.90095-1-leeonion.muyu@gmail.com>
 <20261130061331.90095-3-leeonion.muyu@gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261130061331.90095-3-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 30/11/2026 06:13, Ping Li wrote:
> The data source filter (config4) is only checked for the presence of
> the FDS feature and never validated per-bit, so a config asking to
> filter on data sources the hardware does not support is accepted.
> 
> PMSDSFR_EL1 is an inclusion mask which the driver exposes inverted:
> a set config4 bit requests that a data source is excluded, a cleared
> bit requests that it is included. Unsupported filter bits are RAZ/WI
> (Arm ARM DDI 0487 M.b, D24.7.10), so they are stuck at 0: exclusion
> requests are always honoured, but requests to include an unsupported
> data source are silently dropped while the filter is active.

I'm not sure changing this this really fixes anything though? Now you're 
going to start rejecting events based on peoples existing filters, and 
if a filter bit isn't implemented, surely that must be because that data 
source value is never used on that CPU, so nobody would see any 
unexpected behavior anyway?

If a CPU emitted a data source whose filter bit was RAZ/WI, enabling
data source filtering would always discard that source, with no way
to include it. There can't be real hardware with that limitation can 
there? I'm certain that the RAZ/WI part of the ARM exists because of 
data source that the CPU never emits, not because filtering them is 
unsupported.

Say a user was doing something simple like excluding data source 3, 
they'd do filter == (1 << 3), which now gets rejected after inverting it 
because all the other bits are set, some of which are "unsupported".

Publishing the supported data filter mask as a cap _might_ be useful, 
although nobody has ever asked for it. But this change looks like it's 
just "technically more correct" but not actually useful.

> 
> Probe the supported filter bits of PMSDSFR_EL1 when FDS is
> implemented and reject configs which ask to include an unsupported
> data source. Group the check with the FDS presence check so that
> config4 is only validated when the filter is in use. Keep a full
> mask when the feature is not implemented so that the field cannot
> be misread as 'all bits supported'.
> 
> Fixes: e6a27290d800 ("perf: arm_spe: Add support for filtering on data source")
> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
> ---
>   drivers/perf/arm_spe_pmu.c | 24 +++++++++++++++++++++---
>   1 file changed, 21 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
> index 0b1a088bb7c7..a0d0caf75145 100644
> --- a/drivers/perf/arm_spe_pmu.c
> +++ b/drivers/perf/arm_spe_pmu.c
> @@ -93,6 +93,7 @@ struct arm_spe_pmu {
>   
>   	u64					pmsevfr_res0;
>   	u64					pmsnevfr_res0;
> +	u64					pmsdsfr_res0;
>   	u16					max_record_sz;
>   	u16					align;
>   	struct perf_output_handle __percpu	*handle;
> @@ -822,9 +823,19 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
>   	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
>   		return -EOPNOTSUPP;
>   
> -	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
> -	    !(spe_pmu->features & SPE_PMU_FEAT_FDS))
> -		return -EOPNOTSUPP;
> +	/*
> +	 * The data source filter is exposed inverted, so validate the
> +	 * value written to PMSDSFR_EL1 (~config4) rather than config4
> +	 * itself.
> +	 */
> +	reg = arm_spe_event_to_pmsdsfr(event);
> +	if (reg != U64_MAX) {
> +		if (!(spe_pmu->features & SPE_PMU_FEAT_FDS))
> +			return -EOPNOTSUPP;
> +
> +		if (reg & spe_pmu->pmsdsfr_res0)
> +			return -EOPNOTSUPP;
> +	}
>   
>   	if (attr->exclude_idle)
>   		return -EOPNOTSUPP;
> @@ -1236,6 +1247,13 @@ static void __arm_spe_pmu_dev_probe(void *info)
>   		spe_pmu->pmsnevfr_res0 = U64_MAX;
>   	}
>   
> +	if (spe_pmu->features & SPE_PMU_FEAT_FDS) {
> +		write_sysreg_s(U64_MAX, SYS_PMSDSFR_EL1);
> +		spe_pmu->pmsdsfr_res0 = ~read_sysreg_s(SYS_PMSDSFR_EL1);
> +	} else {
> +		spe_pmu->pmsdsfr_res0 = U64_MAX;
> +	}
> +
>   	dev_info(dev,
>   		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
>   		 spe_pmu->pmsver - 1, cpumask_pr_args(&spe_pmu->supported_cpus),

