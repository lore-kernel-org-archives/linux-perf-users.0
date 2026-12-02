Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215541;
	b=vrP/kQGtg9ICIRedJLTZRbo68Z2i+9dvRwpwWFzIfOi/zXrzAeuJzS/aB50nygipJxwz
	 9/CqhGoTaFuwpUrNwPZ++9R+PO7Ju2W+OfX0dTVkepj4NBASH8ApPB0DLJCj8d8xC1dof
	 3e7X8Dlm3+EbHTxL0LQNHxCxyISmvAe9E9nrZ8XsxOU/zOtRV05I7IK0umJV4yns003Sz
	 WPMytGgE0ahZnSFmZqOMn/BXhHjoyQu/6KotwU6P9y4cO4Q8XnWRhyArHhw5aRekyqcbK
	 JHzjfUyji0Z2dr2R1qyPKW3Kwm/+7SWKIjT5tJ9u8FGGGVi47uMJh+ZFKJCIkwz5CSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215541;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=f+SlsEdbagFWWvgVa3XUj5M30cau5AzP2LKKJMUkuT4=;
	b=Wt7nypEM/y8Da5sIpeJ6sjvssR3WNrAGrdtF7DLU7JGSLKBj/XvYJvYsfA5X/+/Gxw86
	 SjN+ImJ8EOqu5RpV0kaw1T5rM1S2hc2dbhWrMVa0nPV0iT53HWMVZPjkzlJ8ADNU9aSjk
	 MuZc1jz3JwMw60UnRgc6BzKe0N2xSVdngLCrMfB3Cr0kCFEaA6wX+W7iuMl/rJ2EjERYQ
	 1kLS2kWgO4Hke2MMZmYemwRdkzsYkdR2YdBN105+9V68h8hQHv+FPGbNo4H0HT4XTK00U
	 NmsCNZPrICDfIXOqM1dGJ0cqrlRYeFLg9Yc9P4LMS+dIzfxRJdODA+UovEdNKvBTpvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b="W7DnbD+/";
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350A3606A31A;
	Wed,  2 Dec 2026 12:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 350A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=W7DnbD+/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=f+SlsEdbagFWWvgVa3XUj5M30cau5AzP2LKKJMUkuT4=; b=W7DnbD+/e+o5d/Ssf42ddNyo9P
	iS3EavfgBtjdbkgc/sQz6ojzyMCo0OKMme30EgQQ6VC/xJlD3q0HCU90+kT3cAW4tNzHS8Ldh+kTc
	BHvk5I0OT2W0PvwaDZfuB3NPAJw7cat42q5cOxvC0zZMl+LMQ9hFzC4KzCM8VSmDqIpH+cHdUhb8i
	Wnhbig69++cRQV1pgD5rbWWYwzkuLZtbTpteXcQprKk/k6z+AzbfSURg7VxMnQIRuRJOFo+AaoXLT
	t++WZs1V0rHVnU/ZKGysAs5aqcmKSlNh3IA8b9RXDiFsRjEiERQODgKSGc8rcrCtTdnFuiXdCWf9H
	remQ5l2Q==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjiJ-0000000CHfg-3pXy;
	Wed, 02 Dec 2026 12:45:36 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 7B65A300428; Wed, 02 Dec 2026 13:45:34 +0100 (CET)
Date: Wed, 2 Dec 2026 13:45:34 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Qing Wang <wangqing7171@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf/core: Drop css refcount on
 perf_cgroup_ensure_storage() failure
Message-ID: <20261202124534.GI2883950@noisy.programming.kicks-ass.net>
References: <20261202085312.3185133-1-wangqing7171@gmail.com>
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
In-Reply-To: <20261202085312.3185133-1-wangqing7171@gmail.com>

On Wed, Dec 02, 2026 at 04:53:12PM +0800, Qing Wang wrote:
> From: wangqing <wangqing7171@gmail.com>
> 
> perf_cgroup_connect() takes a css refcount with
> css_tryget_online_from_dir().  If perf_cgroup_ensure_storage() fails,
> the function returns without dropping the refcount, so the css is
> never freed and the cgroup cannot be released after rmdir.
> 
> Fixes: c2283c9368d4 ("perf/cgroup: Grow per perf_cpu_context heap storage")
> Signed-off-by: wangqing <wangqing7171@gmail.com>

Indeed, thanks!

> ---
>  kernel/events/core.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index e870f12c3ad8..2499b8e557a5 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -1148,8 +1148,10 @@ static inline int perf_cgroup_connect(int fd, struct perf_event *event,
>  		return PTR_ERR(css);
>  
>  	ret = perf_cgroup_ensure_storage(event, css);
> -	if (ret)
> +	if (ret) {
> +		css_put(css);
>  		return ret;
> +	}
>  
>  	cgrp = container_of(css, struct perf_cgroup, css);
>  	event->cgrp = cgrp;
> -- 
> 2.34.1
> 
