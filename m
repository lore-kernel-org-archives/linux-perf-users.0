Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584824;
	b=ZR6Vuo4zqE3+4q7eVQ6fXxD9sUW+zdZYY3IfHtjmsStoJXD2juBe5/P0aIYwLRSRq871
	 lwNlQTQ80yBIKKyJm1hmrhay3mm9LcM2HypmJGl4YtGKhR6vIBe7sj2ALy4g3Qq71o3bS
	 90QZFFSYU1suhxmGMvIjemH6Kfg2GlX6rK9jAhLWjwh2wxCAf/aSJufAlrAQsatyGdXOz
	 sSvA1892KFn3CmNTBTh+nG6DDF0NImEgRpgPZwRk3mXxpHACmfysCZvw+5vrhcVkpwbR0
	 /Iof/YAJuKOKoMqkx/yZ1Gl0DNDUyLh6GZEhWzX1djjrPBVqZHqzbMuqQXFVJMZ/6QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MbzmtzaLh7j+mPeuurOnJpedXNgdOrHMTYqWk+CI4fg=;
	b=Ww2vc5kDym46hLpCx6JDZxOkk4pXdiMz/uHX0CMjsa4CFv3SBOYUpF8QY8wXJIkQgMBU
	 WOVtK77XaEeYhGYHw4Bb/VwTPsooAOYGmMrjkaXW44q748HSjnwtre3sSFA11/dBMym2a
	 cxplDxZDGUzG184Ortfxnqfhm2hmKeT9YmkgMBxQaBtCV+mRafo+l9N0SLWvvEPn5vs32
	 fzcDzyJ4NBuqQPTCfT6gVSI3XKrf9sBrPxxO6itqD76VrL3FnxZwkcUhQpDCocJQMOxyX
	 BFLx/GCQYInAFTOJV7+9dlpitneOmrtCoQSMEUPOMWAiGL5iCdNZ76pdC/yCX4rIdWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PumHVa23;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDB5606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PumHVa23
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09CE01F0092B;
	Sun,  6 Dec 2026 19:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584824;
	bh=MbzmtzaLh7j+mPeuurOnJpedXNgdOrHMTYqWk+CI4fg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PumHVa23Tp8ZlYhIMgmHZqg3CKux+uZ9SGi68zuRP6UHrJXCAGzqmOpJL3YfanmXu
	 PIQFR67IjYwe/+8WwkH1d0PL4pT2b37WsjJb1hyzNHq33hbAHCcyHy1+3hLINprsJG
	 BzGg095ACeFjlG00Lveasp0LDMPlSMVh0LsOD95OcUie9V3PChvzooYkAwGDhaLtX/
	 hPGxB3zg45PeMyRD5Ecp575MCrxHLdVI9SYd5kzUaQJ1hKmfqR6/aqyDf5rmvS1frN
	 uDEi3HpCP8aVtVWh2+4NZtPhA8HtL/m2ObRMSDaeEhcuAd5JY/YrfyWsaueBZEDaLX
	 XY8UKcAL51x/g==
Message-ID: <sashiko-outbox-252767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 09/12] perf session: Add dso__session() and
 session-scoped allocation wrappers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206190053.3584-10-irogers@google.com>
References: <20261206190053.3584-1-irogers@google.com>
 <20261206190053.3584-10-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:20:23 +0000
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
- [Medium] perf session: perf_session__try_shrink() drops concurrent OOM
  retries
- [Low] perf session: session.h locking rule wrongly allows
  machines->lock for read
--

commit 37632157e2b08b1204372f9d9166c1899025134a
Author: Ian Rogers <irogers@google.com>

perf session: Add dso__session() and session-scoped allocation wrappers

This commit adds session-scoped allocation wrappers that shrink cached
DSO data and retry once on allocation failure, along with a back-pointer
from struct dsos to its machine to resolve the session via dso__session()
and machine__session().

