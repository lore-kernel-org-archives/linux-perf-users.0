Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935447;
	b=jHgk/jfEKorPeLrBVfJ3c+ZHyCK9Vgth+PP/L7/Q8Be43kC9T2nKFfCLizZHaSZ5A0oD
	 vOngseQ19KwqE78LXO/5U+qiyMpuWmEATr54lkAiJYseEYbuxomWR7oMIg0bLY1HPB/fu
	 8epRjcnrsiIq9LLSEmUlODRB5Zsx2jxyWFZEWTzGFtKv4QMkzzTWOW2jmtaB+x2LiWHvo
	 epyh4qcdoYgWC4UfaIGGQjAfMt/Ma9/HZFWhCr6Xucj5b/Q5tTY2mwspoQTP8RSJf5h87
	 uia4QjUo6yY9nbOwqKluJlvAzsajbUlPVNhCn8C2immmffgeJXXnbITiNjDVAosuUYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935447;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YMirrO9TmhQSrsLv2oa8yb77IDcY9DRE89yFEl9rsjM=;
	b=YzpgCvVlDy1AF6KBj6eUMPuNswPp27hz2tTQ1QKAJpznxkD7mfQYhiAMMEZ4lbSArihA
	 XNBf03v1UCgMFrV/94jHOxj9+JHTVwLe0/NmwRgSIeHcy0S9jo4TVJXCmrVPN6/+qtcYc
	 90S0tL/0uqhKudxTc8X9No2yGljiY5+/0YU/TI4GyyDUxrzFv4aAQF9abVFHaERp2Ibga
	 E8ZzstlVz6Osgmu/u2Xbz8Wnnro0pbTzmVdkpXA1hLQJxqr4ERmNObndu2l4/+0qlBLRI
	 Vepym6CFX+D6mK5HaNozXI57fKQM9E0twtJpjxxrcQ+iRtJD6VA1rsdIiI8joFau2Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFAfvlC6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5CA606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 20:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFAfvlC6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5163B1F0092B;
	Thu, 10 Dec 2026 20:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935446;
	bh=YMirrO9TmhQSrsLv2oa8yb77IDcY9DRE89yFEl9rsjM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PFAfvlC6syLn8ItYVSP5GVCsoyaAnC4vcSaCNDJxgW00O7vTTMqEkUTyso7MR4G8o
	 a6KWu867IT+ld8E01bM30lncMDCLQPijsk7QK0PDE+5ELxoJ5h5bj4JEesLbHSlIqH
	 AX+HgYM5bl7R4FxC5H0CurMHik5bU9rG3BBMGdcoPJ3+3gRJbwgu+PHrfx3fglCSqX
	 z8yx4ps9ESdPNwA6NXIdHitl6DekMIp/iZ+2wnLVXZtEHxkys1AXzdae3sm7Z1+YkU
	 5kMTMk/ZqnFTWDbu5DpmzzxDznf0LDlRLo+a5PkibOJHkUpmmp5qA/PW7UBZJL4EBJ
	 C3gipdjW2J2aA==
Date: Thu, 10 Dec 2026 17:44:04 -0300
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: Re: [PATCH v9 4/5] perf annotate-data: Cache the per-instruction
 data type resolution
Message-ID: <axsPFL5ErArDzOKt@phoenix2>
References: <20261209204948.22110-1-acme@kernel.org>
 <20261209204948.22110-5-acme@kernel.org>
 <axocgWApEpGBLxDY@google.com>
 <axsOqa0cv4Qbs1OG@phoenix2>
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
In-Reply-To: <axsOqa0cv4Qbs1OG@phoenix2>

On Thu, Dec 10, 2026 at 05:42:21PM -0300, Arnaldo Carvalho de Melo wrote:
> On Wed, Dec 09, 2026 at 07:29:05PM -0800, Namhyung Kim wrote:
> > On Wed, Dec 09, 2026 at 05:49:47PM -0300, Arnaldo Carvalho de Melo wrote:
> > I don't understand why we need the kind.  Is it just for the fused
> > instructions?  Then maybe you can just look up the previous or next line
> > if it's not found, no?
 
> The kind is mostly for the fused case, plus the two other spots where
> the sample verdict and the instruction verdict at the same address are
> different things:

But please take a look at the patches at the start of the series, those
are fixes for problems found while developing the cache, lets continue
discussing the cache merits, but the fixes don't depend on it, so can be
considered on their own merits.

- Arnaldo
