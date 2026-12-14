Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274264;
	b=TfezVFRXLLW+YYsuwjuyDFdcA3CJjTc8H3aSIuxYQSZdmwWeVOuNlQOuzqIpr8kRN8Da
	 vyPcWO9HIxTMuMLr1nTbF9C7d/6avnxoatdiE0l3EkvTAjheNFulW9mwcVNW6mZ9veVmH
	 +jPchQwQOPmTn9IqtF6LBvlED+dr90KEpWOX33S2Aq2z89ywiy85l4LCj+MUSXcHLLxWy
	 H6uku2kj1YFFBQPmjEaXmPjdVShFmXMokC6g2FvRqmd80hokggds7MeWVm9zT68K0MBGD
	 GU8qPmCHY1bvjMS0fS0RtwVmsUzjn92iTlW/yf4ys7MbJDihhnBOEew9u2ITSWQZcBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=peNuly7fpNDpRuYgXDBIqj4iyqNjXnm9m18hWB+Vf04=;
	b=GtRdmNn7221dHIbWJXuLU+SQJ4uZfKMarINy8sh493UQPJEZ1cTtqwQ0wbE68NNTIyJp
	 Z1yDTmSUnqZM1/G6KXfoDhPBuBoChqplPPhBzGeZKJ/i1UirIid1gmuToGzIBfNTVvOvO
	 nBZIXZiTp0loVlA7ja6m9Bxcnn7/YOGrFZOl7rOPlZ3n0hxPhoMVMgY1jbTUQUYVeD9WU
	 nIBh/EpWGBNUANLqfg/jqublYSfbUEJF0QMOqOC6Axb7uVJR7/szO04gbYKko+ysPHUZD
	 bWz8JFlpTf3v/zq4CI5t+tda7CX+XqZQ+DtM0+F5dMfpn+ulHw0CfqJyWPVIKoXkA6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRFCXYXG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004F8606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRFCXYXG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7D491F00936;
	Mon, 14 Dec 2026 18:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274263;
	bh=peNuly7fpNDpRuYgXDBIqj4iyqNjXnm9m18hWB+Vf04=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KRFCXYXGyy3TlX+epQR/E1COtOsa6rmjYv4gfbw+Mffb6nCKIWrcOw9pckr3eGTRA
	 ki0Dptrbwx4iLYQ1G3KHeRXg4LbXlrUySj8SkueZHXENysYQDxEvTbu0Hq4wtsMZI6
	 nXr1o4J2CWiYjQgG78+TfiJGtUthMvD//McdGF2V0U+nONLdVWdnVvsUXOXtxbwZY6
	 Y0j5lRipTsLR+iHTbcAZIqWsekVy3La3Vhh5sQnJvfjCpscWwwlhU9tSAICSEHpaPK
	 UgPOiGeZHcV8TY5WfKZMDvNmR8/X5xgOHGViyF9ABzbXKhvD/duVu6nSki77iAlrKf
	 T8q7uJ+eS5Y3A==
Message-ID: <sashiko-outbox-269300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 10/15] perf session: Add dso__session() and
 session-scoped allocation wrappers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214182919.602130-11-irogers@google.com>
References: <20261214182919.602130-1-irogers@google.com>
 <20261214182919.602130-11-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:51:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf session: perf_session__shrink() bypasses shrink
  coordination
- [Low] perf machine: machines__init() leaks shrink_lock on error in
  some callers
- [Low] perf session: allocation wrappers clobber errno on failed shrink
- [Low] perf session: perf_session__calloc() shrinks session on size
  overflow
--

commit a051fa603f3148d5bf74761bd4dbafe5368b8039
Author: Ian Rogers <irogers@google.com>

perf session: Add dso__session() and session-scoped allocation wrappers

This commit adds dso__session() and machine__session() back-pointers along
with session-scoped allocation wrappers and a coordinated shrink helper that
reclaims unreferenced DSOs, symbols, and cached debuginfo on allocation
failure.

> diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
> index 50667f110d9f2..23c924be7587d 100644
> --- a/tools/perf/util/machine.c
> +++ b/tools/perf/util/machine.c

[ ... ]

> @@ -243,6 +244,9 @@ int machines__init(struct machines *machines, struct =
perf_session *session)
>  	int err =3D machine__init(&machines->host, "", HOST_KERNEL_ID);
> =20
>  	init_rwsem(&machines->lock);
> +	mutex_init(&machines->shrink_lock);
> +	atomic_init(&machines->shrink_gen, 0);
> +	machines->shrink_freed_gen =3D 0;
>  	machines->session =3D session;
>  	machines->host.machines =3D machines;
>  	machines->guests =3D RB_ROOT_CACHED;

[Severity: Low]
Does machines__init() leak machines->shrink_lock when machine__init() fails?

Callers such as aslr_tool__init() return immediately on error without calli=
ng
machines__exit(), leaving the newly initialized pthread_mutex_t undestroyed
when the struct is freed.  Other callers like __perf_session__new() do call
machines__exit() on failure, so the error-cleanup contract across callers is
inconsistent.

[ ... ]

> diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
> index 3af3e11963406..a196730ed1d59 100644
> --- a/tools/perf/util/session.c
> +++ b/tools/perf/util/session.c

[ ... ]

