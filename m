Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274437;
	b=CBjr0meQNpXOOGUSehXp1K/A2oLoU+jaS3tSEZmuOZ5DMcekJDo/sdKwlV7JbuFeHx4M
	 yxsAj+ZB7HtEJzIPgBLyq+SRgiVYHxQjt2OGQsf/SW44yAyRQE8G5Gf4w5FQK50XgtEmq
	 L/khyorruFHre09BslAm/gXwLInC/kjq5Het2vM/6iBwn6qc1sFxODkyQV4Ip9DgKy0MN
	 Ui88+RRwRD35biJT6k3hRs86R5prdPs6U94Mt+C5AuAPDIVLR0cG3tSieOAnbZ8tD9Icg
	 wcf4lflKng7CwqLijEoTRhxJM6Hs67Vu8fuhSemZ5YsEY+nNv7ewXmfcFvHVhDVg6sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iWknCDPFR8H/yQHz1zIM7EQEVDG4F7Hd/tscWAqXYic=;
	b=Z6OdvjhDq8mN/0S6b9tKD0tyToOPBw+NIAFsYASeBUdZkhXp5ME8nrETg9ioNhQxS5D5
	 iFcy8iQtKmQoHuKzoOAITtCpW37/sp91yNO22qmjFWdgZfL3U0tbJAhoHq7HoYDrtayqe
	 DSfyXb1doTjeUaB+92dLJAtvk+wxK089vuB7TIBqZkTzuQvCvXxKFzlA+ZP4VbxkQAlIg
	 p8bSmrz1nyFaQwahMiy89axxguDL7QqS3S+QQPKEWyMlu2x6w/SDQYzHZwWyW1wFhBG6G
	 b/nv+N3uUkgw8TYi1DIUH3zzcwv/sbpTJzGAaG8sB/DGQ/jvqJrsWO1kI6Soeb5Dwmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FIl7Ze/L";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B56606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIl7Ze/L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33D6E1F00936;
	Mon, 14 Dec 2026 18:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274437;
	bh=iWknCDPFR8H/yQHz1zIM7EQEVDG4F7Hd/tscWAqXYic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FIl7Ze/L1MZOlGC9/BwLBwrlpMkzQb1Alg9UjYi9j2KVgL0z5yMDr1kTfKsACqgBg
	 OZ4mljUD4b6Sf589BLqatUojpVy9aDrsFORG01X9iWzOyQTDYMbU/FbE4zQC3emoyO
	 7eFNAPDPKy735sTNx2Ii841GfSZjUIGRUSHmsS5K9nnh9sx+wATREOjuEtZc9NsgGm
	 aflVgb7SMiPnE7JduEjlettKStj7LD/l1UUmwP6buge77QhSoH0WtLwbK1noiSSZw2
	 eMWbNdadTX9PirbLyMTVzmM1qTfES/XglHOxEsll3N1+7gQS1ahwWbNAY6zjwmwN21
	 GBpgXb822khNg==
Message-ID: <sashiko-outbox-269310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 13/15] perf symbol: Cache and validate symtab file
 when loading lazy names
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214182919.602130-14-irogers@google.com>
References: <20261214182919.602130-1-irogers@google.com>
 <20261214182919.602130-14-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:53:56 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf symbol: dso__can_reopen_symtab() omits procfs mount
  check
- [Medium] perf test: symlink check in
  test__symbol_lazy_reopen_validation() is vacuous
- [Low] perf symbol: Syscall overhead and extra fstat() in
  open_validated_symtab()
--

commit e52efe3d1f7e62c28f35353d9fd015ca092b86c8
Author: Ian Rogers <irogers@google.com>

perf symbol: Cache and validate symtab file when loading lazy names

This commit caches the symtab file path along with its st_dev and st_ino in
struct dso, and reopens it via O_PATH and /proc/self/fd/ in
dso__load_symbol_names() to validate the file before reading lazy symbol
names.  It also checks is_regular_file() on the chroot fallback in
__dso__get_filename() and adds a unit test for symlink and FIFO replacement.

> diff --git a/tools/perf/tests/symbol-lazy.c b/tools/perf/tests/symbol-laz=
y.c
> index 8bba54bf345b2..b98fe604098f0 100644
> --- a/tools/perf/tests/symbol-lazy.c
> +++ b/tools/perf/tests/symbol-lazy.c

[ ... ]

