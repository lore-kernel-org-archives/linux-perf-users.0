Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008618;
	b=4BhwnA1SIYht03IlUd+21hQcpYhcWpPrgqOLh3DnECvd4Sh12A20GoMomRxosuEQf/NM
	 a+FXw7o3yyrF3L4IxrSovD/TMaxzBE1+5nERwSCBZNiwvuqn8iDDCks3to/Sgp5tIDQSS
	 peCz9LQ9TPs9JkYBEf+9JXCQDzswb3/gy7k0csqhi6b8i5lCH953D3RRRWHR+Y5xLLP22
	 tZI2mCzN4sZQUlcsAzKjhKHTtWCtI7/RmoBhmZ3WzQRnivN9LnHkNKyU42tYNwmEalu21
	 Jqx0cQxYRAruDP3l7ZPKgrk0yYW2S39FsV7E/zK6Ibbcxi4LBGZQ2Z75deyisziibVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008618;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=v7Pr4SriZ2HC1EuZRFhSp4xPIvr0z4bhmOEXF6etdT4=;
	b=eNsQkFtVK8WVOaLPqbC2407n9cfx36j2u6gVRv84coJ0KdHrPFE91CxJtkcC6SEeizk1
	 +bYKGVczMmPPVQCV+MME+VYYwTe33VefNwWFOJtBNr5HNugIa7GmiUh6+aB15VGWIeio9
	 Dj49niygz0infkjlEPjCKuQnniwT7VlTyZlE7KXtauz6yxajHb6G9wmy5lfUBhZaq6W5L
	 LGnGZe/8b4GZGO13tudmpbmYrdkRCa++VgLQGKMS1l8DpmiKRgniNFZCwNxxHepjiLdzQ
	 4jQEhvDt0QtPaXxjLipzWySQNglFb2bnrsGd97+K7xX+3KtUz1gSSGedrxfB00+hV6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LPx4U9P5;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3DD4606A31A;
	Fri, 11 Dec 2026 17:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DD4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LPx4U9P5
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4240E1476;
	Fri, 11 Dec 2026 09:03:34 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8F1823F7B4;
	Fri, 11 Dec 2026 09:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797008616; bh=TMUBHooQeEBZvgiCRSodYf5YkMWcaInnQaepGnv4L2A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=LPx4U9P50SuzCkkV6dazASuXXAUu78uRjdxVMdBT9jpoXmHJttUexzKc93PzRtH5A
	 Y5CXmLO4Ggn8lNH1d1EXiM0Dxq5scTuYH1dGExG0MLNaOrLL0+IpnHgxyVJMrHEiFy
	 GaA0r7eYimiLREI38j0CZK0gjfXb9bxcbZs0F9bE=
Date: Fri, 11 Dec 2026 17:03:34 +0000
From: Leo Yan <leo.yan@arm.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>
Cc: will@kernel.org, mark.rutland@arm.com, guozh23@xiaopeng.com,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] perf: arm-ccn: validate the comparison mask index of a
 watchpoint
Message-ID: <20261211170334.GD7232@e132581.arm.com>
References: <20261211101653.1859825-1-zhugl3@xiaopeng.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211101653.1859825-1-zhugl3@xiaopeng.com>

On Fri, Dec 11, 2026 at 06:16:53PM +0800, Guanglei Zhu wrote:

> cmp_mask[] holds one entry per event counter plus the four predefined
> masks, and the field is four bits wide, so a value of 12 or more makes the
> watchpoint read the two masks from outside of the array.  The masks are
> then programmed into the watchpoint, and their contents are whatever
> follows in the allocation.
> 
> Check the index when the event is initialized, next to the other
> validation of the event configuration.

I would add a Fixed tag:

Fixes: a33b0daab73a ("bus: ARM CCN PMU driver")

> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>

> @@ -743,6 +743,15 @@ static int arm_ccn_pmu_event_init(struct perf_event *event)
>  	type = CCN_CONFIG_TYPE(event->attr.config);
>  	event_id = CCN_CONFIG_EVENT(event->attr.config);
>  
> +	/* A watchpoint event names one of the comparison masks of the DT */
> +	if (event_id == CCN_EVENT_WATCHPOINT &&
> +	    CCN_CONFIG_MASK(event->attr.config) >=
> +	    CCN_NUM_PMU_EVENT_COUNTERS + CCN_NUM_PREDEFINED_MASKS) {

Maybe it is good to check ARRAY_SIZE(ccn->dt.cmp_mask):

        if (event_id == CCN_EVENT_WATCHPOINT &&
            CCN_CONFIG_MASK(event->attr.config) >= ARRAY_SIZE(ccn->dt.cmp_mask)) {

> +		dev_dbg(ccn->dev, "Invalid mask index %d!\n",
> +			(int)CCN_CONFIG_MASK(event->attr.config));

How about:
                dev_dbg(ccn->dev, "Invalid cmp mask index %llu\n",
                        CCN_CONFIG_MASK(event->attr.config));

Thanks,
Leo

> +		return -EINVAL;
> +	}
> +
>  	/* Validate node/xp vs topology */
>  	switch (type) {
>  	case CCN_TYPE_MN:
> -- 
> 2.50.1
> 
> 
