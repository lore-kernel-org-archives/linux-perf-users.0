Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618921;
	b=znv8EOXXak2OhiuyYHMo8owUs172onpxN44XJLkaKloE2WT93/HbivkWwRcBXqWgwq3G
	 +7XmDAKcipi93ut30yDrpvpMvyyDLY1pa50WetB/Mk8eSuFEP5a/DiU0I6PrZw0+F3Cu9
	 dWxIk7l5kRqpHjC1CtlOohVnP+FdqPBTl4woWd8AFq5tjN3s380HX0P/iK13N5qtJTrQf
	 Rv2OBTWG8BrjXJbJzDuW1dso0GWPbMAaAqbPLNWLvI8tWjNVu7ss4ei6e1GrVejcFn8uQ
	 ezb4JDA9XcUpwDKnFSorkPiwAdZKCK3lrICiZllk/qRtAc7UgWY4G866/NRPW+hdb9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/9ms/4u2M5u71vEa87gQpo+ol+/6WTUEL8ZZmFyeIpA=;
	b=cp3BwZa/PrhGxGNxSn7r78qS57Rpc57QLAnyPHDm5Few/HCA0ruR9UPl+gYeZwcw8zjZ
	 8wplJrpdX2MSTS7x4CcK6kFV0xn90o3lmJAwHW1QxSikhrFTAKl1VMa8SIXTxv2omg3Hd
	 je1Uz3df178Tacc3SrdcP4XjLfeeWD93fvTWMAcBozOy53YbOu82Qx6oKdpJsCu6BD5o9
	 rhAaK7Q6dpGaQGicLDj40cH4EjFlvlplRwzuCW1zxsYqqPbYYN98ipcTTL/XrdvsYA9Jy
	 FiQBqH91AzwAPylS85yczCLyk7lJUs2jIdek6/QP78Of3juxHhI6hG7fQgyi6Z1dU1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjQi2w0+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C17606A32D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 18:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjQi2w0+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B4A91F000D9;
	Fri, 18 Dec 2026 18:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618921;
	bh=/9ms/4u2M5u71vEa87gQpo+ol+/6WTUEL8ZZmFyeIpA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZjQi2w0+8zqtyDMqGqmGuJ+5Em/5hVzK+cZq9mn8IP8IyDoSzFCdtZzyGz3t+eKxi
	 0E9Mjt+fsKKCbssnX5OkJdpYWTCF31YVgR/SEzrSBrOYOyUmAGjH9Rl2XdkNSZrArN
	 p6CDLfWzH3+gHPTVGbEHLFo9TzNNoj6C6ubztJdxglqXF9SSTAufydYTQWz7m/uo12
	 0tj5DOft8Z9bWt3LRXqehcfc8jA7ZzHBFWIfOhD01RX18lpX7mSqG/8CYbMbH+S7Jd
	 v/GHqS6M+CkarcS3ObK1/ZX9mzE8nv0P0Ob6y3VZ8nbtzj5UYpENadJ6xW7JzLDrPe
	 n4615E3jYK3KA==
Message-ID: <sashiko-outbox-278394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v31 1/3] perf evsel: Handle a group leader without a
 descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261218181712.1685747-2-takano32@gmail.com>
References: <20261217150919.51959-1-takano32@gmail.com>
 <20261218181712.1685747-1-takano32@gmail.com>
 <20261218181712.1685747-2-takano32@gmail.com>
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
Date: Fri, 18 Dec 2026 18:35:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf evlist: evlist__is_enabled() skips open members under a
  failed leader
- [Low] perf evsel: stale threads->err_thread left on early goto out
  error paths
--

commit b765d461f5f58ba6921223a588b1bac4def2fb00
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf evsel: Handle a group leader without a descriptor

This commit updates get_group_fd(), evsel__open_cpu(), and the evlist/evsel
enable and disable paths to handle group leaders that have no perf_event_op=
en()
descriptor array, while propagating the leader's open error and updating
evlist__is_enabled() for retire-latency events.

> diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
> index c2402e4791b64..89fe15b9ef7b9 100644
> --- a/tools/perf/util/evlist.c
> +++ b/tools/perf/util/evlist.c
> @@ -748,15 +748,29 @@ static int evsel__strcmp(struct evsel *pos, char *e=
vsel_name)
>  	return !evsel__name_is(pos, evsel_name);
>  }
> =20
> +/*
> + * An evsel is open when it is supported and has a descriptor array, or
> + * when it is a supported retire-latency event: perf reads that one itse=
lf
> + * and it has no descriptor array.
> + */
> +static bool evsel__has_open_state(struct evsel *evsel)
> +{
> +	if (!evsel->supported)
> +		return false;
> +	if (evsel->core.fd)
> +		return true;
> +	return evsel__is_retire_lat(evsel);
> +}
> +
>  static bool evlist__is_enabled(struct evlist *evlist)
>  {
>  	struct evsel *pos;
> =20
>  	evlist__for_each_entry(evlist, pos) {
> -		if (!pos->core.fd)
> -			continue;
>  		if (!evsel__is_group_leader(pos) && !pos->merged_hybrid_group)
>  			continue;
> +		if (!evsel__has_open_state(pos))
> +			continue;
>  		/* If at least one event is enabled, evlist is enabled. */
>  		if (!pos->disabled)
>  			return true;

[Severity: Low]
Can evlist__is_enabled() still return false while an open group member is
enabled and counting?

If a group leader fails to open (for example cycles in {cycles,event:R}),
leader->supported is cleared while the retire-latency member opens
independently without get_group_fd() and stays enabled.

When another event in the evlist is disabled via --control,
evlist__is_enabled() skips the failed leader via evsel__has_open_state() and
skips the member because it is not a leader.  __evlist__disable() then marks
evlist->enabled as false, breaking later evlist__toggle_enable() calls.

[ ... ]

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f6..828a3bd809074 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -3035,6 +3083,14 @@ static int evsel__open_cpu(struct evsel *evsel, st=
ruct perf_cpu_map *cpus,
> =20
>  	if (evsel__is_retire_lat(evsel)) {
>  		err =3D evsel__tpebs_open(evsel);
> +		/*
> +		 * evsel__tpebs_open() returns -1 on a failed pipe() or
> +		 * pthread_create(), and -ERR_RUN_COMMAND_* from
> +		 * start_command(); neither is an errno.  Report such a
> +		 * failure as -EIO.
> +		 */
> +		if (err =3D=3D -1 || err < -4095)
> +			err =3D -EIO;
>  		goto out;
>  	}

[ ... ]

> @@ -3176,15 +3241,28 @@ static int evsel__open_cpu(struct evsel *evsel, s=
truct perf_cpu_map *cpus,
>  		goto retry_open;
> =20
>  out_close:
> -	if (err)
> +	/*
> +	 * A failed group leader is not this thread's fault, so do not
> +	 * mark it bad; also clear a stale err_thread left by an earlier
> +	 * event, or stat_handle_error() would drop a healthy thread.
> +	 */
> +	if (group_err)
> +		threads->err_thread =3D -1;
> +	else if (err)
>  		threads->err_thread =3D thread;
> =20
>  	old_errno =3D errno;
>  	evsel__close_fds(evsel, start_cpu_map_idx, idx, thread, nthreads);
>  	errno =3D old_errno;
>  out:
> -	if (err)
> +	if (err) {
>  		evsel->supported =3D false;
> +		evsel->open_err =3D -err;
> +		if (err < 0)
> +			errno =3D -err;
> +	} else {
> +		evsel->open_err =3D 0;
> +	}
>  	return err;
>  }

[Severity: Low]
Can early goto out error paths in evsel__open_cpu() still leave a stale
threads->err_thread set for stat_handle_error()?

Under perf stat --per-thread, an earlier EINVAL failure leaves
threads->err_thread set.  If a later evsel__tpebs_open() fails and jumps
straight to out, out_close is bypassed while out sets errno =3D -err (for
example EIO).

stat_handle_error() then sees a non-EOPNOTSUPP errno with
threads->err_thread !=3D -1 and drops that healthy thread via
thread_map__remove().  Clearing threads->err_thread =3D -1 on entry to
evsel__open_cpu() when threads is non-NULL would cover all early exit paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218181712.1685=
747-1-takano32@gmail.com?part=3D1
