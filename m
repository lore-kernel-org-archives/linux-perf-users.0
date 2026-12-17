Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550450;
	b=GdIjIy7ayZ5x1iG55nmI/08vvttMVr0kphX5V2GQ1fmirPvUbG1DHMWgsAsRj7HjI7/z
	 wFFd+ZBwAqFy4plXNMPVHlrDcZeOeKYnrqPiQ7FK2hUDxFJthBaKP0r3EYs7StM4NcZv+
	 wUZxL8qSgyDmk87qXVnF0O6TR8D2P/ZJ5PJqOypHzZdr5Nunfou/VA+aL/gof0BwN9I/s
	 Wg1CY7cz40xXokYCdeCaYdcMse0UgvJxjT4Wj9P2T1kPvgJ7dDtRqA+0nv4QxRaNS3tTs
	 tv6UTY/S0AJ1hLsf+CMdnPfkBhfTfpnDMK5dwLUc9Tp5c+ZGiG2wVdYO6qirtYu2OLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hBtVmUyCwfDAmp6bPxPf78Fe3GCK2NrWuRTuEvVmn4I=;
	b=P0YACZz/1MnyjYREhRiodmszL2pVZNK5LhT8AuNGkJd3iVU52e0757dFMvzshZArfQfb
	 gLGpesrby4CFMg8CRMAx8nTaIO8DbX5p3Luypzeldb1SvLhZ9sxFXlKSO3GI3FGQNx1nP
	 kunKAWYusQ09Ej0wk5llNBtI5udZrJLewqlUljigWzm2SmoNI+0fhTZnVbjrX9p5UwUSk
	 AD/KFVVXxtiQVS1dJTNYbuKKUd9WioeA6vsP2WkLHWsYTSxhNc7agB5Uq9XwDu+ADbR67
	 9zUfRE0X5ClEBqMv8ITLS6su+ewDHhwKKH2paGyhoTw7BAyoyTOMo2AedzM1Z/Gdb8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jy4GsBtX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 087A9606A32D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 23:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jy4GsBtX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9131F000E4;
	Thu, 17 Dec 2026 23:34:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550449;
	bh=hBtVmUyCwfDAmp6bPxPf78Fe3GCK2NrWuRTuEvVmn4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jy4GsBtXU6t5hmlAUPdrnmyr7zxk1mi1dfvdgxWZwue3k0rKiD0X1kmrZ3fTgzO0J
	 lyNUr+UdheWPynzkcd05EcmYW1f3d1ViLeGanygK2BeIY9FsSIgurHYRktTLXG7Cbr
	 ZJ7wcQ7lpV00UgaJzw/VvN1Kl6Bny335CyJafMhHeJ+KWq0JSBlt+E6pPWlJW44ZYt
	 lYLQbD/RenUp6d3uBf5QNYQbpu01v2TOTAU8ox+RbgAKBp01KnxwO55c9hE0g7S0dO
	 IxO0asNdMwErNRXgL5pa8PIqx42eP3X6ufBkTDZ401xfn0Evnc1j8ynijKfj1ASXJw
	 91J8ymhmC7xXQ==
Message-ID: <sashiko-outbox-276390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/19] perf dso: Add locked variants of
 dso__data_size() and dso__data_read_offset()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217231703.1736290-15-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
 <20261217231703.1736290-15-namhyung@kernel.org>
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
Date: Thu, 17 Dec 2026 23:34:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf dso: dso__data_pread_locked() holds global lock across
  blocking pread()
--

commit 1a1f231abd1dc1ff9544d9657ff1028b01555796
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Add locked variants of dso__data_size() and dso__data_read_offset=
()

This commit threads a try_open callback through the internal DSO data helpe=
rs
to expose dso__data_size_locked() and dso__data_read_offset_locked() for
callers holding dso__lock(dso).  It also adds dso__data_pread_locked() to
read directly from the cached file descriptor without populating the DSO da=
ta
cache.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 3f385ad6b6caf..8e47930fea39e 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> @@ -1797,8 +1835,80 @@ ssize_t dso__data_read_offset(struct dso *dso, str=
uct machine *machine,

[ ... ]

> +ssize_t dso__data_pread_locked(struct dso *dso, struct machine *machine,
> +			       enum dso_binary_type type,
> +			       u64 offset, u8 *data, ssize_t size)
> +	__must_hold(dso__lock(dso))
> +{
> +	struct dso_data_entry *entry;
> +	ssize_t ret;
> +
> +	if (size <=3D 0)
> +		return size < 0 ? -1 : 0;
> +
> +	if (type =3D=3D DSO_BINARY_TYPE__NOT_FOUND ||
> +	    dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR)
> +		return -1;
> +
> +	mutex_lock(&dso__data_open_lock);
> +	if (dso__data_status(dso, type) =3D=3D DSO_DATA_STATUS_ERROR) {
> +		ret =3D -1;
> +		goto out;
> +	}
> +
> +	entry =3D dso_data__get_entry(dso, type);
> +	if (!entry) {
> +		ret =3D -ENOMEM;
> +		goto out;
> +	}
> +
> +	ret =3D try_to_open_dso_locked(dso, machine, entry);
> +	if (ret < 0)
> +		goto out;
> +
> +	ret =3D pread(entry->fd, data, size, offset);
> +	if (ret < 0)
> +		ret =3D -errno;
> +out:
> +	mutex_unlock(&dso__data_open_lock);
> +	return ret;
>  }

[Severity: Medium]
Can holding the global dso__data_open_lock across an unbounded pread()
stall unrelated DSO operations in other threads?

dso__data_open_lock serializes all DSO opens, cache-miss reads,
dso__data_get_fd(), and dso__data_close() from dso__delete().  In
multithreaded perf top, a slow bulk read on cold cache or slow storage
stalls process_thread on unrelated DSOs and delays ring-buffer draining.

Pinning or refcounting the open entry fd under dso__data_open_lock so
close_first_dso() and close_data_fd() defer closing in-use descriptors
would allow releasing dso__data_open_lock before calling pread().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217231703.1736=
290-1-namhyung@kernel.org?part=3D14
