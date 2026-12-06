Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584743;
	b=tjsajXnv2ivyPYww6aglzUlCQmCNxWkqf7wo208l8dHcuJi1z9d9TVTEFMXp++meLnyL
	 89ObBW2ORSY5N88RhAwzCeHIzNBJUdjmK9vMMjKyxV+4wniV1smiscy46c8cInVma/Duh
	 BL0aaQZrouUYk9XEcZgYIcskSgrqsqyhIDmLjW2QM7UoIjgvNDTOtVwIlg/OcHwS9MFBd
	 sLSqSeDyeKC5VXLO2EzE04tQcLDGuh/VLuefdADXT1wcjm56+eB46kYI960eLDmVZ/M2a
	 OzLRG8HRZBH+/fHEutXbSXs7Y/MpWhjZ4/4xHHWmL/IDcM7xg6eMXXQhRiqcrG9Fyyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C7acvpZ8qfI3UJVdKhsPVghZgP1hvw6hx+uYhDXwd/g=;
	b=3THbXyHugiqPt7I+i0Vc1l6qP7WMMisf/IXeq+PIonjnwXID2w0bnIU2IBh1xIN71I3m
	 vL8L8d8Yo0X4S5puJ3nSYbE5pgswcAWGCPY5t8DajcdCs6/cq1sbH1dqMOUfhXtkO0ySa
	 w6nnj8c0x6PquZKGdS2xjulmb2z1uuFmZu7MLNDkX4rfcrdXtAvc3jPaelV3ZJ8unk+Ds
	 HKWdOrvx3LcTEABhZkHG4orMGQ47sTozDGBcDkezWOzglQuNedSSIJZm7CuXGx/HhLxMz
	 Ap+26qB4OsrV/EP5w7aH6oUqB10IWfGcwvLTeVDgEttqVRDxgnzCpQcCw4YSg8q91GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToPHstra;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF57A606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ToPHstra
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72EFC1F0092B;
	Sun,  6 Dec 2026 19:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584743;
	bh=C7acvpZ8qfI3UJVdKhsPVghZgP1hvw6hx+uYhDXwd/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ToPHstraXty801po+ynqKCUDR2IKfZjp8pkUKND+mTcFBFM+NYkwDbr1B16T+55Gj
	 hbNh5XYr316r+0NxNmXB2sgC+nKzkEPclIsmW4Uh3XPssWvWOeSgR8yg0dgGIrU3fY
	 9BxBV1nUFuS3On6TCdrYmpJ44gAAYkI8T+EubkoIH1DjCyZaPDXC3kvjSANf/zufme
	 DdYYPgMYnxhC3Vy9FrtewFmX6Nl/ZhC9yqag9LFBIWU53Ob66+VWIV3hPmd/k5xwbk
	 aWanpuHuEZnYrWYxQEgv0wLRFsEyFN/WnByVJsYoiLU9OazlwaQh99azz5qp12PcyJ
	 lXTaZ3ktX4o9w==
Message-ID: <sashiko-outbox-252766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 04/12] perf dso: Synchronize dso_cache access and
 make dso->loaded atomic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206190053.3584-5-irogers@google.com>
References: <20261206190053.3584-1-irogers@google.com>
 <20261206190053.3584-5-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:19:03 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf dso: coarse dso__lock() taken on every dso_cache_io()
  cache hit
- [Low] perf dso: premature unlock in dso_cache__insert() causes
  redundant lookup
- [Low] perf dso: redundant atomic store of false to dso->loaded in
  dso__load()
--

commit 7308cad1024ba2ac34dd444cf0abfe526ca7667b
Author: Ian Rogers <irogers@google.com>

perf dso: Synchronize dso_cache access and make dso->loaded atomic

