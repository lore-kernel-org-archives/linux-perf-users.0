Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458837;
	b=LFevtnpdQrSJbOKzSaX0+LzFgY5bz8Sf9vbNeQ9PAOnl8MTEr911xihPKNDaWo1NIg6y
	 v2Gt3B2XYwp0iL1PSveAPuGSUZV5GHR1hThWWRaFxVYql4Dx5dxqSStO/9HD+8yMFjKsv
	 gPFjukHLwy/v6MxT1sTY4Z8LyjEgJinylnndt6WokJU9L1awHUtQEFkd3yIf85u0xB2Zr
	 WBUKKuQRJdcVh/cWqvyp9C/dpViIUvSTXJnD9NukI6B1zj33jWU6Jr3G4xgforpzB3w04
	 ugONyHBOms5PfWjR00FnvnF02b2tLC0SLDIjO00GHh6eEEOV1Dw3VA6s+gjNvRgqHgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458837;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/cMEtLV9mN+lI3i9KJBaX3m1r5UmH3QBsrwJGuq5Ilg=;
	b=EqQAFtP95vpS37gWjBy57uNETVzVjqnLOcevU14rHebzz0+10YSy8VVxn8O6q8rUWxhN
	 7N2UFHeEXGuOF+6xkJZBNKzwD8O5bgL0088DrCjTCiwLPtRvOCFcRMD9S3eX94LqfEJMx
	 QvUmDlEI/+L8hcCJjJsyDkp4ar0AqRwuDMPdT9wYPrXW0+ns+AK6uFoQuD8LQinvmPUvP
	 Yg9RjwAQhxCyCjxJYYuxFLMFCDwkwD+75ovYNRfdc0JdMgz8SPbBm9Q3SoACGzkpZJgf3
	 MjH5RNP4HtIhiEKpkvP2RIz/rmvSPwO8tK4pzwKA1tQugERVXzJel9MiOBzpY1J2tnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCUWBzcS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C69606A6B4
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 22:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCUWBzcS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F621F0156E;
	Wed, 16 Dec 2026 22:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458837;
	bh=/cMEtLV9mN+lI3i9KJBaX3m1r5UmH3QBsrwJGuq5Ilg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BCUWBzcSV+9B2z35iVC0CQngicl64ULP8c/LvjjT2WjQkxj/UwtrF+Qj7oE0cEaad
	 eIroiYZRhkABuUL/AvOxFgHT10Xa3k+WFmwkY81qILGYspif1nzEb0qebA9ANon4TC
	 z0T6aX4vRGybxQgZhonRncE9FK+TJk7+/et46WMEh10eLbEULGzUE/r1hHDqObUwFG
	 TDv0DXWSra/5+KL5zkUIbW8xdvntRObeeJ4E0DsgdN5TaOnU7FrNahcm7dQhiWClc9
	 VWbf/4rKNQTz8++P1zlPfiqcLzH/H/I6wJKIZMHtGPfXCFcpp7+TiboVCwnryNVLPT
	 4AL9RqhcvYQGQ==
Message-ID: <sashiko-outbox-274086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 27/29] perf symbols: Use dso data cache in
 dso__load_symbol_names()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216210357.1287996-28-namhyung@kernel.org>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-28-namhyung@kernel.org>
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
Date: Wed, 16 Dec 2026 22:07:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf symbols: dso__load_symbol_names() exhausts EMFILE
  retries after eviction
- [Medium] perf symbols: bulk lazy name reads hit 4 KiB dso_cache
  amplification
- [Medium] perf symbols: dso__load_symbol_names() may open host symtab
  in wrong mountns
- [Low] perf symbols: multi-page cache reads discard cached names on
  later page error
--

commit 735fb0b9ca13126af3352e7198a16b534c1feb96
Author: Namhyung Kim <namhyung@kernel.org>

perf symbols: Use dso data cache in dso__load_symbol_names()

This commit replaces direct open(), pread(), and close() calls in
dso__load_symbol_names() with the locked DSO data cache helpers, checking
dso__data_size_locked() upfront and bounding buffer growth in
read_name_at().

> diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
> index 3aaef6630c535..9558a5234b23c 100644
> --- a/tools/perf/util/symbol-elf.c
> +++ b/tools/perf/util/symbol-elf.c

[ ... ]

