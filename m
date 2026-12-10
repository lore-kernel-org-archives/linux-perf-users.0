Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876964;
	b=ZogasBtEzkJWKRjriH8hL10+Mf9KnXlwjbG1zO2UK2iAjFziFADOebEPSjPLKW3OLVs9
	 OQ5UzTYpSoRRPxxJgFoAAgtHgV//EnyUxtXNIpD27cmjW8bnjLvtilcZglk2uwNpxGw+h
	 zo3IZWq6Pto6DOf/KbY3V2MhHeIhj+L6USmWLVgtEDwl0ZwSFNtGRMB1t/sfEDhpQhnkm
	 edH+ejmKI4t66NZsZfGVju5brEyIlKRmqw7zpSmEYhmqT5F3mKOQKQe5v+6Q5oyAMxuYN
	 YxtvOopX1nIV46QakKRA4xavPIArjGV5LNAK87tKakcz/cDO9qJ/eB6KvlPP83y04Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876964;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EOQ4sULByQY35+jZeaIu0WdLjdkQbwVWZOyJmvwLkS4=;
	b=5UlblzeV856wKLtkRfV8XVrQa5NVtNKuSkWZvqpyJmETpKya6mOtiSHdH7ZaceeihXDE
	 fWODGwhHwhachLAZbD5jDwM570PBYIUaaMsB7fHSi2znTeQC/dDzG+T6YJINwOdS6l8+R
	 np06CQU+6yRuc9w7nNjGe+/AIMLv7Zbn5ljOYMEF/kj+dgmLiq/dpqZjmHV+ftRMAOyBI
	 pe5uKLMzuJXVBgzEZ0VVUWRT8qx3tB9MnQamZ6nipUDa3MzVwidU/Ppm8tkeilv6sL8eM
	 3J7c+UPmdI1NC934PC7zijaxJReLZifL98mIilZN/Yfj01NkPgjPbuiFl6z22cvcwXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0QjLj6f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE35606A31A;
	Thu, 10 Dec 2026 04:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0QjLj6f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE261F0092B;
	Thu, 10 Dec 2026 04:29:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796876963;
	bh=EOQ4sULByQY35+jZeaIu0WdLjdkQbwVWZOyJmvwLkS4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n0QjLj6fi3Kr/pbGdytTd4JPj35whiSElp3eU2M9bxvTvdBofiMAcS5RpMFc9KzLA
	 WqiwbJSHOm741ijKnyZ8joJbPsFMjQF+BK9yYHVK/vHG7Q6yzV/UGr0A2HdKqmfq9U
	 tarOQ6mrZyZEWLB/IEj9vMLU6eBqSq8NPm4iVesDcBg+s4FYxD294kJ20gzDEny2M1
	 fg2P6YftTqZ64Nf/QA0cw9glgCI8UmggvVT1tKKTbhxIJYeRulTGCckl3WbPygWKoB
	 V7TCiJlLFKzuVBU1PD+jZTj7N/BvWnUNanGSKJDuOVfDlVGn1s/tHOgNvIiMILsNUZ
	 1pOJwShciiQnA==
Date: Wed, 9 Dec 2026 20:29:22 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v1 00/21] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Message-ID: <axoqooq6Rmf94j1K@google.com>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <CA+w=M=QMQBwoFN5KVEc8MmsNShi1hZZD1douVYKBxSF0xYkwkg@mail.gmail.com>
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
In-Reply-To: <CA+w=M=QMQBwoFN5KVEc8MmsNShi1hZZD1douVYKBxSF0xYkwkg@mail.gmail.com>

On Tue, Dec 08, 2026 at 12:20:34PM -0800, Alireza Haghdoost wrote:
> Hi Namhyung,
> 
> On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim wrote:
> > Previously, lazy symbol loading opened, pread(), and closed the symbol
> > table file on every symbol name lookup to avoid interfering with
> > dso__binary_type(dso) in the DSO data cache.
> 
> Thanks for the series. I tested it on perf-tools-next 114463420e8a
> with gcc, clang, ASan (with leak detection) and NO_LIBELF=1. All tests
> passed except  the "Lazy symbol loading tests" shell test. it fail 2 of 31 runs
> with clang on the --children comparison. That's the [vdso] flake Ian
> fixes in v12 03/12. That fix isn't in this base.
> 
> I also ran perf script on a production recording (338 MiB and 524 MiB
> binaries), with and without --lazy-load-symbols, 3 rounds each:
> 
>                        base           series
>   eager time           2.2-3.3 s      2.2-3.1 s
>   eager max RSS        332 MiB        332 MiB
>   lazy time            1.94-2.00 s    1.97-2.10 s
>   lazy max RSS         182 MiB        182 MiB
>   lazy openat          1,223          52
>   lazy pread64         891,775        891,182
> 
> The output is identical in all four cases. The series gets rid of the
> per-lookup reopen as intended. It didn't change time or RSS on this
> workload. Almost all the pread64 calls left are from the load-time
> alias pass. dso__load_alias_names() reads both names of each
> .symtab/.dynsym pair through syms_ss->fd. The 338 MiB binary has 429k
> .dynsym entries. This series doesn't touch that path.
> 
> My earlier cache prototype didn't help at sample time either.
> Buffering the alias pass did. Based on my measurements, a short-lived
> buffer on the loader's open fd took perf script from
> 2.65 s to 1.90 s for about 1.5 MiB more RSS. I can send that as a
> follow-up on top of this series if you think it's worth it.
> 
> For the series:
> Tested-by: Alireza Haghdoost <haghdoost@uber.com>

Thanks a lot for the review and test!  Really appreciated.

Namhyung