This commit adds dso__lock(dso) synchronization around dso_cache_io() and
splits out __dso_cache__free() with a lock annotation.  It also converts
dso->loaded to an _Atomic bool with acquire/release ordering and skips
dso__set_loaded() when dso__load() sees the DSO already loaded.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 5a549c7feca6b..1bbb0a9433364 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -1262,27 +1271,30 @@ static struct dso_cache *dso_cache__populate(stru=
ct dso *dso,

[ ... ]

>  static ssize_t dso_cache_io(struct dso *dso, struct machine *machine,
>  			    u64 offset, u8 *data, ssize_t size, bool out)
>  {
>  	struct dso_cache *cache;
>  	ssize_t ret =3D 0;
> =20
> -	cache =3D dso_cache__find(dso, machine, offset, &ret);
> -	if (!cache)
> -		return ret;
> +	mutex_lock(dso__lock(dso));
> +	cache =3D __dso_cache__find(dso, offset);

[Severity: Medium]
Does taking dso__lock(dso) on every dso_cache_io() hit regress hot-path
performance?

Hot callers like intel_pt_walk_next_insn() call dso_cache_io() on every
instruction for small cached reads.  Unlike down_read(), mutex_lock() has
no perf_singlethreaded bypass and always takes an error-checking pthread
mutex, adding overhead even in single-threaded runs.

In multi-threaded runs, dso__lock(dso) is also held across slow paths like
dso__load() and addr2line subprocesses, so cached reads now serialize
behind each other and stall on symbol loading.  A dedicated rw_semaphore
for dso->data.cache would allow concurrent cache hits and preserve the
perf_singlethreaded fast path.

> +	while (!cache) {
> +		mutex_unlock(dso__lock(dso));
> +		cache =3D dso_cache__populate(dso, machine, offset, &ret);
> +		if (!cache)
> +			return ret;
> +		mutex_lock(dso__lock(dso));
> +		/*
> +		 * Re-lookup under dso__lock(dso) in case dso__shrink() freed
> +		 * the cache while the lock was dropped.
> +		 */
> +		cache =3D __dso_cache__find(dso, offset);
> +	}
> =20
> -	return dso_cache__memcpy(cache, offset, data, size, out);
> +	ret =3D dso_cache__memcpy(cache, offset, data, size, out);
> +	mutex_unlock(dso__lock(dso));
> +	return ret;
>  }

[Severity: Low]
Can this extra lock round-trip and third rbtree lookup on cache misses be
avoided?

dso_cache__populate() is only called here and is the sole caller of
dso_cache__insert(), yet dso_cache__insert() locks and immediately unlocks
dso__lock(dso).  That unlocked gap forces the re-lookup loop and lets a
concurrent dso__shrink() evict the new page before dso_cache__memcpy().

Making dso_cache__insert() a __must_hold(dso__lock(dso)) helper and
returning the uninserted node from dso_cache__populate() would let
dso_cache_io() lock once after I/O, insert, copy, and unlock without the
retry loop.

[ ... ]

> diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
> index c5f4b6ef0af0d..c3cdcbfa55828 100644
> --- a/tools/perf/util/symbol.c
> +++ b/tools/perf/util/symbol.c

[ ... ]

> @@ -2474,8 +2475,9 @@ int dso__load(struct dso *dso, struct map *map)
>  	/* check again under the dso->lock */
>  	if (dso__loaded(dso)) {
>  		ret =3D 1;
> -		goto out;
> +		goto out_unlock;
>  	}
> +	atomic_store_explicit(&RC_CHK_ACCESS(dso)->loaded, false, memory_order_=
release);

[Severity: Low]
Is this atomic_store_explicit() of false to dso->loaded needed?

dso__loaded(dso) was just checked to be false under dso__lock(dso), and
dso->loaded is initialized to false in dso__new_id().  If a lockless
caller such as map__new() calls dso__set_loaded(dso) between the check
and this store, it temporarily overwrites loaded back to false until out:.

It also bypasses the dso.h accessors by reaching directly into
RC_CHK_ACCESS(dso), and contradicts the commit message's goal of avoiding
redundant writes to dso->loaded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206190053.3584=
-1-irogers@google.com?part=3D4
