Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053392;
	b=V8H075ejJZnu/XLdIykLbU8m0QolgRpBT3HQNbI7/FQgLuNPVTDPbJIEzgCSjbjLFKpo
	 j+nVlO1CaiwuGnS0LYbIouXY3YRryEQxxaLAjF0FtVLxny6V2Xa+XnwivyZbCBnIbdwo3
	 I8E+2vxRmY77DkWMWl97rsEyyoezII1bCFkbmLFfcdhTdth8t+tmFHXw67u2VTPmsavJQ
	 sNJ9rIBsbGlyFqQsgePHPdxooDf2EyzPARmSPWXkFFqMPM13YhY21ZffYr11UaSW7GWk6
	 06LUXKtQIk10cI9cdMf1LsuKAEtNcFxjgiNGRRJgy1une4DVQbFz2JxK35TMGupnWsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0Jgu0d767jJDJdWDy4nK9ujHPYJ7TZlDh1by55fuQUY=;
	b=OqDzPZssyvW+xeU0szGxerG/EIi6Ulm+7StiB17ne/TXjO0rilfRPgzqEA5lKeI+7gXV
	 cqeK+svbXSuNaf2IH3ErQ0Cm5sTqlgwsV3Qf70uRiyhAOBz0ccIxmWsXuNyl2zY4mw5xN
	 EungsFKCpDfLSf3kb1AgttHKw/uCqBTpAa4XEmnrtk3717dbn0VQdVM3VlcaTWSiM0Brp
	 W42jro6q2f299Myzbei0/6MFrKOgi8CAUWPEZfGmcQCa8qjDwUW8I3Y9YUgsCbYMXi/gc
	 8iclpNB+mIJjGD6FiRv+Qjwwj3CROmHKXYj16Vut9DztnlfyIfQfO6o9a+Bx7kiTYxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5Wbgnpv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833AE606A31A
	for <linux-perf-users@vger.kernel.org>; Sat, 12 Dec 2026 05:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5Wbgnpv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4DBF1F00936;
	Sat, 12 Dec 2026 05:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797053392;
	bh=0Jgu0d767jJDJdWDy4nK9ujHPYJ7TZlDh1by55fuQUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E5Wbgnpv7pgZpkk6cFx1JyvKYO92hutl8nVdMY2SKt51QKPAaCygua0x0Gb34hbbH
	 vv8+PQYRFDgR8cQ4eMD0sqo+asG/XfaIaP7sOHcEMG06CdtUXG37j7JDUiyW9fW0Zn
	 vFS9NwB1nQ0jzh6LgkE+TZ3N7VP+xp3si01kxwVArm0OVYyx4RSt87IHXvvsMqa5Nv
	 5fsQjuW68sXVgBMIynNE5bQRH7xZgtqwLgJTPW9OztO+pDZ/DXPRAlhZ8F5kYG6pov
	 6MsaHxKId44zoh8O8p2erBT2CQ1wmDxtMTXBegNe5CuJvamarYEtZf19RuQJB1cuVQ
	 zpQNn7N60znng==
Message-ID: <sashiko-outbox-265082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/26] perf dso: Maintain separate fd and cache per
 binary type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261212051736.195902-12-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
 <20261212051736.195902-12-namhyung@kernel.org>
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
Date: Sat, 12 Dec 2026 05:29:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf dso: silent allocation failure in dso__data_set_file_size()
- [Low] perf dso: redundant dso_data rwsem lock cycles in
  data_read_write_offset()
--

commit 68a02dd89fc58ea57515c38d44571105e9e5f98e
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Maintain separate fd and cache per binary type

This commit moves per-file state (fd, cache rb-tree, status, and
file_size) from struct dso_data into a per-binary-type list of struct
dso_data_entry protected by dso_data->lock.  It also updates DSO
eviction and closing to handle multiple open descriptors per DSO.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index d3b2061f6e76d..d55a66288333e 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c

[ ... ]

> -void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type =
__maybe_unused,
> +void dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
>  			     u64 size)
>  {
> -	dso__data(dso)->file_size =3D size;
> +	struct dso_data_entry *entry;
> +
> +	entry =3D dso_data__get_entry(dso, type);
> +	if (entry) {
> +		down_write(&dso__data(dso)->lock);
> +		entry->file_size =3D size;
> +		up_write(&dso__data(dso)->lock);
> +	}
>  }

[Severity: Low]
Should dso__data_set_file_size() return an error when
dso_data__get_entry() fails to allocate the entry?

Its sole caller, machine__process_ksymbol_register(), propagates -ENOMEM
for every other allocation on that path.  Silently dropping an allocation
failure leaves the DSO_BINARY_TYPE__OOL DSO marked loaded without a
file_size, so later cached reads fall through to file_size() and set
DSO_DATA_STATUS_ERROR.

[ ... ]

>  static ssize_t data_read_write_offset(struct dso *dso, struct machine *m=
achine,
>  				      enum dso_binary_type type, u64 offset,
>  				      u8 *data, ssize_t size, bool out)
>  {
> -	if (__dso__data_file_size(dso, machine, type))
> +	struct dso_data_entry *entry;
> +	u64 fsize;
> +
> +	if (__dso__data_file_size(dso, machine, type, &entry, &fsize))
>  		return -1;
> =20
>  	/* Check the offset sanity. */
> -	if (offset > dso__data(dso)->file_size)
> +	if (offset > fsize)
>  		return -1;
> =20
>  	if (offset + size < offset)
>  		return -1;
> =20
> -	return cached_io(dso, machine, type, offset, data, size, out);
> +	return cached_io(dso, machine, entry, offset, data, size, out);
>  }

[Severity: Low]
Can the common read path in data_read_write_offset() avoid acquiring
dso__data(dso)->lock twice back-to-back?

Every cache hit now takes down_read()/up_read() in __dso__data_file_size()
and immediately re-acquires the same lock in __dso_cache__find().  In
multithreaded perf top (e.g. per-word DWARF unwinding in access_dso_mem()),
this doubles the pthread_rwlock atomic operations per read.

Hot trace-decoding paths such as __cs_etm__mem_access() that call
dso__data_status() before dso__data_read_offset() incur a third lock cycle
and a second entries list walk.  __dso__data_get_fd() and file_size() also
re-acquire down_read() right after dso_data__get_entry().

Holding one down_read() across entry lookup, bounds checks, and the cache
lookup on the fast path, and returning status/size under the same lock for
dso_data__get_entry() callers, would eliminate the redundant lock cycles.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212051736.1959=
02-1-namhyung@kernel.org?part=3D11
