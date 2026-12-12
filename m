Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049710;
	b=IFeMpfLUVNj/PMMHZRXOrWeWqSHvPcUYO32yjmKuTbpGB1WoHWZZZYU4JqQnftsogpe2
	 +l5A9+F2mNQJjNCSetc6SgPrj/FE7JVu/uupfuUMWUgX6nMkroMwJt6pRBEVi8Ob9s7TB
	 eMY0mqnFALS9D4umADWvjPwo26uqBcRSZdKFwvAGDdwgr35Zwsg94z3wYPUE2+XPZ+6W7
	 hzY5qECmithZ/JfPHZ+gw0Ta3+HUKf5tm8IKpAKnQflEZCrVLOg4yR+lJXofmdIVZA9rV
	 paIItcLhIht7nlJsDmyWuKsR9+zPfR0dy1NiaohovH0jbMgQxhaGz1FjpvaYUBJqadw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049710;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yw88j3/IIsg+5raDo2BF3MD5y87Mtjn9J786w7BO7MU=;
	b=ggoL+JDii/ADbZ+cIEJ2tlxUrKy7QH19OhkV/DNaAUr4SJk+vx/UFv3kTvSLhVtA8lVQ
	 6O7ZH5Ffo4TT+GC//upJ5/SSYVBptV3uD/JeHyqYrSep4uly0YTFy7kSWkC3SDyY/2XjS
	 xDcvAWCD4uG9X4ZU1Dti9e21RXAkCf5K0Im4LRPu8bJMvClvDlFGGfK+GjancGkE7v1gn
	 GbYA7tc3iEDDSNs/+G0pN/51lk/n74+odZ2WEq5hTD34ZwH4X6XSQusHD+6eWpQZhYbOT
	 I3EWJhI6Js4co2bLkwKYxRttZlNeW5aaPJidN+RkQm3ga3RHV72LkHCJeY50NoRQA7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emgUD5r9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35CA606A31A;
	Sat, 12 Dec 2026 04:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emgUD5r9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C25B1F01562;
	Sat, 12 Dec 2026 04:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797049710;
	bh=yw88j3/IIsg+5raDo2BF3MD5y87Mtjn9J786w7BO7MU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=emgUD5r9WrHob/JgEO/q/bZFMXtjaCF3tpRjBP/VAT/FR+so4Z03Thvr2AB/2LS55
	 LwXFQAJQfbWL30oGdrSdBN4WhBbvDBPZJWPx1O0kFFkU/DeCJbUcMLctT8EEUgfE0x
	 ZnTgoAUlypoSMA5D6EeE9CzQK8pe7Psp9rZBuYYFpadICIAmFqUuFnDrN6hn1BE76A
	 xLMCMopK7ntXNjVjjR11Y9E7qQ727WWPRCasLbZ2xNnOftH/G/sGDmSjNzfOIrCGFs
	 a+JfQnQ6IvWesNbuX00PbU4tEoUbPUow+EiKik0eNSdSOaKYAqlfV9UMqdugvGUNF8
	 LJFFmJW7oC82Q==
Date: Fri, 11 Dec 2026 20:28:28 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v2 00/26] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Message-ID: <axzNbFXFXMyuWGZW@google.com>
References: <20261210074926.84472-1-namhyung@kernel.org>
 <CA+w=M=TsT33pbUUO7_Lm62vdG2id=wVDwMAmDfKBJ0OxyD7sNA@mail.gmail.com>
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
In-Reply-To: <CA+w=M=TsT33pbUUO7_Lm62vdG2id=wVDwMAmDfKBJ0OxyD7sNA@mail.gmail.com>

On Thu, Dec 10, 2026 at 12:27:38PM -0800, Alireza Haghdoost wrote:
> Hi Namhyung,
> 
> On Wed, Dec 9, 2026 at 11:49 PM Namhyung Kim wrote:
> > * Addressed mailing list feedback from Ian Rogers and Alireza Haghdoost
> >   by removing the extra per-DSO lazy lock via consistent lock ordering,
> >   reading the symtab type once per batch, and freeing cached symtab
> >   pages after full name loading.
> 
> Thanks for the quick turnaround. I re-tested v2 on the same base
> (114463420e8a) since 24 and 26 changed quite a bit from v1.
> I also ran the concurrent lazy lookup and the new
> cache tests 40 times under ASan with no failures or hangs.
> 
> Same perf script run as before, 3 rounds each:
> 
>                        base           v2
>   eager time           2.18-3.43 s    2.17 s
>   eager max RSS        332 MiB        332 MiB
>   lazy time            1.91-2.08 s    1.91-1.97 s
>   lazy max RSS         182 MiB        182 MiB
>   lazy openat          1,223          52
>   lazy pread64         891,775        891,182
> 
> Output is identical to base, and the numbers match v1.
> 
> So the Tested-by you carried over still holds for v2:
> 
> Tested-by: Alireza Haghdoost <haghdoost@uber.com>

Thanks a lot for your review and test.  I'll send v3 with fixes found by
Sashiko.

Thanks,
Namhyung
