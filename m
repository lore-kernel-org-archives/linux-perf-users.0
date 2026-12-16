Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415695;
	b=ySeYZehSlqFJL+DEEr1v0BxwtIgs08m50KXVhGhlBkhGveiy8ToDJ7O11xzdPnvM677D
	 KXNJ7DTxRdHn8Bc15tCuCwMKwXHc3aURc6TG6MyXvb5eCCtM7NBqcS9YwGeJF5caGDvfe
	 jjbb66S7pLGwlmlT945W7r6aLlivVA1LInqgcvqZk/QPGLjRNcn25/IW8avlpImv8PSlk
	 duwRijPRm0+wFgjiqST1iDShiX/rK0a3ups7aOJG06af6yRvpIqMD52u+ZxxBI7q/JDMn
	 W8jAAqG/FazbJJ5JbrHn0gQJUSie/2o6guFIp4SkLzn/0N6rCbpkihf2Y3jkT09DGWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W+KWPRE4+qPFMM+3j71kj6K1RpCYuPv9+5nVIu4BvOQ=;
	b=HtlDP4cX7FG+9laFHxov/5cUkheEEP93PIFJrB6ylddgSkYxfm21dlbq95KsTlj8rqPg
	 oMBiiV7kwKVuHk8WeM8rrRStz/LjuCyEXWaKaK/IcS0b8GQI56ha8gJHLjdN/OCayGYS0
	 j1hwwgl+O8hOmznjij3Osm0BbXStacQ1L9KH3j0sMYDkEo6LLhFzRzEIRlvH7j9SVJPLj
	 J3WwrdlwpRSLquUV9Ba0/X9jaUZSBpaaLVgW8oIVUYVxJogGJqeNJWoo3GIiFpcpiO16F
	 4SF0si9CaaE9ktCgfUy837iaNL9PhlnLFzVTukHAlYUcOStfyRnwyIq1Tvd5lsvFA3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lRFKpYI/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDBD606A324
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 10:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRFKpYI/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A1B1F01562;
	Wed, 16 Dec 2026 10:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415695;
	bh=W+KWPRE4+qPFMM+3j71kj6K1RpCYuPv9+5nVIu4BvOQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lRFKpYI/n8rLXlC4IpGEzxT4lqySwz72tiJoClwO6eejBPHm1S5SowWsDYQ8CSBUr
	 i0U/4Rd33gDG+VEoPTSPX4dumo+pegb9+wekjsYd/ynIqWrp6IMBy+P4arSuMq90/X
	 TcrWwawo0Wkj42wUu7iK4/7smTqvGP3aJOtVK/BZjEWzpXebRIn6NqBeEmxH+NM0TQ
	 M3yjWRaCvTIygHgvMYZCu4+30O6yERrKLHr/K3OXWGNGfKKlnxwju/Hvtnqj1JP4yd
	 iiz9/XLmyg/FuHQ8w7xwnq1SoPMMmcPau3YvF5H3tQV+spe9BvbGDm+JQUsQH8f45P
	 rTa9Ld8ANPXUw==
Message-ID: <sashiko-outbox-272701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v27 1/3] perf evsel: Handle a group leader without a
 descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216095200.2230078-2-takano32@gmail.com>
References: <20261216042858.1914294-1-takano32@gmail.com>
 <20261216095200.2230078-1-takano32@gmail.com>
 <20261216095200.2230078-2-takano32@gmail.com>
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
Date: Wed, 16 Dec 2026 10:08:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf: get_group_fd() relies on clobbered errno and returns
  -EINVAL
--

commit d22253cfb4b4bd5e92f50763bfb239db220aefe7
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf evsel: Handle a group leader without a descriptor

This commit stops get_group_fd() from asserting when a group leader has no
perf_event_open() descriptor, returning -2 with EINVAL when the leader is
supported and preserving errno across pr_debug() in evsel__open_cpu().  It
also makes evsel__enable*() and evsel__disable*() succeed as no-ops when a
non-tool event has a NULL descriptor array.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f6..333a65db492bd 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -2371,10 +2379,38 @@ static int get_group_fd(struct evsel *evsel, int =
cpu_map_idx, int thread)
>  		return -1;
> =20
>  	/*
> -	 * Leader must be already processed/open,
> -	 * if not it's a bug.
> +	 * Leader must already be processed/open, unless it is one of the
> +	 * events perf reads itself: a tool event keeps a procfs descriptor
> +	 * or none, and a retire-latency event keeps none.  Both are refused
> +	 * below rather than treated as a bug.
> +	 */
> +	if (evsel__is_non_perf_event_open_pmu(leader)) {
> +		/*
> +		 * A tool event has no perf_event_open() descriptor, or has
> +		 * only a procfs one (user_time, system_time); hwmon keeps a
> +		 * sysfs one and drm keeps none.  None of them can be a group
> +		 * fd for the members.  builtin-stat.c decides on the weak
> +		 * group split from errno.
> +		 */
> +		if (leader->supported)
> +			errno =3D EINVAL;
> +		return -2;
> +	}
> +	/*
> +	 * A leader that was never opened, or whose open freed its
> +	 * descriptor, has no group fd to hand out.  A retire-latency
> +	 * leader is read by the TPEBS reader rather than opened, and a
> +	 * weak group keeps it, so report it the way the open loop
> +	 * expects instead of reading the NULL array.  When the leader
> +	 * failed to open (leader->supported is false), do not overwrite
> +	 * errno for the caller, as the fd =3D=3D -1 path below does not
> +	 * either.
>  	 */
> -	BUG_ON(!leader->core.fd);
> +	if (!leader->core.fd) {
> +		if (leader->supported)
> +			errno =3D EINVAL;
> +		return -2;
> +	}

[ ... ]

> @@ -3093,7 +3135,11 @@ static int evsel__open_cpu(struct evsel *evsel, st=
ruct perf_cpu_map *cpus,
>  			group_fd =3D get_group_fd(evsel, idx, thread);
> =20
>  			if (group_fd =3D=3D -2) {
> +				int saved_errno =3D errno;
> +
>  				pr_debug("broken group leader for %s\n", evsel->name);
> +				/* pr_debug() may clobber errno the caller needs */
> +				errno =3D saved_errno;
>  				err =3D -EINVAL;
>  				goto out_close;
>  			}

[Severity: Medium]
Can get_group_fd() rely on ambient errno still holding the leader's open
error when !leader->supported?

evsel__tool_pmu_open() returns -EINVAL without setting errno when
sample_period is non-zero (e.g. perf record -e '{duration_time,cycles}:W').
Because weak-group splitting in builtin-record.c and builtin-stat.c checks
errno for EINVAL or EBADF, the group fails to split and prints a bogus erro=
r.

Even when the leader fails via sys_perf_event_open() with EACCES,
evsel__open_strerror() calls sysfs__read_int("fs/selinux/enforce", ...)
before the member is opened, clobbering errno to ENOENT on non-SELinux
systems, and __evsel__prepare_open() also runs before get_group_fd().

Separately, evsel__open_cpu() still sets err =3D -EINVAL on the group_fd =
=3D=3D -2
path, so callers like evlist__open() (which assigns errno =3D -err) discard
any preserved non-EINVAL errno anyway.

Recording the leader's open error on the leader evsel and propagating it on
the group_fd =3D=3D -2 path would avoid depending on ambient errno.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095200.2230=
078-1-takano32@gmail.com?part=3D1
