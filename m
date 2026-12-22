Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963392;
	b=Lo1vShmGTU3n84M7+eIXQWf2L2SVvSt9BuO0nZoVFt5M9lJYAYLFJbL7ilkPyuHDr7t+
	 lSpubrsU/NQtX2pWuw+QJZbwgi7F6aJjaALFaJBe2T88gVB61X50AeWOZLMVSwhiATdtN
	 o1ZI9Vb+f+9PbtXqQPfIRBsDETwOCzywTvhXEFjx0FsNV6zezuHE+wnHsizPh5ofn9Ug3
	 4WD4/Avkst6P1e8FM3cR5dHavdCSBySmKYPoB2McIRwS49kGAS6EnXVBjgXzZGZTFyKZq
	 O7QIxlqdMe96zHNAWhI+c+iF3it7xCzs/usgCR5wgSCQhMSLePgBYhGikfQERcC3iFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kDtYOg33qqA5b/n7qwT8vin+8rnjmzIOaqirWXkqkX8=;
	b=5SxHavjO54/L4a4pu9YW8xT06zFnBZLgu+CfAIPEn9+M8pBOlV9W4/ZoFCduRLTdqYMN
	 thpwk342D3hgwSfJxd7CDAQPrsxNmchHh0u15Dg/V6p9j7poM6spnSk3RpXq+w+uDKeSF
	 vE+ldze06l/3Wc8Dgr9C1V2OtGAtP5Ptlv7zIcID1OLGNl8XAEVmzMHNaeRB3FutmkQcP
	 8W2oiyRE3EVwWhoH+mSeqacXa7PLcXOMzMu+vEBywNQ0Lix96MhG9g1Q5Oqlh5/yEfBAv
	 Yq6dX088Dk8/5w97/kQtmx6S9e/CinML3LcYvAAnpJCso3gtW8sTqyPolqi66ks//0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrnFsL7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A188606A333
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrnFsL7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235AC1F000D9;
	Tue, 22 Dec 2026 18:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963392;
	bh=kDtYOg33qqA5b/n7qwT8vin+8rnjmzIOaqirWXkqkX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FrnFsL7qOF9mJfFOgSEVHBaxT5Jh7VPSWnONTrFjbpP+g+BWE5px8zXRzjIosnJyN
	 mjWT5Tj9vPRdXUZLraCxltSpXpHMcn+OnByIESGsDV70LXuwRLn7EkmY2xH98cAVzt
	 sYyukeakGjoog4lPJV/92gtpCKK1x2xs3T7Ao2/7DAOowg3zeptc9WWiIOXUdS0e6x
	 6lP/WL9hLYbencvFuHgWwrBk5enV5GmajlofoZVKddMVGyt44WrgEsVVXtTgushqMG
	 fplSSF0PIuRdZIHAwpEcuDmy801JzIMu2DIJF22LnoI8Z7pEzDDq3rDZeyqnzjV3CB
	 EeB0Zt9q4897A==
Message-ID: <sashiko-outbox-284793@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/6] perf dso: Check the build-id of debug info
 candidates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dhruva Gole" <goledhruva@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <d571b1b4-2971-460d-a59f-80fe287f0f02@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
 <d571b1b4-2971-460d-a59f-80fe287f0f02@gmail.com>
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
Date: Tue, 22 Dec 2026 18:16:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf debuginfo: host build-id fallback under --symfs rejects
  target debuginfo
- [Medium] perf dso: ignore_vmlinux_buildid bypasses user debuginfo
  build-id validation
--

commit 1fa239fd145ec7e4bb93c3f6a1f47fbf3f0365f3
Author: Dhruva Gole <goledhruva@gmail.com>

perf dso: Check the build-id of debug info candidates

This commit validates debug info candidates against the DSO's build-id
during debug info search and updates debuginfo__from_path() to prefer
reading the build-id through __dso__read_build_id() before falling back
to the unprefixed path.

> diff --git a/tools/perf/util/debuginfo.c b/tools/perf/util/debuginfo.c
> index db188c397d638..c530aa13dee26 100644
> --- a/tools/perf/util/debuginfo.c
> +++ b/tools/perf/util/debuginfo.c
> @@ -119,11 +119,11 @@ struct debuginfo *debuginfo__from_path(const char *=
path)
>  		return NULL;
> =20
>  	/*
> -	 * Set the build id for DSO_BINARY_TYPE__BUILDID_DEBUGINFO. Don't block
> -	 * incase the path isn't for a regular file.
> +	 * The host binary may be another build. Its build-id can
> +	 * cause the search to reject matching files under --symfs.
>  	 */
> -	assert(!dso__has_build_id(dso));
> -	if (filename__read_build_id(path, &bid) > 0)
> +	if (__dso__read_build_id(dso) < 0 && *symbol_conf.symfs &&
> +	    filename__read_build_id(path, &bid) > 0)
>  		dso__set_build_id(dso, &bid);
> =20
>  	dinfo =3D debuginfo__new(dso);

[Severity: Medium]
Can this fallback still poison dso with the host binary's build-id under
--symfs?

When --symfs contains separate debuginfo without a copy of the target
binary at <symfs>/<path>, __dso__read_build_id() returns -1 and this
reads the build-id from the unprefixed host path.

If the host binary is a different build, dso__is_debuginfo_file() rejects
the matching target debuginfo under --symfs and debuginfo__from_path()
returns NULL.  Since dso__find_dbginfo_type() already calls
__dso__read_build_id(), dropping this host fallback avoids the regression.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 98415b1d3336d..14c0603e575c3 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -2257,6 +2257,31 @@ int dso__read_build_id(struct dso *dso)
>  	return ret;
>  }
> =20
> +/* A missing build-id alone is no reason to discard a candidate. */
> +static bool dso__is_debuginfo_file(struct dso *dso, const char *path)
> +{
> +	const struct build_id *dso_bid =3D dso__bid(dso), *longer;
> +	struct build_id bid =3D { .size =3D 0, };
> +	size_t len;
> +
> +	if (!filename__has_section(path, ".debug_info") &&
> +	    !filename__has_section(path, ".zdebug_info"))
> +		return false;
> +
> +	if (!dso__has_build_id(dso) || symbol_conf.ignore_vmlinux_buildid ||
> +	    filename__read_build_id(path, &bid) <=3D 0)
> +		return true;

[Severity: Medium]
Should the symbol_conf.ignore_vmlinux_buildid check be restricted to
kernel DSOs (dso__kernel(dso))?

In tools/perf/builtin-record.c, process_buildids() sets
symbol_conf.ignore_vmlinux_buildid =3D true globally before calling
perf_session__process_events(), which runs build_id__mark_dso_hit() ->
sample__for_each_callchain_node(..., false, ...).

Because the flag stays set for that entire pass, build-id validation is
bypassed for all user-space binaries and libraries during perf record,
allowing stale debuginfo files to be accepted and outer callchain frames
to be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0c816fbe-c29a-4874-=
a097-a1bb242e4836@gmail.com?part=3D3
