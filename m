Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619007;
	b=2+rDpmH2tk6it6hx5hPqGXmJWuEY5SLK7GTzxmri5KNS+rqmbE5i8kV2CPViumT5A0ye
	 ga4QcCLGMa463ah1yCd891Pft2Qf49KPIgVRg4SR+x+2Xj1mWj1RfuWFVZ2aGaGUEf2jd
	 7Cmarco884JeyTP8cqxplgAnuioL3BPkUETtT3vJBX3nDidQpk0n6BxsvSThyT6YF+fOc
	 Dmszhc1Uiqb1lara4JkFCkPx12/jncmDL2LVkqeliGP+cX2VOixDA4EjYQwPlkXGn296Y
	 3iQ6jq3WeF2GYtmN1QVyc1fsgKgQDFumdKJOW1YTn4kWcu6T29rSO58x+yYhl4TsOfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619007;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CjNpkPceNbSUtqDMqqpVjiVndLuNtfHxO5Xab3F9za4=;
	b=o1ARBk78MNj2Gyfnr3YeihGzpb1hO0yt0NO2nK/5dpGdJ/Gdi36arp6mWKyguldP8iqi
	 xKknnh7gGcYIbqZHDkHOtNllJABeM4DkC9QGMz6B1aD1+skBZAtIqsLkZ0myTIu0veN9G
	 WBwtcBy1AfUXfwvdPvkLFGUcsLlZqZABpMUAoUadswKx+ze11PDwScu+hnYw7/LQD/KHh
	 u1PWQ1SXQpDI/XQR0bt7fJ46DB7vVDe1sUmKCnbJz7S9knELnqFzId5IOPDr5tVz0DEGb
	 BUdP6fViNDYjqi8zyVJiZBtGpVpyNkXQsAbSQ2qEDA9zV3NMUY9jGzilhACXKj3jj2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awWtoIUs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A534606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awWtoIUs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D84F21F00936;
	Mon,  7 Dec 2026 04:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619007;
	bh=CjNpkPceNbSUtqDMqqpVjiVndLuNtfHxO5Xab3F9za4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=awWtoIUssnd9MvI/t7MEq0ei2BWHtTf3Yk/VJoxVPtArSc8VAlWNfqP+6yhL/QGzX
	 V8hkJtg1YYcZvvvJACl+6mmFbcnprBNswPxInIjA/jczeN9OKv08b6/f17YYYCir0v
	 ecgbTBPAe0NcIb0LlfgEbRGp2y5sH+k1A2WVZeGoeKfIgZtwyWFZAaESb2X5FE0BdP
	 62AFw1dKpwX5GTjt+jPpnkMXQEFRQQwWRy/fV4TDT8rEShxkHxGeP51xOvLtMx5UGj
	 uI0GY5vJfn9s1F7n3dSLVqXp2Zv4UxCMWpKJFh1HzoyoZuy9Q8VNKECRDaKUMOZ6SZ
	 PXknSpGpSFSmQ==
Message-ID: <sashiko-outbox-253296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/32] perf header: Support CPUID matching across all
 architectures
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-15-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-15-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:50:06 +0000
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
- [Low] perf: silent truncation and int narrowing in
  strcmp_x86_cpuid_str()
--

commit c2eac60840492696faf15f287a4af73e298318ea
Author: Ian Rogers <irogers@google.com>

perf header: Support CPUID matching across all architectures

This commit moves architecture-specific CPUID comparison logic from
arch/x86 and arch/arm64 into tools/perf/util/header.c, selecting the
matcher based on e_machine and normalizing x86 and PowerPC HEADER_CPUID
strings before matching.

> diff --git a/tools/perf/util/header.c b/tools/perf/util/header.c
> index cf258e139f2d9..6ffa37f64e9f8 100644
> --- a/tools/perf/util/header.c
> +++ b/tools/perf/util/header.c

[ ... ]

> @@ -1007,6 +1068,96 @@ int __weak strcmp_cpuid_str(uint16_t e_machine __m=
aybe_unused, const char *mapcp
>  	return 1;
>  }
> =20
> +/*
> + * Compare x86 CPUIDs of the form vendor-family-model[-stepping]. A full
> + * @mapcpuid is stepping specific and requires a full @cpuid, otherwise =
the
> + * stepping of a full @cpuid is ignored.
> + */
> +static int strcmp_x86_cpuid_str(const char *mapcpuid, const char *cpuid)
> +{
> +	unsigned int family, model, step;
> +	char norm_buf[128], buf[128];

[ ... ]

> +	/* If the full CPUID format isn't required, ignore the stepping. */
> +	if (!full_mapcpuid && full_cpuid) {
> +		int len =3D strrchr(cpuid, '-') - cpuid;
> +
> +		snprintf(buf, sizeof(buf), "%.*s", len, cpuid);
> +		cpuid =3D buf;
> +	}
> +	return strcmp_regex_cpuid_str(mapcpuid, cpuid);
> +}

[Severity: Low]
Can snprintf() silently truncate cpuid into buf[128] here and cause a
false match?

A malformed HEADER_CPUID read from perf.data via do_read_string() is not
bounded to 128 bytes.  If it has 128 or more bytes before the last hyphen,
snprintf() drops the trailing invalid characters, letting regexes such as
AuthenticAMD-23-[[:xdigit:]]+ match and pick the wrong PMU table.

Narrowing ptrdiff_t to signed int can also wrap negative on an oversized
string, causing %.*s to omit the precision.  Using size_t for len and
returning 1 when len >=3D sizeof(buf), or matching against the prefix length
without a fixed buffer as the old x86 helper did, would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D14
