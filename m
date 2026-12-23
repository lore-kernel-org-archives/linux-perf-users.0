Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025078;
	b=SCpesGsKBYssBqvU8HwJiXwJ5ep0CKSWf799XwC+FMHlc1kbtipCpMW9DqO8F3nAIGxb
	 r4xGTHvCaXBj2V/0HD1MkZsI2hjQkZflxqxr7p6TKKvJYx90oJDnARjsUvFrNIrXmkrKS
	 o+N0qdurMuNXWrcYKQwbcWu3G7oBCcA9cbRmeHzmy3lh26qmcZ7w53q/RqUDI2XKXrUhh
	 thnbVUeSX5emICZ34joPXlNwn+uxEuFMRgSiO8jThC0oW/lh1zu9g1IcG+GzvZPTJSnf4
	 pG7SRnPZPgtPxymJ45bz6Dq6A+2bT4GFioxk8+W3G20WR8iBonEgnST/Mtgp1OTpqpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025078;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=YCJda5ZaOJ9k4aWJQKgc64/JjtDXG9nzPV+PNvh34Qc=;
	b=2QPLboExU+nXC7vpoPhdiDmu7mWwawAbNSjNhT5e7sTjMx3w1Jti7JUeLvgLjK4MURd4
	 70d49lTI99VX1/HARHukGZV1gvpmHiROdZMGlw/spM08OnbJC8R3ZsEiEpBtLaf7VabSS
	 7ywcJWIBiyWE0mNtUqefPfTKLTQwlKPsh/XOFkvHnv44tf6bnEXfehOjxDXbcmfu6R3Kv
	 ROxx/yP74msmYZA/YOGgY+TP5N3z8/1Grye+6zG9L0MwnpWDF1fx9vy4rpUPccVGoOS2/
	 EXDQY6pddBOHmGmsmdZWoj3bNUJKzR0B4yRaTWTqUcocQAaIqfnV6De3e2ToGhIJQmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Nucd8na7;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D0A1606A31A;
	Wed, 23 Dec 2026 11:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D0A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Nucd8na7
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C1908152B;
	Wed, 23 Dec 2026 03:24:34 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0A30B3F85F;
	Wed, 23 Dec 2026 03:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798025077; bh=LsYX94aKuqSex2c62KHuWrICHt4o3sGeOeG1N8mHRZo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Nucd8na7KEsf7BggyIcnt+WCsBTHNQkmU9e0/vFvwpGwaCT72TaScZq1kby8cKUMC
	 KcrzsCsnb5xbF2aD9EAGo5/+9mlR4Hky2Ddz0ADddiyeBB/RfC6rLCr+mFaB4Gi5uN
	 TuqsSqmDRJGpKiiANUdF2XltvbcbuzUBz7LITDlA=
Date: Wed, 23 Dec 2026 11:24:34 +0000
From: Leo Yan <leo.yan@arm.com>
To: Liu Chao <liuc63@xiaopeng.com>
Cc: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] perf: arm-cmn: bound the DTM offset of a watchpoint
Message-ID: <20261223112434.GV7232@e132581.arm.com>
References: <20261219084644.1667953-1-liuc63@xiaopeng.com>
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
In-Reply-To: <20261219084644.1667953-1-liuc63@xiaopeng.com>

On Sat, Dec 19, 2026 at 04:46:44PM +0800, Liu Chao wrote:

> @@ -2006,8 +2007,12 @@ static int arm_cmn_event_init(struct perf_event *event)
>  		if (eventid != CMN_WP_UP && eventid != CMN_WP_DOWN)
>  			return -EINVAL;
>  		/* ...but the DTM may depend on which port we're watching */
> -		if (cmn->multi_dtm)
> +		if (cmn->multi_dtm) {
>  			hw->dtm_offset = CMN_EVENT_WP_DEV_SEL(event) / 2;
> +			/* An XP carries at most three DTMs */
> +			if (hw->dtm_offset > 2)
> +				return -EINVAL;

Is this check necessary?

I think the check against dn->dtm_count below should be sufficient.
It would also avoid hardcoding the maximum number of DTMs per XP.

> +		}

>  		hw->wp_idx = arm_cmn_alloc_wp_idx();
>  		if (!hw->wp_idx)
>  			return -ENOMEM;
> @@ -2035,6 +2040,10 @@ static int arm_cmn_event_init(struct perf_event *event)
>  			hw->dn++;
>  			continue;
>  		}
> +		if (CMN_EVENT_TYPE(event) == CMN_TYPE_WP &&
> +		    hw->dtm_offset >= dn->dtm_count)
> +			return -EINVAL;
> +
>  		hw->num_dns++;
>  		if (dn->dtc < 0)
>  			memset(hw->dtc_idx, 0, cmn->num_dtcs);
> @@ -2668,6 +2677,8 @@ static int arm_cmn_discover(struct arm_cmn *cmn, unsigned int rgn_offset)
>  		if (cmn->multi_dtm && (xp_ports > 0xf))
>  			arm_cmn_init_dtm(dtm++, xp, 2);
>  
> +		xp->dtm_count = dtm - cmn->dtms - xp->dtm;

I find the following expression slightly clearer:

    xp->dtm_count = dtm - &cmn->dtms[xp->dtm];

Thanks,
Leo
