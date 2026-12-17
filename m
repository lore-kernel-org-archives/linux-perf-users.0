Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550873;
	b=Uql8kcdBjeOSONyXkKmbOX6i6ZC/UyY5CPBMN40u9SQ/XG1mWzcoSNGMXOBRJeZJCFPc
	 SjZEAJ72bRafB6MnVTc/ZmI2nYA1bbX5sSdqkDUpFVWuN0ZLDwwlMX0X2eWWHRDeO4UlT
	 LZ6fjJW+QVrjARiUQ5UsNlhr3YEg8zrux6UCfR5GASrVKbVlfrM3UPvY2w1HhFpWo9s+d
	 H1M6eaogNMjs07nvJzS4G1VGbQTSWVN1LpIvY1UU184QKS+xdAm4xgL/VDSSSVjWl+xJX
	 FnvCD6Rrzwx3gTTdQwTDqFWp2wpx7gWjIWpsBhQditZcdLI14AOv4k9jg+sLrDDyIog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550873;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZEadl4ya7EZVMpmm9MblLXVsdW82Wj5b4HbmzvM7xRg=;
	b=yAcbeQn6LRqzwAYJwTtOUv4kmiLkLIhsKL0/hBvNx0qsc+/F3YF3Nsl91wCCUUltWqa1
	 whWqLJVyNqfOoHvlnKPRjdCeh3agejzVCDGqBsrjkuZ1F5hFrpp8Xy5Zt6VHUzDCBKi6A
	 8uk+dzXtBpO+JdcRUO9BjybnD8YmfEJFmgitvHSepXx3y20q+h/0k3m+cnFRJUwas3zGM
	 YeLkFCiCwfFFoUIN2FOEMTQhpAoSw8DBrjvttvO1TD3C5GoBts8rX3MTbArjK16SSPYC1
	 sgB4laenNRMNA3OApYVKpHLoGU5IiU3O3VRMiU5FOCNWdiuTbHIVi1ykYDDuf0T4owg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNkzfxYG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADF6606A329
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 23:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNkzfxYG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 686D11F000DA;
	Thu, 17 Dec 2026 23:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550872;
	bh=ZEadl4ya7EZVMpmm9MblLXVsdW82Wj5b4HbmzvM7xRg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hNkzfxYGTVEQna6EQ45hWu0zgQJAjyj8ExUEvJHhXsa1V3cM1hRbqxjdrs0Uj/0rz
	 DWp76we6bluha/gTyksil+avCwE6x3ZuGzmqcDGLFtoMCdUdXZhSI9lIiHhBY/jaVc
	 EvQXCSc1BXQMOyMhBthTdVDYu/DClJnXUsR1S5Q0gL80EVRcMPqV8r6KCgt68prQCW
	 s1C/8ODGrE7IO6h8rklxD13kPbVCBll217icm7ImNUadyqdW8IfrhftEgkSj5XJcB0
	 L1x4twaETFdY/Ja9hEgsV/geZt9CqQO68Q/3iG59xMHN6pd0f53DPoI8aMKiYYUoBU
	 On+dZVBZwqbqg==
Message-ID: <sashiko-outbox-276398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 17/19] perf symbols: Use dso data cache in
 dso__load_symbol_names()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217231703.1736290-18-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
 <20261217231703.1736290-18-namhyung@kernel.org>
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
Date: Thu, 17 Dec 2026 23:41:12 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] perf symbols: dso__list_add() assert aborts on standalone
  lazy DSOs
- [Medium] perf symbols: global dso__data_open_lock held across pread()
  in lazy load
- [Medium] perf symbols: dso__load_symbol_names() may open host symtab
  in wrong mountns
- [Low] perf symbols: partial cached read masks -EMFILE in
  read_name_at()
- [Low] perf symbols: separate debuginfo fd kept open after eager symbol
  promotion
- [Low] perf symbols: bulk lazy load sorts and loops on evicted
  unreadable file
--

commit a7f55b63758d75f47fb400eda23c65756061ee08
Author: Namhyung Kim <namhyung@kernel.org>

perf symbols: Use dso data cache in dso__load_symbol_names()

This commit replaces the per-lookup open/pread/close path in
dso__load_symbol_names() with the locked DSO data cache helpers, using
cached reads for small batches and direct pread() through the cached fd for
bulk loads.

> diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
> index 3aaef6630c535..5ffb00c7cb3a5 100644
> --- a/tools/perf/util/symbol-elf.c
> +++ b/tools/perf/util/symbol-elf.c

[ ... ]

> @@ -1633,25 +1634,59 @@ static int dso__process_kernel_symbol(struct dso =
*dso, struct map *map,

[ ... ]

> +static ssize_t read_name_bytes_cache(struct dso *dso, enum dso_binary_ty=
pe type,
> +				     int fd __maybe_unused, u64 off,
> +				     char *buf, size_t size)
> +	__must_hold(dso__lock(dso))
> +{
> +	return dso__data_read_offset_locked(dso, /*machine=3D*/NULL, type, off,
> +					    (u8 *)buf, size);
> +}
> +
> +static ssize_t read_name_bytes_direct(struct dso *dso, enum dso_binary_t=
ype type,
> +				      int fd __maybe_unused, u64 off,
> +				      char *buf, size_t size)
> +	__must_hold(dso__lock(dso))
> +{
> +	return dso__data_pread_locked(dso, /*machine=3D*/NULL, type, off,
> +				      (u8 *)buf, size);
> +}

[Severity: Medium]
Does routing lazy symbol reads through dso__data_pread_locked() and
dso__data_read_offset_locked() serialize DSO I/O across unrelated DSOs?

dso__data_pread_locked() (and file_read() on cache misses) holds the global
dso__data_open_lock across open() and blocking pread() calls, whereas the
previous local-fd path held only per-DSO dso__lock(dso).  In multi-threaded
sessions such as perf top --lazy-load-symbols, bulk loading a large DSO from
display_thread_tui (via map__browse() -> dso__named_symbols()) can stall
process_thread on unrelated DSO opens and reads during every 32 KiB refill.

> +static char *read_name_at(struct dso *dso, enum dso_binary_type type, in=
t fd,
> +			  u64 off, read_name_fn read_name, int *err_out)
>  {
>  	char small[256], *buf =3D NULL, *tmp;
>  	size_t size =3D sizeof(small);
> -	ssize_t n =3D pread(fd, small, size, off);
> +	ssize_t n =3D read_name(dso, type, fd, off, small, size);
> =20
> +	*err_out =3D 0;
>  	if (n > 0 && memchr(small, '\0', n))
>  		return strdup(small);
> =20
>  	while (n =3D=3D (ssize_t)size) {
> +		if (size > (size_t)SSIZE_MAX / 2)
> +			break;
>  		size *=3D 2;
>  		tmp =3D realloc(buf, size);
>  		if (!tmp)
>  			break;
>  		buf =3D tmp;
> -		n =3D pread(fd, buf, size, off);
> +		n =3D read_name(dso, type, fd, off, buf, size);
>  		if (n > 0 && memchr(buf, '\0', n))
>  			return buf;
>  	}
> +	if (n < 0)
> +		*err_out =3D (int)n;
>  	free(buf);
>  	return NULL;
>  }

[Severity: Low]
Can a partial cached read mask -EMFILE here and defeat the early break in
read_symbol_names_unbuffered()?

When a symbol name starts near the end of an already-cached 4 KiB page and
reopening the evicted fd for the next page fails with -EMFILE, cached_io()
and data_read_write_offset() return the positive partial byte count instead
of -EMFILE.  Because n is positive without a NUL byte, read_name_at() leaves
*err_out as 0, so read_symbol_names_unbuffered() keeps retrying opens for
subsequent symbols and can exhaust entry->emfile_retries in a single call,
permanently marking the entry DSO_DATA_STATUS_ERROR.

[ ... ]

> @@ -1799,9 +1850,14 @@ static int read_symbol_names(struct dso *dso, int =
fd, struct symbol **syms, size
>  	qsort(sorted, lazy_cnt, sizeof(*sorted), cmp_sym_name_off);
> =20
>  	for (size_t i =3D 0; i < lazy_cnt; i++) {
> -		if (load_buffered_lazy_name(dso, fd, sorted[i], buf,
> -					    &buf_off, &buf_len) < 0)
> -			err =3D -1;
> +		int ret =3D load_buffered_lazy_name(dso, type, fd, sorted[i], buf,
> +						  &buf_off, &buf_len,
> +						  bulk_read_name);
> +		if (ret < 0) {
> +			err =3D ret;
> +			if (ret =3D=3D -EMFILE)
> +				break;
> +		}
>  	}

[Severity: Low]
Should this loop (and read_symbol_names_unbuffered()) also stop once the DSO
data entry transitions to DSO_DATA_STATUS_ERROR?

When close_first_dso() evicts an fd, entry->file_size is preserved, so
dso__data_size_locked() returns 0 without trying to reopen the file.  If the
backing file was deleted in the meantime, bulk promotion still allocates and
sorts all lazy_cnt symbols and then iterates through every remaining symbol
even after the first failed open permanently sets DSO_DATA_STATUS_ERROR.

[ ... ]

> @@ -1827,17 +1882,13 @@ void dso__load_symbol_names(struct dso *dso, stru=
ct symbol **syms, size_t nr)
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
> +	type =3D dso__symtab_type(dso);
> +	if (dso__data_size_locked(dso, /*machine=3D*/NULL, type) < 0)
>  		pr_debug("%s: cannot open the symbol table file\n", dso__long_name(dso=
));
> -	}
> -	if (filename)
> -		dso__put_filename(dso, filename, decomp);
> +	else
> +		read_symbol_names(dso, type, /*fd=3D*/-1, syms, nr,
> +				  read_name_bytes_cache,
> +				  read_name_bytes_direct);

[Severity: Medium]
Can this abort on assert(dso__dsos(dso)) in dso__list_add() for standalone
DSOs?

dso__data_size_locked() opens the file via try_to_open_dso_locked() ->
register_open_fd() -> dso__list_add(), which asserts that dso__dsos(dso) is
non-NULL.  dso__can_reopen_symtab() does not require dso__dsos(dso), and
callers that support --lazy-load-symbols still create standalone DSOs via
dso__new_map() without dsos__add(), such as do_dso_sort_by_name_bench() in
tools/perf/bench/symbols.c and get_target_map() in
tools/perf/util/probe-event.c.  In DEBUG=3D1 builds, running perf bench
internals symbols --lazy-load-symbols or perf probe --lazy-load-symbols
-x <binary> -F aborts with SIGABRT when dso__sort_by_name() triggers
dso__load_symbol_names().

[Severity: Medium]
As reported by Alireza Haghdoost on v1 [1], can dso__load_symbol_names() now
open a host symbol table inside the wrong mount namespace?

dso__can_reopen_symtab() checks !nsinfo__need_setns(nsi) only at symbol load
time when recording lazy offsets into a host binary or host separate
debuginfo file.  If a container process later maps the same binary and
matches the existing host struct dso (for example by GNU build-ID),
map__new() overwrites dso->nsinfo with the container thread's nsinfo.

Because try_to_open_dso_locked() enters dso__nsinfo(dso) whenever
dso_binary_type__needs_ns() is true (including SYSTEM_PATH_DSO and host
separate debuginfo types), a later dso__load_symbol_names() opens the symtab
inside the container's mount namespace.  When host separate debuginfo is
absent in the container, open fails with -ENOENT and set_open_status()
permanently marks DSO_DATA_STATUS_ERROR, turning remaining lazy symbols into
"[unknown]" (or reading wrong bytes from a stripped container copy that
shares the build-ID).

[Severity: Low]
Should separate debuginfo fds opened here be closed once bulk promotion
finishes?

After dso__named_symbols() loads all remaining lazy symbols and switches the
DSO to DSO_LAZY_NAMES__EAGER, no further lazy reads occur and no other DSO
data cache consumer reads separate debuginfo types such as DEBUGLINK or
BUILD_ID_CACHE_DEBUGINFO.  Leaving those fds open in dso__data_open consumes
a second slot per DSO against the RLIMIT_NOFILE / 2 cap in may_cache_fd(),
halving the effective fd cache capacity and causing close_first_dso() to
evict active runtime binary fds sooner.

[1] https://lore.kernel.org/r/CA+w=3DM=3DQWccO=3DP+rEXukugtpz3UmJvSDa3hOtNY=
WjZ4nvJc=3DxtQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217231703.1736=
290-1-namhyung@kernel.org?part=3D17
