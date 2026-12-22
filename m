Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963465;
	b=z9VIcqVg7DRaZTMLLWDvps5Kcw02hyFtIMoW8f2enBn9h6vXvEs7SnEiqjZxnXlgSP0c
	 V44AnYOSulCDXMhg44PYcZWE0ok3xO8nHvl/foDtpeReOf31yoDlLTCOKoUy3DAa/ekdk
	 GXj8/xPSKiT4GZrjxJZusDYdUzPbwIInvXUgTKWoYm+RgDh4OEZUPcZgWWRb3WO+tgETA
	 Bdo7ioi3U/sFaYqgr/JvgJQMR3yPM8eL/tyK7QTnbMjVGuJU9RNmz10ftGvu0jmvl673m
	 sEEYBKEUN1ueOPVe3PGwBV4HufihrU1+7mSFe3W+8bDaaC/DYd88YkZvQxTNmt4ULGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963465;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wl7o5L69Etv96q0q3ExxEy2f5p19pxA3L1gyWSQsCiQ=;
	b=hMY25TCcGZrczKz2jymtb8icATG7FxwbgL64dHc++gzy0laRcVY1wstS8RFMbidYGXeP
	 +K2CzUlK2+hhyabYJV6POtQa7jsDDlz58snfrLonz7K3POW9bxTbfOVVp6v7LNq5bU9Ad
	 rDzDxy7903q9mPc+7oy6FNabFMkMs0WonJolcOgXa3HnwIWGEwb3EvcRp7Ks1lgD8ll2i
	 VDyhsjbu5f2jxNYWeiVNCUJWWGctMS6tSkwHvuHPpxgGQG9xlV4H92KW5Pt4r3Z3Jxs0s
	 IwWpm18qn96pSUCADASrKb22Xi8Ggsnsju2V3mF+K7Mb9GXIEk1vZtWe3Uu/xjItEYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4eQT8bi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229D9606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4eQT8bi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0E141F000D9;
	Tue, 22 Dec 2026 18:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963464;
	bh=wl7o5L69Etv96q0q3ExxEy2f5p19pxA3L1gyWSQsCiQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m4eQT8biDlmmx6AcFW41+PhPJk+kJFL1iEWUAgpGgV9aPLWeJd6Mi0JsNRhgUCC7L
	 hum6E2i80NMYTsYJzVtlp11uxpSikaf0DgPoxTHv+m+Iilz4gKQuXzAb0+qbFtOQxK
	 CW3E8Skd+ZQia7Bo4WSxRQHBjT4dDWfCtUGtpl9dXnqzktTC3EgaGMV7azDMP4ALRl
	 5Dih95vlVSLX3/Jj4HGu2kyWI/oqdaOYGZLSntFQjTeWmeFMKCADasVqKpnKPZaBGQ
	 WGxXLQowH+cCsQ1dkbW7R6iGE7K9DMLUhkdKUw1zZ9IX5EBWhb52DmCRpPCCpBBdPm
	 b4UQUJ7mR5bOA==
Message-ID: <sashiko-outbox-284796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/6] perf unwind: Don't look up symbols when the
 caller doesn't want them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dhruva Gole" <goledhruva@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <a4e8d45b-cf86-49c3-94f4-88d569992b35@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
 <a4e8d45b-cf86-49c3-94f4-88d569992b35@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf: mark_dso_hit() resolves relative pseudo-map paths from
  CWD
- [Medium] perf: mark_dso_hit() repeats uncached dso__read_build_id()
  per map
- [Low] perf unwind: unlocked dso__build_id_filename() race in
  __report_module()
--

commit 9995801da36a7954e2381f9eae7c86a6f6cf1f9f
Author: Matthew Wood <thepacketgeek@gmail.com>

perf unwind: Don't look up symbols when the caller doesn't want them

This commit passes a symbols flag to the libdw and libunwind unwinders so
callers that only need maps skip symbol loading, while explicitly reading
missing build-ids in libdw and 'perf inject -B'.

