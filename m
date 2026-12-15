Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313112;
	b=x2Fhq1YYaqsvr/o0eN33T3zcg0tTpAJM01jNh+lQS9rgWM4dUcqKV8jdbWhiD5+KvEua
	 Koik6EjzeKj8ftHPP89Euf/XrG0QYWE0uUpSUQrO1ylwrKz2BawXV1ji4MKpyTtXSmxA8
	 c1xghJC6iKxOhcnZL3bFNrfhdarClxS7KB6nhURWQspbrTrXZCEO97xOrCok6lZ6MluWR
	 FXQXAk/0BC0GRSdLv15JNc8C0GGfhSR+qduwqRqV1yKWK18HlXRRlkSLQ8x0WM5j4zRTH
	 FD7L/MrJt4hHtdfRrh3Rc7EhNtPCGMxTDzkGaEycTsSWT1ZBWzwPoLWseYWwQ0TNBDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313112;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wW1J2Df/24iATh7TBz4t6FQe2H3lynAJLEErcczUaco=;
	b=W2+8swnrf20Rn+G256QuD0ESv26eOYFhcY8fXE0MJszmDUozL6aYBH+nP8IWO+o7llfR
	 5UFyiDgeLOlU3glX0lNXgh/ZOWhXTddLCK1xrt1aVoxHemFJgSS5WHVwlpy3zKL6PiwU+
	 t7O7ZcCQsHky4gsLVbmzDHWEPLzL6OaI8a76+5DMswP+L8NHTIOovM1+b/IEbFAnY+RrZ
	 4GJyBv7/naOmuEHli2eOB0W0jpIQT1AE3SNxCPAg/Rej4AZimH2d0ZankHpSEEHdS/Tk4
	 LWKi/fVq3vaibTS+yZr15xoBx0p7+Kk8c0TIGvPga532JuV3CldaiXql5N9KCNoIQqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=lP3Hk32M;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4632F606A31D;
	Tue, 15 Dec 2026 05:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4632F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=lP3Hk32M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=wW1J2Df/24iATh7TBz4t6FQe2H3lynAJLEErcczUaco=; b=lP3Hk32MHMSPRBEFbMWg0/eVBd
	5a8wrMuCBPkqTKXw+uKnm4xaSSs6/R/ldlHj27DsoEWC2BUPYD6whFFA8w0KLJBVWO96PLtdQ2Zoy
	z+sGO9Da5WqcTvNuO9bdICqkxzuKBSFrBvXXdjsANJ3/FLREvadZWnkaUE2bhWpwcaCQfEZanRnAT
	mVVS5r5y1/9O/4bkfbJ+CPd+78hLpQy02PvPtiDn9eiMce10WfTOPXCJso6JtJ+fzcap9YqehPaXG
	VWrkncDG2E+nv+ZrgMC4GboS2PVhwkAxg1rExDZBx8jNXxH++x8xpqMf68vjz4FtaRvcEeHqd9XIo
	RW7vmVdA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdLF1-0000000AbQH-3rT0;
	Tue, 15 Dec 2026 05:38:24 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id B7A063003C4; Tue, 15 Dec 2026 06:38:22 +0100 (CET)
Date: Tue, 15 Dec 2026 06:38:22 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Uphold Justice <justiceupholdyqm@gmail.com>,
	linux-perf-users@vger.kernel.org, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>
Subject: Re: [PATCH] perf/core: drop oversized PERF_SAMPLE_RAW records
Message-ID: <20261215053822.GV2668804@noisy.programming.kicks-ass.net>
References: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
 <DNL12OTQJ15E.27VM0UHT4XN7X@gmail.com>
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
In-Reply-To: <DNL12OTQJ15E.27VM0UHT4XN7X@gmail.com>

On Tue, Dec 15, 2026 at 04:39:45AM +0000, Alexei Starovoitov wrote:
> On Mon, Dec 14, 2026 at 08:17 PM Uphold Justice <justiceupholdyqm@gmail.com> wrote:
> > Reject raw records larger than PERF_MAX_TRACE_SIZE in the helper.
> 
> Nack. This breaks existing progs.

But those progs are doing nonsensical things. Breaking then is the right
thing, surely?
