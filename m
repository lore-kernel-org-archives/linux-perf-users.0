Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274483;
	b=Rsc3d3NCy2LCXk23yM+cPsRmt7ePUse5Ia0d+XhI3Q1jou2jvMeNaixUiJUfxZXvW9/D
	 ls+G8SfZ+HXynpA3ZPBKvpI5TYaL5jdKDLvwCfPPBc/594bYvFs8uRgBnYNyn/G/SIe6I
	 63DDffGAvxc70V483xGLuIkTc1bZZzeAzbjvd9Qae/DJLeYxbr8omGKO6evrbeyTL6hWp
	 jeN2hqhn3FR61VqrXoRi/7+Xof/99rO+PZvhfy/LA3rpBLkBfifd+z5F65tOZbMHTNrS+
	 Oit0C3tN/cvDFN/e0lon7+/X+kN/JImcCMgeESGEYh0aQzmKSaJuSJFgFcHe2B082fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u3mKjB2g9w2Acce2UI8SwK39rrrxQltzxsoHKqgPWw8=;
	b=AQCKnHBeiwbkJvIYa6zlt2km7uo94u04hCyvqQq1jTICbByP4Zf627KmGXWbqdlkc3cC
	 bX5lCa/qjP1pp+rBq+TG/0pmaONpZjHafG7yaQzGmgoiv4yU330/CGXF8fOiBoGQ1cKGG
	 I+8TTx9h5s1ME75uMjU018Okw47Qi8GsOQTHyA1dqj0sRTzSS68DeRAyE4zVrbaAQ229j
	 F/+w5crpEU2wMxiElNN7srMa+UxU+O4dSbHEr2sQXfbtCxhrYhwR1KmbODHsB647m5K30
	 VMloLxcHLLPw/bAtZfiXXn3Kn7E9n+Zj94QYd4lDny6W4u97Tpns8FUsAWdIOmYy8TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQrwWSbv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6575C606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQrwWSbv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4B731F00936;
	Mon, 14 Dec 2026 18:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274482;
	bh=u3mKjB2g9w2Acce2UI8SwK39rrrxQltzxsoHKqgPWw8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RQrwWSbvsQCzIeAeq7KNmkSf13N3/mGWVtr6IQt4qs5XaPCZ70D7bIk0Y4b0P7wBi
	 frDcFKvb9/qyewBiwqivdOGEsFu84cyN5D1hoQhsRUuDnp9zNlAwLJ2lL911MFiuDp
	 EoKwrvKBp6uAIZQqVbFSTiZ9bQ55P+wCvOMxFi/MC0uehjGw2v3oKI9wqf33HNdhMi
	 wQTF2D6GmCTdwiR7EO5giEaJW212UuJAZBq23QkSjQeMY4SyW2zysrR30CRkYBGA/D
	 71WSIVOLMWTSdJ7LqoQSr7U2wsf84Ewz0YOggYdXgN3rWMzN6ut0kPF1hK2IXlnMm1
	 7AxZqfziUf8Wg==
Message-ID: <sashiko-outbox-269311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 11/15] perf session: Use session allocation wrappers
 in unlocked paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214182919.602130-12-irogers@google.com>
References: <20261214182919.602130-1-irogers@google.com>
 <20261214182919.602130-12-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:54:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf dsos: __dsos__addnew_id() discards -ENOMEM, bypassing
  shrink-and-retry
- [Medium] perf session: sustained OOM repeats O(N_dsos) shrink and
  malloc_trim() stalls
- [Low] perf: avoid shrink_gen() acquire load on
  machine__findnew_thread() hits
- [Low] perf: unsynchronized dso->dsos read in dso__session() races with
  dsos__add()
--

commit 46809f3c446d72019043d98984b38be85ca42eae
Author: Ian Rogers <irogers@google.com>

perf session: Use session allocation wrappers in unlocked paths

This commit wires perf_session__try_shrink_since() and the session
allocation wrappers into unlocked allocation paths in
dso_cache__populate(), dsos__findnew_id_build_id(), hist_entry__new(),
hist_entry__init(), and machine__findnew_thread().

[ ... ]

> diff --git a/tools/perf/util/dsos.c b/tools/perf/util/dsos.c
> index dd347d67988be..6118a456bb83d 100644
> --- a/tools/perf/util/dsos.c
> +++ b/tools/perf/util/dsos.c

[ ... ]

> @@ -375,10 +377,21 @@ struct dso *dsos__findnew_id_build_id(struct dsos *=
dsos, const char *name,
>  	up_read(&dsos->lock);
>  	dso__put(dso);
> =20
> -	down_write(&dsos->lock);
> -	dso =3D __dsos__findnew_id(dsos, name, id);
> -	dso__copy_build_id(dso, bid);
> -	up_write(&dsos->lock);
> +	{
> +		struct perf_session *session =3D dsos->machine ? machine__session(dsos=
->machine) : NULL;
> +		unsigned long shrink_gen =3D perf_session__shrink_gen(session);
> +
> +		down_write(&dsos->lock);
> +		dso =3D __dsos__findnew_id(dsos, name, id);
> +		dso__copy_build_id(dso, bid);
> +		up_write(&dsos->lock);
> +		if (!dso && perf_session__try_shrink_since(session, shrink_gen)) {
> +			down_write(&dsos->lock);
> +			dso =3D __dsos__findnew_id(dsos, name, id);
> +			dso__copy_build_id(dso, bid);
> +			up_write(&dsos->lock);
> +		}
> +	}
>  	return dso;
>  }

