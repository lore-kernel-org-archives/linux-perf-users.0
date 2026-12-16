Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457311;
	b=QD0Yv9lls/xQhUBRJy2/8LVYfaVqJzMlW2exic/RIueXoEWjLzvhcneZ7C+9VRBysgqe
	 XivfBMd14MeMq5zRHEuDSf2xQdsHU9kjx7ZMETeSqlcHvkw//L4H9yDLkTGa0YBRv8skz
	 mg/oLsZMDSq6acewZ276NnXpI3wHlYMlw5f/6V0ATeLUD0dQMAQOWKqjAN/IC7iyicxqR
	 Y0Sa8UHQ/2vvGX8ovUX2NKbGZIkG0rXuXT7LRA+UsbqN/GkWee8iJ0rDVndax2s6AUAZD
	 WUjku0dFboU6DXRTEYed+ogeR4Z1MOQDK6SVNPepHnDGKgaP54ttRZAd0BMIBY6qTQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457311;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Hp4cBiySM3GC/bWBY8mPCvSpyE7Wum2jjBfCkUnN4mA=;
	b=UToxj5gby2e3k5vyYXeo3oRum/p0d+iuZmx9uhyv0KM+YTBz6anbg3rlDcAzMtyWz1UM
	 kyJF+YvSNSiHsw3rpmOcsOPVrjE5pKZ5Z+/QKO8Bk/cR8o8H5aZEVwM9mNASj8y0Xb6JA
	 zMr8iXRADuFu0cYf2ZZk6D6+XdfWbhNWGM+NoOOIoRFOskQ1p7GyDbi0NOkPEcKjUVba5
	 aZWqUN/lbblbWneXZEWIb/MjYY8YSVWfVs2/OgL5J6UnXOuDjfzr6S+U1XyTCe7SieQ1Q
	 OhcL+VAp0OOo48PeMeMgDJrPitKfJPvFFdM/qI2+Gw87cbDrLYW6afrH1iuqpSuiKcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGXJOlvG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08ABF606A686
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 21:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGXJOlvG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 986691F00936;
	Wed, 16 Dec 2026 21:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457310;
	bh=Hp4cBiySM3GC/bWBY8mPCvSpyE7Wum2jjBfCkUnN4mA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KGXJOlvGFu+HZBb0a5rtyb4ajr/aowz87JRMiTcXxh2nzdT9BUofXnafadMVbCRPa
	 goMUOZ21SRuuY0YRATSZUz+ssAuKN6GdwAtnZubZS0CX8VOJp3uu6JgENMGtMi2YSE
	 CrsRrnTH1OfkGwgV17FE4ldJIw680XIEbIf3UmzKkMy47Q3oDk56PvRfzn8KqtFK0x
	 Wp6J+P1yhh13FRgZr22N1JsXNwXznKwRH5ZhpHN9oKc1F9dTgPrWl3sDh8zEJLf+t5
	 n5Ph4gsQ3V4vfxKD1uzyVqb5NBFMFzICY7a4Uwd2FCZ2zmsYtb6hl9IxCiSkFDCY3F
	 /xtu373kPBfzQ==
Message-ID: <sashiko-outbox-273985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 12/29] perf dso: Maintain separate fd and cache per
 binary type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216210357.1287996-13-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-13-namhyung@kernel.org>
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
Date: Wed, 16 Dec 2026 21:41:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf dso: close_data_fd() holds write lock across close()
  syscalls
--

commit b88320c1c12e41309a958a710e3780119d076c82
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Maintain separate fd and cache per binary type

This commit moves per-file DSO data state (fd, cache rb-tree, and file_size)
into a list of struct dso_data_entry keyed by binary type and protected by
dso_data->lock.  It also updates fd eviction to close all open entries on a
DSO and propagates allocation errors from dso__data_set_file_size().

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 749eebfb09943..368ac76a56858 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> -static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__d=
ata_open_lock)
> +static void close_entry_fd(struct dso_data_entry *entry) __must_hold(&ds=
o__data_open_lock)
>  {
> -	if (dso_data->fd >=3D 0) {
> -		close(dso_data->fd);
> -		dso_data->fd =3D -1;
> -		dso_data->file_size =3D 0;
> -		dso__list_del(dso_data);
> +	if (entry->fd >=3D 0) {
> +		close(entry->fd);
> +		entry->fd =3D -1;
> +		entry->file_size =3D 0;
> +		WARN_ONCE(dso__data_open_cnt <=3D 0,
> +			  "DSO data fd counter out of bounds.");
> +		dso__data_open_cnt--;
>  	}
>  }
> =20
> +static void close_data_fd(struct dso_data *dso_data) __must_hold(&dso__d=
ata_open_lock)
> +{
> +	struct dso_data_entry *entry;
> +
> +	down_write(&dso_data->lock);
> +	list_for_each_entry(entry, &dso_data->entries, node)
> +		close_entry_fd(entry);
> +	up_write(&dso_data->lock);
> +
> +	list_del_init(&dso_data->open_entry);
> +}

[Severity: Low]
Does close_data_fd() need to hold dso_data->lock across the close() syscalls
in close_entry_fd()?

In multithreaded sessions such as perf top, cache hits do not refresh
dso__data_open order, so close_first_dso() can evict a hot cached DSO once
open descriptors reach RLIMIT_NOFILE / 2.  Previously close_data_fd() did
not take dso_data->lock, so eviction never blocked __dso_cache__find().

Holding down_write(&dso_data->lock) across close() blocks concurrent cache
readers on down_read(&dso_data->lock), and waiting for the write lock under
dso__data_open_lock stalls unrelated DSO opens across threads.

Since accesses to entry->fd are already serialized by dso__data_open_lock,
close_data_fd() could collect and reset the open fds under dso_data->lock
and call close() after up_write(&dso_data->lock).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210357.1287=
996-1-namhyung@kernel.org?part=3D12
