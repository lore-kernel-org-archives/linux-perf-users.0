Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270510;
	b=eJtS23dukEfpEqfHXKsGYjmmoWj2ccYQUDJWBW31TYTVzz3F/+Wv4/IY702j7JZg9u9C
	 QLvCsDLyA2yNn7ZHS4Dagp4TCVs8rGAWZ3RZ6bbRTPBqG1o0AlRJ+ouxK50C9mvXyFdO2
	 DMbuymf2464PkGVT6jUhVJnM6/iyGpDorAax0A457dC1oODBDC36zqRMb0j+FaQMjy51U
	 nfRI+uKlyGb5y79yrYTXUkPJQmcZija6Hqf3L0tTVdJEO+d8EHmLBphXvz+c031CSMquG
	 SmnO5GLgDkqgecOiEJBahHq5qjPSlW+k/csNU/jtJgOBixjvQWMWj7DvBauEWCz+w5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+185T+xnfbX86CiBAM4F8C+h0eADjF95g2tlUouBvC0=;
	b=rRpl5zeaXGXIHCavK70I5BBLgfRpBmpzgW2sCnbmjfWdYV4lPXiPp3jU3WWFMjosk6+N
	 fWvCaS8WbEKSDNnQlrlMHQElpY2PQpepnbwH/GQcNSY6tDwic7TeMH+5FvrArie3Uq83B
	 Sw7H0e+XLEqMI3wIxycQRDgy8G4sBmIwOIoMs4lmSKBzEhYH0nzQx71RrdT+S6gkeZ/92
	 RIXrw9bJV55v4+tQ0rZ307CBGnJKXBJu2ytHkyE2wEn8Y0G9JByHB4cZA5yauRivg95RY
	 1n4Qsg7tREz3TV3QsSvaw18l4rDxvQxh9CDnbu50B1vIcPVKGVIvCgDjYID51XUsKjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fGQn/Cpq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18575606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 17:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fGQn/Cpq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943951F00936;
	Mon, 14 Dec 2026 17:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270509;
	bh=+185T+xnfbX86CiBAM4F8C+h0eADjF95g2tlUouBvC0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fGQn/CpqmBXXgEVkpIPLa8SSzPVtWLEddICP7N5QcecNh4whqqj8WPpEIf0VhZJOM
	 YH4GuqpdTMB8ClfxP/QBWWnnTqf1+96yGgzEZMQDNR0HBdszY92oD77dtp7gygAbVj
	 v6AkqAzZrzZeP5EZp4Q1jtrXuCi1jUJg7rkzIkHsktB/1NmLbhrIvWdIMWW803LIkL
	 uW9ANAjFC+dj7It5oZHdArPcquUBKXYVWQWb/wVrt4BAlrI3uLO0cgYX4ewD6ypFNu
	 aRivRkj+8a0uuZsMkTq484Tq9TbJspF1e8SifHPPjUasn33WuNfPhjqeiizIRzA1rj
	 syjRB0ObF8VSg==
Message-ID: <sashiko-outbox-269193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 07/16] perf pmus: Pass struct perf_pmus to scan
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214171845.152676-8-irogers@google.com>
References: <20261214171845.152676-1-irogers@google.com>
 <20261214171845.152676-8-irogers@google.com>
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
Date: Mon, 14 Dec 2026 17:48:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: evsel__compute_group_pmu_name() falls back to
  host_env() on unspliced evsels
- [Low] perf pmu: is_pmu_core_len() returns early before scanning
  env->pmus
--

commit 79f45b741c660514aa60a63f7d414c3e822f9982
Author: Ian Rogers <irogers@google.com>

perf pmus: Pass struct perf_pmus to scan helpers

This patch adds a struct perf_pmus * parameter to perf_pmus__scan() and
perf_pmus__scan_core() and updates their callers to pass the appropriate
environment's PMUs.

[ ... ]

> diff --git a/tools/perf/util/parse-events.c b/tools/perf/util/parse-event=
s.c
> index 4b795aeefa90b..7dcb645d26365 100644
> --- a/tools/perf/util/parse-events.c
> +++ b/tools/perf/util/parse-events.c

[ ... ]

> @@ -2013,7 +2013,8 @@ int parse_events_terms(struct parse_events_terms *t=
erms, const char *str)
>  }
> =20
>  static int evsel__compute_group_pmu_name(struct evsel *evsel,
> -					  const struct list_head *head)
> +					  const struct list_head *head,
> +					  struct perf_pmus *pmus)
>  {
>  	struct evsel *leader =3D evsel__leader(evsel);
>  	struct evsel *pos;

[ ... ]

> @@ -2065,7 +2066,7 @@ static int evsel__compute_group_pmu_name(struct evs=
el *evsel,
>  				pos_pmu =3D evsel__find_pmu(pos);
>  				if (!pos_pmu) {
>  					/* As with determining pmu above. */
> -					pos_pmu =3D perf_pmus__scan_core(NULL);
> +					pos_pmu =3D perf_pmus__scan_core(pmus, NULL);
>  				}
>  				if (pos_pmu && !perf_pmu__is_software(pos_pmu)) {
>  					group_pmu_name =3D pos_pmu->name;

[Severity: Medium]
Can evsel__compute_group_pmu_name() still resolve PMUs from host_env()
instead of the passed pmus?

In __parse_events(), parse_events__sort_events_and_fix_groups() runs before
evlist__splice_list_tail(), so evsel->evlist is NULL.  When evsel->pmu is
also NULL (such as tracepoints from evsel__newtp_idx()), evsel__find_pmu()
falls back to host_env() and caches the host PMU in evsel->pmu.

When parsing against a non-host struct perf_pmus, this can derive
evsel->group_pmu_name from an unrelated host PMU instead of pmus.  Querying
perf_pmus__find_by_attr(pmus, &evsel->core.attr) when evsel->pmu is NULL
would avoid the host_env() fallback.

[ ... ]

> diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
> index 9735ff8a80128..6d7f4b011f1b2 100644
> --- a/tools/perf/util/pmu.c
> +++ b/tools/perf/util/pmu.c
> @@ -2083,6 +2083,7 @@ bool is_pmu_core(const char *name)
>   */
>  bool is_pmu_core_len(struct perf_env *env, const char *name, size_t len)
>  {
> +	struct perf_pmus *pmus;
>  	struct perf_pmu *pmu =3D NULL;
> =20
>  	if (env && env->hybrid_nodes) {
> @@ -2109,7 +2110,8 @@ bool is_pmu_core_len(struct perf_env *env, const ch=
ar *name, size_t len)
>  		return false;
>  	}
> =20
> -	while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
> +	pmus =3D perf_env__pmus(env ?: host_env());
> +	while ((pmu =3D perf_pmus__scan_core(pmus, pmu)) !=3D NULL) {
>  		if (strlen(pmu->name) =3D=3D len && !strncmp(name, pmu->name, len))
>  			return true;
>  	}

[Severity: Low]
Will is_pmu_core_len() return false before scanning env->pmus for a
cross-architecture perf_env?

Right above this hunk, is_pmu_core_len() returns false whenever env is
non-NULL and perf_env__arch(env) differs from the host.  For a
cross-architecture perf_env without hybrid_nodes that has its own populated
env->pmus, that early return skips the perf_pmus__scan_core() loop.

Resolving pmus =3D perf_env__pmus(env ?: host_env()) first and only checking
for an architecture mismatch when falling back to host_env() would keep the
host-fallback guard while allowing populated env->pmus to be scanned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214171845.1526=
76-1-irogers@google.com?part=3D7
