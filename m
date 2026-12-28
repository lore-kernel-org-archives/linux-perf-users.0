Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492167;
	b=rgc21gQkkDM+a2fzSGmxUMwsvRG5cVbZHZE6k2ciqAdj6GKiJeiaTVDWQRDgWvskxn1j
	 nn1DQcJlFgdAhuiOO+rFIDSFyNpNqQ1UZ/cx0w9NvSXH1XZpDpRa9BvvKmov+ZEWw+Wtn
	 +ZzzuSNJzgYvnGteQYaoRrJ+iYzu8K1r02SIaSskqmA6uvK0knWmCNc5Zs2wnhOEPTydd
	 H4IJNUwp0Ju+pymDVprznQ6xczAwEs4tT/msNqOkONTjzS/UdhBH46uKG4zhIipDP/d/z
	 smH/4zYqqDe6soNi3OKK0G7plxhNdu6ZPVLydJ8mYBI9PW6CURYcNlm4gGtfsxL9Blw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492167;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iiM8Yc4QjYOJUUKxjJMkiIa5RHjnmDAduc7GgrDIcgw=;
	b=THoRSFK6HYeC4uQhs4pU8ygHCK9K8mdttor2x+uveyJpIJ+8xYfgexh8TtWsWkKBBDQY
	 G7WRbTOmPKVXT1FQxJY9sg8FF8t9G9ary+fyK6+MGFaTysuVUoTrIT7qLn/yEI6qFMtq1
	 XndjrNn1u7Mr6oW5aMiLzxCVimsCk6WTJzfLWcf7xuIhrcZ8sze7IivrAd8k9h925i9XF
	 jOptRdnhBqAhv324BHF521sM6FL1/qUd5NmEObQIFQnMSoz9QMaR6pA5HzSI1tAAxXKbt
	 vPdPKdIqTizuySdDxBdJcOheNsDoYXcvktCxlctNpuDHBwutEuU2pfMQCFObNJ0yhqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nt8mHvc8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63507606A68A;
	Mon, 28 Dec 2026 21:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nt8mHvc8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D1F1F000DA;
	Mon, 28 Dec 2026 21:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492167;
	bh=iiM8Yc4QjYOJUUKxjJMkiIa5RHjnmDAduc7GgrDIcgw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nt8mHvc8WlJWcgd9oYb6zNb3b1WCX3sf1+Uu9QgZxfLnLxlxnlc8TWdfPgZ08KyaD
	 FrplIxLAZLqPsnOlLfLMSycXHOcdFHbkn7I5daJOj00OTcGgovBmFAJoLS10NccgYA
	 gpVb0djDG7Mi+lp5Vx/jbfhpLFNMJRj1LPMceHu4SD9ds7sTw3RphQ95zLem6nO3/8
	 vlo1obuICIhyPXq0RGZRUWUweVP5A3ivxHyVvSMBY4s75X4V5kcjJIN/XAADl/i7Pu
	 6cFL44md818VZeNt6LleEJ9walRMw3RH8hMrWXBY82hjOYoN8PGQV92T3m1PHqxAEc
	 Hf1GuDcYKARgw==
Date: Mon, 28 Dec 2026 13:09:25 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Alireza Haghdoost <haghdoost@uber.com>,
	Lalit Maganti <lalitmaganti@gmail.com>
Cc: Ian Rogers <irogers@google.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] perf data: Add --to-pprof conversion support
Message-ID: <azLQBVTpLCpk7qaW@google.com>
References: <20261219-perf-data-pprof-v1-0-c5c33b07f64d@uber.com>
 <20261219-perf-data-pprof-v1-3-c5c33b07f64d@uber.com>
 <CA+w=M=SatRQMcV9vD_wtc0vbBWF5uyZwhRe-4rSYX6NpS1BZCA@mail.gmail.com>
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
In-Reply-To: <CA+w=M=SatRQMcV9vD_wtc0vbBWF5uyZwhRe-4rSYX6NpS1BZCA@mail.gmail.com>

Hello,

On Sun, Dec 20, 2026 at 07:35:28AM -0800, Alireza Haghdoost wrote:
> Hi Namhyung, Ian,
> 
> Before I roll a v2 to address the valid points from Sashiko's review,
> I wanted to check in on the overall direction:
> 
>   1. Does adding --to-pprof to `perf data convert` make sense for perf?
>   2. Are you okay with the small self-contained protobuf3 wire writer
>      in util/pprof-proto.{h,c} or you prefer a different approach?

Lalit is working on perfetto support [1] using perf script and there's a
similar concern about the protobuf.  I think it's better to sync.

[1] https://lore.kernel.org/r/20261219030250.741496-1-lalitmaganti@gmail.com

Thanks,
Namhyung

