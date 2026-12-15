Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353971;
	b=srapk3ksaSn1s3Di4tf0dgID7L7sBVaxMTPD0gCmu4KWDIM54fq6/YqvYcMe/dcfQX2p
	 YkWnjaX7rq0qcD6yQUuLv861rlli322vhVfQ401XrSDy9dNAVLMyQiTHUA/EKe0XNrCM2
	 CPbR8BIYrbUZKx5ooXt/CdFh9yZSxnp7MbNe5PT6synd15KYDHeNHZNgSJpZB/FsYqk8P
	 MBra8ptRSIqZtScEFglqD6TL5JiacY7x2xPw35DZHoB8Kyxt8yE09P1/VDsoBIAGkL2rj
	 oSsXHBEgewRNuJ9Fjsf9PIG5pFbwjPMO/iSCXA4+B+I5ELMcsUnjv2M8HD/IA/zBaHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353971;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e9othB0/oErlG8uQyAaC/49ZcSGn+185vgMMsD9MeBE=;
	b=N6xOEbnM1PEjyzJYhIGMe/wgvm4YIyid837s+ftZ0W+KAElV4GS9FVlAWRfmrmCHMmbC
	 0tISbYSn/bMJ2bzTicJkPPlL7GKO8X5JQb10h71+d8BpHUiKwWAE/BtAEwQ18ocG5/jiT
	 L6sF2g9ybd8MQhuhnP8btOhM1eHX71Jhlb0Bsbyehv9mUtItVG4tdnBUkKR+2cxII5CDp
	 +biXEDqqurK70hspPWyjvk9LdGXe/BrXQegBMQTYYz0y2G/3+WhR2YFuopGdVy+f8TMUw
	 +xMDTi8X1UnTcRpD+vtM7dhXQVSm4AaSlayfbvk2PKi+55JRraHbNCbFkoFN9Hwd+SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxx3hZ95;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56369606A32D;
	Tue, 15 Dec 2026 16:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxx3hZ95
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C88DB1F01565;
	Tue, 15 Dec 2026 16:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353971;
	bh=e9othB0/oErlG8uQyAaC/49ZcSGn+185vgMMsD9MeBE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mxx3hZ95nMHnpWLiyR7dCHx1tq3yOQ/lmmUg8KLbQ24Ddy+5DHsguyXRNc9cBaVAj
	 ZxHVygDb9CC8f+DfbalWDequF0zJ3yYWN+BeQjesIM77tABfpzteelgqdA7WSfv/GJ
	 HQe3ofPNucGOFS4Aqi1j8eQBN43RUAS0WqJrks8Un+fqeajstP8jYT7W6NA+Z8bMx7
	 46Uw4MynSrQ97N1GJlHc2ZNScjvO5utkrM4ej1/0qREQD3gS35S4S57KPO1V97LlZA
	 wrPLkE53cd4j1zHu42w0G5zhxhh7amonahZhOU7RBZpMrYtbLdvttHLYZroUfmkocG
	 OgX6Uf/skM41Q==
Date: Tue, 15 Dec 2026 08:59:27 -0800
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
Message-ID: <ayFx70vmWfAxqcQJ@google.com>
References: <20261204164752.853673-1-sashal@kernel.org>
 <179654151587.3099664.17751006330912880418.b4-ty@b4>
 <20261214203934.2469454-1-sashal@kernel.org>
 <ayCrpX097Kxubzhy@google.com>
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
In-Reply-To: <ayCrpX097Kxubzhy@google.com>

On Mon, Dec 14, 2026 at 06:53:25PM -0800, Namhyung Kim wrote:
> On Mon, Dec 14, 2026 at 03:39:34PM -0500, Sasha Levin wrote:
> > On Sat, Dec 05, 2026 at 11:18:35PM -0800, Namhyung Kim wrote:
> > > Applied to perf-tools-next, thanks!
> > 
> > Thanks! Could it go in through perf-tools for 7.4 instead?
> > 
> > b3e9c396d0ac ("perf build: Make mypy build test opt-out (NO_MYPY=1)")
> > is new in 7.4-rc1, so without this 7.4 ships with a perf build that
> > fails at random where a recent mypy is installed (2.4.1 in KernelCI).
> > Their arm64 perf build of mainline has failed this way in 21 of 29
> > builds since December 5, the last one on Sunday:
> > 
> > https://files.kernelci.org/kbuild-gcc-14-arm64-perf-6b1ed5201849c4b8720d6d9e/build.log.gz
> 
> Arnaldo, can you pick it up to perf-tools and send a PR this week?
> I think we can keep the duplicated patch in perf-tools-next rather
> than updating the branch at this point.

In case you need it,

Acked-by: Namhyung Kim <namhyung@kernel.org>

Thanks,
Namhyung

