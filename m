Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207970;
	b=Abk99Msxz6AE1HdBQbz9vmRpxSom4rz2AC52/ypBhwafwqsBH+xIDRBTviAxiFavP8mY
	 Hn2xKwyj+xKGkjOgIFIKKaQGoNFZV2AqaH7Kh4RlytqJsRGkfyLhl64NgxNmSrbEo87wn
	 oEGwWdTQbT8sJK8UDPizUCbuHOFClEWv2cTNjh7eN7O31WOloFFjTRkhtxi+Dnvcahr0C
	 4IoivNIIQCKsdIwWvFRKsLvMtK36Qfq3Rc5w96NgCpVsyyuKScoEJr62CJGKYt03Fd8Dm
	 MeNG7WoPXvNr2HxIKLtpziTD+YY9PX3lunMroPY1Usv9t9Hbmj31Jq6NVVZSZLQM+hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207970;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aHq6FSc178r8gL/TuaqIn9hA1U+2S9YjcAgd0GObNxM=;
	b=vsTuGZyo/p8LfzzbIhT1z1UUwqUCgDzT1M3BY2Z7Z7oBqUunsNgzAnlHzQwy7aGRFy+Y
	 CVn0H5OrL3H427OVf7uj0d0hlXAFHpHplPuQ6gsvu7peqUQeNrWip/M7n2nooouF6U/Hx
	 FAvm0dxk74JYri+PUHyE2bdnWFkG6yr3I8ebmtj3v8Hn8AjmTbBMn1uWVllz4HqfEEZfq
	 JGglrOrraa5deHNpkrc9LoUlaEMGIyxd8dklP3HbI/qtoiJSuGJ7FmGmDF5RfX1h01RIG
	 CrRCEiSwOgtmyKNkT3VNmTqnHrcLkecpop6z0sdGIKvI+5OvqMuJlG1bu5D6VfQ8cSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFHOpC55;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBE0606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 00:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFHOpC55
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72EB41F01563;
	Mon, 14 Dec 2026 00:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207970;
	bh=aHq6FSc178r8gL/TuaqIn9hA1U+2S9YjcAgd0GObNxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LFHOpC55lOX7wQBHvKo+pNb3dN9/YDyxzASOmMGbxSOL5zzHb1K7lBkC3tvy1I1Mn
	 kgjhWtTLyurOi6YXJslNr86xHeLSpYGIDnYUEXoYqAD6Ev1T5A1TtKa3ys1psgBqEL
	 OT46vLTjfzYP0UNCFx+WP/rBooRHsV5NNJOmqGhPxOh+1D5mUZx/KxV13bcvKeBSj9
	 BBsasutj3/LN9fOodC1ioMdHB2EYc7so3DDllHbuQMdgpg2COAJPmMQgEm4E0WMvpE
	 tW39JNU9nNaePJ3O017L2LGCwkxmU4kR2gz/TC72UD/A50ldzoIQzgwRQLBvr1aQcI
	 oGmO+0hriT8UA==
Message-ID: <sashiko-outbox-267514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 24/26] perf symbols: Use dso data cache in
 dso__load_symbol_names()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214000421.407395-25-namhyung@kernel.org>
References: <20261214000421.407395-1-namhyung@kernel.org>
 <20261214000421.407395-25-namhyung@kernel.org>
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
Date: Mon, 14 Dec 2026 00:26:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf symbols: dso data cache adds global lock contention and
  fd thrashing
- [Medium] perf symbols: dso__load_symbol_names() may open host symtab
  in wrong mountns
- [Low] perf symbols: read_name_at() can pass negative ssize_t to dso
  data cache
--

commit 4665a19dd9ae4a486c9663301d9f3389a6077805
Author: Namhyung Kim <namhyung@kernel.org>

perf symbols: Use dso data cache in dso__load_symbol_names()

This commit changes dso__load_symbol_names() to read lazy symbol names
through the DSO data cache (dso__data_size_locked() and
dso__data_read_offset_locked()) instead of opening, pread()ing, and closing
the symbol table file on each lookup.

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
> =20
>  	if (n > 0 && memchr(small, '\0', n))
>  		return strdup(small);
> @@ -1648,7 +1668,7 @@ static char *read_name_at(int fd, u64 off)
>  		if (!tmp)
>  			break;
>  		buf =3D tmp;
> -		n =3D pread(fd, buf, size, off);
> +		n =3D read_name(dso, type, fd, off, buf, size);
>  		if (n > 0 && memchr(buf, '\0', n))
>  			return buf;
>  	}

[Severity: Low]
Can read_name_at() pass a negative ssize_t length to
dso__data_read_offset_locked()?

read_name_at() doubles size_t size without bounding it, and
read_name_bytes_cache() converts size to signed ssize_t.  Unlike pread(),
which clamps reads at MAX_RW_COUNT, dso__data_read_offset_locked() loops in
4 KiB chunks without that cap.

On a 32-bit compat perf binary reading a crafted ELF with at least 1 GiB of
non-NUL bytes in .strtab, size can double to 0x80000000U and convert to
INT32_MIN.  data_read_write_offset() does not reject size < 0, and
sign-extending 32-bit ssize_t to u64 makes offset + size < offset false.

This hits WARN_ON_ONCE(ret > size) on the cached fast path, or
BUG_ON(ret > size) in cached_io() if entry->file_size was zeroed by LRU fd
eviction.  Bounding size to SSIZE_MAX / 2 in read_name_at() would prevent
passing a negative length.

[ ... ]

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
As reported by Alireza Haghdoost on v1 [1], can dso__load_symbol_names()
now open a host-loaded symbol table in a container's mount namespace?

Previously, dso__load_symbol_names() always opened the file in perf's own
mount namespace.  Through the DSO data cache, try_to_open_dso_locked()
enters dso__nsinfo(dso) whenever dso_binary_type__needs_ns(type) is true,
including host binaries and separate debuginfo such as DEBUGLINK.

dso__can_reopen_symtab() checks dso__nsinfo(dso) only at load time.  If a
container process later maps the same binary and matches the existing host
struct dso (for example, on an identical build-ID), map__new() overwrites
dso->nsinfo with the container thread's nsinfo.

The next lazy lookup then enters the container's mount namespace.  If host
debuginfo is absent, set_open_status() permanently sets
DSO_DATA_STATUS_ERROR so remaining symbols become "[unknown]".  If a
stripped container copy opens instead, host .strtab offsets read garbage.

[Severity: Medium]
Does routing lazy symbol reads through the DSO data cache introduce global
lock contention and fd thrashing?

file_size() and file_read() hold the global dso__data_open_lock across
blocking open(), fstat(), and pread() calls.  In multithreaded perf top
--lazy-load-symbols, symtab I/O on one DSO (e.g. display_thread_tui
calling dso__named_symbols()) stalls process_thread on unrelated DSO reads.

In addition, symtab fds stay open in the dso__data_open LRU list
indefinitely.  Once open fds reach RLIMIT_NOFILE / 2 (512 by default),
close_entry_fd() evicts older fds and zeroes entry->file_size.

Because __dso__data_file_size() and data_read_write_offset() require a
non-zero entry->file_size on their fast paths, subsequent lookups on an
evicted DSO bypass already-cached pages, reopen and fstat() the file under
dso__data_open_lock, and evict another active DSO.

[1] https://lore.kernel.org/r/CA+w=3DM=3DQWccO=3DP+rEXukugtpz3UmJvSDa3hOtNY=
WjZ4nvJc=3DxtQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214000421.4073=
95-1-namhyung@kernel.org?part=3D24
