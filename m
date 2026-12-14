Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274327;
	b=a+etbDzsXFxMcxtQKSnGqz/tb/AttbVkLqEOXlMWwq234kn5hJdyvjXKp3BTkhw9B/qX
	 HzTEJ/QYhucOTDr9ZNcG93ugYKW3fSx8gz4lyEu7e9EXghh+eag67rrIWBGlHmQ6v/hKR
	 xEwwhKvLziHxteCxaF+ER1N3o3pXpsVOfvAaW03eY2JJZ9MRhXtGicFqZ97X+8BL2dsIm
	 46dpfX+xWe72lDEbJAk1YOaPAXTjwTlTNByKjvZ0L3ndFiODE0oxzBLZ/SQYOmlcHrT+D
	 ZOoqm2G74iZ7yVXaVBeAIjqtJGGweaxMFUU5WHO/TWomi6uU13yiIYLUDjvcG8DX0Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8beqeXIIsQhUiNAqycpcqHqWp1PXgiSvSD6ld4EpjfQ=;
	b=LZ26Frn7Kjszn/HUqroQZdcOPoqnnP3Cm5eOITEuI4np6xubCd1ibv0fHb0X8KCxDnXr
	 jKWYVG/NDfWSMOXyQUOKdIvzujgKd4iAQipCExIGiRY1Pu46QtFH54yfyEzFmfs3lj1lI
	 dW2isBrztklHG1wUhe7t5WKQF3svuzYDhhAbdufhjuxAPqsf9sW6Hwy9h1ywCKfRL8IU4
	 U0ykFvMoTNtURmsCKo/bzDYJJWPnaEFCTHXAPVKRsDK9pyd31QUics9EkHZj3BjlBfV8B
	 ikGsjEBCVY3ekwBue4snZRxXnzJKBgT3mvyDuzZo1iXHX3wJU/xji1zFjkTSXw9EHAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhDZWnK1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F363606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhDZWnK1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59B31F00936;
	Mon, 14 Dec 2026 18:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274326;
	bh=8beqeXIIsQhUiNAqycpcqHqWp1PXgiSvSD6ld4EpjfQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jhDZWnK1ZQh2VwblfQMLeDoBofkMW1GO1drErQCuULWATSSY0O9cpGdoZU6iA+svC
	 DzlaChRR3xaU7r+/f2eHelFqZBsz9EmXLFMdWAvLPRzj6qFmSETaUqM7+0tx6HbNRY
	 MGOnuskYEVcuYzmwdDp0OdXqXUOR43jP1eSh2p+NCZ18mKyuSBOdUNs/4oZPA5N3U3
	 eus+ySUbiYMqOY575lbdqjqcoLYi9DGkzstfxPJzeaOnXi5acJZ3WiRAGQXcpiw1Ze
	 oN8EJwDXW7Oi44gqcOnWR8UvtqMeKMO7cpAIi57z04+3ImwKipZImkXzBcVWb9Xj8N
	 pIZPiYSQUz8ug==
Message-ID: <sashiko-outbox-269303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 14/15] perf symbol: Avoid per-symbol pread() for
 bulk and alias lazy names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214182919.602130-15-irogers@google.com>
References: <20261214182919.602130-1-irogers@google.com>
 <20261214182919.602130-15-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:52:06 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf symbol: O(K^2 * L) strtab scan in
  dso__load_alias_names()
- [Low] perf test: test__symbol_lazy_bulk_read() never tests
  non-monotonic offsets
--

commit 4ef8f6a491d6f5821f01612804c636a1b4b765aa
Author: Ian Rogers <irogers@google.com>

perf symbol: Avoid per-symbol pread() for bulk and alias lazy names

This commit buffers bulk lazy symbol name reads through a 32 KiB
sequential pread() window after sorting by name offset, and resolves
alias and IFUNC names directly from in-memory ELF string tables while
deduplicating identical lazy symbols in place.

> diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-laz=
y.c
> index b98fe604098f0..c5217340ffb92 100644
> --- a/tools/perf/tests/symbol-lazy.c
> +++ b/tools/perf/tests/symbol-lazy.c

[ ... ]

> +/*
> + * Exercise buffered bulk read_symbol_names() across multiple 32 KiB read
> + * refills, non-monotonic file offsets, and a name exceeding the 32 KiB =
buffer.
> + */
> +static int test__symbol_lazy_bulk_read(struct test_suite *test __maybe_u=
nused,
> +				       int subtest __maybe_unused)
> +{

[ ... ]

> +	symbol_conf.lazy_load_symbols =3D true;
> +	if (lazy_fixture__init_opts(&f, len, nr, /*reverse_addrs=3D*/true))
> +		goto out_free;
> +
> +	/* Trigger bulk promotion via dso__sort_by_name(). */
> +	dso__sort_by_name(f.dso);

[Severity: Low]
Does test__symbol_lazy_bulk_read() actually exercise non-monotonic file
offsets?

lazy_fixture__init_opts() writes names at increasing offsets and appends
each symbol via symbols__insert(), keeping symbols->symbols in insertion
order.  dso__sort_by_name() -> dso__named_symbols() passes that unsorted
array straight to read_symbol_names(), so qsort() is always a no-op.

Sorting symbols by address before calling dso__sort_by_name() (or
writing names in reverse order relative to insertion) would make the
test cover the offset-sorting path.

> diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
> index a3d4539587141..82b71ad62b34e 100644
> --- a/tools/perf/util/symbol-elf.c
> +++ b/tools/perf/util/symbol-elf.c

[ ... ]

> +		has_ifunc =3D group_has_ifunc(symbols->symbols, i, end);
> +		for (unsigned int k =3D i; k < end; k++) {
> +			struct symbol *sym =3D symbols->symbols[k];
> +
> +			if (!has_ifunc &&
> +			    group_contains_identical_lazy(st, symbols->symbols,
> +							  group_start, write_idx, sym))
> +				symbol__delete(sym);
> +			else
> +				symbols->symbols[write_idx++] =3D sym;
> +		}

[Severity: Medium]
Can this deduplication pre-pass become quadratic on large same-address
symbol groups?

When K distinct lazy symbols share start, end, type, binding, and
arch_sym (as with Identical Code Folding, -Wl,--icf=3Dall, in large C++
or Rust binaries), none are deleted here.

Every pair then calls lazy_syms_identical_raw_name() ->
symsrc_strtabs__name(), re-scanning both raw names with memchr() and
strcmp() for O(K^2 * L) work, or O(K^2 * strtab_size) if an entry lacks
a NUL terminator.

Eager loading handles the same group in O(K) time in
symbols__fixup_duplicate(), so this can stall lazy DSO loading on
heavily folded binaries.  Resolving each symbol's raw name pointer once
and sorting or hashing larger groups would avoid the quadratic scan.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182919.6021=
30-1-irogers@google.com?part=3D14
