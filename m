Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274039;
	b=SBKE/6WspCXe2J9dB0tC8dPydQvR4qvUyyLf46LAMKjgQW/k9BjXcJIg8s4nIakoJDvF
	 qJdOS131WgKn3AhrcrkjHATuI9O521GH2rre3siQKaA5J7VAc3Qsm7JlDECKoZiIh4VpH
	 d5qMknbQ4M6JHnId637AaIIckpuhvFPKUISmcOMxJEVbKzHDXux3ItQfRCTUrsAXkIZA4
	 qeLh0M4tZSLaQlp2+fiGnMm7Wyojssn4ZYHP7LmxryUz2N3lthf7zB8pI3hc46BnR9jon
	 ZFKif/eGpRUs6g1ADrcCjwX7RLpiUkouWhdIFEWF36BFc88Tp8MSWalEcMX7bvian6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qZ14cDPA0iPeDyxZTPcJsIZ2vCK+I/jPonZlLIyx1hg=;
	b=AL4TYhig8mKhQ8hRv6lCXiZS2tEMJgqmHrgZqu36KgJJWVE4t/0KzkcZUjAc4fk13ciy
	 qlLTJd1a3jF8MXl92Jjp8A8tAzIhCEO+nHsl6D0gP4GGkuFZb0YFNEDbb3y3QCSEr/yCk
	 m8eIyWvGWy+m9htattkqD4XvIfZUA5RMUzoL54lKr7QzDPXpA+sZm6TVtrVq89yY4dWgK
	 gFVH9t/LPngLk9XwOQBKhX4EZXQEy7pIWhkn/CA64pzGcgH1lZxTNrYm3qjFX/po5McK9
	 /wtWHiXwVNBcQX3jKXB2TNJZizwtmLEj4EfRno8DoIcnv4qYmp5aRkNinOT0I64Jiyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxhIvBMo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF19D606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxhIvBMo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75BC1F00936;
	Mon, 14 Dec 2026 18:47:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274038;
	bh=qZ14cDPA0iPeDyxZTPcJsIZ2vCK+I/jPonZlLIyx1hg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OxhIvBMo0BNC7XZ3xcnzOp1K5n4iyBP55bXvd67tFCxBlCltirU7yMnQd/FNDqIIZ
	 hdmue2ps01gwk72sFHe8X8GVN2eDL5KeSPEdD3g4q3jejrsbA0n0VoefGBWnBou554
	 f9p5zqB7OeFEQk6IXTrFyM5hWMHV0RFMTGjEwyilXHj5BoviR9hjpW17ctNbcRrmbZ
	 CJ5Px9u0y8YxbTDaZv6KOqJ4lx4CF27MEyKxrJwBTq7tseLt+r5ITenSonFSHwRbgX
	 uxEoyeLhpDpVdKQMqem43WP4TK8+IYwo/Tr1jEBqqu1cD0rVkhXcIsMlPGG2cW54vG
	 2e+iGMDUYP6vQ==
Message-ID: <sashiko-outbox-269291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 15/15] perf config: Add core.lazy-load-symbols
 config and CLI options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214182919.602130-16-irogers@google.com>
References: <20261214182919.602130-1-irogers@google.com>
 <20261214182919.602130-16-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:47:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf docs: missing perf-bench.txt entry for --lazy-load-symbols
--

commit f494c924e052a1dad5311599ff0f05e5af458124
Author: Ian Rogers <irogers@google.com>

perf config: Add core.lazy-load-symbols config and CLI options

This commit adds the core.lazy-load-symbols perfconfig option and exposes
--[no-]lazy-load-symbols on perf annotate, perf c2c report, perf diff,
perf probe, perf trace, and perf bench internals symbols.

> diff --git a/tools/perf/bench/symbols.c b/tools/perf/bench/symbols.c
> index c5043fc081982..0dcdd09762117 100644
> --- a/tools/perf/bench/symbols.c
> +++ b/tools/perf/bench/symbols.c
> @@ -41,6 +41,8 @@ static const struct option options[] =3D {
>  		     "Number of incremental symbol appends per iteration (default: 200=
)"),
>  	OPT_BOOLEAN(0, "no-demangle", &no_demangle,
>  		    "Disable symbol demangling during ELF load"),
> +	OPT_BOOLEAN(0, "lazy-load-symbols", &symbol_conf.lazy_load_symbols,
> +		    "Read symbol names only when they are needed"),
>  	OPT_END()
>  };

[Severity: Low]
Should tools/perf/Documentation/perf-bench.txt also document
--[no-]lazy-load-symbols under the internals symbols entry?

The commit message says documentation was added for perf bench internals
symbols along with the other subcommands, and the adjacent synthesize
entry in perf-bench.txt documents its --no-procmap-query option, but
perf-bench.txt is not updated here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182919.6021=
30-1-irogers@google.com?part=3D15
