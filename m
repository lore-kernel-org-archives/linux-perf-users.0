Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844269;
	b=L0RdqJf6vrERsynTk81bSYBqTX785qlSxnjXPhWx8Zks0RPWwRmPqXbdKcy8JVG2DO1X
	 CvPw3u3bnFuog7MNPik/oNwgkGTYE6yvL1FeIaSUDFMhWlb7vpJJ9w3FXWKcI8IR8dXKY
	 E4GsgFy1e3O1nzwBQY4fChrxJXAjQmstz4P0jQsw2fFkiS1Vti1fZZm5WSbXHYw0qrFt4
	 DaE9L1b+NBUpdTPyEJEtv3+/x1vP1GWiRWBOoIXaDuUaizx3F0zWJYDmYF7OQPZGEJ4+u
	 t9qlIhv0Fo1xNnt3GB1193zbgUAFiHM34qhCMOwiY3RwVqBThIU1iAJlSf1yFp44AWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=py/EXDCwgEwEeQ5uoaz0d7j30X13OTz2Lqf9VhSZ/j0=;
	b=bp1uiL7XGtWh5r6ZwFhWa1gEecM5Rtd9CWrXayOT/O0dEYwJ0KJ7t7jS5xghfpnwdJUp
	 ix+5a3w5TVU7BK+Ra7OglvzXsZ4lCDefOyzZLSWTtYhKzSzDJ7DGh8BZBK7Kpy+hNG+ga
	 /m6TFJrH7gRXkRr6Fs8kZqx/9nzAQlVgVdgsoYodjFsxvFPAAYJslfug/FvMPaYbVythL
	 EIDX0YtueEtWJSvxlZMyzKWImnhKZroJF76ymvNgdruOmc0BdUxb8NOTxz3XKsobutR2G
	 IA5gHUiMifE/ZRRAtZq9r+9RUr2zfCOn8X5Aq5cMvSVlPMnDyd8ElmgA1yXe9Zq+tFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGFZyNB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B6B606A32D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 19:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGFZyNB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D1F11F0092B;
	Wed,  9 Dec 2026 19:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844268;
	bh=py/EXDCwgEwEeQ5uoaz0d7j30X13OTz2Lqf9VhSZ/j0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nGFZyNB5wmgC8e8JwsIWQkcYRDSFhZgidurNZ1Y1ePR579Rh/TgFoCK4yhHG16elp
	 Mg0R4A0CzDVwo4OX9Zjs41ipBH1Vg6rp4E9YxKi2pvuiCqS75FCHfAvxZMfr6DOv+8
	 EmYCzundUMEUFvb7kokamo5bvGYnmo6RAweqpMr1hvDAoJvaDF3gM2kHvoURHfq2yE
	 U7BFWHW1aPPV880dzVv1WUbYg73r9P0F8Ywn2rWOKWhzgOu8fGv4R1XWr+SDJ+/uoB
	 Xf76fexjUFP9G3lxzyv0Me+vZZyX8pLghpncYnj2YiI3m4UO6epcixv2yENFh7KSS8
	 jIfZ4X3puZWjA==
Message-ID: <sashiko-outbox-259450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/5] perf annotate-data: Print the data type cache
 lookups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261209191012.27403-6-acme@kernel.org>
References: <20261209191012.27403-1-acme@kernel.org>
 <20261209191012.27403-6-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 19:24:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf annotate: missing <stdarg.h> and <stdio.h> includes for
  dtype_cache__printf()
--

commit 1e2dea36d9deda0e5df9567af942c779a6647cfe
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf annotate-data: Print the data type cache lookups

This commit adds a dtype-cache debug sublevel to print a data type cache
utilization summary at session end, and per-lookup trace lines at level 2.

> diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
> index 6d071aee9c2af..337389610467f 100644
> --- a/tools/perf/util/annotate.c
> +++ b/tools/perf/util/annotate.c

[ ... ]

> @@ -989,12 +990,50 @@ static void dtype_cache__add(struct dso *dso, u64 i=
p,
>  		dtype_cache_stat.sample_entries++;
>  }
> =20
> +/*
> + * Write to the debug file (stderr by default) rather than through pr_in=
fo():
> + * that one goes to the TUI helpline, which exit_browser() clears, and w=
ould
> + * deadlock on ui__lock when called from the annotate browser refresh.
> + */
> +static void dtype_cache__printf(const char *fmt, ...)
> +{
> +	va_list args;
> +
> +	va_start(args, fmt);
> +	vfprintf(debug_file(), fmt, args);
> +	va_end(args);
> +}

[Severity: Low]
Should tools/perf/util/annotate.c explicitly include <stdarg.h> and
<stdio.h> for va_list, va_start(), va_end(), and vfprintf()?

Currently this relies on transitive includes, which can break builds
against musl or after header cleanups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209191012.2740=
3-1-acme@kernel.org?part=3D5