> @@ -1731,10 +1758,12 @@ static int load_buffered_lazy_name(struct dso *ds=
o, int fd, struct symbol *sym,
>  		size_t filled =3D 0;
> =20
>  		while (filled < LAZY_NAME_READ_BUF_SIZE) {
> -			ssize_t n =3D pread(fd, buf + filled,
> -					  LAZY_NAME_READ_BUF_SIZE - filled,
> -					  off + filled);
> +			ssize_t n;
> =20
> +			errno =3D 0;
> +			n =3D read_name(dso, type, fd, off + filled,
> +				      buf + filled,
> +				      LAZY_NAME_READ_BUF_SIZE - filled);
>  			if (n < 0) {
>  				if (errno =3D=3D EINTR)
>  					continue;

[Severity: Low]
Can a multi-page read through read_name_bytes_cache() discard an already
cached symbol name when a later page fails?

load_buffered_lazy_name() requests up to 32 KiB (up to 9 4-KiB cache pages)
in one dso__data_read_offset_locked() call, and read_name_at() can also
cross a 4 KiB boundary near the end of a page.  In data_read_write_offset()
and cached_io(), if a later page in the requested range fails (for example
with -ENOENT after LRU fd eviction and file unlink, or -EMFILE), the
negative error is returned and all bytes already copied from earlier pages
are discarded, causing dso__load_symbol_names() to permanently replace those
symbols with "[unknown]".

[Severity: Medium]
Does routing 32 KiB bulk refills through read_name_bytes_cache() defeat the
buffered bulk read optimization from commit 5287d3776650 ("perf symbol:
Buffer bulk lazy symbol name reads")?

cached_io() services requests in 4 KiB DSO__DATA_CACHE_SIZE chunks, so each
uncached 32 KiB refill splits into 8 or 9 4-KiB reads.  Every chunk miss
zero-allocates a 4 KiB cache node, holds the global dso__data_open_lock
mutex across a 4 KiB pread(), inserts the node into the RB-tree, and copies
the data again into the local 32 KiB buffer.

This increases pread() syscalls 8x and serializes concurrent DSO I/O in
multi-threaded perf top, even though dso__named_symbols() is the only bulk
caller and transitions the DSO to DSO_LAZY_NAMES__EAGER immediately
afterward.

[ ... ]

> @@ -1827,17 +1861,11 @@ void dso__load_symbol_names(struct dso *dso, stru=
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
Can a single multi-symbol dso__load_symbol_names() call still retry failed
opens and permanently mark the DSO entry as DSO_DATA_STATUS_ERROR under
-EMFILE?

When close_first_dso() evicts an open fd, it calls close_data_fd() with
reset_size=3Dfalse, leaving entry->file_size populated while entry->fd is -=
1.
In that state, dso__data_size_locked() hits the cached size fast path in
__dso__data_file_size() without reopening the file, and execution proceeds
into read_symbol_names().

Because read_symbol_names() and read_symbol_names_unbuffered() keep
iterating after read errors, four failing uncached symbols under
RLIMIT_NOFILE exhaustion burn through DSO_DATA_EMFILE_MAX_RETRIES (3) in
set_open_status() and permanently set DSO_DATA_STATUS_ERROR.  Since
dso__symtab_type(dso) commonly equals dso__binary_type(dso), this
permanently breaks later DSO data cache reads for that binary even after
file descriptors free up.

[Severity: Medium]
As reported by Alireza Haghdoost on v1 [1], can dso__load_symbol_names()
now open a host-loaded symtab inside a container's mount namespace?

dso__can_reopen_symtab() only checks !nsinfo__need_setns(nsi) at symbol
load time, but when a container process later maps a binary that matches
the same struct dso (for example by build-ID), map__new() overwrites
dso->nsinfo with the container's nsinfo.  Unlike the previous direct open()
in perf's namespace, try_to_open_dso_locked() calls
nsinfo__mountns_enter(dso__nsinfo(dso), &nsc) whenever
dso_binary_type__needs_ns(entry->type) is true (including
DSO_BINARY_TYPE__SYSTEM_PATH_DSO and host separate debuginfo types).

A subsequent lazy lookup then opens the file in the container's mount
namespace.  If host separate debuginfo is absent there, open() fails with
-ENOENT and set_open_status() permanently marks DSO_DATA_STATUS_ERROR,
turning all remaining lazy symbols into "[unknown]" (or reading wrong bytes
from a stripped container copy that shares the build-ID).

[1] https://lore.kernel.org/r/CA+w=3DM=3DQWccO=3DP+rEXukugtpz3UmJvSDa3hOtNY=
WjZ4nvJc=3DxtQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210357.1287=
996-1-namhyung@kernel.org?part=3D27
