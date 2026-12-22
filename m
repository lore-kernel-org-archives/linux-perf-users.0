Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963465;
	b=QnwaCDmwGP2rDbgkEmpLOTqTFf9Mk0Uo0fYXkhYpAIg5AY+CjqfPVg8wfSGomy+pj4Ks
	 6PJmWQRYdWQdHYI0Kx4FB5jzeTpJ5EGEHSvqZciCfYFExRwsP/rFDf+3nvqkHnGa3qIQv
	 JzsHboKhPGV+3czWAdHlaVDYrZUpbevxsCISpEaIsU+nHhdb4C7+Nxo2ktBZiVpVb+thl
	 GaQqgvpOJtW1J/sGVk7PYHPdLTxF/blxVph/wedCrd5la/25ysQCzL57y/2Dq8SexLJg+
	 teO4Rlgpo6LO5V+teWFWXTNO0HC+C41UD469851b13U7zzucsjO5a4MJnBDsY4L9SVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963465;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qF3QCVL0CTL6z9yCW6+6eZVq4gjLMoj95lsx4SJzEoY=;
	b=1hb8DQNy8bOjq/F2b/tBkK7tmXledFX+oiyBh0zccSfdor2DdhYiHq5zseNm+OyeR08t
	 zpu5WzqcYHKs4nJ71STbqEH5HSOgITrOVZfWe8Z3PPVBTCLXpdUYTjUl3HZxsp6Vdb+o6
	 bs6pliCaR5akRHYML8CAiQyRza1poQu3g+ZmNzFQXtPNUZeS065YrQdR5hWcYFtwMUKYD
	 oW0rdGokAzCNZoD/qB9P++DII8EI2Cud6aLRLu0mVvG2d2ktQDTXvW1a2xhaEJH75F2wL
	 8YRaBodDjuZXQ8J6Nh7+bjOKz2GwhN1WRJEitdW5AiZsVkK9A7bdtRVYauI5M0iYsPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGQY3pUe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A544606A336
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGQY3pUe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39B3E1F000DA;
	Tue, 22 Dec 2026 18:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963465;
	bh=qF3QCVL0CTL6z9yCW6+6eZVq4gjLMoj95lsx4SJzEoY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iGQY3pUeyGoh9kXWL1xxTJE2Qj7GBPYFetUT349ZJyQq0C9uRHC8O+p7/wObokeYA
	 Ie1TnAqupsQEeHagqFhrA3FvMucaEO2TJijtoUKVxDFxFlrJEiw6injCduVGq61YK5
	 j7EcjRsz5U+QA1trqGiue8+DuxAC/i5o+hYTu2GZAy8RCja7ZfWQ48AVfWVA94RO7q
	 NkbCR1yQHDHG1Vu/L4md6i9mxqRSKxLkXBm3dAQHi+59vIdSbTpDwqbNj/PtVIqbKV
	 SbdS85yBr3Mn7bj9t/LvRm/xnXujrpnaJk0epGlI+xfhxbQN72Llj3Ttg2cqvyqpSu
	 XmP8w4QUy6+ag==
Message-ID: <sashiko-outbox-284797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/6] perf unwind: Find separate debug info without
 loading symbols
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dhruva Gole" <goledhruva@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <29d066e8-31a7-4e29-a6ad-3dc98713e3f0@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
 <29d066e8-31a7-4e29-a6ad-3dc98713e3f0@gmail.com>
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
Date: Tue, 22 Dec 2026 18:17:44 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf dso: ignore_vmlinux_buildid bypasses userspace debuginfo
  build-id check
- [Medium] perf unwind: __find_debuginfo() adds repeated ELF scan and
  lookup overhead
- [Low] perf dso: missing Fixes tag for chroot FIFO hang fix in
  dso__get_filename()
- [Low] perf dso: TOCTOU FIFO hang window between is_regular_file() and
  open()
--

commit ca1977f724a102973e1497262761a9d1d9851492
Author: Dhruva Gole <goledhruva@gmail.com>

> perf unwind: Find separate debug info without loading symbols
>
> Libdw currently relies on symbol loading to identify a separate
> debug file. If a library's unwind tables live only in such a file,
> skipping symbol loading can stop the unwind at that library and
> cause build-id marking to miss binaries higher up the callchain.
>
> Use perf's existing debug info search when symbol loading has not
> already found a file. This lets libdw keep unwinding through split
> debug files when the caller only needs mappings, not function names.
>
> The search can retry a missing path under the recorded process's root.
> If that path names a pipe, opening it to inspect the file can block
> waiting for a writer while perf holds the DSO lock. That risk already
> exists for callers of the lookup; using it from libdw brings it into
> the unwind path used by build-id marking. Reject non-regular files
> after resolving the fallback path, before trying to open them.
>
> Signed-off-by: Dhruva Gole <goledhruva@gmail.com>

