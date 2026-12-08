Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767476;
	b=guhPpTHtqqtvrD/1s5SvuY+u0ptA64BsbJoLltKPm8H8dA2tJ8t1Ihh6ZW/67TRg6iLT
	 NSX6jFYfqDtkyayTMkog8xQhkielgtAgW6Ln3PMGF7RzVwSgBgd/E5UdgG0ryA9i0yYTj
	 JFx8F/PUPcIcIwGNEFgEpGFAr/VCemH6vy4sx4PAl+U1lZW15VlEsP1UdQMc1fzcimVvZ
	 NbJRn8nRzh5HGe6fV5KxRtHrSCVQXe0ZRYVa/De5wT7whN4aHb7rOiWi9nco+Tr/TLuKx
	 XQGfSxm+HFxvuOahgW4HAxdqmcWXKshEK+PEIUhBxtS18mDaKWS33TOg/7KRqPVHFrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=81Fc+xfOIf//4QTqCeXFM53yl5TztwK/DYH75U1vzoM=;
	b=O/Bv7MzJ2mx1IdZuTpjRa8HYZR26mXtM/sS6p7/lbfyvVpnJemIBlRo5WNn05tutPBOE
	 Y1diXz0O48fIUgzZNA5DvQRz786xJScWj5dN61jSYeKZ3r0E1z99BICK6d0DSGYExyHBC
	 VlsAhgabB3irhGMWGesryskRQAdNvFblqMDikQp9e92O44DAqljVraKQnJ0EgvGQsXY2G
	 VtfMdwAKC1Ub863MawGTt7al6CNjJDKtuG+3+BUDjjiZbsQ6LHS7cmXSQODlZ42OxegUM
	 ljTfHyR3nSWpS+F+tkZMR+UpZwdSf3dhlzv2+ZguFDiXXzQ4dao5XhTXgZpxYNR5AtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuQET+Ps;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226FC606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 22:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuQET+Ps
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B29481F00936;
	Tue,  8 Dec 2026 22:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767475;
	bh=81Fc+xfOIf//4QTqCeXFM53yl5TztwK/DYH75U1vzoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EuQET+PsaqU2zfJaaazn8U84Qw6Kd/S8D5Hnj5TLNGgIsz1km5KhlhdOjnhCJlj32
	 Q7FGxWcCq8w8ahtiMfCYuAJ2W2Ahom7VC4I9TR7XCXM/9nN4BtJhH0qB0FPCobw2sq
	 BhdtpRf0JED8JR1IMirTnP9oaczQWKKdFTeUb8bC/4kh4ZwrB9L2hn0JyM26rKvT0k
	 l2HARDHxTEvA+BLFnKAJ4kkUEPYvRsq3Sb359ak64HTHtJjMzQokoXpAVDmV1g8Nhs
	 avIjUg4InQtlAFr/YTdBl5/oihvCfLFfx6x8i72zB8bhH+0p6Tn7IMZhO4CxczJB4R
	 65OQ4ld/uwdKw==
Message-ID: <sashiko-outbox-257580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 08/16] perf metricgroup: Pass struct perf_pmus to
 metricgroup__for_each_metric()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208215047.2349040-9-irogers@google.com>
References: <20261208215047.2349040-1-irogers@google.com>
 <20261208215047.2349040-9-irogers@google.com>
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
Date: Tue, 08 Dec 2026 22:04:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: script_find_metrics() and parse_ids() drop session env
  to host_env()
- [Medium] perf: script_find_metrics() and parse_ids() drop evlist
  session
--

commit b4df426020274f62ad8d96abcc6a1484098a087d
Author: Ian Rogers <irogers@google.com>

perf metricgroup: Pass struct perf_pmus to metricgroup__for_each_metric()

This commit adds a struct perf_pmus * parameter to
metricgroup__for_each_metric() so metricgroup__sys_event_iter() matches
system metric compat identifiers against the caller's PMUs instead of
always using host_env().

> diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
> index 88aaf9cfd132a..99f1e6f992d01 100644
> --- a/tools/perf/builtin-script.c
> +++ b/tools/perf/builtin-script.c
> @@ -2528,6 +2528,7 @@ static void perf_sample__fprint_metric(struct threa=
d *thread,
> =20
>  	if (!init_metrics) {
>  		/* One time initialization of stat_config and metric data. */
> +		struct perf_env *env =3D evlist__env(evsel->evlist) ?: host_env();
>  		struct script_find_metrics_args args =3D {
>  			.evlist =3D evsel->evlist,
>  			.system_wide =3D perf_thread_map__pid(evsel->core.threads, /*idx=3D*/=
0) =3D=3D -1,
> @@ -2546,7 +2547,8 @@ static void perf_sample__fprint_metric(struct threa=
d *thread,
>  						  /*needs_sort=3D*/false);
>  		}
> =20
> -		metricgroup__for_each_metric(pmu_metrics_table__find(), script_find_me=
trics, &args);
> +		metricgroup__for_each_metric(perf_env__pmus(env), pmu_metrics_table__f=
ind(),
> +					     script_find_metrics, &args);
>  		init_metrics =3D true;
>  	}

[Severity: Medium]
Does script_find_metrics() lose the perf.data session environment when it
parses a matched system metric?

script_find_metrics() allocates metric_evlist with evlist__new() without
propagating evlist__session(script_evlist) before calling
metricgroup__parse_groups().

Inside parse_groups(), evlist__env(perf_evlist) returns NULL and falls back
to host_env(), so metricgroup__add_metric() re-matches against live host
PMUs and fails with -ENOENT for foreign uncore system metrics.  Calling
evlist__set_session() on metric_evlist would preserve env.

> diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
> index d75a78e182079..97d45b804c30b 100644
> --- a/tools/perf/util/metricgroup.c
> +++ b/tools/perf/util/metricgroup.c

[ ... ]

> @@ -1125,7 +1127,7 @@ static int metricgroup__add_metric(struct perf_pmus=
 *pmus, const char *pmu,
>  	 * Iterate over all metrics seeing if metric matches either the
>  	 * name or group. When it does add the metric to the list.
>  	 */
> -	ret =3D metricgroup__for_each_metric(table, metricgroup__add_metric_cal=
lback, &data);
> +	ret =3D metricgroup__for_each_metric(pmus, table, metricgroup__add_metr=
ic_callback, &data);
>  	if (!ret && !data.has_match)
>  		ret =3D -ENOENT;

[Severity: Medium]
Even when parse_groups() receives a session-attached perf_evlist and passes
its pmus here, does parse_ids() still drop the session to host_env()?

parse_ids() allocates parsed_evlist with evlist__new() without inheriting
evlist__session(perf_evlist).  Both __parse_events() and
setup_metric_events() then see evlist__env() =3D=3D NULL and unconditionally
fall back to host_env() instead of using the session's PMUs.

Passing perf_evlist's session into parse_ids() and attaching it to
parsed_evlist would keep event parsing and metric setup on the same PMUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208215047.2349=
040-1-irogers@google.com?part=3D8
