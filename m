Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599201;
	b=KPsAG8nSNuuwic0iTfAV+C1ANZLR5so6DqVWHVqsYZy7wmyLocjanxH0AEutSLWfEsKZ
	 B/IaMwIXJhrUvTxbWKlTdYJGWLN/spzmHI4f8b8aV2qDbZ9eQtlON17vt9FV1xXBWqXra
	 HZttRAc30/Rnc1dzPWw8LvJAFCs0RuF8aGrAj6wzddoBcSZ15tRTx3917b3x8Q7EINjCB
	 /91xnXRxRWuTRBSGPIH3jAFiNkNr/3BTepqFiveoGS2W0MoQSYBlpo3T2eiTYjbberB2h
	 3mccxm1vOBNFfdc9FYuWL/eOJin6n77FSrwQsPN2+84Q+zpq0iKd5GpvvJvnziWhGTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JuWXf8/YNc78uT67d8XNoVfQOy4Gdv3Gc9LpLnCrrEM=;
	b=qThPPnKor/AfDHwmh8eLqfYlr8IVFPHRroX3SmDQtEFMph/sZmsw+sX+tk1evqG9PACQ
	 69swMw3d6x54x8w5oeKVcd0gXSaSb08VIR4JposQ3nBFfWPSHcxD6DpeplzbJrnGG6zzk
	 OJDJBkH+8fMzpbwfw8k0QOBvYjHH1Z0pd8QgFmOCO8h7TOauNaGawlWuJrf475dRhKbaJ
	 c79rXqtrbAo1IVqyt360MmQ5qO9MBDBRNApUEw7dRP0KEggGtEuJNLG48hlnj6aW3Xqw9
	 1ihS80bxhCTKXn1vJyNAmLWYc3JRp/UdgyBWth1wkT5WYJ8UdGGdV0WCSe6Q/FxfHxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gzvj2+rz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84C7606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gzvj2+rz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 722611F0092B;
	Sun,  6 Dec 2026 23:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599201;
	bh=JuWXf8/YNc78uT67d8XNoVfQOy4Gdv3Gc9LpLnCrrEM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gzvj2+rzpg82zmzHa5XCRy19b8mNEaBOtSm6+45hFinJisy+zXgoCyZAVqdLqXIec
	 ikxVv+oYrsJeKH2uH15oG0wmoYNtbNvmjoipUn1CXMKGa0DZoV/sE+9lHuObwAhTzI
	 9aEM1wiWTqmuAzcc60rVu6IBKMeULUnrnFhncJuYce8lGnPyul4/2X4bgDcf5CH9qK
	 ldhBmzsG1TbMRTKMRTUgVwDKa30tPvvzS0AfpC8zkseGOvOXYRmXWoTnUOZuqn+Hvp
	 4khm/sT3nXgi+WCQ8Zd0eU4j7uAMTx5Y0AYrVDZy9GADSJ7vfzzAhwXlyfsej16Rxk
	 Xw1/sngj+nxyA==
Message-ID: <sashiko-outbox-253019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 20/21] perf symbols: Use dso data cache in
 dso__load_symbol_names()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-21-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-21-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:20:00 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf symbols: unbounded dso_cache retention in
  dso__load_symbol_names()
- [Medium] perf symbols: dso__load_symbol_names() may open wrong mount
  namespace
- [Low] perf symbols: O(nr) retry of failing file opens in
  dso__load_symbol_names()
--

commit 11e5f38d11f0c9985609fae86e1a315677b197d5
Author: Namhyung Kim <namhyung@kernel.org>

perf symbols: Use dso data cache in dso__load_symbol_names()

This commit switches dso__load_symbol_names() from opening, pread()ing,
and closing the symbol table file on each call to reading through
dso__data_read_offset().

> diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
> index e623fb04cfbac..5328b8e644219 100644
> --- a/tools/perf/util/symbol-elf.c
> +++ b/tools/perf/util/symbol-elf.c
> @@ -1633,11 +1633,22 @@ static int dso__process_kernel_symbol(struct dso =
*dso, struct map *map,
>  	return 0;
>  }
> =20
> -static char *read_name_at(int fd, u64 off)
> +static ssize_t read_name_bytes(struct dso *dso, int fd, u64 off,
> +			       char *buf, size_t size)
> +{
> +	if (fd >=3D 0)
> +		return pread(fd, buf, size, off);
> +
> +	return dso__data_read_offset(dso, /*machine=3D*/NULL,
> +				     dso__symtab_type(dso), off,
> +				     (u8 *)buf, size);
> +}
> +
> +static char *read_name_at(struct dso *dso, int fd, u64 off)
>  {
>  	char small[256], *buf =3D NULL, *tmp;
>  	size_t size =3D sizeof(small);
> -	ssize_t n =3D pread(fd, small, size, off);
> +	ssize_t n =3D read_name_bytes(dso, fd, off, small, size);

[Severity: Medium]
Can routing lazy symbol name reads through dso__data_read_offset() retain
unbounded 4 KiB blocks in dso_cache for the lifetime of the DSO?

On each cache miss, dso_cache__populate() allocates a 4 KiB heap block
with no eviction, freed only in dso__delete().  Because read_name_at()
always requests 256 bytes, an offset near a 4 KiB boundary also pins the
next page even when the NUL terminator is in the first block.

Resolved names are already kept in sym->name and never re-read, so pinning
raw .strtab/.dynstr pages defeats --lazy-load-symbols and uses more RSS
than eager loading once dso__named_symbols() runs.  Using dso__data_get_fd()
with pread() and dso__data_put_fd() would avoid this RSS regression.

[ ... ]

> @@ -1683,15 +1694,13 @@ static int read_symbol_names(struct dso *dso, int=
 fd, struct symbol **syms, size
>  }
> =20
>  /*
> - * A name that cannot be read becomes "[unknown]". The file name is built
> - * again and opened in perf's mount namespace, so lazy names must only be
> - * created for a symbol table file that perf opened there by that name.
> + * A name that cannot be read becomes "[unknown]". Reading via the DSO d=
ata
> + * cache opens the file in perf's mount namespace unless dso_binary_type
> + * requires nsenter, so lazy names must only be created for a symbol tab=
le
> + * file that perf opened there by that name.
>   */

[Severity: Medium]
Can dso__load_symbol_names() now open the symbol table file in the wrong
mount namespace?

Previously it opened the file in perf's mount namespace, matching
dso__can_reopen_symtab().  Now dso__data_read_offset() -> open_dso()
enters dso__nsinfo(dso)'s mount namespace whenever
dso_binary_type__needs_ns() is true, including system DSOs and debuginfo.

If a host process loads lazy symbols from a host binary or debuginfo, a
later container mmap matching that path or build-id causes map__new() to
overwrite dso->nsinfo via dso__set_nsinfo().

A later dso__load_symbol_names() then enters the container's mount
namespace and either fails to find host debuginfo, permanently setting
DSO_DATA_STATUS_ERROR so remaining symbols become "[unknown]", or reads
wrong bytes at host .strtab offsets from a container binary.

The comment above dso__can_reopen_symtab() also still states that
dso__load_symbol_names() opens the file in perf's mount namespace.

>  void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_=
t nr)
>  {
> -	char *filename;
> -	bool decomp;
> -	int fd =3D -1;
>  	size_t i;
> =20
>  	/* Another thread can load the names before the caller takes the lock. =
*/
> @@ -1700,17 +1709,7 @@ void dso__load_symbol_names(struct dso *dso, struc=
t symbol **syms, size_t nr)
>  	if (i =3D=3D nr)
>  		return;
> =20
> -	filename =3D dso__get_filename(dso, "", &decomp, dso__symtab_type(dso));
> -	if (filename)
> -		fd =3D open(filename, O_RDONLY | O_CLOEXEC);
> -	if (fd >=3D 0) {
> -		read_symbol_names(dso, fd, syms, nr);
> -		close(fd);
> -	} else {
> -		pr_debug("%s: cannot open the symbol table file\n", dso__long_name(dso=
));
> -	}
> -	if (filename)
> -		dso__put_filename(dso, filename, decomp);
> +	read_symbol_names(dso, /*fd=3D*/-1, syms, nr);

[Severity: Low]
Without the upfront open() check, does a failed open now get retried for
every symbol in the batch?

When dso__named_symbols() resolves all nr symbols of a DSO under EMFILE,
try_to_open_dso() leaves entry->status as DSO_DATA_STATUS_UNKNOWN, so
read_symbol_names() repeats the full open_dso() path and logs pr_debug()
nr times instead of failing once.

Even on permanent errors like ENOENT, the loop still takes dso__lock(dso)
and logs pr_debug() for every symbol.  Checking dso__data_size(dso, NULL,
dso__symtab_type(dso)) < 0 once before the loop would keep failure
handling O(1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D20
