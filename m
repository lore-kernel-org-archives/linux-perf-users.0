Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270344;
	b=fJwTxMdnXw2t4VavObsIzRqN1EgW4aBahGO/Zl5mTSpVEYIOwhgdtUN+HWhucsbJVEV9
	 dw8gTtTaSe9AyIIEc+XKQZpEz+tVtYv8ua8daVV04aySiHTJLH83QD16XleZfrL1k2+Yy
	 8t1jb61k6Edz7IIDPo3PdKoxfMT4Qrmxf27zmPV/gmT2S2sBL4O5Xeu+EIK5kU/kr5pbi
	 qTSPOClaFVwCDfFTAB8k2Q11f/HhsApPxwMquy329npgWA9Bvf79eV8qDF+Kr3kHAOahm
	 9/Zr1g5NeyUaBKf8cgr7Xqxnuk9viw41D02qtpyyRmb3PkTlL88oF/gsbL7cHS9Q0EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270344;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4iUaAknu2LLKSafcLUzA/BnY0b9fmEe5Dx1IypHnUEM=;
	b=D+HKmwlneTA4acbR9G+HPIfSEqitv+3VOUROvUxMoD+dXt2xHP/rDdNoYfCzRhxRZYC4
	 J7zLi6G6V7ySQ1jt/gQ/X54abHYzpji/7zANttaJUwz3WMobKfBP374aUG0GKiy0FyJpX
	 QMnM4aa40R6Nzw4fNjlivlO4B2mQlmMtJWO9vYW458E0sesiBthxCurkxwPGV5lC7wNIv
	 0ZK6pD6Z5S+x2N4Hh74M1X2vVUr1GLw81P2U7ZdxLpVmy/ei+HiIfepeFadcDWWMUrawd
	 UU5ckrJnUcjBKMFjdtTtVKw3ziIsVdGE6Hu3A8t3yPMAs1nTcGgZr3FeYEmzBwgC+Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=C+qAgjoa;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7946A606A321;
	Mon, 14 Dec 2026 17:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7946A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=C+qAgjoa
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 36D3E143D;
	Mon, 14 Dec 2026 09:45:40 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 782223F632;
	Mon, 14 Dec 2026 09:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797270342; bh=pD1oHvKG5NROmZ8B4lrvS3m0ujQ0nOvIWjX0qLtKUCI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=C+qAgjoaYTSD3UPAx4jtQkODOPmHEJlxsXmnl7URJOJ4Z9Z6hDjI+qN1H32FyI8iW
	 3itpeUtF9dyJ4YMPlE8+0yZLJxgMsid8eFTXre5Tj47IU/NFc/EVNLh7akq7Bot9IM
	 MxGGtiIkjkYPSuZMl+3rge2nfkTeJrYgw7j6wtSA=
Date: Mon, 14 Dec 2026 17:45:40 +0000
From: Leo Yan <leo.yan@arm.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] perf: arm-ccn: validate the comparison mask index of
 a watchpoint
Message-ID: <20261214174540.GH7232@e132581.arm.com>
References: <20261211101653.1859825-1-zhugl3@xiaopeng.com>
 <20261214082235.52808-1-zhugl3@xiaopeng.com>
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
In-Reply-To: <20261214082235.52808-1-zhugl3@xiaopeng.com>

On Mon, Dec 14, 2026 at 04:22:35PM +0800, Guanglei Zhu wrote:

[...]

> @@ -743,6 +743,15 @@ static int arm_ccn_pmu_event_init(struct perf_event *event)
>  	type = CCN_CONFIG_TYPE(event->attr.config);
>  	event_id = CCN_CONFIG_EVENT(event->attr.config);
>  
> +	/* A watchpoint event names one of the comparison masks of the DT */

Could we describe the bounds check directly?

        /* Check that the watchpoint mask index is in range */

Otherwise, looks good to me.

Reviewed-by: Leo Yan <leo.yan@arm.com>

> +	if (event_id == CCN_EVENT_WATCHPOINT &&
> +	    CCN_CONFIG_MASK(event->attr.config) >=
> +	    ARRAY_SIZE(ccn->dt.cmp_mask)) {
> +		dev_dbg(ccn->dev, "Invalid cmp mask index %llu\n",
> +			CCN_CONFIG_MASK(event->attr.config));
> +		return -EINVAL;
> +	}
