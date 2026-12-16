Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408983;
	b=FyXMIhC4S7zjty8pwoZLDUZNqp/b0flQOk4xcIO+XGXGrjtuMlUTnKGvIK5SQOubloCu
	 dWMR/c8MzduIbJKCQDoWXqopjiyu/ifJohfJAWfw6uRdlOR87sPxoXlbm/k4RPVnLHStk
	 q21Da6wix36ch5MyNbNBL/g2JVxWJ2xvd4sEz1PUW4SumVhN3JyOhGy4UrBaeuiunmgXG
	 Tv9K0UNKYcfG1+8s7yeX77Q9hJUOljiKxlyrXApfdzfqmU4metB8X64n2UHkOxQ6ULBND
	 MuUv2vcONkfMFoHeZ0LeUcOENlCTTH8S9eRvbkqAc//7PYHGFLoMLe6yIh3u4wawj+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X+xd6fDEz/hzzIivDefvU78NcQQOBzfbswnzcCAQ4Lw=;
	b=IkFQi8NXRWpn++v7O+LguQbqbVPLkXeO3We/lul1XJIlaA9IvlJWW2eyTHpB6gsKZAo2
	 hzEo8vgxR3h68/UPnyDcbVacSx0TZUtG/GD4m0Mort0mC7GWFUnqdVMOeNWxK4F+ZpjOE
	 vmVXkWXNFXm336x1fsxMQk7I2ymAiG1QZ0f6rYF2bTcNqKoBYPa14tftJ305Vl9rynZ1u
	 AdoaLo9zpZr4xuSgwGoRWwlpy57gOcGbYyX4OnP7QNsPjEs2vc3dSFqwz53paZlgVZNRg
	 EozJC7pTruMRdqjhkN90DZeDqs9rMuBuv7x7Dcx9xpPy8YD2K+YMBtVVATrq4ZjLsTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRbVy7IA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C9E606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRbVy7IA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFCD41F00936;
	Wed, 16 Dec 2026 08:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408982;
	bh=X+xd6fDEz/hzzIivDefvU78NcQQOBzfbswnzcCAQ4Lw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XRbVy7IAzDoB53MJVQkRNsz3w7aO8yvEghUFiNA+C45t6r+bSXqXjorMBAzdBLkmF
	 Jd4DssZ4fk9DfYDxQBM5nTt+DaII6ILfgHz18yz80TxReQajR0yoCNyzzgAWiaEUun
	 JMfVPo2b6E9XdPyPwYx1hjZ6pkRwF66P5B6iKzfwqiuJo26+nyXY6WEhvKQqW+hsVN
	 XuxZjWThgQ4PAd22eOnxCcF0c8gX15liLO6yrN1Xeq314p24ZsIShTyR4JQ4LQuLH1
	 AWL/8YIYQapMgPrgT60sRFyMw8s9iUTEQJHsRhtdF24ClXHGGJRoX+c/66n+FtMQYY
	 Go4R1HgZ9G5+A==
Message-ID: <sashiko-outbox-272470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 18/24] perf dso: Add dso__shrink() and
 dso__try_evict_defer()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216055313.281856-19-irogers@google.com>
References: <20261216055313.281856-1-irogers@google.com>
 <20261216055313.281856-19-irogers@google.com>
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
Date: Wed, 16 Dec 2026 08:16:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf: dso__shrink_defer() blocks on cache_lock via
  close_dso()
- [Low] perf: unconditional dso__data_open_lock in dso shrink and
  eviction
- [Low] perf dso: undocumented locking contract on public
  dso__can_shrink_symbols()
--

commit a536d73246be76387fd4d7fcdb730e51d60c0aa7
Author: Ian Rogers <irogers@google.com>

perf dso: Add dso__shrink() and dso__try_evict_defer()