> @@ -628,6 +630,129 @@ static int test__symbol_lazy_parity(struct test_sui=
te *test __maybe_unused,

[ ... ]

> +	/* Replace target with a symlink to a different regular file (new inode=
). */
> +	fp =3D fopen(decoy_path, "wb");
> +	if (!fp)
> +		goto out_loader;
> +	for (int i =3D 0; i < 4096; i++)
> +		fputs("DECOY_SECRET_DATA\n", fp);
> +	fclose(fp);
> +
> +	if (unlink(target_path) || symlink(decoy_path, target_path))
> +		goto out_loader;
> +
> +	sym =3D dso__find_symbol_nocache(dso, pick.addrs[1]);
> +	if (sym) {
> +		pr_debug("symlink replacement unexpectedly resolved symbol %s\n", sym-=
>name);
> +		goto out_loader;
> +	}

[Severity: Medium]
Does this symlink check actually test the (st_dev, st_ino) validation?

decoy_path is written as 73,728 bytes of "DECOY_SECRET_DATA\n" with no NUL
bytes, and in perf's own binary sym->name_off typically lies past that size
anyway.  Because read_name_at() returns NULL whenever pread() hits EOF or
finds no NUL terminator, dso__find_symbol_nocache() returns NULL here even
if inode validation in open_validated_symtab() is disabled.

Copying src_path to decoy_path (so it has a distinct inode with valid
.strtab data) or writing a NUL-terminated string at sym->name_off would
actually exercise the rejection path.

[ ... ]

> diff --git a/tools/perf/util/symbol-elf.c b/tools/perf/util/symbol-elf.c
> index e623fb04cfbac..a3d4539587141 100644
> --- a/tools/perf/util/symbol-elf.c
> +++ b/tools/perf/util/symbol-elf.c

[ ... ]

> @@ -1682,15 +1696,62 @@ static int read_symbol_names(struct dso *dso, int=
 fd, struct symbol **syms, size
>  	return err;
>  }
> =20
> +static int open_validated_symtab(const char *path,
> +				 const struct dso_lazy_symtab *lazy_symtab)
> +{
> +	const char *procfs =3D procfs__mountpoint();
> +	char proc_fd[PATH_MAX];
> +	struct stat st;
> +	int path_fd, fd;
> +
> +	/*
> +	 * Open with O_PATH first so a concurrent swap to a FIFO or device node
> +	 * cannot invoke f_op->open() before we verify S_ISREG and (dev, ino).
> +	 */
> +	path_fd =3D open(path, O_PATH | O_CLOEXEC);
> +	if (path_fd < 0)
> +		return -1;
> +
> +	if (fstat(path_fd, &st) !=3D 0 || !S_ISREG(st.st_mode) ||
> +	    (lazy_symtab &&
> +	     (st.st_dev !=3D lazy_symtab->dev || st.st_ino !=3D lazy_symtab->in=
o))) {
> +		close(path_fd);
> +		return -1;
> +	}
> +
> +	if (snprintf(proc_fd, sizeof(proc_fd), "%s/self/fd/%d",
> +		     procfs ?: "/proc", path_fd) >=3D (int)sizeof(proc_fd)) {
> +		close(path_fd);
> +		return -1;
> +	}
> +
> +	fd =3D open(proc_fd, O_RDONLY | O_CLOEXEC);
> +	close(path_fd);
> +	if (fd < 0)
> +		return -1;
> +
> +	if (fstat(fd, &st) !=3D 0 || !S_ISREG(st.st_mode) ||
> +	    (lazy_symtab &&
> +	     (st.st_dev !=3D lazy_symtab->dev || st.st_ino !=3D lazy_symtab->in=
o))) {
> +		close(fd);
> +		return -1;
> +	}
> +
> +	return fd;
> +}

[Severity: Low]
Is the second fstat(fd, &st) necessary here, and is the extra per-lookup
syscall overhead acceptable for regular binaries?

dso__resolve_symbol_name() calls dso__load_symbol_names() for one symbol at
a time while holding dso__lock(dso).  On regular binaries
(DSO_BINARY_TYPE__SYSTEM_PATH_DSO), this increases each distinct symbol
lookup from 4 syscalls (stat, open, pread, close) to 7 syscalls (open with
O_PATH, fstat, open of /proc/self/fd, close, fstat, pread, close) plus a
procfs magic-link traversal, increasing lookup latency and dso__lock(dso)
hold time.

When procfs__mountpoint() returns a verified procfs mount, path_fd stays
open across open(proc_fd, O_RDONLY | O_CLOEXEC) and pins the already
validated inode, so the second fstat(fd, &st) is redundant in the common
case.

[ ... ]

> @@ -1775,7 +1840,7 @@ static bool dso__can_reopen_symtab(struct dso *dso,=
 struct symsrc *ss)
>  {
>  	struct nsinfo *nsi =3D dso__nsinfo(dso);
> =20
> -	if (ss->chroot)
> +	if (ss->chroot || !ss->stat_valid || !ss->name)
>  		return false;
>  	return (ss->type =3D=3D DSO_BINARY_TYPE__BUILD_ID_CACHE ||
>  		ss->type =3D=3D DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO ||

[Severity: Medium]
Should dso__can_reopen_symtab() also check procfs__mountpoint()?

When procfs is not mounted (such as offline perf report in a minimal chroot
or container), symsrc__init() still opens the ELF binary directly and
dso__load_sym_internal() creates lazy symbols.  Every later lookup then
fails in open_validated_symtab() because procfs__mountpoint() returns NULL
(having already probed /proc) and open("/proc/self/fd/...", ...) fails with
ENOENT, leaving every symbol permanently "[unknown]" and causing
dso__find_symbol() to return NULL.

Returning false here when procfs__mountpoint() is NULL would fall back to
eager loading while syms_ss->fd is already open.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182919.6021=
30-1-irogers@google.com?part=3D13