[Severity: Medium]
Can __dsos__addnew_id() bypass this shrink-and-retry path when growing
dsos->dsos fails?

When __dsos__findnew_id() creates a new entry, __dsos__addnew_id() calls
__dsos__add(dsos, dso) without checking its return value.  If realloc()
fails on dsos->dsos, __dsos__add() returns -ENOMEM without inserting dso
or setting dso->dsos, yet __dsos__addnew_id() still returns the non-NULL
detached dso.

As a result, dsos__findnew_id_build_id() skips the shrink-and-retry path
and returns an orphaned dso whose dso__session() is NULL and which
dsos__shrink() will never reclaim.  Checking __dsos__add() < 0 in
__dsos__addnew_id(), calling dso__put(dso), and returning NULL would let
the retry path run after evicting unreferenced DSOs.

> diff --git a/tools/perf/util/hist.c b/tools/perf/util/hist.c
> index 3b5d4e13a96bd..3df60a6a52de7 100644
> --- a/tools/perf/util/hist.c
> +++ b/tools/perf/util/hist.c
> @@ -524,16 +524,26 @@ struct hist_entry *hists__get_entry(struct hists *h=
ists, int idx)
>   * histogram, sorted on item, collects periods
>   */
> =20
> +static struct perf_session *hist_entry__session(const struct hist_entry =
*he)
> +{
> +	if (!he || !he->ms.map)
> +		return NULL;
> +
> +	return dso__session(map__dso(he->ms.map));
> +}

[Severity: Low]
Can the lockless dso->dsos read in dso__session() race with dsos__add()?

display_thread                    process_thread
dso__process_kernel_symbol()
  maps__insert(kmaps, curr_map)
                                  perf_event__process_sample()
                                    ... -> maps__find(kmaps, ...)
                                    hist_entry__new()
                                      hist_entry__session()
  dsos__add(..., curr_dso)              dso__session(curr_dso)
    dso__set_dsos(curr_dso, dsos)         read curr_dso->dsos
                                          <-- data race on dso->dsos

In perf top, Capstone kernel annotation in display_thread reaches
dso__process_kernel_symbol() via find_symbol_from_addr() ->
map__find_symbol() and publishes curr_map into kmaps before calling
dsos__add().  Because dso->dsos is a plain pointer written under
dsos->lock and read locklessly in dso__session() under only hists->lock,
this is a C11 data race and can also observe NULL during the window,
skipping OOM shrink recovery.

Calling dsos__add() before maps__insert() in dso__process_kernel_symbol(),
or accessing dso->dsos with atomic acquire/release operations, would avoid
the race.

[ ... ]

> @@ -652,7 +662,14 @@ static struct hist_entry *hist_entry__new(struct his=
t_entry *template,
>  	if (symbol_conf.use_callchain)
>  		callchain_size =3D sizeof(struct callchain_root);
> =20
> -	he =3D ops->new(callchain_size);
> +	{
> +		struct perf_session *session =3D hist_entry__session(template);
> +		unsigned long shrink_gen =3D perf_session__shrink_gen(session);
> +
> +		he =3D ops->new(callchain_size);
> +		if (!he && perf_session__try_shrink_since(session, shrink_gen))
> +			he =3D ops->new(callchain_size);
> +	}

[Severity: Medium]
Can sustained OOM cause repeated full-session shrink and malloc_trim()
stalls here?

In perf top, perf_event__process_sample() holds hists->lock across
hist_entry_iter__add() -> hist_entry__new(), logs an error on failure,
and continues to the next sample.  Because perf_session__try_shrink_since()
has no cooldown or empty-shrink backoff when machines__shrink() returns 0,
every subsequent failed sample loads the newly incremented shrink_gen and
runs another O(N_dsos) scan under dsos->lock plus an unconditional
malloc_trim(0).

Once reclaimable DSO caches are empty under sustained memory exhaustion,
this turns O(1) fast-fail into repeated O(N_dsos) stalls while holding
hists->lock, starving perf top's display thread.

> diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
> index 23c924be7587d..79e06882a13f4 100644
> --- a/tools/perf/util/machine.c
> +++ b/tools/perf/util/machine.c

[ ... ]

> @@ -616,7 +617,14 @@ static struct thread *__machine__findnew_thread(stru=
ct machine *machine,
> =20
>  struct thread *machine__findnew_thread(struct machine *machine, pid_t pi=
d, pid_t tid)
>  {
> -	return __machine__findnew_thread(machine, pid, tid, /*create=3D*/true);
> +	struct perf_session *session =3D machine__session(machine);
> +	unsigned long shrink_gen =3D perf_session__shrink_gen(session);
> +	struct thread *th =3D __machine__findnew_thread(machine, pid, tid, /*cr=
eate=3D*/true);
> +
> +	if (!th && perf_session__try_shrink_since(session, shrink_gen))
> +		th =3D __machine__findnew_thread(machine, pid, tid, /*create=3D*/true);
> +
> +	return th;
>  }

[Severity: Low]
Can machine__findnew_thread() avoid the perf_session__shrink_gen() acquire
load on the thread lookup hit path?

machine__findnew_thread() runs on every sample via machine__resolve(), and
__machine__findnew_thread() returns immediately on a threads__find() hit
without allocating.  Chasing machine__session() and calling out-of-line
perf_session__shrink_gen() beforehand adds an atomic acquire load to every
sample even when no allocation occurs.

Checking threads__find() before reading shrink_gen, matching the
__dsos__find_id() fast path in dsos__findnew_id_build_id(), would keep the
hit path unchanged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182919.6021=
30-1-irogers@google.com?part=3D11
