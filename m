Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814252;
	b=DDOUI3Sx2cfPSQuisQbM8BbDEkDSbTD/zl+w0AeO5JE3VmWTb8lPzGXb97WHec3fp6pX
	 IetMrv984XX+4GtEvjnAXbsG9qwiGwtm2eesjjwehzn87fKS9O29ezFHgNTEpCP9Ak7G2
	 c5yyYEoAY1ZITZbJ743l5HRpEH7SmiI8ulikkPOM+DJWb5w4AF/Tpg9SQXsXvnTWYy2Lj
	 p9rolGdHWK5zZ/R+EZP443GHRnbqW31Di2LCzTRams264SXl9+GK1nfAHgfMcTLSaFxlR
	 RBVKZaK17GwFIFzQBtwP8ykphp6dzNMGnuJFXr0zoo2J+pFKlkldiLgLSAgKZfNb3Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814252;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=C6VMw5zv5Y5CT1iVnZzeEmflqAWrXxN612onQghYKAw=;
	b=yYyYEQfpsej+3rsD+X64bKdIrfkFXsbxQNwHHzMCfxf47E5edaN++w066QUoUutVw5EJ
	 rxU6fuFyE8IPZ2sdMeo6NNiqOg0G6miq6YnT0EaJJ+6ED9HLUmWOkQ7zSpwT7T+zGISkS
	 Zd8IthX5E9biDtzumLHXLBGX6L+4nuWK/XDshShj/XjaBiQIkpNcZL/QzQP+MSYgsKP3M
	 BI4pvhE1QniF+FYkkjaNYj0y4nPScae6YY6pmHX6/tQzNwgOm0rrvgQTH6X12xjNX0e94
	 7FisPmkrWgQCODaPoX265EHhEijqXRFoQoqKxrTDJu4JW0jV20YM9mZOzCcVo/rlJfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=V9n46L0Z;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0944606A32D;
	Wed,  9 Dec 2026 11:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0944606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=V9n46L0Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=C6VMw5zv5Y5CT1iVnZzeEmflqAWrXxN612onQghYKAw=; b=V9n46L0Z0yaVnfJlu1+xmdWhH2
	j5jhH1CsmoJL8LuBlSiXtv1g8Dyh85rmVuxZ1pZLGhdOhrwG8zfNl4MthKAdIRjQ0YLzjrY0TP54Z
	HtCoGI5p/Xucp1xNPDqiY1kAQuoXAWEYIF3Q+AvO+4+XLVAnmpVxbrpHbpB/Deova83aSWQ1JEYlA
	g5w6Tq1NKVq/IyqjT6grdEpkYnjda9pR+zX4rvBhb1DhdG/frG6GKekjdWJmXrfHsWAQPmyq9DItV
	FS8C7hNjFDbPpYksV/kH4JIzGGHzKIh3S+iVbRUXSNusv8yF8FYpfkX0VDfNuDEWXgyVnZXdUohvp
	9CrEK8qg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFSw-00000000cWy-2CRS;
	Wed, 09 Dec 2026 11:04:06 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id E0E05300673; Wed, 09 Dec 2026 12:04:04 +0100 (CET)
Date: Wed, 9 Dec 2026 12:04:04 +0100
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
Subject: Re: [PATCH] perf/core: Preserve parent lost counts in inherited
 group reads
Message-ID: <20261209110404.GD2668564@noisy.programming.kicks-ass.net>
References: <20261209075448.3467363-1-wangqing7171@gmail.com>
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
In-Reply-To: <20261209075448.3467363-1-wangqing7171@gmail.com>

On Wed, Dec 09, 2026 at 03:54:48PM +0800, Qing Wang wrote:
> perf_read_group() first reads the parent group's lost counts, then
> reads the inherited child group's lost counts to the same slots in
> the read buffer, overwriting the parent group's values.
> 
> Match perf_read_one(), which reads only the parent event's lost count.
> In group reads, fill the lost fields only from the parent group's events
> 
> Fixes: 119a784c8127 ("perf/core: Add a new read format to get a number of lost samples")
> Signed-off-by: Qing Wang <wangqing7171@gmail.com>
> ---
>  kernel/events/core.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index e870f12c3ad8..5a64d4c18826 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -6172,15 +6172,21 @@ static int __perf_read_group_add(struct perf_event *leader,
>  	values[n++] += perf_event_count(leader, false);
>  	if (read_format & PERF_FORMAT_ID)
>  		values[n++] = primary_event_id(leader);
> -	if (read_format & PERF_FORMAT_LOST)
> -		values[n++] = atomic64_read(&leader->lost_samples);
> +	if (read_format & PERF_FORMAT_LOST) {
> +		if (!parent)
> +			values[n] = atomic64_read(&leader->lost_samples);
> +		n++;
> +	}
>  
>  	for_each_sibling_event(sub, leader) {
>  		values[n++] += perf_event_count(sub, false);
>  		if (read_format & PERF_FORMAT_ID)
>  			values[n++] = primary_event_id(sub);
> -		if (read_format & PERF_FORMAT_LOST)
> -			values[n++] = atomic64_read(&sub->lost_samples);
> +		if (read_format & PERF_FORMAT_LOST) {
> +			if (!parent)
> +				values[n] = atomic64_read(&sub->lost_samples);
> +			n++;
> +		}
>  	}

Oh, nice one.

But, given how __perf_output_begin() only ever increments the parent
lost_samples count, all the child lost_samples count should be 0.

Which is probably how you found this in the first place, righT? A 0
value where you expected a !0 value (is this worth a selftest?)

But since they are zero, can't we simply write it like a sum? that gets
us easier code.

---
diff --git a/kernel/events/core.c b/kernel/events/core.c
index b9053434ad0a..d9a57eb974be 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6179,14 +6179,14 @@ static int __perf_read_group_add(struct perf_event *leader,
 	if (read_format & PERF_FORMAT_ID)
 		values[n++] = primary_event_id(leader);
 	if (read_format & PERF_FORMAT_LOST)
-		values[n++] = atomic64_read(&leader->lost_samples);
+		values[n++] += atomic64_read(&leader->lost_samples);
 
 	for_each_sibling_event(sub, leader) {
 		values[n++] += perf_event_count(sub, false);
 		if (read_format & PERF_FORMAT_ID)
 			values[n++] = primary_event_id(sub);
 		if (read_format & PERF_FORMAT_LOST)
-			values[n++] = atomic64_read(&sub->lost_samples);
+			values[n++] += atomic64_read(&sub->lost_samples);
 	}
 
 unlock:
