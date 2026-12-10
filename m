Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889989;
	b=c40qEDnQihbc42oQ35tMRS8qeuO+cz2CLiv2JhfTh/qAdFr5I2LvgIadUJtOFbyUADja
	 h0RhV2e7/pjRlO0DZRYN5xCaR+ZjrJpJvCgiqGJLo3IPDEliyz+RMycvWZt2b886ZDjX6
	 YHUmOMWeSWAukJYMX317xViQQlYjEqE7HMb8/v4DsXEq90gsSR6TojP5+11yVYYbcdqpM
	 Op3YXd9mfIQfHIetsbmHOM6BXI35sUdzYlZsCkk0b2wDPg5LGKtBFCT5ExaTLIERLWGqr
	 RJwu5xO+6JKaz75EwbbeaFFlgyqAgZtik3MyfBuQWAPlfZZ94ioE7eNZlA06Fdnd8uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8JqxcJ5esd3fsoBXEbbQ1IWC2cnZQT7VhfAiO084ThI=;
	b=UIhHKKfhaFj7SRFUTBdjV6qX6WUxrLfd9oILhcZiaLhMd6ODtCpmJdkmhIHmUIHnIqBX
	 ixQjuIqhpRoGxCNzJyLhCz+MHTW9LFW7rbtjxyN4j6msMmWbFTmBf1oSAfcnhatYIE/Vu
	 5VtvkAVJ64vto9A++9qNUTvVOYI3qWNE/kC+dEV4pGfkogJ/tDOJsY/+hC0fpZqzyJuNY
	 8hbXxQrS+GDr8acZ0cQzAlVLoj2MxInVk9UsSRSxlOq5FAjk9iv+i90uPNh3AZyiw+Npc
	 K/SSkg1KhW1YyC/tUMhbBvbyGWXK3loGOI3ta8f1hfJMLn5B7BQKQGRP6nrcoTX5Y0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1N8M1lU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BBF606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1N8M1lU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52D371F0092B;
	Thu, 10 Dec 2026 08:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889989;
	bh=8JqxcJ5esd3fsoBXEbbQ1IWC2cnZQT7VhfAiO084ThI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K1N8M1lU07Z4dqCs5BoWGpG/eBtpkUP5MC1VqJAd0fwa5qaFVDhIbSAxYWrJOcyu1
	 tP+ITmQfiHlQAu7ARv0RJIRVptmuMi5AJmKoHH4JHCcL5tLBZDHeG3LFckdAc7d+5V
	 KafEwG7dHFaRPUmVAOKGDrMLVkL3FRdTlnLIpXOA4R16x7IU11ycq6uTK6rA3R6JAl
	 /lC50jGJqiZBJdyjYOaiC03oEHlDgRUaS/BETs05hSYopFOjr2Asf63RWo76AQGsQ3
	 MHvGSjsUoNNb8YkwuKCHQk+nwhrqksmUvTKDEAIORP0ilcqsHj7YqQn23GmUP9fT9e
	 qs1RH2KuSpJaw==
Message-ID: <sashiko-outbox-260476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/26] perf dso: Maintain separate fd and cache per
 binary type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210074926.84472-12-namhyung@kernel.org>
References: <20261210074926.84472-1-namhyung@kernel.org>
 <20261210074926.84472-12-namhyung@kernel.org>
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
Date: Thu, 10 Dec 2026 08:06:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf dso: silent allocation failure in dso__data_set_file_size()
- [Low] perf: redundant dso_data rwsem lock cycles in
  data_read_write_offset()
--

commit 16480807b5c96fdac3944da05d993ec3e1996c34
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Maintain separate fd and cache per binary type

This commit moves per-file state (fd, cache rb-tree, status, and
file_size) out of struct dso_data into a list of struct dso_data_entry
items keyed by binary type, protected by dso_data->lock.  It also
updates open/close accounting so multiple binary types for the same DSO
can keep independent file descriptors and caches.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index c067644b7be5b..46fa272147fd6 100644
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
Should dso__data_set_file_size() return an error when dso_data__get_entry()
fails to allocate?

Its caller machine__process_ksymbol_register() checks every other allocation
for PERF_RECORD_KSYMBOL_TYPE_OOL, but proceeds to mark the DSO loaded
without a file_size.  Later cached I/O then falls through to file_size() ->
dso__read_binary_type_filename() and sets DSO_DATA_STATUS_ERROR permanently.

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
Can data_read_write_offset() avoid taking dso__data(dso)->lock twice on
every cached read?

__dso__data_file_size() acquires and releases dso__data(dso)->lock to look
up the entry and size, then cached_io() -> __dso_cache__find() immediately
takes the same lock again.  In multithreaded perf top (access_dso_mem()),
this doubles the rwlock atomic operations on every cache hit.

dso__data_status() also now takes down_read() and walks entries on each
call, so callers like __cs_etm__mem_access() that check status before
dso__data_read_offset() incur three lock/unlock cycles per access.

Holding a single down_read() across dso_data__find_entry(), the
status/size/offset checks, and the cache lookup would keep the hit path to
one lock acquisition, falling back to __dso__data_file_size() on miss.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210074926.8447=
2-1-namhyung@kernel.org?part=3D11
