Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619573;
	b=ZZRBxA4iVVJix8AiOyWJcxKYr+QkuqhvCaqjEFnegER9YtKKXpWumFr8RkYjb9D8dgxF
	 MJ+B2ZWw4OCXRoOIuMY0tLCZqFTux+4+JGYyYEf8eCwKlSvfDve3AVZZUP4dUqKPMbUu7
	 1mlowM3abWOkS3cUH1XTVmqNNId+JPxgPFY8GX3RREd7Arub29/oJ8Ucs1hC9zgPReum+
	 hGC+0wU1cdv4kJQYVSSHJ3AnlPmW00xNQRDyDKuJCU5c9kaDybe4E4Nyssa4eZW0Vv2XF
	 z8hRQlWOXJgdXNMDK+zjYO/ks8PYnoAAR+Bs3zpza81eoA9nt4rwqMBLcNHm+QFF+VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=4mli8G78/DqRRP9JR7xct51DbT6UpNnlnaCbAfdm2AY=;
	b=C5Sn3m0Ex/KET86MTV7mxKdPrXaCEGgpZ3LB5mzrfJCSCQTuOX9PtUgw/gbCo9sx0fNP
	 TXRsljrv/9A/5kVYXvKI13K3Vbfs0K18G8gV52Xf2QS2RtIeMaub0uxfQ9TuAZ8bHzDrz
	 eucYqNvxMqG48ZjAVOAVNF3C+kfqg/PJoQyRMd/rGj6NwY3bIoEf60AXwNrgHdAik3fUs
	 lNNHufWX4z6sPbHyLGD4xDPp8XGEQKKDdBi22PTkNrMdQNJEi3DaMXuUBmDHDg0EUy4Ba
	 59dYDG6FgxKr+OeQlRRzTiIuab+J8eXnube4Sja0FTJJ1GB3CGiXJKFir18jWhg7H0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLpnsX5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446CA606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 04:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLpnsX5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBCB41F00936;
	Mon,  7 Dec 2026 04:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796619572;
	bh=4mli8G78/DqRRP9JR7xct51DbT6UpNnlnaCbAfdm2AY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fLpnsX5sxiQJufpsKSv1qg6YNWBp2x9DhQ4Z0hWByC+IK2bl15Zvg4apAUTIi+KYa
	 lDbV9skOanw82hZ6/5u/25TTlKU3LBU2oRsA6cpbptidtGjQ9KTVQ1qLFgOInUXFlA
	 +eB9qMZ/+ibnw1ES1CLB+jBuEsTDtrXcLCgPunWqNBfy5ttm10nnqx//nn0GZ1X8dx
	 1Yw47dZ1eRPC+vF1mnEhOL0WRHmwNMnG9V0U/0HIkIslDjMC5s01ZiPdLNr1tESVem
	 x9QXk9KfUgOIwDkeFaSjLtqGUYwDZDLprYAyzh8xAS3mOFo6x0CBpwlD7kkRVFX1S7
	 MjGIMYc0qUkOA==
Message-ID: <sashiko-outbox-253318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/32] perf env: Add host_env() singleton
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-7-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
 <20261207043316.1158103-7-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 04:59:32 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf env: perf_env__set_cmdline() leaves stale nr_cmdline on
  error
--

commit d199daab602cb4e9a738e53bbad46f3d994599c6
Author: Ian Rogers <irogers@google.com>

perf env: Add host_env() singleton

This commit adds a statically initialized host_env() singleton for the live
host environment and replaces ad-hoc perf_env instances across subcommands,
utilities, benchmarks, and tests.  It also populates and cleans up
host_env()'s command line in run_builtin() and writes HEADER_CMDLINE from
host_env().

> diff --git a/tools/perf/util/env.c b/tools/perf/util/env.c
> index e8ecc7d9010d2..bce32a79f72f0 100644
> --- a/tools/perf/util/env.c
> +++ b/tools/perf/util/env.c

[ ... ]

> @@ -483,6 +521,7 @@ int perf_env__set_cmdline(struct perf_env *env, int a=
rgc, const char *argv[])
>  	int i;
> =20
>  	/* do not include NULL termination */
> +	zfree(&env->cmdline_argv);
>  	env->cmdline_argv =3D calloc(argc, sizeof(char *));
>  	if (env->cmdline_argv =3D=3D NULL)
>  		goto out_enomem;

[Severity: Low]
Does perf_env__set_cmdline() leave env->nr_cmdline stale when calloc() fails
or an argv element is NULL?

After zfree(&env->cmdline_argv), an error return leaves env->cmdline_argv
NULL while env->nr_cmdline retains its previous non-zero count.  On a reused
host_env() (such as the forked child in setup_injection() calling main() ->
run_builtin()), iterating env->nr_cmdline in write_cmdline() would cause a
NULL pointer dereference.

Also, run_builtin() ignores the -ENOMEM return value from
perf_env__set_cmdline(), so an allocation failure on a first invocation
causes write_cmdline() to silently record a truncated HEADER_CMDLINE with
only the perf binary path.

Resetting env->nr_cmdline =3D 0 alongside zfree(&env->cmdline_argv) and
checking the return value in run_builtin() would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com?part=3D6
