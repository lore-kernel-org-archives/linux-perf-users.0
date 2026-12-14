Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245645;
	b=y1zzJpT8B/FWAMAQ/U6yN/JIdyGBk/UB4v6jjBVVJ26ANF5+CY+nUXouM5CjXVlYkH7G
	 prfwHXxTlHoHEXafv3fSIAEnTAeLXTynSi/Xz/+oSFwspGxaqUhViDz18C50k/zGmhE2d
	 YOcX2lQSMvbMIuUbhoMk2GFvMxJW86nCzzqvkRB/CY7chUNOlbOm4en+PPsyptER2gu/6
	 JNRp2MW5hkVEIRKfmdGAUkXJPuu2aXdYU86X3D5W50vqwPNFwfcvN56sAK1w9DvYGUjmr
	 dDQ4UQ8t2xq0iwcPkv+lcxz971g5ZdM/XYeXWsOXTaWtB/nmXBbKektEciEl2oStV2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245645;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=hwkhL1nu+NLfSDoK187KU1Ou0chZlvi9Ea4j2utOg20=;
	b=4m+t5yxMnKf6eAbwRHa3LCpthGqtC6fJC7xDkUolkJn6TDGs/2zor4JYym3M8ZI6i8sb
	 cr4MXS0LyghkSy6lAYzHYuutV95nUqM3P+xWnKPxi111zxq5UKiwgt5IP3cbtzIOgBfRM
	 f/ysDVws1CWYt43edVphQrtQcTX7fyu1aGm6a+EULTFihcPNtU5fmWW5PZfqfIFkeGJLI
	 TjLmq6MbFKGy0RgNRjfLIBhuVx8FYAiOZEkInPBSAqs1EV/TjZ7GLBFeauQS3J6gkjjvB
	 Xid485Tgx8nrpeDVrcrPDq6ukjzxwcxKIlSNDAhmFHburitTjdt3K4ONCPPFpumg3FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=HZ7eUSyp;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE82C606A338;
	Mon, 14 Dec 2026 10:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE82C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=HZ7eUSyp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=hwkhL1nu+NLfSDoK187KU1Ou0chZlvi9Ea4j2utOg20=; b=HZ7eUSypzk2CTsnUnbaM5TB40p
	mHIEb6P+UQyj6n6IbzV1SYZDxbqC+Jj44+oOyP2RKv38woxkv1+j9+AOc7S76BG71VS2OxOLPf906
	GI+pDQasHDbAq+emuPCvpP8PfD+5rlRMlm74cvttWX3lWExzv2mGC6KjyQoqg3FCead9DcD7t0Obw
	8xmA/+Xv5mYXSFx6TbIu9cxsgI2oOnUSgpLCq1d1vUQZaDxWhpaK+l5AkfdS7WQuwakaw1CGaIG8w
	riadm6uQB1MTCt9m6JPP6sVe8tpGUCMSHooquFTYC1f7GTy619XRla5NNjzZL4dEUq6nU6hgcycA+
	4Auop5Jg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3gv-0000000FYPv-20Zt;
	Mon, 14 Dec 2026 10:54:01 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 0C029300454; Mon, 14 Dec 2026 11:54:01 +0100 (CET)
Date: Mon, 14 Dec 2026 11:54:01 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Ian Rogers <irogers@google.com>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf/core: Fix stuck rotate_disable on fork()
 inheritance error
Message-ID: <20261214105401.GN2668804@noisy.programming.kicks-ass.net>
References: <20261214012919.263101-1-irogers@google.com>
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
In-Reply-To: <20261214012919.263101-1-irogers@google.com>

On Sun, Dec 13, 2026 at 05:29:19PM -0800, Ian Rogers wrote:
> Before iterating parent_ctx->flexible_groups in
> perf_event_init_context(), parent_ctx->rotate_disable is set to 1 so
> rotate_ctx() will not modify the flexible_groups tree from interrupt
> context while sleeping allocations run in inherit_task_group().
> 
> If inherit_task_group() returns an error while iterating
> flexible_groups, jumping directly to out_unlock skips resetting
> parent_ctx->rotate_disable to 0. Because the parent task survives the
> failed fork(), rotate_ctx() permanently returns early for parent_ctx
> until a subsequent fork() succeeds, starving overcommitted flexible
> events on the parent while perf_rotate_context() continues to trigger
> on every multiplexing tick.
> 
> Break out of the flexible_groups loop on error instead of jumping to
> out_unlock so parent_ctx->rotate_disable is always cleared under
> parent_ctx->lock, and guard the child_ctx cloning block with !ret.
> 
> Fixes: e7cc4865f0f3 ("perf/core: Fix event inheritance on fork()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>  kernel/events/core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 0b015a868df6..daf710d8cda1 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -15311,7 +15311,7 @@ static int perf_event_init_context(struct task_struct *child, u64 clone_flags)
>  		ret = inherit_task_group(event, parent, parent_ctx,
>  					 child, clone_flags, &inherited_all);
>  		if (ret)
> -			goto out_unlock;
> +			break;
>  	}
>  
>  	raw_spin_lock_irqsave(&parent_ctx->lock, flags);
> @@ -15319,7 +15319,7 @@ static int perf_event_init_context(struct task_struct *child, u64 clone_flags)
>  
>  	child_ctx = child->perf_event_ctxp;
>  
> -	if (child_ctx && inherited_all) {
> +	if (!ret && child_ctx && inherited_all) {
>  		/*
>  		 * Mark the child context as a clone of the parent
>  		 * context, or of whatever the parent is a clone of.

afaict inherit_task_group() already sets inherited_all to 0 if it fails.

