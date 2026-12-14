Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207635;
	b=1KJoiA3iO5xwh2rkeordJW6xVYGH8mpD6anFKh/4rqXaoBTxLTsNNQ2x1AJGLZizju8m
	 V+QWYVcfb99Jquli8YS+VJOY3ooGaDgqB8dJ/+0AguE7aY4H0ivmK8Fk5AbKHuazPwZBe
	 mc74qPBinqbifVo4r45lwQ66pHqXeOZ/hiLNWfFx+g2KBukvQffAv9zuSiM7gEOvokAfy
	 V22zF+3w6XLjIYfByNpXfr7pnD84pDexq4MAGzeq/Vi0BBvtma3d+KXxpjkPVXnYW6wSW
	 1B0QJHJZSjNiBkH06QvyHh7z38/iwfoHcjaraFDXCj3MfsdqaK4VfuP0ghz6Aa7oT+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dlYh6QKqA/zEvCbRjomoRGgurfCYDpy1GPUb6wEX/FU=;
	b=5fe36rKehYop8g5P6LfkC/VUFfMoy+b9Df06T+tmVqoDWYd0vjUxvedfVALtzsSRXn6j
	 rDLGUEUL1IPSvVGn1CRZCX9Y8s3y0nMg55FOHkqjg6+W71W9Ol5c3++ZM4Vw6iN8PmIXp
	 XrdGc6BCA9ZbyNVZ8rb4iGsym5lICf3D3g4OYKNKjpKdlcF2T5a0+n5QN0ZPO9gEhRZ8c
	 Cpx19wXuFGgQEVZnG207NISWBVmz8gAR2H2aVEQDeAinU90i8jnXl6qef9/KY1XzFYOtl
	 ZenUWj+vjLLkGcGoDcZx/8iX6pyFCl90iKNLSHVAzTTmtTJaM/JdjMDxxQ160O7rxAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itxdH4xv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECCB606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 00:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itxdH4xv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 359891F00936;
	Mon, 14 Dec 2026 00:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207635;
	bh=dlYh6QKqA/zEvCbRjomoRGgurfCYDpy1GPUb6wEX/FU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=itxdH4xviHJhlpFsX8TKftdkmWmmwyEOphZt2xlXtkVi2+2MZVFzg80X3HFTvLK0u
	 tzTaXs8mUanK0lTDUcL/2pHf4owGU52X/GLkzsjUitlctBEuM0TlygVv8uXSNealOm
	 i+uqPFnWewHWpn5A9NmWRaq2yMHY/SqsDsO/lC/urp8ZOHPmj0cZFbvpH5YlOQCVio
	 3+u99hxXrThHJK1urPUVfGEcfWNHTgwTI4UZn19xv17bNFi/S9T2tWfW/YMyAaN6Af
	 SjRoG1f0FqoPmm6Hb+miSlMCmLSp/UUdIjrRe/YBGAPyvffTmvyKRd/C04c6+gQ9oq
	 JFMG3ZVsFw7Tw==
Message-ID: <sashiko-outbox-267512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 25/26] perf dso: Free symtab data cache in
 dso__named_symbols()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214000421.407395-26-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
 <20261214000421.407395-26-namhyung@kernel.org>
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
Date: Mon, 14 Dec 2026 00:20:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf dso: dso__named_symbols() evicts shared binary and unwind
  cache pages
- [Low] perf dso: dso__data_free_cache() holds write lock across full
  RB-tree teardown
--

commit e7edc0cf18df26a792828222ab9d7648606f4cf4
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Free symtab data cache in dso__named_symbols()

This commit adds dso__data_free_cache() to release cached DSO data pages for
a given binary type while keeping its entry and fd intact, extends
dso__data(dso)->lock to cover dso_cache__memcpy(), and calls
dso__data_free_cache() from dso__named_symbols() after loading lazy symbol
names.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 8afc3269ffd4d..b92ac50b9505d 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -1298,8 +1298,27 @@ static void dso_cache__free(struct dso *dso)
>  	up_write(&dso__data(dso)->lock);
>  }
> =20
> -static struct dso_cache *
> -__dso_cache__find_locked(struct dso_data_entry *entry, u64 offset)
> +/**
> + * dso__data_free_cache - Free cached data pages for a binary type
> + * @dso: dso object
> + * @type: binary type of DSO data cache to free
> + *
> + * Free all cached DSO data pages for @type while keeping its entry and =
file
> + * descriptor intact.
> + */
> +void dso__data_free_cache(struct dso *dso, enum dso_binary_type type)
> +{
> +	struct dso_data_entry *entry;
> +
> +	down_write(&dso__data(dso)->lock);
> +	entry =3D dso_data__find_entry(dso, type);
> +	if (entry)
> +		dso_cache__free_entry(entry);
> +	up_write(&dso__data(dso)->lock);
> +}

[Severity: Low]
Does holding dso__data(dso)->lock for write across dso_cache__free_entry()
stall concurrent readers unnecessarily?

In multithreaded modes like perf top --lazy-load-symbols, a large DSO's
string table can span tens of thousands of 4 KiB pages.
dso_cache__free_entry() walks the tree with rb_next(), rb_erase(), and
free(), blocking readers of every binary type in data_read_write_offset().

Detaching entry->cache into a local struct rb_root under down_write() (and
resetting entry->cache to RB_ROOT) then freeing the nodes after up_write()
with rbtree_postorder_for_each_entry_safe() would avoid both the write-lock
stall and the per-node rebalancing.

[ ... ]

> diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
> index 6979d611c2464..477c4b65315da 100644
> --- a/tools/perf/util/symbol.c
> +++ b/tools/perf/util/symbol.c
> @@ -1239,6 +1239,7 @@ struct symbols *dso__named_symbols(struct dso *dso)
>  			down_read(&symbols->lock);
>  			dso__load_symbol_names(dso, symbols->symbols, symbols->cnt);
>  			up_read(&symbols->lock);
> +			dso__data_free_cache(dso, dso__symtab_type(dso));
>  		}
>  		dso__set_lazy_names(dso, DSO_LAZY_NAMES__EAGER);
>  		mutex_unlock(dso__lock(dso));

[Severity: Low]
Can this evict active binary and unwind cache pages when dso__symtab_type(d=
so)
is shared with dso__binary_type(dso)?

For non-split-debuginfo userspace binaries, dso__find_binary_type_locked()
resolves dso__binary_type(dso) to the same type as dso__symtab_type(dso), so
string-table reads share the same cache as .text and .eh_frame reads.

When map__browse() calls dso__named_symbols() after DWARF unwinding has
populated that cache, freeing the entire tree forces subsequent unwind reads
to re-read every 4 KiB page via pread() under dso__data_open_lock.

Evicting only the string-table offset range, or skipping the full purge when
dso__symtab_type(dso) matches dso__binary_type(dso), would keep those pages
cached.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214000421.4073=
95-1-namhyung@kernel.org?part=3D25