> diff --git a/tools/perf/util/session.c b/tools/perf/util/session.c
> index 3af3e11963406..442e54b555129 100644
> --- a/tools/perf/util/session.c
> +++ b/tools/perf/util/session.c
> @@ -4279,3 +4279,73 @@ size_t perf_session__shrink(struct perf_session *s=
ession)
> =20
>  	return machines__shrink(&session->machines);
>  }
> +
> +static __thread bool perf_session__in_shrink;
> +
> +static bool perf_session__try_shrink(struct perf_session *session)
> +{
> +	size_t freed;
> +
> +	if (!session || perf_session__in_shrink)
> +		return false;
> +
> +	perf_session__in_shrink =3D true;
> +	freed =3D perf_session__shrink(session);
> +	perf_session__in_shrink =3D false;
> +
> +	return freed > 0;
> +}
> +
> +void *perf_session__malloc(struct perf_session *session, size_t size)
> +{
> +	void *ptr =3D malloc(size);
> +
> +	if (unlikely(!ptr && size !=3D 0) && perf_session__try_shrink(session))
> +		ptr =3D malloc(size);
> +
> +	return ptr;
> +}

[Severity: Medium]
Can perf_session__try_shrink() cause waiting threads to skip their retry
and return NULL under multithreaded memory pressure?

perf_session__in_shrink only guards against same-thread recursion.  When
multiple threads sharing a perf_session hit allocation failure at once,
all of them enter dsos__shrink() and serialize on down_write(&dsos->lock):

Thread 1                            Thread 2
perf_session__malloc() -> NULL      perf_session__malloc() -> NULL
perf_session__try_shrink()          perf_session__try_shrink()
  dsos__shrink()                      dsos__shrink()
    down_write(&dsos->lock)             down_write(&dsos->lock) [waits]
    evicts DSOs (freed > 0)
    up_write(&dsos->lock)
                                        acquires dsos->lock
                                        scans shrunk DSOs (freed =3D=3D 0)
                                        up_write(&dsos->lock)
                                      returns false  <-- skips retry
    malloc_trim(0)
  returns true
  retries malloc()

Thread 2 repeats the full scan over the already-shrunk DSO list, sees
freed =3D=3D 0, and returns NULL from perf_session__malloc() (and the other
four wrappers) even though Thread 1 just reclaimed memory into the shared
heap.  Each waiting thread also repeats the scan under the write lock.

Coordinating shrinking per session with a lock and a generation counter
that records whether a concurrent shrink freed memory would coalesce
redundant scans and let waiting threads retry.

[ ... ]

> diff --git a/tools/perf/util/session.h b/tools/perf/util/session.h
> index 5418ed0f5bcbe..f83ce9ac602eb 100644
> --- a/tools/perf/util/session.h
> +++ b/tools/perf/util/session.h
> @@ -223,4 +223,16 @@ uint16_t perf_session__e_machine(struct perf_session=
 *session, uint32_t *e_flags
>   */
>  size_t perf_session__shrink(struct perf_session *session);
> =20
> +/*
> + * Session-scoped allocation wrappers that invoke perf_session__shrink(@=
session)
> + * once and retry on allocation failure. Must follow the same unlocked-c=
aller
> + * rules as perf_session__shrink(): do not call while holding machines->=
lock
> + * (write), dsos->lock, dso__lock(), or symbols->lock.
> + */
> +void *perf_session__malloc(struct perf_session *session, size_t size);

[Severity: Low]
Should this locking rule forbid holding machines->lock for read as well
as write (here, on perf_session__shrink(), and in the commit message)?

perf_session__shrink() -> machines__shrink() calls down_read(&machines->loc=
k).
With RWS_ERRORCHECK enabled, down_read() takes a non-recursive mutex;
otherwise it calls pthread_rwlock_rdlock(), which can deadlock on
writer-preferring rwlocks such as musl when a writer is waiting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206190053.3584=
-1-irogers@google.com?part=3D9
