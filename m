Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686453;
	b=zJWh+7U2iFbcgMpy8HpORUdyRp5WVmlMmNMcAzVDqYUJLgQFNwj1hWv7I3acvH1FTKW+
	 1eWusjcC6oTcDMaEk2JsG+6qaKzVGgmkh1fLkT0G7d7aYZ6ckVJGw7V0H1jYHePltNdb0
	 Jc73bXZkFqVvUNCc0RukbIf1z997DniZw4n2wYPSMLi5L9ly+6IcO1k6DRf+5zeCbo702
	 eF6giZ8U56yR6RsCSEODGnYWFuqEfLwEvbOlodVQhg4itZHbK4Irv9rYPreYU6IiCt45l
	 Pd2fh6c8eDVcmuQUkeOSB7E+EsPhoX1EmWQJCLrYrMOhX66pigKk23KsiN8BBAhY7Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qmOdKtgDEwRl2ojSPP7mpp2jgFk5F7VuX0dfVDiEt1k=;
	b=ZKG9tds8akipRQeft5I4uFHzpc9kMQWI1Xtt4P6c5KWf24Xxe9gj3Ak5v+OE4891X6dh
	 H/1xzSOsyaDKOUj0yu0uTPkvou+GKjPABUII0L+JuxPE09becHtVQ8k2Ays7RmJ68//1D
	 IjqwrUVSZSjiLC4vnIhcOgxhrTPIWNEQIsahUxEB8YJE1yIP6kdBsdZ5o3WiyH84QvA88
	 10cWV7Q0ZqhLD3CXLjF53UKprEbbLhwRBxnaX+47HWcJlIVAZDnda6Qv8XeQGMLcGJ2s7
	 NNFvyqQi0pA4mQIb7uJfOtZxoK3c1XozWaXv+8au7EXpWTilQ2Ex2fgXV01N/2aRHqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcds5tgo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FB5606A32F
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 13:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcds5tgo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6157F1F000D9;
	Sat, 19 Dec 2026 13:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686453;
	bh=qmOdKtgDEwRl2ojSPP7mpp2jgFk5F7VuX0dfVDiEt1k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jcds5tgoMIVHSIURsqDJXm4hQB7EG43iZ/f3lPzvIW89E/9N0pFKEeKWMCcK6EVMb
	 hzu8tdGjPh4G18wpFieKtjOKR18nRGoNyEH5gDQoowoT4G5uU8pTOMefZmehJvLYJ4
	 7Tkhgg8cXOSFZQV9RcTU+8InmndEjgd5ngPuXjba68alyYGWGWjGO//Nd1jAS2C/ZL
	 jmPlEM1iVGCApQsdWOzmhTIHyiQAUnAXLPA7+XizQlZcG2SDOzo7QDoiRSDzn0wljp
	 y2QLy355CMjDTeJ6LAbWqFtPkHgLvcnpOmKqs5bul931HXGu94VQMmszqNGUCP8sXm
	 0qPhOWKlGMxdQ==
Message-ID: <sashiko-outbox-279478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v33 1/3] perf evsel: Handle a group leader without a
 descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261219130337.3527051-2-takano32@gmail.com>
References: <ayY-vHSsbZ9rlx0R@google.com>
 <20261219130337.3527051-1-takano32@gmail.com>
 <20261219130337.3527051-2-takano32@gmail.com>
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
Date: Sat, 19 Dec 2026 13:20:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf evsel: group_fd -2 propagation triggers
  evsel__fallback() on members
--

commit 49c5ada6873877e3cc00a457d155fe3b588d3a1f
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf evsel: Handle a group leader without a descriptor

This commit updates get_group_fd() and evsel__open_cpu() to handle group
leaders without a perf_event_open() descriptor and propagate the leader's
open error to group members, while making evsel enable/disable paths skip
events without a descriptor array.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index fd03ef64a766a..66405c2adf1cd 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -3105,8 +3169,17 @@ static int evsel__open_cpu(struct evsel *evsel, st=
ruct perf_cpu_map *cpus,
>  			group_fd =3D get_group_fd(evsel, idx, thread);
> =20
>  			if (group_fd =3D=3D -2) {
> +				int saved_errno =3D errno;
> +
>  				pr_debug("broken group leader for %s\n", evsel->name);
> -				err =3D -EINVAL;
> +				/* pr_debug() may clobber errno the caller needs */
> +				errno =3D saved_errno;
> +				err =3D -errno;
> +				/*
> +				 * The leader failed, not this thread, so do
> +				 * not let out_close mark the thread as bad.
> +				 */
> +				group_err =3D true;
>  				goto out_close;
>  			}

[Severity: Medium]
Can propagating leader->open_err via errno here trigger evsel__fallback()
on group members?

When a leader fails (for example, perf stat -e '{cycles:k,instructions}'
getting EACCES under perf_event_paranoid >=3D 2), get_group_fd() sets
errno to leader->open_err.  Returning -errno causes stat_handle_error()
and record__open() to run evsel__fallback() on the group member.

evsel__fallback() then mutates the member (appending :u and setting
exclude_kernel for EACCES, or rewriting cycles to task-clock on the
software PMU for ENODEV) and retries opening it.  The retry fails at
get_group_fd() =3D=3D -2 again, leaving a mutated name or PMU in the output.

Skipping evsel__fallback() when the group leader is not supported would
avoid mutating and retrying doomed members.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219130337.3527=
051-1-takano32@gmail.com?part=3D1
