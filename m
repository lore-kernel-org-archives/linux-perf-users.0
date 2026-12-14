Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244000;
	b=VlaJtxtIGdaQ4mUSX0PfGbRy5+F+cKFCcLSbCRDYegwAngFXoOL9XoTHv1v95z/3yLfP
	 iMIFLtmgjhe0TOGkZDFtuKkGec2IbMggcFBY6zMD/xHWmADGrvBIwqXH/tB4mVl9Ui1lg
	 a9QiWbCsrjCpkl6mSzmveLSlk7a2NHqJy99NCqtzuRkRgi8bmtIsIJuyVGD70dTS5LyzO
	 oWKOFot2sS3jKpXYbMhb+fxepzxwclxqMSx5ej4huTxBAKclZ2NpPA3qnd4vooyrfdH+E
	 QdLZXRI/cb2n8vkkOXJROu9/kGzJBhc+VWNTToAvIpSNUyh4BWwVuZCkH3rUC2V4jpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244000;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jtdQ+LaJJK3Dc9VchSX2CsZwl/cDj2nWleKWMtRgPOQ=;
	b=Q1ULP1g3VAYUWTH51clWqP1XHHxvMwbFO2jjEhgMiq2DFFTHYuo6Lf1iegaAuXF0If5K
	 mxDo2vsZrbdtAHRVQx+yY158aDMVbF+RYFBIfbK39NLtvv0pkrW2rpdhH1TCiXjCCO8Rq
	 e2QTsIlls3BCaduriOR2PQAMP3XcUKAMm/X64+q1g94Uecp1tV+DsDtUmckbo1G5nNy96
	 pJhogzvWrHKG5k24tWzm4eI4Vi8GLfhqd5wlX+z87lZDOuNGkq29rASD829PVc8ALIV59
	 kg31OPq6YHu+aNbOWLe7oBkQlbI76TEzv3/6yrgW29qa6buruiiGVAwJRyl4HYMqG4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Tf6vGtU0;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE550606A32E;
	Mon, 14 Dec 2026 10:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE550606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Tf6vGtU0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=jtdQ+LaJJK3Dc9VchSX2CsZwl/cDj2nWleKWMtRgPOQ=; b=Tf6vGtU0w02fT7llXzx80Pmu98
	VCJ00CWM+Z8jbEEyMXUnEpOhc2FLNicezT54nh7Oscm0SjtYHXr0XqrP1KVDn2gyq0HN9NeJyvxmd
	zl1z9bg4o51cbTiCSZ6AqpusCdsen8wMCFnPGRD9VwdIFOoOyB4/Hpx5OuSWWAMGYBCAzPrjNSfN8
	C/cVTM3NVD1q1B/50I2T1Kn87TNMOJzeG2xyWXqUwAdMancC91stmKv1MRzRAN8fzC4EvSTgih/q7
	Es9GgrjboRKvMXB8me8DTVUwSBGkeSZndiZdlfbiKfDqzb1RV1L9ItseEw7Ofe7W5UvepKP/C4nzJ
	g2rPHtjg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3GM-0000000ErCC-2QhG;
	Mon, 14 Dec 2026 10:26:34 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 839EB300454; Mon, 14 Dec 2026 11:26:33 +0100 (CET)
Date: Mon, 14 Dec 2026 11:26:33 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Thaumy Cheng <thaumy.love@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] perf/core: Preserve the hardware index field for
 missing branch stacks
Message-ID: <20261214102633.GM2668804@noisy.programming.kicks-ass.net>
References: <20261214030749.1724864-1-thaumy.love@gmail.com>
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
In-Reply-To: <20261214030749.1724864-1-thaumy.love@gmail.com>

On Mon, Dec 14, 2026 at 11:07:49AM +0800, Thaumy Cheng wrote:
> PERF_SAMPLE_BRANCH_HW_INDEX selects a branch-stack layout containing a
> hardware index after nr, including when nr is zero. The generic fallback
> for a missing branch stack currently emits only nr, unlike the non-NULL
> stack path and the layout expected by perf's sample parser.
> 
> Emit an unknown hardware index (-1ULL) when the field is requested and
> account for it when preparing the sample. Events without HW_INDEX and
> samples with a supplied branch stack retain their existing layout.
> 
> This makes the fallback consistent with the ABI; no reproducer for reaching
> this fallback with HW_INDEX enabled is claimed here.
> 
> Signed-off-by: Thaumy Cheng <thaumy.love@gmail.com>

I'm thinking this here needs a Fixes tag?

Is bbfd5e4fab63 ("perf/core: Add new branch sample type for HW index of raw branch records")

Correct?

> ---
>  kernel/events/core.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index e870f12c3ad8..9c51c7a1ae80 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -8499,11 +8499,16 @@ void perf_output_sample(struct perf_output_handle *handle,
>  				perf_output_copy(handle, data->br_stack_cntr, size);
>  			}
>  		} else {
> +			u64 nr = 0;
> +			u64 hw_idx = -1ULL;
> +
>  			/*
>  			 * we always store at least the value of nr
>  			 */
> -			u64 nr = 0;
>  			perf_output_put(handle, nr);
> +
> +			if (branch_sample_hw_index(event))
> +				perf_output_put(handle, hw_idx);
>  		}
>  	}
> 
> @@ -8837,6 +8842,8 @@ void perf_prepare_sample(struct perf_sample_data *data,
>  	if (filtered_sample_type & PERF_SAMPLE_BRANCH_STACK) {
>  		data->br_stack = NULL;
>  		data->dyn_size += sizeof(u64);
> +		if (branch_sample_hw_index(event))
> +			data->dyn_size += sizeof(u64);
>  		data->sample_flags |= PERF_SAMPLE_BRANCH_STACK;
>  	}
> 
> --
> 2.56.0
> 
