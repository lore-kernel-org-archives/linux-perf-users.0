Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006535;
	b=ix0nQsoLJsT7KQVQZiu54bu9f0/rYji9fQa4BBtl7NuCUg7mcQtbSo/UYxq4ma5SuCFa
	 YJS96gbQOq5748JXvyq72TN+41aOPFodr3rfz655XqAsXesuEJ4vd8NfwLYoiYbE2Eded
	 Nchws72Bh8+pU2Q54dWXbf1e51RDusatzmaQCAR/UBZObaUa2qNbtqHGdyHVRP9jYn292
	 UrjChMKPtc2OI8mJVXjnAQ/zqLZQcpRC/NETO2+SFsDwesrZb6ibtZVZY4JO2Qr/D0/ZL
	 GTrB8rAtnvWttT3M2Y/bHkxWNK7x3pdrPZ8n6QRZDEO3/rG0IBIct00DaI5k4MLIOwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006535;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rL4C0HMKMVw4uuQDX2QVQ2t2KKuWY6DOVi/JaEeT8KY=;
	b=gE6dPKbgucXdgkn+seN0VgFN4TT9ZpKYMafjTY+VP7vhQnxRDuyv3mYvPXAy4obPLrXD
	 NJ9ibEv+o4nXjtvcBB64EqUqL4GXOgwKQn2F2uOsgAyP+ZRw8YSWZyK3zyVprijRYRSQP
	 9iqxogWffXztBSfs56wmLhytdniAaL9JMWLWQISDqBpJM2ASwgqFcxiYDsVOuJ5hNSEEO
	 cJmwJf2G+zopWlM3MycBg7lRlRn8+j8BXaxv2SjHxGQ6lUXI8mU0xOq2F9BPAjivc4Nl5
	 0C7zVwZ1S/nboFzWoTWP13LTkJvsAbtMbGfRr81dvWJKeaCrcje9tcfSt5sE25JisLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hEKNGwdB;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CACCC606A33B;
	Fri, 11 Dec 2026 16:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CACCC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hEKNGwdB
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 719E91476;
	Fri, 11 Dec 2026 08:28:51 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CA1F03F632;
	Fri, 11 Dec 2026 08:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797006534; bh=HRJ4zOZGshKlsNHG8aSvmRnXIKNeSrXFhkollBbMSOA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=hEKNGwdBybREbRz6d96q4OoIyof+2TzRqinuUlaJ3gYmcmZgVjrg2sRc2lmQaoSxW
	 7AwVyGKhQxCYcg23E+OlFD1eFjOWSOAUZy+JN8G3/lw6sxPYvt08cBqOROnudqlmSd
	 gGNJGbA7igpP4/FTXWNMp1M2J0uXMjBZVYWv/vLI=
Date: Fri, 11 Dec 2026 16:28:51 +0000
From: Leo Yan <leo.yan@arm.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: Ingo Molnar <mingo@kernel.org>, linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf/aux: Fix a memory leak on AUX allocation failure
Message-ID: <20261211162851.GC7232@e132581.arm.com>
References: <20261109-perf_fix_aux_page_memleak-v1-1-aae781d6749c@arm.com>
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
In-Reply-To: <20261109-perf_fix_aux_page_memleak-v1-1-aae781d6749c@arm.com>

On Mon, Nov 09, 2026 at 11:31:53AM +0000, Leo Yan wrote:
> rb_alloc_aux() allocates rb->aux_pages before allocating the AUX data
> pages. If the first rb_alloc_aux_page() call fails, rb->aux_nr_pages is
> still zero, so __rb_free_aux() skips freeing the pointer array.
> 
> Commit ee9397a6fb9bc ("perf: Fix double-free of the AUX buffer") added
> the aux_nr_pages guard because AUX cleanup and main ring buffer release
> shared an IRQ-work callback that could call __rb_free_aux() twice.
> 
> Since commit 95ff4ca26c49 ("perf/core: Free AUX pages in unmap path")
> removed that shared cleanup path, main ring buffer release no longer
> invokes AUX cleanup. The earlier double-free race is therefore gone, so
> the guard is no longer needed for freeing the pointer array.
> 
> Free rb->aux_pages unconditionally to cover the zero-page failure case.
> 
> Fixes: 95ff4ca26c49 ("perf/core: Free AUX pages in unmap path")
> Closes: https://sashiko.dev/#/bug/linux-c1a2bb3b-5d2a-4fca-a697-ce07992a5cc1
> Signed-off-by: Leo Yan <leo.yan@arm.com>

Gentle ping. Thanks!

> ---
>  kernel/events/ring_buffer.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
> index 95f4fbdfd2764de5b72d901d778c46302f525fad..687d89c1fd5fe06963ba2a9563887d5f0d693e93 100644
> --- a/kernel/events/ring_buffer.c
> +++ b/kernel/events/ring_buffer.c
> @@ -674,9 +674,10 @@ static void __rb_free_aux(struct perf_buffer *rb)
>  		for (pg = 0; pg < rb->aux_nr_pages; pg++)
>  			rb_free_aux_page(rb, pg);
>  
> -		kfree(rb->aux_pages);
>  		rb->aux_nr_pages = 0;
>  	}
> +
> +	kfree(rb->aux_pages);
>  }
>  
>  int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
> 
> ---
> base-commit: 2651f6deb3326129a052897df193052dc28ea94f
> change-id: 20261109-perf_fix_aux_page_memleak-9dc37fcb8433
> 
> Best regards,
> -- 
> Leo Yan <leo.yan@arm.com>
> 