> @@ -4279,3 +4280,117 @@ size_t perf_session__shrink(struct perf_session *=
session)
> =20
>  	return machines__shrink(&session->machines);
>  }
> +
> +static __thread bool perf_session__in_shrink;
> +
> +unsigned long perf_session__shrink_gen(struct perf_session *session)
> +{
> +	if (!session)
> +		return 0;
> +
> +	return atomic_load_explicit(&session->machines.shrink_gen,
> +				    memory_order_acquire);
> +}
> +
> +bool perf_session__try_shrink_since(struct perf_session *session, unsign=
ed long gen)
> +{
> +	struct machines *machines;
> +	unsigned long cur_gen;
> +	bool ret;
> +
> +	if (!session || perf_session__in_shrink)
> +		return false;
> +
> +	machines =3D &session->machines;
> +
> +	perf_session__in_shrink =3D true;
> +	mutex_lock(&machines->shrink_lock);
> +	cur_gen =3D atomic_load_explicit(&machines->shrink_gen, memory_order_re=
laxed);
> +	if (cur_gen !=3D gen) {
> +		unsigned long diff =3D machines->shrink_freed_gen - gen;
> +
> +		/*
> +		 * Another thread completed a shrink pass since @gen;
> +		 * retry if any pass since @gen reclaimed heap memory.
> +		 */
> +		ret =3D (long)diff > 0;
> +	} else {
> +		unsigned long next_gen =3D cur_gen + 1;
> +
> +		ret =3D machines__shrink(machines) > 0;
> +		if (ret)
> +			machines->shrink_freed_gen =3D next_gen;
> +		atomic_store_explicit(&machines->shrink_gen, next_gen,
> +				      memory_order_release);
> +	}
> +	mutex_unlock(&machines->shrink_lock);
> +	perf_session__in_shrink =3D false;
> +
> +	return ret;
> +}

[Severity: Medium]
Should perf_session__shrink() also coordinate through machines->shrink_lock,
shrink_gen, and perf_session__in_shrink?

Because perf_session__shrink() calls machines__shrink() directly, a
concurrent OOM caller can rescan already-shrunk DSOs and skip its retry even
though memory was just reclaimed:

CPU0                              CPU1
perf_session__shrink()
  dsos__shrink()
    down_write(&dsos->lock)
    reclaims DSOs and symbols
                                  perf_session__malloc()
                                    gen =3D perf_session__shrink_gen() // 0
                                    malloc() -> NULL
                                    perf_session__try_shrink_since(..., 0)
                                      mutex_lock(&machines->shrink_lock)
                                      cur_gen (0) =3D=3D gen (0)
                                      machines__shrink()
                                        blocks on dsos->lock
    up_write(&dsos->lock)
                                        rescans empty DSOs -> returns 0
                                        shrink_gen =3D 1, returns false
                                    returns NULL  <-- missed retry

This also bypasses the perf_session__in_shrink recursion guard if a path
under perf_session__shrink() re-enters a session allocator (or vice versa),
which can self-deadlock on dsos->lock when multithreaded or re-enter
dsos->dsos compaction when single-threaded.  In addition, the comment in
session.h says the wrappers invoke perf_session__shrink(), while the
implementation calls machines__shrink() directly.

Routing both perf_session__shrink() and perf_session__try_shrink_since()
through a shared locked helper that checks/sets perf_session__in_shrink and
updates shrink_gen and shrink_freed_gen would avoid these issues.

[ ... ]

> +void *perf_session__malloc(struct perf_session *session, size_t size)
> +{
> +	unsigned long gen =3D perf_session__shrink_gen(session);
> +	void *ptr =3D malloc(size);
> +
> +	if (unlikely(!ptr && size !=3D 0) && perf_session__try_shrink_since(ses=
sion, gen))
> +		ptr =3D malloc(size);
> +
> +	return ptr;
> +}

[Severity: Low]
Can perf_session__malloc() and the other session allocation wrappers clobber
errno when shrinking reclaims nothing?

Inside machines__shrink(), dso__shrink() can call close_dso() without
incrementing freed, and glibc calls malloc_trim(0) unconditionally even when
freed is 0.  If perf_session__try_shrink_since() returns false, no retry ru=
ns
and the wrapper returns NULL with whatever errno those calls left behind
instead of preserving ENOMEM.

Saving and restoring errno around machines__shrink() in
perf_session__try_shrink_since() would preserve POSIX allocation semantics.

[ ... ]

> +void *perf_session__calloc(struct perf_session *session, size_t nmemb, s=
ize_t size)
> +{
> +	unsigned long gen =3D perf_session__shrink_gen(session);
> +	void *ptr =3D calloc(nmemb, size);
> +
> +	if (unlikely(!ptr && nmemb !=3D 0 && size !=3D 0) &&
> +	    perf_session__try_shrink_since(session, gen))
> +		ptr =3D calloc(nmemb, size);
> +
> +	return ptr;
> +}

[Severity: Low]
Will perf_session__calloc() trigger a full-session shrink when nmemb * size
overflows size_t?

When nmemb > SIZE_MAX / size, calloc() fails due to multiplication overflow
rather than heap exhaustion.  Without guarding against overflow before call=
ing
perf_session__try_shrink_since(), perf_session__calloc() evicts all
unreferenced DSOs, symbols, and debuginfo across the session only for the
retry to fail identically.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182919.6021=
30-1-irogers@google.com?part=3D10
