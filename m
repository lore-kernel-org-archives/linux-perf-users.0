Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503176;
	b=Q0blnubdz7jAiCgV/ELMWhAK5iivKJxCLJ5DYmEz+u/YDxNO0HMH+kUfeckQjdXy52eH
	 FBTRVUp+OAN6OzE4GyQheUe2bkr2IFPE4PkYFMvb/OvjE1wFHZ3Jv9CJacgF1lpFvf5cu
	 YiceYvLWdi+I3zhMKQwXcHXEAfPVVs7Qu1gtOiidN0M77MTZWMhz7z8iq9n1BunolI1dR
	 2vcQeUPVA1T9icpHjx5mQRmau6LOgIfY2Aej53/djetu/25zbUYGu2TkAc29afeLJBWvH
	 BwbKrk+kmJJX2+v9tdfFJfLXpLnfuBbzVwCxd0QO0nkaVRPTdAUzmOJ8ZgR931neYbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LEULY/09RO3kZAR5khVbY5h63IQ5wKAWjsBFEYRCUVw=;
	b=MNqBqxY9vuKzJhkS6GUhzE/bSlW4ByU1Qf7mBJyTDonCrTKYkq2JaGXin7OwGEYIupPZ
	 gURWIQMURp2KBKm4wIYrlz8cPnB3L4K42cL+NjVBWIT4NPeoyzoq+n6qF+lG3qSDagjin
	 TU4fyqRzyOV0FZ/BnIsh0L96u9ED206gODoS7sguY5shhtqB2UPujvKCsFeowly52yocW
	 qR4IElSN6gHLIe6jnObGj1Q6xGMOC2gKtfoK0NMKHR0xavebbPcSMP94Rla2eoomfxJZj
	 5Jvm96I/2f73es3YOPFinibP9e629a6zbVKJoNAJZkEJfOSOmKfqFoq23iJtJ7KKKaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ed3jwrvo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0585B606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 10:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ed3jwrvo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 860C71F01564;
	Thu, 17 Dec 2026 10:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503175;
	bh=LEULY/09RO3kZAR5khVbY5h63IQ5wKAWjsBFEYRCUVw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ed3jwrvoJK1DHKVNTcZIKRXAqxMQ6Ttb6uJzwLIpef5GqXJAsKsyA0l6DqE30VlQA
	 HucpahoCtm20ewdd/T3PWezyCXhMEXI13upytw1LvwhdFbLDqlBv8moSOq0zzJ7N3F
	 VEm0lLWqqi7A6v1Cgu08n27uzwVpGmZQoZ0ZpUURgAVg11wShN4jYe/mRO6jb8f/MU
	 Je7BWOjc2w7WLm5QMyhaUD5v8bwuztdaCemscxJFoo8GfoX2/YVI2xK15KLprAyBiF
	 m0htnEoXeCkuxUSsRKWuCb5ZzkGwDVCCWJ0FCFmNyIHltc0qPyHXu3gkd1OdDXoDjW
	 +SW+lSyznHxTw==
Message-ID: <sashiko-outbox-275051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v29 1/3] perf evsel: Handle a group leader without a
 descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261217100702.3502292-2-takano32@gmail.com>
References: <20261216195829.2632064-1-takano32@gmail.com>
 <20261217100702.3502292-1-takano32@gmail.com>
 <20261217100702.3502292-2-takano32@gmail.com>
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
Date: Thu, 17 Dec 2026 10:26:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf evsel: stale threads->err_thread kept on group_err in
  evsel__open_cpu()
--

commit 0b37177461c477c5019a7810af1f585d0930ca4d
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf evsel: Handle a group leader without a descriptor

This commit teaches get_group_fd() to return -2 with the leader's recorded
open error when a group leader has no perf_event_open() descriptor, and
treats descriptor-less events as no-ops in the enable and disable paths.
It also avoids setting threads->err_thread in evsel__open_cpu() when open
fails due to a broken group leader.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f6..535cd66e26c54 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -3093,8 +3149,17 @@ static int evsel__open_cpu(struct evsel *evsel, st=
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
> =20
> @@ -3176,15 +3241,19 @@ static int evsel__open_cpu(struct evsel *evsel, s=
truct perf_cpu_map *cpus,
>  		goto retry_open;
> =20
>  out_close:
> -	if (err)
> +	if (err && !group_err)
>  		threads->err_thread =3D thread;

[Severity: Low]
Can skipping the assignment here leave a stale threads->err_thread behind?

threads->err_thread is only reset to -1 in stat_handle_error() after
thread_map__remove() succeeds.  It is not cleared on entry to
evsel__open_cpu(), nor when an earlier event skips on ENOENT or retries via
evsel__fallback().

Under perf stat --per-thread, if an earlier event leaves threads->err_thread
>=3D 0 and a later group member hits group_fd =3D=3D -2 with a non-skipped
leader->open_err (such as -EBUSY or -EIO from a retire-latency leader),
stat_handle_error() removes a healthy thread and retries.

Resetting threads->err_thread =3D -1 on entry to evsel__open_cpu() (or when
group_err is true) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217100702.3502=
292-1-takano32@gmail.com?part=3D1