> diff --git a/tools/perf/builtin-inject.c b/tools/perf/builtin-inject.c
> index 1033a985a138a..13f157569025a 100644
> --- a/tools/perf/builtin-inject.c
> +++ b/tools/perf/builtin-inject.c
> @@ -1074,10 +1074,14 @@ static int mark_dso_hit(const struct perf_inject =
*inject,
>  	} else if (inject->build_id_style =3D=3D BID_RWS__MMAP2_BUILDID_LAZY) {
>  		if (!map__hit(map)) {
>  			const struct build_id null_bid =3D { .size =3D 0 };
> -			const struct build_id *bid =3D dso ? dso__bid(dso) : &null_bid;
> +			const struct build_id *bid;
>  			const char *filename =3D dso ? dso__long_name(dso) : "";
>  			struct evsel *saved_evsel =3D sample->evsel;
> =20
> +			/* MMAP2 still needs the build-id when symbol loading was skipped. */
> +			if (dso)
> +				dso__read_build_id(dso);
> +			bid =3D dso ? dso__bid(dso) : &null_bid;
>  			map__set_hit(map);
>  			/* Creating a new mmap2 event which has an evsel for the mmap event. =
*/
>  			sample->evsel =3D mmap_evsel;

[Severity: Medium]
Can dso__read_build_id() resolve pseudo-map names relative to the current
working directory?

Unlike tool__inject_mmap2_build_id(), mark_dso_hit() does not filter out
anonymous or no-DSO mappings (is_anon_memory(), MAP_HUGETLB,
is_no_dso_memory()) or pseudo-DSOs such as [vdso].

When symbol_conf.symfs is empty, __dso__read_build_id() leaves those
names as relative paths.  If a matching regular ELF file exists in the
current working directory, filename__read_build_id() reads it and injects
a spoofed build-id into the synthesized MMAP2 record.

[Severity: Medium]
Will this repeat failed build-id reads for every map that shares a DSO?

map__hit(map) is per-map rather than per-DSO, and dso__read_build_id()
only short-circuits on dso__has_build_id(dso) without checking the new
build_id_read_tried flag.

On multi-process 'perf inject -B' runs with unreadable or build-id-less
DSOs, every newly hit map repeats filesystem, ELF, and setns() work.
Moving the build_id_read_tried check into __dso__read_build_id() would
cache failed reads for all callers.

[ ... ]

> diff --git a/tools/perf/util/unwind-libdw.c b/tools/perf/util/unwind-libd=
w.c
> index f9328dbf9da08..2ee10913f29c3 100644
> --- a/tools/perf/util/unwind-libdw.c
> +++ b/tools/perf/util/unwind-libdw.c

[ ... ]

> @@ -135,6 +134,18 @@ static int __report_module(struct addr_location *al,=
 u64 ip,
>  	if (!mod) {
>  		char filename[PATH_MAX];
> =20
> +		/*
> +		 * The cache needs a build-id even without symbols. A failed
> +		 * read should not send every frame back to the filesystem.
> +		 */
> +		if (!ui->symbols) {
> +			mutex_lock(dso__lock(dso));
> +			if (!dso__build_id_read_tried(dso)) {
> +				dso__set_build_id_read_tried(dso);
> +				__dso__read_build_id(dso);
> +			}
> +			mutex_unlock(dso__lock(dso));
> +		}
>  		if (dso__build_id_filename(dso, filename, sizeof(filename), false))
>  			mod =3D dwfl_report_elf(ui->dwfl, dso__short_name(dso), filename, -1,
>  					      base, false);

[Severity: Low]
Does unlocking dso__lock(dso) before dso__build_id_filename() leave a
data race on dso->id.build_id?

In multithreaded 'perf top', process_thread can unwind a frame while
display_thread_tui annotates a symbol in the same DSO:

process_thread                    display_thread_tui
__report_module()                 dso__debuginfo()
  mutex_lock(dso__lock(dso))
  __dso__read_build_id(dso)
  mutex_unlock(dso__lock(dso))
                                    mutex_lock(dso__lock(dso))
                                    ... -> dso__find_dbginfo_type()
                                      __dso__read_build_id(dso)
                                        dso__set_build_id(dso, &bid)
  dso__build_id_filename(...)       <-- data race on dso->id.build_id

dso__set_build_id() performs a non-atomic 21-byte struct copy, so
__dso__build_id_filename() can observe a torn build-id and construct a
bogus cache path, missing cached-binary unwinding for that frame.
Holding dso__lock(dso) across dso__build_id_filename() avoids the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0c816fbe-c29a-4874-=
a097-a1bb242e4836@gmail.com?part=3D6
