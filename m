Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627114;
	b=RpPKudXqDyH4TkuoE1fj52h1cPyreq+SnuswaV6wnJW9rWWeenzCkuZ4jXGyaWhRes17
	 wNPm034uakoILFvyafVcZsLndXL2sAPjQujblXNFySbUSX2GXBhTIEajWZoYk1pNrvWQK
	 ulSw0rgAvpdzl2lbHs33XHPgIVo1/11FEHNO9fMWBo0AsyBejPDYzHnddlt9M/obxMLKQ
	 kDwvD0inO0U+MD98MaRNyhjW5NJoLQF+UN9Pag/wyyQNPKfobNA+MUfP5JXglvbeGAkC+
	 IYbtoNDAT5bh4vUrSvAIkdOvF44uwSQ8b7ivPE59Pen0Wyx/qfr9SwraNin50fqWpmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627114;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BlJ31P5qvaz+mBlw1lZxtASuiwequDGxFwLigHIbfxk=;
	b=Rxy2+Bc1xaNA3yM/7hr3sQZYF1DkqLAxWpvDvXSCVglgCDMBkWna8tVuBGQpT2lzdOxe
	 HL55ZXQE4G1C8rbWbvYmbU++V8fWCzTy36P1Bgkig+uuZPuk3LdeAN5nwuzq/kh2MrfIy
	 ZMy3LuMfH4hdSB7p0ZB0FO0YZv8TnpMM3umFbMsx/u4qiu8np0hvmyY7dQ1rdOCF2DNPX
	 Drmbb4tKrnp1eLcj6XRdG3I5wDt+nnuo+kLy7LqMlJhQagLdS6U21/8wMu0JW5U2HWUqd
	 guLR7hxjVzCD5uCDKmlXoa8bpBsyLZQEHA5oiVUW6RhUuOnipCj3Jc7JhD6TIrlh0Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGpstXAm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD48606A31D;
	Mon,  7 Dec 2026 07:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGpstXAm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920921F00A07;
	Mon,  7 Dec 2026 07:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627114;
	bh=BlJ31P5qvaz+mBlw1lZxtASuiwequDGxFwLigHIbfxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GGpstXAm3qkdC0It2TcCMoWBDIFl2mJdhgXPKg1SoMBSvGWemBH0dMD/iJdbIHm/Z
	 TScPG/mL1rgFE8wOHvv6ppuTqa2gaBnwctO/bKUdbcyJWHo1GvFd2l1skB9sYpfZmK
	 gCi5hqYo6UNW5ly+8mEX3yQQCYMKDpM6iBloqCmXgWDpVpejtYLEpEr7Oa1LGxRT6z
	 hPr/roq6XJs8NuzbqbDIx4w2mTe1EwwdXe6vgo7pwPS77ok+mXKaS1liaNjsxp5pu2
	 5c/yYOoDh8utal2jCB+WjrI0xgEsaOgnjJSMw8RuFaYVXpK18wn5uR0InDqSOgbIFL
	 Oasr1yrsnt7HQ==
Date: Sun, 6 Dec 2026 23:05:09 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Lalit Maganti <lalitmaganti@gmail.com>
Cc: acme@kernel.org, irogers@google.com, adrian.hunter@intel.com,
	james.clark@linaro.org, jolsa@kernel.org, mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com, peterz@infradead.org,
	mingo@redhat.com, linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] perf python: Add kernel attribute to callchain_node
Message-ID: <axZapQv27_JKPD5Z@google.com>
References: <20261115003916.1873857-1-lalitmaganti@gmail.com>
 <20261115003916.1873857-2-lalitmaganti@gmail.com>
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
In-Reply-To: <20261115003916.1873857-2-lalitmaganti@gmail.com>

Hello,

On Sun, Nov 15, 2026 at 12:39:13AM +0000, Lalit Maganti wrote:
> Scripts that convert callchains to other formats often need to know
> whether a frame is in the kernel. A callchain_node only has the DSO
> name, so gecko.py guesses from names like "kallsyms", "/vmlinux" and
> ".ko", which misses kernel DSOs named anything else.
> 
> Add a "kernel" attribute that is true when the frame's DSO is a host or
> guest kernel DSO.

Nit: probably better to say "is_kernel" or so.

> 
> Assisted-by: LLM

IIRC this should be removed.

Thanks,
Namhyung


> Signed-off-by: Lalit Maganti <lalitmaganti@gmail.com>
> ---
>  tools/perf/python/perf.pyi | 1 +
>  tools/perf/util/python.c   | 9 +++++++++
>  2 files changed, 10 insertions(+)
> 
> diff --git a/tools/perf/python/perf.pyi b/tools/perf/python/perf.pyi
> index 087da00728fd..5b68d70c5216 100644
> --- a/tools/perf/python/perf.pyi
> +++ b/tools/perf/python/perf.pyi
> @@ -353,6 +353,7 @@ class callchain_node:
>      symbol: str
>      dso: str
>      sym_offset: Optional[int]
> +    kernel: bool
>  
>  class callchain:
>      """Sequence of callchain frames."""
> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index 902157c472b3..3ba3ce0e651c 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c
> @@ -994,11 +994,20 @@ static PyObject *pyrf_callchain_node__get_sym_offset(struct pyrf_callchain_node
>  	return PyLong_FromUnsignedLongLong(addr - pnode->sym->start);
>  }
>  
> +static PyObject *pyrf_callchain_node__get_kernel(struct pyrf_callchain_node *pnode,
> +						 void *closure __maybe_unused)
> +{
> +	struct dso *dso = pnode->map ? map__dso(pnode->map) : NULL;
> +
> +	return PyBool_FromLong(dso && dso__kernel(dso) != DSO_SPACE__USER);
> +}
> +
>  static PyGetSetDef pyrf_callchain_node__getset[] = {
>  	{ .name = "ip",         .get = (getter)pyrf_callchain_node__get_ip, },
>  	{ .name = "symbol",     .get = (getter)pyrf_callchain_node__get_symbol, },
>  	{ .name = "dso",        .get = (getter)pyrf_callchain_node__get_dso, },
>  	{ .name = "sym_offset", .get = (getter)pyrf_callchain_node__get_sym_offset, },
> +	{ .name = "kernel",     .get = (getter)pyrf_callchain_node__get_kernel, },
>  	{ .name = NULL, },
>  };
>  
> -- 
> 2.56.0
> 
