Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797054460;
	b=abIBJ/e4sqj/GvcURFmRTc5As2RUCWfkOsmaAJIJs22BTYbY+DDOxAiFdPDU/Swf74PU
	 qq4VudVHZu8zHAiSoAbRGLcZaGDwGoYW5htyQsMPV/a/deBUeCfiD+K8qYe5d3TtowGWv
	 pTxA7c6xsfUm7qD8DZuawglxWrdPYuJKoI7+5Y7+E/uGWgLIM+fhCAvm2L3vEul0xXkBE
	 v5Dv7jUWf7+FZU1B1wFxcfV/5nX8InaewEbUtFmshAXcJucL4cRBh05iGmKCBKMvAVAYh
	 yuv4ROReM8B7U7vhf9X09H8t8ZvYkpqF6UPysxUoqpTdphGLN/WXxy+4+Q28pHFyvGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ps6nPmRQ9CZeTmxcRSwK1kKF1l1bPFCtd7aYLqw3lIE=;
	b=xnYuWG7vm39lRssZk62LQmTK6J0kftq/+LE8WeVDEMoV+vhfVg00rKIiCK3X3cevisvr
	 kOeQ41L4kcZPUi7NCGO3c9QGsraL75w+7qjetsJYLC1DvWQrnkGaPTp3jU1bdsDBOKCZR
	 t8xO5QFrnIfHjS4BNy32yw/h0qKypPQ8oFmJhxdOEG/C2skdiSX7LfZJ+35HHWOyiD2h0
	 PmuUtEW3t1H9W+QbL3PkvUzQxWg/7EvrX8X34NuOdvV2M0r10PRR8P0bzM6mzbvnaHahz
	 jMyTy9CBpOXPGJ/7ibTN2mKg4ohUOJywK4fZUy1utmMhXPldp2ZS+QMdHQ+EmGu+vpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlNtzfEq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17F3606A31A
	for <linux-perf-users@vger.kernel.org>; Sat, 12 Dec 2026 05:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlNtzfEq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB8C1F00936;
	Sat, 12 Dec 2026 05:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797054459;
	bh=Ps6nPmRQ9CZeTmxcRSwK1kKF1l1bPFCtd7aYLqw3lIE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MlNtzfEqT9pDL02iGusn/NYGIhVmPbbHcYroW2DwCuxINr8MbflAIpFLyhYnmbENo
	 FO2ucXRKwl6RlbGXxCKnydJgWkZbeIupBikvp+S2xEDR+0po2oCXBk4sKi4LfUHwPt
	 zMIpKcCycJrvTLOeYrvo9LPxUArNMKI14e66kEKZ6gLPuyJ00Pqq4tRRtgcfeqrEK5
	 ih2adWJtVpuQ+PTSEq2lu8UazUceE+ki80ojgPMllfCyDeT40fD/GB2FfS58eh6k5P
	 dPo1vtROKW3BOlSXVAuZYEbG4XuSSuU0rGQnEE4rLa2lKGQ+YIvSmQIbguTVJyNj1/
	 3GM5+hchSXWyw==
Message-ID: <sashiko-outbox-265106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 24/26] perf symbols: Use dso data cache in
 dso__load_symbol_names()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261212051736.195902-25-namhyung@kernel.org>
References: <20261212051736.195902-1-namhyung@kernel.org>
 <20261212051736.195902-25-namhyung@kernel.org>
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
Date: Sat, 12 Dec 2026 05:47:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf dso: try_to_open_dso_locked() skips EMFILE fd eviction
  on debuglink
- [Medium] perf: dso__load_symbol_names() pins unbounded 4 KiB pages in
  dso_cache
- [Medium] perf symbols: dso__load_symbol_names() may open host symtab
  in wrong mountns
--

commit 9ef54e02ae195c6b6d5f388022792d0416fce972
Author: Namhyung Kim <namhyung@kernel.org>

perf symbols: Use dso data cache in dso__load_symbol_names()

This commit replaces the per-lookup open(), pread(), and close() sequence in
dso__load_symbol_names() with dso__data_size_locked() and
dso__data_read_offset_locked() using dso__symtab_type(dso).

> diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
> index e623fb04cfbac..21eaffc5522f7 100644
> --- a/tools/perf/util/symbol-elf.c
> +++ b/tools/perf/util/symbol-elf.c
> @@ -1633,11 +1633,31 @@ static int dso__process_kernel_symbol(struct dso =
*dso, struct map *map,
>  	return 0;
>  }
> =20
> -static char *read_name_at(int fd, u64 off)
> +typedef ssize_t (*read_name_fn)(struct dso *dso, enum dso_binary_type ty=
pe,
> +				int fd, u64 off, char *buf, size_t size);
> +
> +static ssize_t read_name_bytes_fd(struct dso *dso __maybe_unused,
> +				  enum dso_binary_type type __maybe_unused,
> +				  int fd, u64 off, char *buf, size_t size)
> +{
> +	return pread(fd, buf, size, off);
> +}
> +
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
> +static char *read_name_at(struct dso *dso, enum dso_binary_type type, in=
t fd,
> +			  u64 off, read_name_fn read_name)
>  {
>  	char small[256], *buf =3D NULL, *tmp;
>  	size_t size =3D sizeof(small);
> -	ssize_t n =3D pread(fd, small, size, off);
> +	ssize_t n =3D read_name(dso, type, fd, off, small, size);

[Severity: Medium]
As reported by Alireza Haghdoost on v1 [1], does routing lazy symbol name
reads through dso__data_read_offset_locked() pin unbounded 4 KiB anonymous
heap buffers in entry->cache?

Each touched page allocates a 4 KiB struct dso_cache buffer with no cap or
eviction.  Even with commit "perf dso: Free symtab data cache in
dso__named_symbols()", dso__resolve_symbol_name() ->
dso__load_symbol_names() never calls dso__named_symbols().

Those buffers therefore remain pinned in private RSS until dso__delete(),
defeating the memory savings of --lazy-load-symbols on large binaries.

In addition, read_name_at() always requests 256 bytes and cached_io() loops
until the full size is read without stopping at NUL, so a name near a 4 KiB
boundary pins a second 4 KiB page even when the NUL byte is in the first.

[ ... ]

>  void dso__load_symbol_names(struct dso *dso, struct symbol **syms, size_=
t nr)
>  {
> -	char *filename;
> -	bool decomp;
> -	int fd =3D -1;
> +	enum dso_binary_type type;
>  	size_t i;
> =20
>  	/* Another thread can load the names before the caller takes the lock. =
*/
> @@ -1700,17 +1721,11 @@ void dso__load_symbol_names(struct dso *dso, stru=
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
> +		read_symbol_names(dso, type, /*fd=3D*/-1, syms, nr, read_name_bytes_ca=
che);
> =20
>  	for (i =3D 0; i < nr; i++) {
>  		if (symbol__needs_lazy_name(syms[i]))

[Severity: Medium]
Can dso__data_size_locked() fail with -EMFILE without evicting cached DSO
fds when dso__symtab_type(dso) is DSO_BINARY_TYPE__DEBUGLINK?

Unlike try_to_open_dso(), try_to_open_dso_locked() calls dso__get_filename()
outside the close_first_dso(NULL) retry loop:

tools/perf/util/dso.c:try_to_open_dso_locked() {
	...
	name =3D dso__get_filename(dso, machine ? machine->root_dir : "",
				 &decomp, entry->type);
	if (name) {
		do {
			fd =3D do_open_once(name);
			if (fd !=3D -EMFILE || !dso__data_open_cnt)
				break;
			close_first_dso(NULL);
		} while (1);
	} else {
		fd =3D errno ? -errno : -ENOENT;
	}
	...
}

For DSO_BINARY_TYPE__DEBUGLINK, dso__get_filename() calls
filename__read_debuglink(), which opens the binary to read .gnu_debuglink.
Under RLIMIT_NOFILE exhaustion with cached fds open, that open() fails with
EMFILE and try_to_open_dso_locked() returns -EMFILE without evicting an fd.

dso__load_symbol_names() then hits its fallback loop and permanently
replaces every requested lazy symbol with "[unknown]".

[ ... ]

>  /*
> - * dso__load_symbol_names() builds the file name again and opens it in p=
erf's
> - * mount namespace. At load time, perf opened the same file there if it =
is in
> + * dso__load_symbol_names() reads through the DSO data cache, which opens
> + * the file in perf's mount namespace unless dso_binary_type requires
> + * nsenter.  At load time, perf opened the same file there if it is in
>   * the build-id cache or if the DSO needs no namespace switch, unless pe=
rf
>   * found it through the chroot fallback.
>   */

[Severity: Medium]
As reported by Alireza Haghdoost on v1 [1], can dso__load_symbol_names()
now open a host symbol table file inside a container's mount namespace?

When dso_binary_type__needs_ns(type) is true (e.g.
DSO_BINARY_TYPE__DEBUGLINK or DSO_BINARY_TYPE__SYSTEM_PATH_DSO),
try_to_open_dso_locked() enters dso__nsinfo(dso)'s mount namespace.

If a host DSO is loaded lazily while nsinfo__need_setns() is false and a
container process later maps the same binary, machine__findnew_dso_id() can
match the existing struct dso by build-ID and map__new() overwrites
dso->nsinfo with the container's nsinfo.

On a later lazy lookup (before entry->fd is opened, or after
close_first_dso() evicts it and clears entry->file_size), opening host
separate debuginfo in the container fails with -ENOENT and set_open_status()
permanently marks entry->status as DSO_DATA_STATUS_ERROR.

Remaining lazy symbols on that DSO then become "[unknown]" permanently.  If
an unstripped host binary matches a stripped container binary with the same
build-ID, open() succeeds on the container copy and reads wrong bytes at
host .strtab offsets.

[1] https://lore.kernel.org/r/CA+w=3DM=3DQWccO=3DP+rEXukugtpz3UmJvSDa3hOtNY=
WjZ4nvJc=3DxtQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212051736.1959=
02-1-namhyung@kernel.org?part=3D24
