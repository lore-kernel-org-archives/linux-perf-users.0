Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175073;
	b=2Ig4tJRzPDvkAkagmEqzmbiBcEY/As6ppaDUHMOjXKvINq+aA5QzrPvt3FxoThXCUvxE
	 daHDz5omMLoBk+hO5r4WMzpaVm2VZO9ckE7TNEvKkhpwOyOnbQx9nRIRj2xu5a+nCxtMf
	 Rd+05PcfiQVWMbc6UJX8S0Vnf2mfSUL51fuSzzAALshxjEaizsAkryMfftPIqOxmJV8gS
	 3JGI2scRNdi8hIavEH870Dq7Rbly5RlAcVf7wI/+mGdCh9/2OS+vS4e6ggziZTeOvT9F2
	 jygh9HKd+pQSxkkiEEn4WCX8nKMpPx2c6a6A2BDveYeDkSHSwLIOaONXSeEZHe+Qg+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175073;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B2rV+J7C5u37PXt5yOz7mgrrTGjupRlf4gIP1JcUcT8=;
	b=UnMVZmLEe5FRLttKXSLrYYQnm+L5Nyf9I+7yVUW+oYsG1nST6N/FyFf+fVFc+XP5YYZc
	 zIBNateaM88idzeTnPAaVOfCcobyxuhO1bfFzd7YeuaMsNPCV0sDr/zVIukQXqsQ4dG/f
	 XcWKxR7NU4OUvQcbnOfw2653zNr1GTMO43KAEhwoK21YoQqqIkUhYwZtDGi+ZaTlygYqS
	 Jt7noEnak0kHrC3EABL7730k4cRSaTFHAsOLohIuVP+X2sivYJzwa4XlBFb6a0kKYoHlm
	 /vEj9fgm8BOftD4JEeP1hv8v4/xHm4JxQVxo+sd3iBZ8bYnY+N3OUqFw2nPOg2yw6sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5FLSU35;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402DA606A31D;
	Sun, 13 Dec 2026 15:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5FLSU35
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394DD1F00936;
	Sun, 13 Dec 2026 15:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175072;
	bh=B2rV+J7C5u37PXt5yOz7mgrrTGjupRlf4gIP1JcUcT8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b5FLSU35M/5B50FmJOVIo6oHsZpc3TqOUmGfAHxpej8GZ3hgsTpmkHEPUPtWujhGl
	 eD0f6TK36zCoWiIaPvVSJPl8OmSAs+FBHUt13JdQbcWLvoZOL9WphjlmXeC7GdHFcP
	 5Pi/HHMhnvNY36hOK/ggAATA4FrttizxqA4+u9zF6fa7f61Wz+8RjD5h3cvqz+rPby
	 XSWtUNAXKWRQwBxd4kVyw2LDB/h0eSn92VmYecjKGKxkeJT//h4MlhPE/huGt5KCPb
	 HvOhwm4JEoXvZwR32WrLvaq33hSDhvZkRr6gIXzcm+fD+M/o4JPkhD+LmSqwU189Mn
	 yp16bmf8W2RbA==
Date: Sun, 13 Dec 2026 15:17:46 +0000
From: Will Deacon <will@kernel.org>
To: Leo Yan <leo.yan@arm.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ingo Molnar <mingo@kernel.org>
Subject: Re: [PATCH] perf/aux: Order padding stores before publishing aux_head
Message-ID: <ax63Ght3mexg4knL@willie-the-truck>
References: <20261202-perf-aux-padding-order-v1-1-7c69fb8b43f7@arm.com>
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
In-Reply-To: <20261202-perf-aux-padding-order-v1-1-7c69fb8b43f7@arm.com>

On Wed, Dec 02, 2026 at 03:45:11PM +0000, Leo Yan wrote:
> Drivers commonly fill alignment gaps with CPU stores before calling
> perf_aux_output_skip(). Put smp_wmb() in the helper so all callers
> order their padding stores before publishing aux_head. This pairs with
> the reader's smp_rmb() after loading aux_head.
> 
> Fixes: 1a5941312414 ("perf: Add wakeup watermark control to the AUX area")
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> ---
> Intel BTS, Arm SPE and CoreSight TRBE all use perf_aux_output_skip()
> after writing padding. Ordering those stores in the helper covers all
> three callers. Each PMU driver still handles its trace hardware's
> synchronization requirements.
> ---
>  kernel/events/ring_buffer.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
> index 95f4fbdfd2764de5b72d901d778c46302f525fad..b564abb7f1e8f798997683b753ced73fadafdcd3 100644
> --- a/kernel/events/ring_buffer.c
> +++ b/kernel/events/ring_buffer.c
> @@ -558,6 +558,8 @@ int perf_aux_output_skip(struct perf_output_handle *handle, unsigned long size)
>  
>  	rb->aux_head += size;
>  
> +	/* Order any padding stores before publishing aux_head */
> +	smp_wmb();
>  	WRITE_ONCE(rb->user_page->aux_head, rb->aux_head);
>  	if (rb_need_aux_wakeup(rb)) {
>  		perf_output_wakeup(handle);

Thanks, Leo:

Acked-by: Will Deacon <will@kernel.org>

Will
