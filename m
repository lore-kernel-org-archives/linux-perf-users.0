Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006388;
	b=HEWBJCq+cwNyElnW00/kNEjHJXnlv250666lLT9+LLeU5qFzG57qYOJbh1JxJx+qN6Mf
	 61OT7x261nMj4S3gUERMY6Fh0WoVFNthzvlJQj10u0dFWKv1GlCVEqKRMVhmMtdUdHd+S
	 kBF6q4kMvKUZ2jRat152re6srYQH0580i0FWyxRLBOHf3Yqti9k8s3SMpXBvCU4XlXGmy
	 ksia7WJD2jB6tc0IUzQIcSUZh6KsLzy+FtY5BOS29bfjoZesVujP2IG9kdBdpEqg9RT9F
	 zeaXUHBaCh2UzlMvfb7/5cBb6MFynrq57YBIFYDNTZbDMj+7T2S73iEzZefWOuYE0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006388;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZvcwKoEvWVL5nGSUpBq5FRD1hfXugajr/pBOTloEgqE=;
	b=mQQaX71c6eTJe9K6hF1L2FNAooe64Cm5rg/Eo8R4t8aWG3ojy5f5R0AZifro+St6Jos3
	 bqvTcdZ/dhMolU/cRBueCCkRARKaPZbU+A/fSvYIFpg6u5TXuYy0CZS8w8OtaU7l3DA3J
	 YRQtBGTbgvoMs1GmJpBdLcf8phbJ7kFwi841KuJOTh5XhUCRFgD5KL5vC8yooOAr6SOLa
	 bEww6hM84Ttt0K/BoHYmNjvEwLn5Z3ldH3GyS/KhiCvP8nXZewTh/RYhGAQetK1WdlYT9
	 ODWmd88V3NZpUdZQiveoD9PT/YG4idCCprL4XTwm6XZZX+EOWkXi940zcE7fNKMhR8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=EMUP+E8o;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C30C606A31A;
	Fri, 11 Dec 2026 16:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C30C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=EMUP+E8o
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CF4C1143D;
	Fri, 11 Dec 2026 08:26:23 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 358A93F632;
	Fri, 11 Dec 2026 08:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797006386; bh=4VHU0WcYZBHfXdvmTECScsJ318tbXZs3D8S44s7hMbc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=EMUP+E8oh9qi8KreOK5eBjXoo9rPMPQuIcXwaXNGJevycz5sDfFYS8wGEljVn9hY0
	 uLRjTT8U5EkupZMNUZW9U3usNrIPf3p40cwNY97L/IeFtrSmnerZSQHh8clrxecrzJ
	 oKt+uF3FL3YnePVJin34xtgeCkUOXRBXmYXNQy3w=
Date: Fri, 11 Dec 2026 16:26:24 +0000
From: Leo Yan <leo.yan@arm.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>, Yabin Cui <yabinc@google.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Tamas Petz <tamas.petz@arm.com>,
	Tamas Zsoldos <tamas.zsoldos@arm.com>,
	Michiel van Tol <michiel.vantol@arm.com>,
	Dev Jain <dev.jain@arm.com>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] perf/aux: Avoid reclaim for optional higher-order
 allocations
Message-ID: <20261211162624.GB7232@e132581.arm.com>
References: <20261126-perf_aux_alloc_optimize_psi-v3-1-e06b921b276a@arm.com>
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
In-Reply-To: <20261126-perf_aux_alloc_optimize_psi-v3-1-e06b921b276a@arm.com>

