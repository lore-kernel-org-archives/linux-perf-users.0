Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303208;
	b=EVz4C8UJGSgthMWqPMqzvew3L7pR38aoYdYguN7ePhe5Ru+rCpkWoIWjJjCwFDGvPsF/
	 yIzGSnbUqFhi7hUIUlzHYf/EhOrh0OzqxAkqbz7AxhToXn1topGj5nSwdIV2exzYoSLtV
	 12Fb7cMI8pR/+OryYZqGUG4gmxzcnS74ShclxXrWWxxMNebFev0lb348laLJTON9DKACq
	 DbwcZXmfG6X/mxw3GOGMh7XAAxs7iBbx4iZdokWxuCk9y/aE/dLvoS1l8XDxFxLwfX8ci
	 UMTgKkmP/J3tndBwA2ckhMISaVy4nw75adQ3L+STGqrYJ92TZMNFPAW4dp5mCUeWhKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303208;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lt5PDIfm2ahS09a1ayf/ZbBM3mtzKnS/pX0GuCWU+CM=;
	b=hb/35mCI96kAnN2RT5ycEdhH94MPeyi83wc4+GgVXt86JOtBqM/H/jIuUktdpU+bQ42r
	 /xFtIvuRpkhOriD3TH31niEF1gTwPlj3JbGZOfUemG3/twMgzpOgNtdLWpvp/84WSKPd7
	 uo4+BbiRz8k2j34vyPhVrGYKitCPNIzCC2zXkZ3/vCnvKKjWWep1YYrNonN9L9Y1+CEs8
	 WPYNM03DieZUmw/utr/+gZ0psBhEHTiGpE+WqnFIs8Kg1Md2O7pS2BVVedD0QuINVyPKy
	 1accK5Bs+DZ61arfmnLwmAgpaNgXCu3TC1toPjwY3aKW39qhPjY0dlvDTt5V8yMmSZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+OpaCRY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB6F606A31D;
	Tue, 15 Dec 2026 02:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k+OpaCRY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D95E1F00936;
	Tue, 15 Dec 2026 02:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303208;
	bh=lt5PDIfm2ahS09a1ayf/ZbBM3mtzKnS/pX0GuCWU+CM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k+OpaCRYhbVymYcvAvrD2VhbXBP7dHXJwNwVhboamXaiv2UGqaKQ1sxN6fOcmRjUS
	 EH1KxmR9pkWXtBJUqXjHOJeGooapV6hTULC8BGRNFMnTbE5i7ZRvzsxZQ3fLZzFY6D
	 5mW0sgRPSXPl1cHgs+kPEgnuuv4kXUOoaEsnhHuBTgcShz0iJFf0t04kVd9xiwquhO
	 68Z1V+j/WUyRnsWRqJXbN0z/Z4okW5ryorzBp7ioH+U1BIhSAA3ghVc9SuHfs4p8zl
	 16UxNQM0V+wnOL2WYuarSkDyBj+v/VGFLLGQjF1iCURnhkSb9OmI/+jbTSLYiXeBnt
	 I0mJ9kpb7axog==
Date: Mon, 14 Dec 2026 18:53:25 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Sasha Levin <sashal@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>, Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH] perf build: Do not use the mypy cache
Message-ID: <ayCrpX097Kxubzhy@google.com>
References: <20261204164752.853673-1-sashal@kernel.org>
 <179654151587.3099664.17751006330912880418.b4-ty@b4>
 <20261214203934.2469454-1-sashal@kernel.org>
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
In-Reply-To: <20261214203934.2469454-1-sashal@kernel.org>

On Mon, Dec 14, 2026 at 03:39:34PM -0500, Sasha Levin wrote:
> On Sat, Dec 05, 2026 at 11:18:35PM -0800, Namhyung Kim wrote:
> > Applied to perf-tools-next, thanks!
> 
> Thanks! Could it go in through perf-tools for 7.4 instead?
> 
> b3e9c396d0ac ("perf build: Make mypy build test opt-out (NO_MYPY=1)")
> is new in 7.4-rc1, so without this 7.4 ships with a perf build that
> fails at random where a recent mypy is installed (2.4.1 in KernelCI).
> Their arm64 perf build of mainline has failed this way in 21 of 29
> builds since December 5, the last one on Sunday:
> 
> https://files.kernelci.org/kbuild-gcc-14-arm64-perf-6b1ed5201849c4b8720d6d9e/build.log.gz

Arnaldo, can you pick it up to perf-tools and send a PR this week?
I think we can keep the duplicated patch in perf-tools-next rather
than updating the branch at this point.

Thanks,
Namhyung

