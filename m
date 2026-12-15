Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375841;
	b=fuRTDf237n8y+NumW92WmCBw520QJpH5c8wFbQ6eZCsc5FMEjigt6C+il3nfu1xVe+wq
	 AqEKVWWRxLEC1Z/W7IYouH6oqHG2Lc/XJKGXHHE9awIicIFjLqCeZu+TrrIx+YGRlYt2t
	 COot4KNFDN97h2epeMbKdLjAzCyaHgBA4a4rW4hMI4YFrqUvY+yDgog+ue9QXR1Oe/Swb
	 UMG6j0+Kr+5KhLeQNlQFZcViIKFlt38E3iwJS2HvlkJVl37mudMKpVApmiRYerzoczhss
	 33FEZ0Y29UN54WW2KBP19fL+3Duks//q9X3xvEo3jbBdLWOjUTd8HO0TGXV4VL98cbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375841;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1agvpMnR/3h7lNP1slfNlvYb/PmewqqDT0Q6Dot0WmI=;
	b=QBZp93A3DbTpGm/356rC7qcnvdKD07rv9/TVtzoe168wxqteCKQI7ehJRGIunWpFPl2O
	 6A6St3bciaRTgm7pq4p9sh90eE5FJd2qcvnaU5YyJ41pvPydtEl8WghBcL3AG1Le9D5EP
	 6+4CFbrwQMyYgRGSZe7xS+2RbfxxyS8xoXsmOfbPBqTGPc8YSHMxdHzWVUmnapmZVFbSC
	 Mdma4Atn9AKWgFPTJll2Y1Ko6XC65uGBDxXHPrBUumGi8KkWsVtbiTZ3e+3WgBabCn9U6
	 BORNfe95YX5fAugiHYICSdKU4aVwXGkEOC3bM7Miwmd9BKInUp/oKG8uhsVwlCM4gTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZwJxz6S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B32D606A31D;
	Tue, 15 Dec 2026 23:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZwJxz6S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96941F00936;
	Tue, 15 Dec 2026 23:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375841;
	bh=1agvpMnR/3h7lNP1slfNlvYb/PmewqqDT0Q6Dot0WmI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jZwJxz6SS2u1kKE5lcApEnZNwaCFFm4dgl/tVQsrIK9St+cvPt0c4r7EIyXJ0LDUm
	 yYxxNQXLU8lfu+V6iVvJcKblXv34Q1fL9YAV1awEbU8/xzfJsc1+r9oIG/KaCE1GnO
	 Vd2qhoXp0AuLEuAcO7F67FaNjhAtybpqax8LM29xRhOcgZHjeYxZIGWF55yqqHAM89
	 +8Y13gPYygIqLuRjfpw592ZBqMhIMxdjIrUln00TUxCLiTNhCxeEWOTVOjCy5vzhTH
	 rgh8Sc1IdlB5WJWpLuMKKp/XhqYsykogFy4PjyOhzkOto+IKMbz95IJbySI3CeFmUj
	 XHeVc7wLzd8GA==
Date: Tue, 15 Dec 2026 15:03:59 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: James Clark <james.clark@linaro.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>, Leo Yan <leo.yan@arm.com>,
	Amir Ayupov <aaupov@fb.com>, Suyash Mahar <smahar@meta.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	coresight@lists.linaro.org
Subject: Re: [PATCH v3 28/36] perf cs-etm: Require OpenCSD 1.9.0
Message-ID: <ayHHX0tHyEpvAlb7@google.com>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-28-ded477841da5@linaro.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214-james-coresight-jit-v3-28-ded477841da5@linaro.org>

On Mon, Dec 14, 2026 at 03:01:33PM +0000, James Clark wrote:
> The new version has the ETM4_OPFLG_PKTDEC_CONTEXT_TS option which
> re-orders timestamps to come before context packets. This is needed in
> Perf because the context must be processed after the Perf events for
> that process.
> 
> There is also the new API to clear the program image cache which we will
> use in a later commit.

It seems opencsd 1.9.0 was released this month.  Isn't it a too tight
requirement?  Many users may lose the support with this change.  Are you
really ok with that?

Thanks,
Namhyung

> 
> Signed-off-by: James Clark <james.clark@linaro.org>
> ---
>  tools/build/feature/test-libopencsd.c | 4 ++--
>  tools/perf/Makefile.config            | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/tools/build/feature/test-libopencsd.c b/tools/build/feature/test-libopencsd.c
> index 4cfcef9da3e4..cf4f086960f3 100644
> --- a/tools/build/feature/test-libopencsd.c
> +++ b/tools/build/feature/test-libopencsd.c
> @@ -4,9 +4,9 @@
>  /*
>   * Check OpenCSD library version is sufficient to provide required features
>   */
> -#define OCSD_MIN_VER ((1 << 16) | (2 << 8) | (1))
> +#define OCSD_MIN_VER ((1 << 16) | (9 << 8) | (0))
>  #if !defined(OCSD_VER_NUM) || (OCSD_VER_NUM < OCSD_MIN_VER)
> -#error "OpenCSD >= 1.2.1 is required"
> +#error "OpenCSD >= 1.9.0 is required"
>  #endif
>  
>  int main(void)
> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index 576afb8ebfb6..45f6d54197b5 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config
> @@ -534,7 +534,7 @@ ifdef CORESIGHT
>        endif
>      endif
>    else
> -    $(error Error: No libopencsd library found or the version is not up-to-date. Please install recent libopencsd to build with CORESIGHT=1)
> +    $(error Error: No libopencsd library found or the version is not up-to-date. Please install libopencsd >= 1.9.0 to build with CORESIGHT=1)
>    endif
>  endif
>  
> 
> -- 
> 2.43.0
> 
