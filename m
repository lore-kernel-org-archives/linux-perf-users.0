Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880562;
	b=5lB+kouGvscU6EfBLw8t7boj/z2AzzzqfYsfZsBakTpEjWGHgqAZsCOwQ2XJ2lFo5I0o
	 CLDcsFgYCuAmhCNcG4uZX1mkAeg7H3paEU65VThyJsLAsq9y65vQRWOHd8x9gyJvG2dgD
	 AfSBjU3Zcx94zIWObz10N2MnUOmyacdZqQIzF/oSFvsM+L+xq9EkYnlZo84m1YWsMMTiP
	 oMl2XGO4CIPvH+BByTDuXjHBJEMZyVfQ9xRig2C1JA+BiW0bwkCx55uO3+s7Zd2gdDXKG
	 wx6TL/TVbjx+8Fj0x2jaVrCzJFBexZg79iIaRhbo0ohvMCfHdj3HujP/M3ZBTMgwwjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880562;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3om3IUJs8xQHD886ULW70pl6I6a7QtOnr7BZT+Qwq3E=;
	b=sAZfvjL7LBKeX8PrL5P/K7wBMJxfuJz/RwV4gaUkTO5YLL3v6xmmf2oQX5n6HZOTvO1W
	 SoLLP5u5ogoSND54TJUH+dAzyrGdTn2cqzc1G0ZmYhi5O1rQIZCcxX0CWObx/k+4Uh9Q+
	 uvkdsco7QxCjf628G8bD9ZOI8Axk4eS4+p7acTLWQ7pKv1K/2vxWCl2DR16j9R1hMHxOK
	 GGmGc9/55xwmsOF5BcwKXxmhzK4r7TRkanQTwGI2LbNLTCU41fOEbpZqsJsofdsRuxtXR
	 5/CsjAUOtuUnbebn0hr3N5YVHkfnROH1jsK2rdNeGnqlHUsLCaPdWBUWtVn7L7p/itg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrPsn4VL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0293606A31A;
	Thu, 10 Dec 2026 05:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hrPsn4VL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E54A1F00936;
	Thu, 10 Dec 2026 05:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796880562;
	bh=3om3IUJs8xQHD886ULW70pl6I6a7QtOnr7BZT+Qwq3E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hrPsn4VLQDdHI2AOc8HNk5hFE88nMwM1kVKB7/RcX/M4KAstOil9I6pvReaRKiVc9
	 aqRoJ6KE5wr4cegKm62zcl3fDkZtKPHHax+PDeXFkeUMxpcMqTut285RdXY62ld5za
	 PM3FfN7J/tQRfiqVxNUJhX49+UyoJXR28HlkTOquE+Ipe9BQaGvt/34ExsMWx7DDL8
	 zhf/obpTwLZIwPbyPW2hU49y8zgDUdyDNbGfT3VOd3l2J5j/BSBU/YJEY7gLURf81S
	 yCyWYUrxQowk28NxLflfrlcjWFLLUjEHya0VqiOZ35wuqzr2rlU5nXGGoln6tEn7zu
	 BTR0VRbAjiKgw==
Date: Wed, 9 Dec 2026 21:29:20 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Alireza Haghdoost <haghdoost@uber.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 00/21] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Message-ID: <axo4sIjeUNKIpysr@google.com>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261208214508.2300690-1-irogers@google.com>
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
In-Reply-To: <20261208214508.2300690-1-irogers@google.com>

On Tue, Dec 08, 2026 at 01:45:07PM -0800, Ian Rogers wrote:
> On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > Currently, the DSO data cache (struct dso_data) maintains a single file
> > descriptor, page cache rb-tree, file size, and error status per struct
> > dso, assuming callers only read from dso__binary_type(dso) (such as
> > instruction annotation or Auxtrace decoding).  However, a single DSO can
> > need cached file access for more than one binary type -- for example,
> > its runtime binary alongside separate debuginfo/symtab files used for
> > lazy symbol name resolution.
> 
> Hi Namhyung,
> 
> Thanks for putting this together -- it's a nice cleanup for the DSO data
> cache. Sashiko and Alireza already covered the specific issues on the
> other patches, so I won't repeat those; I only have one comment on patch
> 18/21 regarding the lazy_lock naming/design (replied inline there) and a
> quick note to Alireza on the load-time alias pass.

Thanks for the review!

> 
> One coordination note: v13 of my symbol-shrinking series (sending
> shortly) already adds a dedicated dso->data.cache_lock rw_semaphore and
> moves dso->binary_type / dso->bintype_searched to _Atomic fields with a
> lockless fast path in dso__find_binary_type(), which lines up with the
> Sashiko feedback on patches 1, 2, 8, and 15. Happy to rebase whichever
> way makes merging easiest.

Great, I'm also working in the same direction.  Please send v13,
although I don't plan to merge the shrinking part as I said before,
I can review and merge other parts.

Thanks,
Namhyung

