Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396299;
	b=M6ZdO5pvF9l6NR7aujwWUbL+XDBRuUYzSuabXfHd/tYbNJ8cvnoEx9RDVmRmpekqgm5c
	 QFb/EhuL9IInhW/BExB2CX2aoJQ3OEMwdwLsD6JXnEXRXWrRxEuZYIFo/BHhf+gDTwnx+
	 V5EkgmySC493ZWvsu4Ju5z1WvRLM2ow/cH8Gkr1pJr88zyRg7x559efSyQ5TQ9P6sMqvh
	 FDgFU3hjdvaa1HDsAqxmsPCdReyEYR3s8foPpkm/tgJY2FI0+uSghji1XJXNDEwjHH04b
	 S5byKCnHDnRBOvtA8tLaHMpuTmiuHz8EeIghfPxYbG5v3IUbJaWnE6y5N/Omept+f7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DZa7JCm1mgadCUcAsmAt3t/R8UpwZs/fqaQi9vS2La0=;
	b=cM+1ObRv+fD3Ig+iOkiNDANxqpsOlpQi9TzOL1xaHfAwfB+kr7nKzjc3VsEq7YL5/P76
	 dp+ujFZGW/qiDogfdHhTYdnKsKzw26g7gJLBxZghSq4gYx7boCUAYwB1YrshTqs8pxfAJ
	 OSFsiDt7NqY0rftu6U/5OhZdbR47OYcRHeBkAGARkYNG2yZMSUwKJQ2ypfCpZVxAHzf2m
	 BhZ7SG+6ee7LkL7slrTt2uUAtAIPfZijLrflaL9ichcWMgMZcL8RXyr+Wx2EON2jgPF4t
	 p8tM9NA2O0y2Mvpgccgj8VZYU9qxt1WRJrF+qhQdGdR6TiUpALQTAw4bu0yY6+P+c+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b8/DHaNf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81499606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8/DHaNf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9E021F00936;
	Wed, 16 Dec 2026 04:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396299;
	bh=DZa7JCm1mgadCUcAsmAt3t/R8UpwZs/fqaQi9vS2La0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=b8/DHaNfwslb9EocBR2sp+cLQG/9+YvGHM8kbxQw7Aq7qWdVVGmgus2w/WhVp+mua
	 b/jXh4FAy1npBMYdz+5cYni1HYZ+J6sN1y4TO7eGYjhGJwhK9Kod4qeonB/rdpHogz
	 SgtI5iNMmeZsBCM6AkpUjtl8UrBg+fVHJXW1rdqBzOvc/+BFNjV12UCEMp9cmNp3l7
	 angRNB3I1RxuMoLde3GMvQQo4etw01jmkd27luFM4vUNw/SIx7tSuEYutxUUQ3+o4y
	 qH/MPh+8wLsGtlAJfx8XeT1s1vLRgXZ/1qmpZE3FIwmZzHRu8O8xIiN7VXLC/4XIV6
	 kHKRmJz41zBQQ==
Message-ID: <sashiko-outbox-272094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v26 1/3] perf evsel: Handle a group leader without a
 descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216042858.1914294-2-takano32@gmail.com>
References: <20261215202753.1520091-1-takano32@gmail.com>
 <20261216042858.1914294-1-takano32@gmail.com>
 <20261216042858.1914294-2-takano32@gmail.com>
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
Date: Wed, 16 Dec 2026 04:44:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: get_group_fd() overwrites ENOMEM with EINVAL when core.fd
  is NULL
--

commit 5de403ceb461c0fb9194643091970dac4b9c37cd
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf evsel: Handle a group leader without a descriptor

This commit updates get_group_fd() to return -2 with EINVAL when a group
leader is a non-perf_event_open PMU or has a NULL descriptor array, while
preserving errno for skipped leaders and across pr_debug().  It also makes
evsel__enable*() and evsel__disable*() treat non-tool events without a
descriptor array as a no-op.

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f6..ed5e77529d96b 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -2371,10 +2379,33 @@ static int get_group_fd(struct evsel *evsel, int =
cpu_map_idx, int thread)

[ ... ]

> +	/*
> +	 * A leader that was never opened, or whose open freed its
> +	 * descriptor, has no group fd to hand out.  A retire-latency
> +	 * leader is read by the TPEBS reader rather than opened, and a
> +	 * weak group keeps it, so report it the way the open loop
> +	 * expects instead of reading the NULL array.
>  	 */
> -	BUG_ON(!leader->core.fd);
> +	if (!leader->core.fd) {
> +		errno =3D EINVAL;
> +		return -2;
> +	}

[Severity: Low]
Does setting errno =3D EINVAL unconditionally here overwrite ENOMEM when a
regular kernel group leader fails to allocate its fd array?

If perf_evsel__alloc_fd() fails in __evsel__prepare_open(), evsel__open_cpu=
()
leaves leader->core.fd NULL and leader->supported false with ENOMEM.  Openi=
ng
a member then overwrites errno with EINVAL, causing __run_perf_stat() to sp=
lit
a weak group or report EINVAL instead of ENOMEM for a strong group.

Only setting errno =3D EINVAL when leader->supported is true would preserve=
 the
skipped leader's errno, matching the fd =3D=3D -1 path below.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216042858.1914=
294-1-takano32@gmail.com?part=3D1
