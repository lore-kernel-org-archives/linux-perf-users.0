Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550333;
	b=mI1MOwkjvbCxikkmKpSBId8U//VA+6Jivux2UJveqV7uXL09SeuEgzRgGCNr1KdeHdRR
	 gk7N2VMxDWG+ppNS2amhChzsEe/ZsJ0xRANy+TTWmeJG08WbJpRKB35lswIaarfwrUjrt
	 D9O66cpUrZnly/SDqqahQi3hbN/LJoCu0q2M0FtOcXSRz+LbfkyoKm3XG1QkGWAIISYsJ
	 +PMhfv3rH7nYlAJ3ikHBANBmV7ToYYtb9oWvr2a8oTDYEk8ysazrAa8D0Y48qLHtltbZc
	 iJtJLdRDoCbq2gH8RBundp/NkShj1+SUbKRppH+xFY3J9jdTt0kKVZpnu55gtwjCr9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550333;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gTztmyYkIpbAXjVRV5INjKgJv09YEGAlTcTxsjoAiA4=;
	b=txy+jYw+X5K9Ye1oSaVYmqmlDKX0V1Qaf1lhE72+UeOgMN3cSuj2woENceKRCcTY7Ti9
	 SQ16sF5+RWJlIeHcV6VOAE+31kDbjs7ea61f53bwIKpTtF/4BylC3mFEUnjN4TXXmPRBq
	 BWx3UwZTosASLkp1nxBEghialgs8QITjBsinapNeEY0vYeGR96vJ6QXRDBReIl2RI1eZp
	 q4RtGOBEiP/xWofOShg7szmEVvLwCEmalZML+4+03/L1RRxj/EskhkxogPAHc/o6vaajX
	 pzuZuLZ0UPF6h6UOAizFOzZHs4SfjfC44CL662uKparI91fMUHNmVrg39BbTDgu6Yhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jj3F0tC7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3F7606A337
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 23:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jj3F0tC7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42FB1F000DA;
	Thu, 17 Dec 2026 23:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550332;
	bh=gTztmyYkIpbAXjVRV5INjKgJv09YEGAlTcTxsjoAiA4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jj3F0tC7IdsFfl6RKdAKxThjWeLJdUAEw6dp6ah/4kvDswWKm7ocYg0IGLLXFB1yt
	 RtsWg6p4u9CPTbulIYxGP+1MhX0guliTj3qRaoX3f5mrlXHzfyIHJMoRuoTEbuPZaK
	 si+TqmuCh5tvcW9ZtRUpFQDIxFUNDhsaHPW4c8e7WuXNwsChGOame34CEUxazpJkFK
	 AIe+kCwx4roIiHMzRuadEQWXaXhLrDO8LBJzvEy7Dk4dHZZ8yJt7LpMGlyCNOGjjMN
	 DyynUR0ifuw0QHuPB7h15OoDbRgCbD9N7hmU6dh7THkh0bA2s2raxJvtUlKj/8POhY
	 ImATX5MF4JFng==
Message-ID: <sashiko-outbox-276388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 19/19] perf test: Add lazy symbol DSO data cache test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217231703.1736290-20-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
 <20261217231703.1736290-20-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:32:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf test: dso__named_symbols() short-circuits in
  test__symbol_lazy_cache()
--

commit b1a15193701e2bf444bdada25d89a95a41beaa73
Author: Namhyung Kim <namhyung@kernel.org>

perf test: Add lazy symbol DSO data cache test

This commit adds test__symbol_lazy_cache() to verify that lazy symbol
loading caches the symtab_type fd, reopens it after dso__data_close(),
serves cached pages after truncating the backing file, and keeps the fd
open across dso__named_symbols().

> diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-laz=
y.c
> index f0671cfce3695..81bcd85b8dc87 100644
> --- a/tools/perf/tests/symbol-lazy.c
> +++ b/tools/perf/tests/symbol-lazy.c
> @@ -742,6 +742,112 @@ static int test__symbol_lazy_bulk_read(struct test_=
suite *test __maybe_unused,

[ ... ]

> +static int test__symbol_lazy_cache(struct test_suite *test __maybe_unuse=
d,
> +				   int subtest __maybe_unused)
> +{
> +	static const size_t len[] =3D { 10, 20, 30 };

[ ... ]

> +	dso__named_symbols(f.dso);
> +	if (!dso__data_is_open(f.dso, type)) {
> +		pr_debug("symtab fd should remain open after dso__named_symbols\n");
> +		goto out_exit;
> +	}

[Severity: Low]
Does dso__named_symbols() actually exercise lazy name loading here?

All three symbols in len[] are already resolved by earlier
dso__find_symbol_nocache() calls, so dso__load_symbol_names() finds no
pending lazy symbols and returns early.  A regression in that loading
path that closes the fd or drops cached pages would go undetected.

Adding a fourth symbol to len[] that stays unresolved until
dso__named_symbols() runs, and checking that it resolves, would cover
the loading path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217231703.1736=
290-1-namhyung@kernel.org?part=3D19
