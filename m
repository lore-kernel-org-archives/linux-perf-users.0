Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685570;
	b=vZCYMcKNO5IoB0S37xQsB4ewodOAXT0zMyxjTPf6gWxDIi11DxwIagnAZt3YxX59lixz
	 FCaOyjc8c1hZjaCYzzBbmi/mPHJ8thOFJWk835oNefd+iTwRgequIZECSrZF16InpStO4
	 EoUrpjoWFFAkte5aSMUbwJGVhcRYGOSQH0CLq+P3uvfXwpMHut3IiWi1LE+LeXb+60Hrv
	 l6eDb/GAte0F0AtiRCce7rUfWZ3JJdnDNlE1ZrbanSbrKL5HIFflBwFHOaHWur++E0vyW
	 GesZ0I+873KwcJRxPkxusjr/3zLMHOSlv6sGmI66dgbQygkmlmJMdGFWx86fMmrC4Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685570;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NI4SlN+OIoxH8ZwjwhDcNHYDfplH2q1yefGtJVIRVKM=;
	b=xujNyPbTjZlbnGMSSV4OC6zYUp4HROCq+SZrqdHONUkPxkRnP8Rp331X8bYZE7cAu3mN
	 NdAl5RaDs0HNg1csRtJgThUHbFG8NBm76+Lme1EVi5UNGUE0yX22vBLk0/u4KJ5Frapbq
	 Egm2Vy28ipWpeaF6pOpGWWEct7ENcdHhT2TGuIjuVgOAizIlBgyBzc68PBRh7HFdh7ZQ8
	 bk8637y+uD82XBp8CnDkvaZ/eZvX+ri53ba90bqEptGQ8DuVYlSFu3L4melcN0BD0/X1D
	 akBjb7Xvz1n8lNc1sXt/8Rj4dS7ovp8whtle7qXu4/PJrsAd58ORA1gwA200AbYrmQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuAruEAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5DF606A338
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 23:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuAruEAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854F71F0093B;
	Mon,  7 Dec 2026 23:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685569;
	bh=NI4SlN+OIoxH8ZwjwhDcNHYDfplH2q1yefGtJVIRVKM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CuAruEAwHrq1HCehHIbfhvtCKSeEih9lVXMIYbYldIlxOgxy6ZlEVHsZ6LXcslKx2
	 AeqdqefUgZJOMYuCi65gLx691LYpVooQms5jw1T0ejclA2PWkEUPYm+850tVP47ngH
	 tkmzgh0vOAInKSzt2F83i55nAqvOVqhalqdoPVajTfHFHpXHk5/ncMnfY+vVPzFXFZ
	 MXVIg4XU8/X5V9Jv4MH0Cbb1alUdCXs5XTUsh4X7Bo5KjZrP2xF0MYvy//GtDqhZvJ
	 MoS6l7OQpStxfSkAxGYij7+wx3WACk2sDKHzTWwOQqjRTyt8mncG3lfE0VCtcOe0Kt
	 4M+zRgH8Cufeg==
Message-ID: <sashiko-outbox-255371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] perf annotate: Pass the annotated map_symbol to
 the data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261207225036.17062-3-acme@kernel.org>
References: <20261207225036.17062-1-acme@kernel.org>
 <20261207225036.17062-3-acme@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:19:29 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf annotate: __hist_entry__get_data_type() uses he->thread
  and he->cpumode
--

commit 30bb0c46f94266127fdfe125aae29af93778f154
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf annotate: Pass the annotated map_symbol to the data type resolution

This commit passes the printed map_symbol via annotation_print_data to
symbol__annotate_fprintf2() and __hist_entry__get_data_type(), so data type
resolution uses the annotated symbol's map, debuginfo, and cpumode instead =
of
he->ms.

Link: https://lore.kernel.org/r/sashiko-outbox-251559@kernel.org

> diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
> index 5c4f5abd80942..58f5d23d08f80 100644
> --- a/tools/perf/util/annotate.c
> +++ b/tools/perf/util/annotate.c

[ ... ]

> @@ -2839,18 +2844,37 @@ void debuginfo_cache__delete(void)
>  	di_cache.dbg =3D NULL;
>  }
> =20
> +/*
> + * The privilege domain of the annotated symbol, not of the hist entry: a
> + * kernel frame reached from a user entry must look up globals, zero-bas=
ed
> + * per-CPU ones in particular, through the kernel maps.
> + */
> +static u8 map_symbol__cpumode(struct map_symbol *ms, u8 he_cpumode)
> +{
> +	bool guest =3D he_cpumode =3D=3D PERF_RECORD_MISC_GUEST_KERNEL ||
> +		     he_cpumode =3D=3D PERF_RECORD_MISC_GUEST_USER;
> +
> +	if (dso__kernel(map__dso(ms->map)))
> +		return guest ? PERF_RECORD_MISC_GUEST_KERNEL : PERF_RECORD_MISC_KERNEL;
> +	return guest ? PERF_RECORD_MISC_GUEST_USER : PERF_RECORD_MISC_USER;
> +}
> +

[ ... ]

> @@ -2881,7 +2905,7 @@ __hist_entry__get_data_type(struct hist_entry *he, =
const struct arch *arch,
>  			.thread =3D he->thread,
>  			.ms =3D ms,
>  			.ip =3D ms->sym->start + dl->al.offset,
> -			.cpumode =3D he->cpumode,
> +			.cpumode =3D map_symbol__cpumode(ms, he->cpumode),
>  			.op =3D op_loc,
>  			.di =3D dbg,
>  		};

[Severity: Medium]
Should dloc.thread and map_symbol__cpumode() also follow ms->thread rather
than he->thread and he->cpumode?

When samples from different processes (or host and guest under perf kvm
--host --guest report) merge into one hist_entry, chain->ms.thread holds the
callchain frame's thread while he->thread stays on the first sample.
Annotating that callchain frame in the TUI passes its ms with the parent he.

get_global_var_info() calls thread__find_symbol_fb() with dloc->thread, so
using he->thread searches the wrong process or machine maps and either fails
or caches an unrelated symbol in dso__global_vars(map__dso(ms->map)).
map_symbol__cpumode() also picks the wrong host/guest mode from he->cpumode.

Using thread =3D ms->thread ?: he->thread for dloc.thread and checking
!machine__is_host(maps__machine(thread__maps(thread))) when available would
keep both in sync with ms.  The fallback can also reuse
perf_event_header__cpumode_is_guest() from util/event.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207225036.1706=
2-1-acme@kernel.org?part=3D2