On Thu, Nov 26, 2026 at 10:21:55AM +0000, Leo Yan wrote:
> PERF_AUX_GFP includes GFP_KERNEL, which contains __GFP_RECLAIM. On
> fragmented systems, costly AUX allocations can wake kswapd/kcompactd,
> or worse, they can stall in direct reclaim/compaction. Yabin Cui
> reported that the resulting memory pressure can trigger Android's lmkd
> to kill applications.
> 
> For PMUs that support scatter-gather, higher-order AUX allocations are
> optional. Clear __GFP_RECLAIM and set __GFP_NOMEMALLOC for these
> attempts. Perf can then use contiguous pages when available and fall
> back to smaller orders without reclaiming memory or drawing on emergency
> reserves for the larger allocation.
> 
> The comparison is based on Yabin's result from an Android Pixel, a
> production phone with 4 KiB pages, 12 GiB of RAM and 6 GiB of zram.
> 
>   v7.4-rc3-sim
>     Android baseline kernel with the v7.4-rc3 perf AUX and page
>     allocator paths, including commit 526d945ad9c0 ("Revert "perf/aux:
>     Allocate non-contiguous AUX pages by default"") and
>     commit 0e05a469c294 ("mm/page_alloc: avoid direct reclaim and
>     compaction for costly __GFP_NORETRY allocations").
> 
>   rc3 + no-reclaim
>     The same baseline with this patch's GFP flag changes applied only
>     to optional higher-order AUX allocations.
> 
> The test allocated 4 MiB AUX buffer per CPU while running Dev Jain's
> compact-bench [1] at 90%, 95% and 99% memory pressure. Both kernels
> completed ten runs at each level without an AUX buffer allocation
> failure. Across the 30 runs per kernel, system-wide memory stall time
> (PSI some) fell by 97.7%.
> 
>   Totals over 30 runs        v7.4-rc3-sim   rc3 + no-reclaim
>   Memory PSI some (ms)           1,840.29              41.78
>   compact_stall                       522                  0
>   allocstall                          161                  0
>   compact_daemon_wake                  14                  0
>   sp_kswapd_wk                         21                  1
> 
> In a separate test with realistic Android memory fragmentation, lmkd
> killed an application during TRBE testing on the baseline kernel, and
> SPE allocations stalled in direct compaction and reclaim. Neither issue
> was observed with this patch applied. When memory was unfragmented,
> the patched kernel allocated AUX buffer chunks at order 9 (2 MiB).

Gentle ping. thanks!


> [1] https://lore.kernel.org/all/d2b8edf0-39ab-4a44-bd0d-58230dee2fad@arm.com/
> 
> Reported-by: Yabin Cui <yabinc@google.com>
> Link: https://lore.kernel.org/lkml/CALJ9ZPO9XxF-kz5K67Jg8RtpiEmK7XFU3e+xDak6LyV_We7yBQ@mail.gmail.com/
> Suggested-by: Yabin Cui <yabinc@google.com>
> Reviewed-by: Dev Jain <dev.jain@arm.com>
> Tested-by: Yabin Cui <yabinc@google.com>
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> ---
> Changes in v3:
> - Updated commit log to clarify the cause on fragmented systems (Dev).
> - Added review and test tags (Yabin and Dev).
> - Link to v2: https://lore.kernel.org/r/20261125-perf_aux_alloc_optimize_psi-v2-1-b2ac7ed12849@arm.com
> 
> Changes in v2:
> - Dropped __GFP_RETRY_MAYFAIL and kept __GFP_NORETRY, as no allocation
>   failures were observed in Android testing. (Dev/Yabin)
> - Updated the commit log based on Yabin's test results to reflect the
>   benefits on Android. (Yabin)
> - Link to v1: https://lore.kernel.org/r/20261109-perf_aux_alloc_optimize_psi-v1-1-d56ac4bf3ef5@arm.com
> ---
>  kernel/events/ring_buffer.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
> 
> diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
> index 95f4fbdfd2764de5b72d901d778c46302f525fad..317a0454be8b26d60a14a5790a15625868836257 100644
> --- a/kernel/events/ring_buffer.c
> +++ b/kernel/events/ring_buffer.c
> @@ -619,7 +619,7 @@ long perf_output_copy_aux(struct perf_output_handle *aux_handle,
>  
>  #define PERF_AUX_GFP	(GFP_KERNEL | __GFP_ZERO | __GFP_NOWARN | __GFP_NORETRY)
>  
> -static struct page *rb_alloc_aux_page(int node, int order)
> +static struct page *rb_alloc_aux_page(int node, int order, bool no_sg)
>  {
>  	struct page *page;
>  
> @@ -627,7 +627,16 @@ static struct page *rb_alloc_aux_page(int node, int order)
>  		order = MAX_PAGE_ORDER;
>  
>  	do {
> -		page = alloc_pages_node(node, PERF_AUX_GFP, order);
> +		gfp_t gfp = PERF_AUX_GFP;
> +
> +		/*
> +		 * Don't reclaim or use emergency reserves for optional
> +		 * higher-order allocations.
> +		 */
> +		if (order && !no_sg)
> +			gfp = (gfp | __GFP_NOMEMALLOC) & ~__GFP_RECLAIM;
> +
> +		page = alloc_pages_node(node, gfp, order);
>  	} while (!page && order--);
>  
>  	if (page && order) {
> @@ -683,6 +692,7 @@ int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
>  		 pgoff_t pgoff, int nr_pages, long watermark, int flags)
>  {
>  	bool overwrite = !(flags & RING_BUFFER_WRITABLE);
> +	bool no_sg = event->pmu->capabilities & PERF_PMU_CAP_AUX_NO_SG;
>  	int node = (event->cpu == -1) ? -1 : cpu_to_node(event->cpu);
>  	int ret = -ENOMEM, max_order;
>  
> @@ -733,7 +743,7 @@ int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
>  		int last, order;
>  
>  		order = min(max_order, ilog2(nr_pages - rb->aux_nr_pages));
> -		page = rb_alloc_aux_page(node, order);
> +		page = rb_alloc_aux_page(node, order, no_sg);
>  		if (!page)
>  			goto out;
>  
> @@ -748,8 +758,7 @@ int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
>  	 * buffering. In this case, the entire buffer has to be one contiguous
>  	 * chunk.
>  	 */
> -	if ((event->pmu->capabilities & PERF_PMU_CAP_AUX_NO_SG) &&
> -	    overwrite) {
> +	if (no_sg && overwrite) {
>  		struct page *page = virt_to_page(rb->aux_pages[0]);
>  
>  		if (page_private(page) != max_order)
> 
> ---
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> change-id: 20261109-perf_aux_alloc_optimize_psi-c2f8ce2e9a0c
> 
> Best regards,
> -- 
> Leo Yan <leo.yan@arm.com>
> 
