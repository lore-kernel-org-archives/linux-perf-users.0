Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198472;
	b=WsK9+Fn6oYBlIXkCTjU87/a2Q0zEku+nvh7O6x4A5blI3q8va/3r2FX/A/DMmlZ3X2+4
	 41xPT2hWog2PmxWENHIIXkA/541BuWnxvOZPmpLeC5SQBLm1Ha4M55Cz1JTDl4lZj6pR3
	 /xj/6oSGf7kihxThGaoWO5k6jGI1FNv19/Db4mRkBETmzDtuzw+3/VA6h7YUhwWXpVWZY
	 WOaGBqFQBIPBFiDfRygnMEfZ4wVaeQc1P150kXZ5DjrPEivnnXkUevkwsrgEP1sdfU0Cp
	 a5OVbf4vtwgHDhQ94ahw3x5YXa8KyzwAqSSBgWXKq+HhLQjNYbcLsSaI4Mk7sAMVQxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198472;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mUQOyiYlCZLW4dTukLfaomnpR8Q9XChCwP0/bRVs4iQ=;
	b=P4j2f5JRQfu/Ptzw8CVuG/AjZIUpLBCCWxMm08m+wSPoFJ2X/wC36tqdAroiHzGmlfR2
	 kZ+4szND1w9Z2Y7II3I5IkI656c8fnPB/em7P5PzNke+GNjpNWwBK7A0kidyTGzTeT1P5
	 UQBKFDfEsue9QfGTG+mI/EI9OdAmUlO4hcGRsZyNKJr/f7aQH25jGwECpMby5W8nUsoRO
	 NsE3UispoM4XsxmURvT8Gx1LPt9EvYkeZycEo0kLnx3MkbaWz31/mgg4nR8pQ3tpz2CXc
	 Rzwr8CR7AFU5O+OicKgWt/pDdxAvqKP31gDq16qUqs8jOIhPVF4sBfwO8oRvjKDkQuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJXRUx70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0341606A31D
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 21:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJXRUx70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521521F00936;
	Sun, 13 Dec 2026 21:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198472;
	bh=mUQOyiYlCZLW4dTukLfaomnpR8Q9XChCwP0/bRVs4iQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YJXRUx70NqcCbHEflaMvxlhg76s7i0buV4nIT6tgEz9wKVBONWb4BMxUGHAVa2TCO
	 2frmYc/iQAdbKVBt9OFAtN6k6D4aDZNLZbDtvoYP31niRaWV/Sr+VS4uhTvufqeqcM
	 nH+5QYJkzEbuYQDbjLSJgE36Nqwt/e41dyMJOHVQ3d7W6rY8gxMrHmmXp4HE2FSYUQ
	 g+bG8R+NDhQ2GiwzLBE2WV6oHdYCzAucIVgkObr/JQsHq4rjO5SWAMZL60JogD1AqL
	 hzs1cg1Z2yyvHh/a5q3E1zfSUv/XdtcNpU6LH7InzyHQscRRyHi/d1LqOCuO3FtWml
	 xlJHr57D72Nuw==
Date: Sun, 13 Dec 2026 13:47:51 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: Re: [PATCH v9 4/5] perf annotate-data: Cache the per-instruction
 data type resolution
Message-ID: <ax8Sh21Evdvo3Z9t@google.com>
References: <20261209204948.22110-1-acme@kernel.org>
 <20261209204948.22110-5-acme@kernel.org>
 <axocgWApEpGBLxDY@google.com>
 <axsOqa0cv4Qbs1OG@phoenix2>
 <axsPFL5ErArDzOKt@phoenix2>
 <axy7hZZjPCladnum@google.com>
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
In-Reply-To: <axy7hZZjPCladnum@google.com>

On Fri, Dec 11, 2026 at 07:12:05PM -0800, Namhyung Kim wrote:
> On Thu, Dec 10, 2026 at 05:44:04PM -0300, Arnaldo Carvalho de Melo wrote:
> > On Thu, Dec 10, 2026 at 05:42:21PM -0300, Arnaldo Carvalho de Melo wrote:
> > > On Wed, Dec 09, 2026 at 07:29:05PM -0800, Namhyung Kim wrote:
> > > > On Wed, Dec 09, 2026 at 05:49:47PM -0300, Arnaldo Carvalho de Melo wrote:
> > > > I don't understand why we need the kind.  Is it just for the fused
> > > > instructions?  Then maybe you can just look up the previous or next line
> > > > if it's not found, no?
> >  
> > > The kind is mostly for the fused case, plus the two other spots where
> > > the sample verdict and the instruction verdict at the same address are
> > > different things:
> > 
> > But please take a look at the patches at the start of the series, those
> > are fixes for problems found while developing the cache, lets continue
> > discussing the cache merits, but the fixes don't depend on it, so can be
> > considered on their own merits.
> 
> Ok, I think I can process the first 3 patches.

Applied 3 patches to perf-tools-next, thanks!

Best regards
Namhyung

