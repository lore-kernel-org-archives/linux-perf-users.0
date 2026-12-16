Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402325;
	b=mjldZwkVlKQxrJYmQLVsui3DhVvrEefR+CazqYlfIrZAA15LBXYydM/h0KP9G7h3pC62
	 MDpZ7RgviCW4UHtNkvzJOa2QZINgtel+yT2xrxPBKS2zgxsyqVEyQFFzHpQLSss/nbU7U
	 lUw6cZihTfKzv8KQEI08TW4cLwg15B4K2DFHYqRzpkz9gnXDoc5U0eGX/g/KuWzDnhonC
	 6+P463B+hQ+i39DCWW+t5801yQdydtVpFHepLFOpN4xmvLhXnySmWYr/xIRNjQzhr+Fpf
	 CtcoyzVif9N5hGYEplNt/K0Oiqf/uHLsabbocwIyUI3/uA0kH2xghJ1H4N/PEH3WPqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GImo1ED1qmkHcnFXAg63evxlnUnvG9XVe/xX851SBis=;
	b=zwaISJX5n1NY939hpxjVl+sFiH9OXEzm/2mPKdQWzYdaI4w99hJKqe7aGki6PAtfja55
	 KwMc4coRu8ed//JMGwX2ZHA8/miQu3mUp49d8rPBztQuwOOv0Cfg23dXToYesMavD3qkw
	 Fk4XuaNN6PaizjlwHdtA9RhYkpQ3JjBZuFXPvqHm6+YfTIriES+yAhGCNVIGuTn18rxP+
	 vSldLDHKJhycjSBFd+m7TFw4nKRpp7e29EJkjscCCuLH+SUT8mtTh2MFoTnJ9eKID0Ybs
	 boXUr00g+EW7zI/ojSpGtv+bdFap/s8UCQDH161ngbbUnn5ZXXfXu5Y01F8W7iuN5jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cS0Dy/tv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76220606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 06:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cS0Dy/tv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B5A21F00936;
	Wed, 16 Dec 2026 06:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402325;
	bh=GImo1ED1qmkHcnFXAg63evxlnUnvG9XVe/xX851SBis=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cS0Dy/tvfmSlRCQb4/tj9iKdI47dRPU7e/4EgTvULGAcPoSsZQ4oPVA1d6b9Z+oqL
	 1GeNzqE+aaEBoOGMROf7GJ8gklwC2NETVzMe40VdmUsBzvRxhghwczBfZOkzFQ4IE6
	 Kr0pE7vyjIAZvpj8mZJ5DdVQsSnFKAgUXQfqBOYiKsMtREiusjSS/tk3nXNBIOQSnY
	 rU+PMiH7hzOu12sD++VTOwfqsFNVeJEOZcI0YwQk6ePo8TvKA7FQl78c6PBqEeqBB5
	 2fPpVzBQ5qGnM2SarjjKO0FVeapsv+wP708itinchBp3+ElKH/27lPx0akEylmVX5i
	 X/ZTVy8dMEe0g==
Message-ID: <sashiko-outbox-272303@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 22/29] perf dso: Do not mark permanent error on
 EMFILE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216060030.1035826-23-namhyung@kernel.org>
References: <20261216060030.1035826-1-namhyung@kernel.org>
 <20261216060030.1035826-23-namhyung@kernel.org>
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
Date: Wed, 16 Dec 2026 06:25:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf dso: try_to_open_dso() retries unboundedly under persistent
  EMFILE
--

commit 7caab7d2c46daf5aa168584e4e41a13081bb909d
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Do not mark permanent error on EMFILE

This commit propagates negative errno values from do_open() and keeps
DSO_DATA_STATUS_UNKNOWN instead of DSO_DATA_STATUS_ERROR when
try_to_open_dso() fails with -EMFILE.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 0eabb389bf699..fe46bb045ad9b 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -1098,19 +1100,27 @@ static void dso_data__set_status(struct dso *dso,=
 enum dso_binary_type type,
>  	}
>  }
> =20
> -static void try_to_open_dso(struct dso *dso, struct machine *machine,
> -			    struct dso_data_entry *entry)
> +static int try_to_open_dso(struct dso *dso, struct machine *machine,
> +			   struct dso_data_entry *entry)
>  	__must_hold(&dso__data_open_lock)
>  {
>  	int fd;
> +	enum dso_data_status status;
> =20
>  	if (entry->fd >=3D 0)
> -		return;
> +		return 0;
> =20
>  	fd =3D open_dso(dso, machine, entry);
> -	dso_data__set_status(dso, entry->type,
> -			     fd >=3D 0 ? DSO_DATA_STATUS_OK :
> -				       DSO_DATA_STATUS_ERROR);
> +	if (fd >=3D 0)
> +		status =3D DSO_DATA_STATUS_OK;
> +	else if (fd =3D=3D -EMFILE)
> +		status =3D DSO_DATA_STATUS_UNKNOWN;
> +	else
> +		status =3D DSO_DATA_STATUS_ERROR;
> +
> +	dso_data__set_status(dso, entry->type, status);

[Severity: Low]
Can leaving the status as DSO_DATA_STATUS_UNKNOWN on -EMFILE cause
unbounded retries when file descriptor exhaustion persists?

When non-DSO descriptors hold RLIMIT_NOFILE full and dso__data_open_cnt is
0, no DSO fds can be evicted.  Hot post-processing paths like
intel_pt_walk_next_insn() rely on DSO_DATA_STATUS_ERROR to fast-fail
locklessly, so every access instead re-enters try_to_open_dso().

Each retry acquires dso__data_open_lock and dso__lock(dso), allocates a
filename buffer, and repeats failing stat() and open() syscalls.  Consider
bounding or rate-limiting -EMFILE retries before falling back to
DSO_DATA_STATUS_ERROR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216060030.1035=
826-1-namhyung@kernel.org?part=3D22
