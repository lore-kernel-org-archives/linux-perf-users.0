Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396153;
	b=xKVlmoyYlub2Y67ypSFJWHc7/khdy96nPhaJuKV7clzyM74HeYNLKpVXSRxlyIu0t6q8
	 CsjttJfPaGU4HYs+ZLEVH1klpK60VuJNH1T6+ibCL5tXv2w+WIt8xsv0gaEnLQxvyP8bv
	 wzRBtW9uMqvwx5xNcOYwbvfIMULupWv7b8rbfgSOHD4WcPqVMwdeB1DEPXmu3AFtvqEpc
	 8UaPjAfsYny/AqwP2S1ilJSgKs6QNJx0Wv68aNUegazCFpsSJmfuyaQ0t69URZIjQL+8p
	 aARGgUsPoisqZI4nJBHdzqVzyWwmYQkAir1DWILqx63MJDI3rWSP/a/SEUudbNCAq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396153;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bGPh7t99Ne/brnYg0BKz5ZajoE95x4pDRjftdpBMWWI=;
	b=GFsj5YOP6iRgxdAILVjPtXn/dz5u44oJlPzcYmPq8AqnY6xuiDmulINQVyI3wElzkcOd
	 fwvP6HhOTDVf63qqK7x8ADwIxCXwOFevS2qrS/ws9H448+S0LTGV0C41DRXtTiWZlicJP
	 Z2YPWRHWw8JvNEUrKtY39WbMliv7M7m9E9XqrQHQKtkc1ER/ZrRfdB0c0PN1NTGJcvhRI
	 tTSpLcou1d88U5nuke2UpWTnEVhs9tcqN96Y30QRwWDL0CW8h6tWP55T4QfSDQGfleRoZ
	 Bwr+/o6K68YvtZ9aWmy+HYwBSKNU9Qg6M/R2jafNse8y62dCIOy5kIC6KSf7+ywq+gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eb9I/nFJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DE5606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eb9I/nFJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A86D1F01562;
	Wed, 16 Dec 2026 04:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396153;
	bh=bGPh7t99Ne/brnYg0BKz5ZajoE95x4pDRjftdpBMWWI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eb9I/nFJrKzFsSeJ57kJ574BNJzkk/nojYxeyMkMqDHTe5fwF+yyrDrhjWwvrUbZB
	 Z6cq86coO+m2t1RK5pIeu5NPOzDjWCGlNF+2jyLL7lkxels8elWoJc+Zb9ZT1nkI4A
	 bk8wqQ5R1w0xhsP5crhRW3/l6YpwPe2sDCvJ3hCYhLndaFvGlLtQVK1tmqdSipaP0J
	 K1gFCXE3lD/FeD/+kfEdfOOJSt3aRKI4eYMHpjw7BHVjDnm/kThdSrXjSuXDurpHB4
	 fft9vDU3LokBWiUuN71ZqIeJhXVTJivMifQlzFQE1QiBAukjm3kmdV/G87nSmzc7c8
	 mi6sdYF7YCwmg==
Message-ID: <sashiko-outbox-272092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v26 3/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216042858.1914294-4-takano32@gmail.com>
References: <20261215202753.1520091-1-takano32@gmail.com>
 <20261216042858.1914294-1-takano32@gmail.com>
 <20261216042858.1914294-4-takano32@gmail.com>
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
Date: Wed, 16 Dec 2026 04:42:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf stat: check_unopened_in_group() after
  evlist__create_maps() bypassed by -C
--

commit d9e8190188eb48e0692de4a61e21dbe0af72ff52
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit adds check_unopened_in_group() to perf stat to refuse strong
groups mixing non-perf_event_open() events with kernel events before
starting the workload, and to split mixed weak groups instead.  It also
updates perf-stat.txt and adds a shell test.

> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 37752d6bfef45..6101d6a338821 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c

[ ... ]

> @@ -2945,6 +3134,12 @@ int cmd_stat(int argc, const char **argv)
>  		goto out;
>  	}
> =20
> +	err =3D check_unopened_in_group(evsel_list);
> +	if (err) {
> +		status =3D err;
> +		goto out;
> +	}
> +
>  	evlist__check_cpu_maps(evsel_list);

[Severity: Medium]
Can calling check_unopened_in_group() after evlist__create_maps() allow -C
to bypass the check?

evlist__create_maps() calls __perf_evlist__propagate_maps(), which removes
any non-uncore evsel whose PMU CPUs do not intersect -C.  On an Intel
hybrid CPU where CPU 0 is on cpu_core, cpu_atom sorts before cpu_core, so
'{user_time,cycles}' groups user_time with cpu_atom/cycles/.

When perf stat -C 0 -e '{user_time,cycles}' -- true runs (as in the new
stat+tool_group.sh test), evlist__create_maps() unlinks cpu_atom/cycles/
first.  check_unopened_in_group() then sees only user_time in the group,
so perf stat exits 0 instead of returning -EINVAL and the test fails.

Since check_unopened_in_group() does not read evsel->core.cpus or
evsel->core.threads, calling it before evlist__create_maps() would avoid
this pruning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216042858.1914=
294-1-takano32@gmail.com?part=3D3