[Severity: Low]
The is_regular_file() check in dso__get_filename() fixes a pre-existing
FIFO hang on the chroot fallback path.  Should this include:

  Fixes: 67fd18924647 ("perf tools: Try chroot'ed filename when opening dso=
/symbol")

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index bf0e96c23cacb..9103edb2e206f 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -624,6 +624,10 @@ char *dso__get_filename(struct dso *dso, const char =
*root_dir, bool *decomp,
> =20
>  		free(name);
>  		name =3D new_name;
> +
> +		/* Opening a FIFO could hang perf with the DSO lock held. */
> +		if (!is_regular_file(name))
> +			goto out;
>  	}
> =20
>  	if (dso__needs_decompress(dso)) {

[Severity: Low]
Does checking is_regular_file() here still leave a TOCTOU window where
perf can hang on a FIFO with dso__lock(dso) held?

is_regular_file() only calls stat() on the path string, while downstream
callers such as filename__has_section() and do_open() later open the
returned pathname with O_RDONLY | O_CLOEXEC.  A local user who controls
a probed directory can replace the regular file with a FIFO between
stat() and open(), blocking perf indefinitely while it holds the lock.

Opening with O_NONBLOCK and verifying S_ISREG() with fstat() at the open
sites would close the race.

> diff --git a/tools/perf/util/unwind-libdw.c b/tools/perf/util/unwind-libd=
w.c
> index d49901b1571e9..f9328dbf9da08 100644
> --- a/tools/perf/util/unwind-libdw.c
> +++ b/tools/perf/util/unwind-libdw.c
> @@ -42,13 +42,24 @@ static int __find_debuginfo(Dwfl_Module *mod __maybe_=
unused, void **userdata,
>  			    const char *file_name, const char *debuglink_file __maybe_unused,
>  			    GElf_Word debuglink_crc __maybe_unused, char **debuginfo_file_nam=
e)
>  {
> -	const struct dso *dso =3D *userdata;
> +	struct dso *dso =3D *userdata;
> +	const char *debuginfo;
> +	char *path =3D NULL;
> +	bool decomp =3D false;
> =20
>  	assert(dso);
> -	mutex_lock(dso__lock((struct dso *)dso));
> -	if (dso__symsrc_filename(dso) && strcmp(file_name, dso__symsrc_filename=
(dso)))
> -		*debuginfo_file_name =3D strdup(dso__symsrc_filename(dso));
> -	mutex_unlock(dso__lock((struct dso *)dso));
> +	mutex_lock(dso__lock(dso));
> +	debuginfo =3D dso__symsrc_filename(dso);
> +	/* Unwind tables may be needed before symbol loading picks a file. */
> +	if (!debuginfo) {
> +		dso__find_dbginfo_type(dso);
> +		path =3D dso__get_filename(dso, "", &decomp, dso__dbginfo_type(dso));
> +		debuginfo =3D path;
> +	}
> +	if (debuginfo && strcmp(file_name, debuginfo))
> +		*debuginfo_file_name =3D strdup(debuginfo);
> +	dso__put_filename(dso, path, decomp);
> +	mutex_unlock(dso__lock(dso));
>  	return -1;
>  }

[Severity: Medium]
Does calling dso__find_dbginfo_type() during build-id marking bypass
build-id verification for user-space DSOs?

In tools/perf/builtin-record.c, process_buildids() sets
symbol_conf.ignore_vmlinux_buildid =3D true before running
perf_session__process_events() -> build_id__mark_dso_hit() ->
unwind__get_entries() -> __find_debuginfo().  dso__classify_debuginfo_file()
checks that flag without restricting it to kernel DSOs:

tools/perf/util/dso.c:dso__classify_debuginfo_file() {
    ...
	if (!dso__has_build_id(dso) || symbol_conf.ignore_vmlinux_buildid ||
	    filename__read_build_id(path, &bid) <=3D 0)
		return level;
    ...
}

This lets a stale separate debug file be selected and cached in
dso->dbginfo_type during perf record post-processing, defeating commit
"perf dso: Check the build-id of debug info candidates" and potentially
dropping upper callchain frames from build-id marking.  Gating the
ignore_vmlinux_buildid check on dso__kernel(dso) would keep build-id
validation active for user-space DSOs.

[Severity: Medium]
Can calling dso__find_dbginfo_type() and dso__get_filename()
unconditionally here add significant ELF scan and lookup overhead on the
DWARF unwind path?

Stripped shared libraries with only .dynsym leave dso__symsrc_filename(dso)
NULL even after symbol loading, so they now enter this path under
dso__lock(dso).  On the first lookup, dso__classify_debuginfo_file() calls
filename__has_section() up to four times per candidate file, performing a
separate open(), elf_begin(PERF_ELF_C_READ_MMAP), section scan, and close()
each time, and dso__find_dbginfo_type() discards the resolved path so
__find_debuginfo() immediately looks it up again.

Because Dwfl instances are per-maps and are torn down on map removals via
libdw__invalidate_dwfl(), __find_debuginfo() also runs repeatedly on shared
DSOs.  It calls dso__get_filename() even when dso__dbginfo_type(dso) is
DSO_BINARY_TYPE__NOT_FOUND (allocating PATH_MAX each time), and for
DSO_BINARY_TYPE__DEBUGLINK every call re-opens and re-mmaps the binary in
filename__read_debuglink() while holding dso__lock(dso).

Skipping dso__get_filename() on DSO_BINARY_TYPE__NOT_FOUND, scanning
sections in a single elf_begin() pass, and caching the resolved path would
avoid this repeated work.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0c816fbe-c29a-4874-=
a097-a1bb242e4836@gmail.com?part=3D5
