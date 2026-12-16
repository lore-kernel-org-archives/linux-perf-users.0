Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405018;
	b=yGrua54fokNQC1KPX9e9RYlWxoa0gSrdXuSgc1albsA8NB1bGWY/Z9q6B/R8a2K3KVhY
	 OEyI2LECw6U/Cq4rznyQ/BiJiXCs6K5Ru4o2dcX4P5e6CkYxWnqAa58Fd4hh2YK2UTgdw
	 wtA2S1ihalTT8IO868UfoQae8Q22vgUNKs0ow8p26LJj+ucLWaDYc2Pu6Vu/o49ueNKmp
	 b7wk+GwmM8vzEsGTe/iEaDxNYU2r8dzdKCPMrO+FTp/oxAk3QMt4DSCtFOxXYoqSCQPog
	 ghzzSos50KYmNapNW2jBn0AMN4hBS8QRwmKIemTaZsHkV9n2wH2UFIANdu8dPOEGD5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UAJIVIhyDCP2IE3Kv07pUn1pRGZACty1AiWfeTZGSOo=;
	b=FpS5hBpFyaQJLmfEHvMQwYd1Jhgd4uSnynZeT5cKL4IXx0cHk/ldWA3jQI2gqMg/J+ob
	 +VlJezIb/io+uRoE62mmYb0NWSXSBT+tsXnpXfo4ObMsKGiTxm7dbs7myCKsvMuUTa+JR
	 5VISrzskSRwW2NpZ/o3AG+uMIbkg9yf9Y98JfRI0LeAuEetyurZt4uj0grfGXJY5RPR/j
	 sIeDWA2sgD0UaY2I7oikY1KdURorBccY+k55hNi59jclcUM61YD/EGO4vWIDWV9+I9B0U
	 ou6hp+M8WscJXIetCyb9/xIx+xN+jOyKC5CctUciD2NYsOVJY9asyO/flKdfBG8KQrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZicYcT4e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2C0606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 07:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZicYcT4e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EC001F00936;
	Wed, 16 Dec 2026 07:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797405018;
	bh=UAJIVIhyDCP2IE3Kv07pUn1pRGZACty1AiWfeTZGSOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZicYcT4ejUHS6p577IM2yiukznNBct6Y4r8Hgl95UL3ZSdH7rhldj0STaF8lVzQgU
	 9Tf8nkHpGLGYhobWywZS3gYLpp0d0+kkwMRivzhOgqtiac6myHOIyi+OywdxmY/9jW
	 ip3hPI2SpHOFiteV/72mnbINb+dEPTPrGv9rbyyNAE+oJ3QDFf1KOv/5m87T4LSGSF
	 vYQS337jFfuewDGniaYLod8lLgJG4bcu59YGhL/COZ56gnqDDrKxmUD8Vu4TuAbbF6
	 4MeAa7freo6DdyIoKOVT1asFLH18LV7KmXsF2WtTu/p6P24ZXLYUy+qW2JsTo/99sK
	 t61XwgppF5ozg==
Message-ID: <sashiko-outbox-272356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 11/24] perf config: Add core.lazy-load-symbols
 config and CLI options
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216055313.281856-12-irogers@google.com>
References: <20261216055313.281856-1-irogers@google.com>
 <20261216055313.281856-12-irogers@google.com>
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
Date: Wed, 16 Dec 2026 07:10:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf bench: unreachable lazy_load_symbols restore in
  bench_symbols()
--

commit 36965c61691284292f8b7443b8370ed60c64e835
Author: Ian Rogers <irogers@google.com>

perf config: Add core.lazy-load-symbols config and CLI options

This commit adds the core.lazy-load-symbols configuration option and exposes
--[no-]lazy-load-symbols on several perf subcommands and the internals/symb=
ols
benchmark.

> diff --git a/tools/perf/bench/symbols.c b/tools/perf/bench/symbols.c
> index c5043fc081982..0dcdd09762117 100644
> --- a/tools/perf/bench/symbols.c
> +++ b/tools/perf/bench/symbols.c

[ ... ]

> @@ -238,17 +240,21 @@ int bench_symbols(int argc, const char **argv)
>  	char exe_buf[PATH_MAX];
>  	const char *path;
>  	bool orig_demangle;
> +	bool orig_lazy =3D symbol_conf.lazy_load_symbols;
>  	bool skipped =3D false;
>  	int err;
> =20
>  	argc =3D parse_options(argc, argv, options, bench_usage, 0);
>  	if (argc) {
>  		usage_with_options(bench_usage, options);
> +		symbol_conf.lazy_load_symbols =3D orig_lazy;
>  		exit(EXIT_FAILURE);
>  	}

[Severity: Low]
Is the restore of symbol_conf.lazy_load_symbols after usage_with_options()
unreachable?  usage_with_options() is declared __noreturn in
tools/lib/subcmd/parse-options.h and terminates the process directly, so
this assignment can never execute.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216055313.2818=
56-1-irogers@google.com?part=3D11
