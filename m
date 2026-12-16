Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408276;
	b=f0JrRPprg7kCKecTtVnvnOXBmytpmgLg8qQdKzELSE05WssMB2O6dDEVbxHsp7SKcdZO
	 6Z7Sqw+Dwb458nbyAtrpRf+UZNL5xHrgKVEbU+0PMP18jeHmXfZyK/SE5JQ4+aybFSGZh
	 g0u8AN5TUXGADCu9kqT9phORSlL04l0ASUgdrlHAYsfki3DIXbY2wy27SQcAS6VsBrRac
	 gAs3eYMfcGuvgXHyoJwJyOKs8qojCw0FaO1v1WvNVZVX1yyF9g+ksjejz11Wan/Rd2s8m
	 kIPhQfKjvnmILmo5+btbXczFxV37V9VikC0Nj0zdkoIJ9lKMsyfKv/slXw31FyaevVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oZjwZWeg75W6+OwuNvefIokr6AxCWe4pcm5f8Hsq3Bg=;
	b=VneSrIXv0/rpnHco4Z1+/y2s0cTp5LDnZ9ozE1c255tMvIJa7ecXBOTLBTa+Paw//f7X
	 /tNJSUL+WVBpTsmAlSou8F/0jN938Z+GbT91KGd76VM4Rrf+ocdPqFo+aZX6IzGxzaZ80
	 C0uOxWGf9qAXJPshwyupfTKC1DsipNNA63Yq34ulRRgJ80I6CzkRcjYDmxBeKF+kQCFZ+
	 YUP8vQaqlpxQY0NLFm1ko1Slxo/fzu2Bt9Vl5qNbkadjQ41xzVVvf8e4D0YP2mCJmtC1x
	 exBtvUFNeiXkx1aJJIU4nYeWkE4qF8YrI8pzOcfHsT2ODR9ElMeARxr90jocXlrvfVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpcPv4YA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAA8606A326;
	Wed, 16 Dec 2026 08:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpcPv4YA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F8CA1F0156B;
	Wed, 16 Dec 2026 08:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408276;
	bh=oZjwZWeg75W6+OwuNvefIokr6AxCWe4pcm5f8Hsq3Bg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VpcPv4YAXnekYeZJh5jXFQj9dMJaYBxCZxZXeAJSQ0NC4M+1xlyzIwCkesi6blSwJ
	 0haTv4SXp8PZYZh7QOmqW7ugpPmjYHhtCKMb7COxoIxMWe+lXuXvtHIbdPAlvZgIWk
	 4UlfJg1I7tRvAXJFzzSMSCJ9nkOxX9ONM2X8cVp2+YDsjtSe/07qAmTGqRZCe+1CT9
	 1KEbp2bETLH738u21prDQ57pn5HCnMqOArJ2PcnnXWfjukN3DISipOnMm5oHa51JfZ
	 Ko0uYe6JOhG8iykTTT1tqj8H6QPKM6mVJPq27hasjiqWqW7WiQoouX+mGg7xeAsVBP
	 3DvnAdAgP7IqA==
Date: Wed, 16 Dec 2026 00:04:34 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Ian Rogers <irogers@google.com>, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v14 11/24] perf config: Add core.lazy-load-symbols config
 and CLI options
Message-ID: <ayJGEuN2NDvVMWUO@google.com>
References: <20261216055313.281856-1-irogers@google.com>
 <20261216055313.281856-12-irogers@google.com>
 <sashiko-outbox-272356@kernel.org>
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
In-Reply-To: <sashiko-outbox-272356@kernel.org>

On Wed, Dec 16, 2026 at 07:10:16AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf bench: unreachable lazy_load_symbols restore in
>   bench_symbols()
> --
> 
> commit 36965c61691284292f8b7443b8370ed60c64e835
> Author: Ian Rogers <irogers@google.com>
> 
> perf config: Add core.lazy-load-symbols config and CLI options
> 
> This commit adds the core.lazy-load-symbols configuration option and exposes
> --[no-]lazy-load-symbols on several perf subcommands and the internals/symbols
> benchmark.
> 
> > diff --git a/tools/perf/bench/symbols.c b/tools/perf/bench/symbols.c
> > index c5043fc081982..0dcdd09762117 100644
> > --- a/tools/perf/bench/symbols.c
> > +++ b/tools/perf/bench/symbols.c
> 
> [ ... ]
> 
> > @@ -238,17 +240,21 @@ int bench_symbols(int argc, const char **argv)
> >  	char exe_buf[PATH_MAX];
> >  	const char *path;
> >  	bool orig_demangle;
> > +	bool orig_lazy = symbol_conf.lazy_load_symbols;
> >  	bool skipped = false;
> >  	int err;
> >  
> >  	argc = parse_options(argc, argv, options, bench_usage, 0);
> >  	if (argc) {
> >  		usage_with_options(bench_usage, options);
> > +		symbol_conf.lazy_load_symbols = orig_lazy;
> >  		exit(EXIT_FAILURE);
> >  	}
> 
> [Severity: Low]
> Is the restore of symbol_conf.lazy_load_symbols after usage_with_options()
> unreachable?  usage_with_options() is declared __noreturn in
> tools/lib/subcmd/parse-options.h and terminates the process directly, so
> this assignment can never execute.

Ok, I can delete it while processing the series.

Ian, I think it's ready up to this patch and the later would conflict
with my changes.  I plan to merge 1-11 first and rebase my series on
top.  I'll drop the first 4 of the v13 from the tmp branch.

Thanks,
Namhyung