This commit adds per-DSO memory shrinking and unreferenced DSO eviction
helpers (dso__shrink_defer(), dso__shrink(), dso__try_evict_defer(), and
dso__can_shrink_symbols()) backed by a stack-allocated batch so blocking
teardowns are deferred until after locks are released.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index a580de9f5a952..87c8c041059b1 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> +/*
> + * Reclaim cached data, debuginfo handles, and auxiliary symbol buffers =
from
> + * @dso without blocking on dso__data_open_lock, dso__lock(@dso),
> + * dso__cache_lock(@dso), annotations_lock(), or symbols->lock. Full sym=
bol
> + * table deletion only occurs when @dsos_write_locked is true (caller ho=
lds
> + * the owning dsos->lock for write) and @dso has refcount =3D=3D 1.
> + *
> + * Returns the number of heap-backed caches/buffers reclaimed (closing a=
 cached
> + * file descriptor alone is not counted so callers only retry when heap =
memory
> + * was freed).
> + */
> +size_t dso__shrink_defer(struct dso *dso, struct dso_shrink_batch *batch,
> +			 bool dsos_write_locked)
> +{
> +	size_t freed =3D 0;
> +
> +	if (!dso)
> +		return 0;
> +
> +	if (mutex_trylock(&dso__data_open_lock)) {
> +		if (dso__data(dso)->fd >=3D 0)
> +			close_dso(dso);
> +		mutex_unlock(&dso__data_open_lock);
> +	}

[Severity: Medium]
Can close_dso() block on dso_data->cache_lock here, breaking the non-blocki=
ng
contract documented above?

close_dso() calls close_data_fd(), which unconditionally acquires cache_loc=
k:

tools/perf/util/dso.c:close_data_fd() {
    ...
	if (dso_data->fd >=3D 0) {
		close(dso_data->fd);
		dso_data->fd =3D -1;
		down_write(&dso_data->cache_lock);
		dso_data->file_size =3D 0;
		up_write(&dso_data->cache_lock);
    ...
}

If another thread holds dso__cache_lock(dso) in dso_cache_io(), the shrinker
stalls while holding global dso__data_open_lock and, when dsos_write_locked
is true, the write lock on dsos->lock (and self-deadlocks if called
re-entrantly while already holding cache_lock).

A try-close helper that uses down_write_trylock() on cache_lock before
closing the fd and clearing file_size would preserve the non-blocking
guarantee.

[ ... ]

> +	if (!mutex_trylock(&dso__data_open_lock))
> +		return false;
> +	can_evict =3D dso__data(dso)->fd < 0 &&
> +		    list_empty(&dso__data(dso)->open_entry);
> +	mutex_unlock(&dso__data_open_lock);
> +	if (!can_evict)
> +		return false;

[Severity: Low]
Will taking dso__data_open_lock unconditionally in dso__shrink_defer() and
dso__try_evict_defer() starve DSO eviction whenever an unrelated thread does
file I/O?

file_read() holds global dso__data_open_lock across blocking open() and
pread() syscalls.  While any thread is reading an unrelated DSO,
dso__try_evict_defer() fails mutex_trylock(&dso__data_open_lock) and skips
every unreferenced DSO in the scan, even ones that never opened a data fd.

Both helpers also bounce the global mutex on every DSO even when no fd is
open.  Tracking open-list membership or fd state atomically would avoid both
the per-DSO lock traffic and eviction starvation.

> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index c7420355374ca..0e968feeaaa9a 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h

[ ... ]

> +bool dso__can_shrink_symbols(const struct dso *dso);

[Severity: Low]
Should dso__can_shrink_symbols() document its locking contract here, like i=
ts
sibling helpers below?

It passes dso__nsinfo_const(dso) to nsinfo__try_may_enter_mntns() without
taking a reference, while dso__set_nsinfo() puts the old nsinfo under
dso__lock(dso), and reads short_name and long_name which are replaced under
the owning dsos write lock.

A future concurrent caller invoking it without dso__lock(dso) and dsos->lock
(or exclusive ownership) would risk a use-after-free on those fields.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216055313.2818=
56-1-irogers@google.com?part=3D18
