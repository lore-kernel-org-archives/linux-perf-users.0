Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584347;
	b=rFV0BHqEJ6ViH+C2vjTUvAF4ESwub3eFLoNG2TyMta1XCiQlGOwe6cwroLaTwhT2G5Pb
	 jdQAa9akNQTtSsvGEpiLjwz8I8qGUgKZsh1UcX8BT4WMzv+FbxhzScOEM0XQpOP7xfNYE
	 AFbMyFVWGYpcWZTsl9MszcOBwW3DBhEfPoi26Abul7tN8w6fO6aUmehf6VgaVjcWdJ6b5
	 doK9weV7oPz93Vih8F17BvdZgk1hWtRPbbMfEeOMNNhKrtYm7gV0NSamYB5E2A8NHvGrx
	 sXXmkBD8Pfwcc5Pq0Goi7MEdg+V5YDq81PkDKQtlYtR1qL65Qkzj9gPiHZATW8qO+jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584347;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yISjiMvYrB11jYeLccQ/Jp6x/AatI3dV9RTNnr8GFfs=;
	b=cUsv0XYw3u4TpCrRdluztbxvLdgWEhUbCOG9U4Kc1MjTk6ysQm9dpR+A36xkdvrrgug+
	 Gjo4VqM/oRAjRIDPEv89SVT+1KKz1lcM9WcImpmwHvQdT/Hn9g38iCwWInrT1epu8gW86
	 U4LLmGIVk1ZwWLJot9f0GCeuPmCzfiZWK3nyOkRZJ16Zr0rbmmCEPm+3YYevKIH7TcnKJ
	 DgWEl/f7bJu/w4GSVqwqHFdVso8gEWXgWIRPT2oSdAI0mvHE1Hi54D/Jy8/EkC5U4nTKJ
	 3w7dJ/5mwmSgrM7tw8l0uSKbOdOiFf7DrLsaRGzLgUFSPCvjXekQw2x9RwqSofLTjrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fozk1JYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAC3606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fozk1JYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF0081F0093B;
	Sun,  6 Dec 2026 19:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584346;
	bh=yISjiMvYrB11jYeLccQ/Jp6x/AatI3dV9RTNnr8GFfs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fozk1JYRRbPC3Py7aMmgXJ0n1FxQ1kA34zlrKaN4igEuv2sNBKowQmgkjfnVyuwAT
	 X8C6QWY9dBQ6x+GIhKtKsJ3pSra6zWhyMLTQX+szmiUEvMpTwfhDFm0tOhlHUEgURd
	 pTZD0DjD5eho6y/zyVlazVSmxK5+FSUOf8Oyubur8CTibGzDBRmQZaLHBuY/EcVUZC
	 +gBvovkEtrvnUOmDXNXjhTVxsSDZy4mXOxnbKNCPvfreqrUa9evsGF7qJVq+3apbg9
	 Eg3+J/Zgfikh8v0oyhgHhcSfMsUsbO9XiddH6U5hCuYhoCHZzAk2f+mGqzPit3sO4k
	 KW6wqCixFt8DA==
Message-ID: <sashiko-outbox-252759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 01/12] perf symbol: Use dso__named_symbols() in
 dso__next_symbol_by_name()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206190053.3584-2-irogers@google.com>
References: <20261206190053.3584-1-irogers@google.com>
 <20261206190053.3584-2-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:12:26 +0000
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
- [Low] perf symbol: inaccurate dso__shrink() scenario in commit message
--

commit 69a2b0fd51ab61dc582c5f0ad4b80bfcca323e8c
Author: Ian Rogers <irogers@google.com>

perf symbol: Use dso__named_symbols() in dso__next_symbol_by_name()

This commit switches dso__next_symbol_by_name() from dso__symbols() to
dso__named_symbols() so that lazy symbol names are resolved before sorting
symbols by name.

> dso__next_symbol_by_name() still fetched dso__symbols(dso) directly
> instead of dso__named_symbols(dso). If called on a DSO whose symbol
> names are still lazy (for instance, without a preceding
> dso__find_symbol_by_name() call, or after dso__shrink() reclaims
> symbols_by_name on a lazily loaded DSO), symbols__sort_by_name_read_lock()
> sorts symbols by name and dereferences symbol->name while it still holds
> a file offset (name_off).

[Severity: Low]
Is the commit message accurate about dso__shrink() reclaiming
symbols_by_name leaving lazy name offsets?

Every path that populates symbols_by_name first calls dso__named_symbols(),
which loads all pending lazy names and marks the DSO eager, so reclaiming
symbols_by_name alone never leaves symbol->name holding a file offset.  Lazy
names only return after full symbol eviction followed by a lazy reload.

Also, dso__shrink() does not exist yet at this commit (it is added later in
commit "perf dso: Add dso__shrink() and dso__try_evict()"), which is
confusing if this Fixes-tagged patch is read or backported on its own.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206190053.3584=
-1-irogers@google.com?part=3D1
