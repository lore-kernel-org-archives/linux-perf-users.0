Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692353;
	b=R3jzxxXwcHdiXn1WXLIWcTxgrt/3wxpXwCaBh9nsEi7p2tWInjJ8uI5F+4VhqUySUiVP
	 sspyxEMPlWvibx9ZCb7f08+GtRU/oHSi072i1CTioBVnPLbjoSeUktl9yCI5HReCwAQwI
	 bOHFyHVlReZXrlJoTEt4pq6/Qty81ShaxsbtiW0fkF+CRZPCPwl8foEIqoIHfZZyXUKij
	 Q3s/OU0p9g6TYSzxyQeP8tG6o6EpKjNOhAvN82XPqwHE7fPVvxTHqPhj4s2TyqVtTKMQm
	 BItwFxlzZsleaFAlOl8Cv6NSNKAzJRxd1Sip/eEHj0w+eYJuixSHnZfU9TnaCx+ForQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7PPY9JsAlHuVDZb0Vcs0sBTYs17sXMlffRjINGMc7iY=;
	b=g3oa4XWtzG/MVPNhNvfh6G1OIg9TA7NpQUy2vdKo4m9TlA0gW0FPFgoxJV4rO8ko2GkJ
	 ryr1tgqpOIt+nnov/juFkV/PshAPY2d/hlxP/D0Ez1qxhGyA2cLE5m8j8q1aG6oGsQzFw
	 xXrZXIkBHgkElfmdSUakYbq4nKmQ/caPy9Lr6RXIxqqv8/W3B1uUSN+GjsUT7x3UqbqOx
	 1woGKISsTYcPfn4J94ekdLpJ6+mrAbVZdH+GT6z4A6p7XZ6mQ/+xT6x1UhtasBpPBJSV4
	 WmmC8ogidi7vjLXevNcK3SCDB+aKx0ZBxzg6U1bbOaNQI450UAXPU9OuZHHIpTBzKHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFd1ovd4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387BA606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 01:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFd1ovd4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03EE11F0092B;
	Tue,  8 Dec 2026 01:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692353;
	bh=7PPY9JsAlHuVDZb0Vcs0sBTYs17sXMlffRjINGMc7iY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WFd1ovd4it4fMAECmCJk2QcnS3QCDwsKAqYe8z1P+R+opFiLvptkzFEXIn+fViNVL
	 ebzwC3chKhemM+kWrszh8Metc6apyfpH6wP7dSkRpDP5vamqc9e4P9lAc4xjl98lhh
	 LwFu1+1aC6b346fHcNrbZA9cpymM7Mn+p+39+04LoK9gMGAveIWp19f0cxEQ7DQt1u
	 f1Ff0mmq95m4G8ToU8rOdyooWs1MwhjGHB/P2Tr2ePyqlGWXtq3vt0PvSOWhVH4IBu
	 1dPJ9AUlfSXcyt8EQONG8iRWpvsTQeXQHUh6kU7e+eeCwW/1OU+kd8WhY91f1K/qe5
	 yId8jS4lQ2WUA==
Message-ID: <sashiko-outbox-255513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] perf annotate-data: Cache the per-instruction
 data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208004936.13628-4-acme@kernel.org>
References: <20261208004936.13628-1-acme@kernel.org>
 <20261208004936.13628-4-acme@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 01:12:32 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf annotate: dtype_cache key mismatch for llvm-objdump lock
  lines
- [Low] perf: DTYPE_REPLAY_NOMEM skips early cache in
  hist_entry__get_data_type()
--

commit 1fdb596a687dee8d02df65c3dc450f4a3df6f2aa
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf annotate-data: Cache the per-instruction data type resolution

This commit adds a per-(dso, ip) cache for data type resolution in
tools/perf/util/annotate.c and replays the saved statistics delta on
cache hits.  It also adds an early cache lookup in
hist_entry__get_data_type() before debuginfo reloading and disassembly
scanning, and frees the cache from perf_session__delete().

> diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
> index a21d003cecbc8..fa589e8af613e 100644
> --- a/tools/perf/util/annotate.c
> +++ b/tools/perf/util/annotate.c

[ ... ]

> @@ -2949,11 +3177,24 @@ __hist_entry__get_data_type(struct hist_entry *he=
, struct map_symbol *ms,
>  							    he->stat.period);
>  		}
>  		*type_offset =3D dloc.type_offset;
> -		return mem_type ?: NO_TYPE;
> -	}
> -
> -	/* retry with a fused instruction */
> -	return NULL;
> +		fill.replay =3D DTYPE_REPLAY_MEM;
> +		fill.istat =3D istat;
> +		fill.type_offset =3D dloc.type_offset;
> +		goto out_cached;
> +	}
> +
> +	fill.replay =3D DTYPE_REPLAY_NOMEM;
> +	ret =3D NULL;
> +	goto out_add;
> +
> +out_cached:
> +	fill.type =3D mem_type;
> +out_none_type:
> +	ret =3D mem_type ?: NO_TYPE;
> +out_add:
> +	annotated_data_stat__delta(&fill.stat_delta, &before);
> +	dtype_cache__add(map__dso(ms->map), ms->sym->start + dl->al.offset, &fi=
ll);
> +	return ret;
>  }

[Severity: Low]
Will the early cache lookup in hist_entry__get_data_type() always miss
for x86 lock-prefixed instructions disassembled by llvm-objdump?

For a standalone lock prefix line with empty dl->ops.raw,
find_disasm_line() increments its local ip and returns the next line at
he->ip + 1.  __hist_entry__get_data_type() then caches the entry under
he->ip + 1, leaving he->ip unpopulated.

Every repeat sample at he->ip therefore falls through to the di_cache
check, symbol__annotate(), and linear find_disasm_line() scan before
hitting the inner lookup.  Caching under he->ip as well would let those
samples take the early fast path.

[ ... ]

> @@ -2995,6 +3237,17 @@ struct annotated_data_type *hist_entry__get_data_t=
ype(struct hist_entry *he)
>  	 */
>  	assert(perf_singlethreaded);
> =20
> +	/*
> +	 * A cached verdict needs neither debuginfo nor the disasm line, so
> +	 * replay before reloading DWARF or scanning.  A NOMEM verdict is
> +	 * left to the fused-instruction retry below.
> +	 */
> +	dc =3D dtype_cache__find(map__dso(ms->map), ip);
> +	if (dc && dc->replay !=3D DTYPE_REPLAY_NOMEM) {
> +		mem_type =3D dtype_cache__replay(dc, he, &he->mem_type_off);
> +		return mem_type =3D=3D NO_TYPE ? NULL : mem_type;
> +	}
> +
>  	if (map__dso(ms->map) !=3D di_cache.dso) {
>  		dso__put(di_cache.dso);
>  		di_cache.dso =3D dso__get(map__dso(ms->map));

[Severity: Low]
Should the early lookup also handle non-fused instructions cached as
DTYPE_REPLAY_NOMEM?

__hist_entry__get_data_type() caches every instruction without memory
operands (register-only ALU, moves, compares, branches, nops) as
DTYPE_REPLAY_NOMEM, even when it is not macro-fused or on architectures
without macro-fusion.

Skipping all DTYPE_REPLAY_NOMEM entries here sends every repeat sample
on those instructions through di_cache DWARF reloads on DSO switches
(for example in --sort cpu,type or --sort type across interleaved DSOs)
and linear find_disasm_line() scans.

Recording the post-fusion or non-fused outcome separately on
dtype_cache would let the early lookup skip the debuginfo reload and
disasm scan for these instructions while preserving
__hist_entry__get_data_type() for --code-with-type callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208004936.1362=
8-1-acme@kernel.org?part=3D3
