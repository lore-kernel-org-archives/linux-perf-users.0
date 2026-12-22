Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963547;
	b=l0uIgq+vljg6rIJxtBiAzPJGC1XL2Uhg/NMTPoQqYIn/5Ub1M1beIONYQXNzAer+smX7
	 0e4U0M5XQrj75GFirB5QzBnIMRt0RDzxEUfrKKSE27E7DH+Z6tRjwH8Wf//pLAFcPi31l
	 z74hp5YDcHX+EvndhruPykPgn7MH342Ki5f1HiymE1pTT2vi2ec0N6BDueu/m5P6RKEBm
	 Sm5alGjTRBHc+pMoQPMTW3QPtiNxlCfPa4ojPbinT/Vk6cNClJCX/8aWoJMvWL+gtBRO2
	 1oao9NlX4BIRXdpzyl6MDxp0cYbJce7Wj1Orr/K5oqNo+zycDAnvUyE4g/G1uR427ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kB6Y/h7Mv3g7qXUulySXftPjkyJ9yKX/N5ATBcdoTXE=;
	b=ZSHNqag7JkHohwhKoZmX6DZz9mkLorLWSZDZHfGBeAy4AmJT+wBuFfLQM9sRtF0jox4c
	 PtdP5F87Oq/y1lZOLUq9sPwJNf3uGdosJUkMzYBqGMxBK14ld+D6+isCBk2YaX6rs1Zex
	 Ct1G1B6LvDAd2/XrS4PZag8C6IXJVdiuK9Z7z2vWUiE5p280bMaf03P71IQzKKNUcXm0y
	 Nx7SJehLbfk0X/+md95wk2V9Cr8xHm63jPxAcag4R0+tCc61b6fJOTWfEaIuwO66kxt2R
	 xZ7F3Pm4WpDIyIRdwGybChP6Bbr9oNNiNUPiJwDiKYKgA55EaW8sOfWCXPU80AxUC4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LZxN/mgT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C36606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 18:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZxN/mgT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C40A1F000D9;
	Tue, 22 Dec 2026 18:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963547;
	bh=kB6Y/h7Mv3g7qXUulySXftPjkyJ9yKX/N5ATBcdoTXE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LZxN/mgT0UGOvpgTt9r24GWbX/lZTB+s0AsBZ+Vh2sT3dZW2Oi7Qy67ul1lGF8SqJ
	 vkO5CvyuOvf05/Kk6Qj9uEi/megyWZQkwUnMeMhQVmEQuvJ9MeqvO5kqXO9bI6wi3C
	 kcRCRz56zOz5L9IUVVQavmfuxm2E+BPn/3n7BLb5KGb0RTt7iYm1e7LFDpaBU1KRe2
	 NGw9YsTpx7vZ1X5icx+SvyF3upYrSCBbvNzd0gCgHlUzfOIkHG7140RofuvAFMdGP0
	 cKSVqf/8z6ejvXJgpXW7AyE5XmKnbP3Y6BusiAp3X1SBEGzoG8iAMs8ozrP9+kVO2X
	 w6Ba3nV1cCEjg==
Message-ID: <sashiko-outbox-284800@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/6] perf dso: Read a missing build-id before looking
 for debug info
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dhruva Gole" <goledhruva@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <34029c19-7ea7-4aee-ba35-5f66b2f801c2@gmail.com>
References: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
 <34029c19-7ea7-4aee-ba35-5f66b2f801c2@gmail.com>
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
Date: Tue, 22 Dec 2026 18:19:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf dso: __dso__read_build_id() enters mountns and chroot on
  symfs path
- [Medium] perf dso: __dso__read_build_id() mutates build_id without
  dsos->lock
- [Low] perf dso: dso__find_dbginfo_type() reads build-id for
  pseudo-DSOs
--

commit 41723819af7285e581cdf65cdf180e887d24e647
Author: Dhruva Gole <goledhruva@gmail.com>

perf dso: Read a missing build-id before looking for debug info

This commit moves dso__read_build_id() from builtin-inject.c into
util/dso.c with a symfs prefix, adds an unlocked __dso__read_build_id()
helper, and calls it from dso__find_dbginfo_type() before searching for
debug info.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 6ee3d88f58949..98415b1d3336d 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -2218,6 +2218,45 @@ void dso__set_symsrc_filename(struct dso *dso, cha=
r *val)
>  	dso__set_a2l_fails(dso, 0);
>  }
> =20
> +/* Caller must hold dso__lock(dso) if the DSO is shared. */
> +int __dso__read_build_id(struct dso *dso)
> +{
> +	struct nscookie nsc;
> +	struct build_id bid =3D { .size =3D 0, };
> +	char name[PATH_MAX];
> +
> +	if (dso__has_build_id(dso))
> +		return 0;
> +
> +	__symbol__join_symfs(name, sizeof(name), dso__long_name(dso));
> +	nsinfo__mountns_enter(dso__nsinfo(dso), &nsc);
> +	if (filename__read_build_id(name, &bid) > 0) {
> +		dso__set_build_id(dso, &bid);
> +	} else if (dso__nsinfo(dso)) {
> +		char *new_name =3D dso__filename_with_chroot(dso, name);
> +
> +		if (new_name && filename__read_build_id(new_name, &bid) > 0)
> +			dso__set_build_id(dso, &bid);
> +		free(new_name);
> +	}
> +	nsinfo__mountns_exit(&nsc);

[Severity: Medium]
Should __dso__read_build_id() skip nsinfo__mountns_enter() and
dso__filename_with_chroot() when symbol_conf.symfs is set?

When analyzing events with --symfs and the recorded PID belongs to a live
process in another mount namespace, entering that namespace makes the host
--symfs path inaccessible (or lets a process in that namespace supply a
spoofed binary at the same path).  On failure, dso__filename_with_chroot()
prepends /proc/<pid>/root onto the already symfs-prefixed name, producing a
double-rooted path that also fails.

As a result, dso__has_build_id() stays false, dso__find_dbginfo_type() skips
the build-id debuginfo paths, and dso__set_debuginfo_searched() caches that
miss permanently.

[ ... ]

> @@ -2243,6 +2282,9 @@ void dso__find_dbginfo_type(struct dso *dso)
>  		return;
>  	dso__set_debuginfo_searched(dso);
> =20
> +	/* Without a build-id, the one-time search skips build-id paths. */
> +	__dso__read_build_id(dso);

[Severity: Medium]
Can calling __dso__read_build_id() here race on dso->id.build_id with
concurrent dsos lookups in multithreaded perf top?

dso->id.build_id is part of the sort and lookup key for struct dsos, which
is protected by dsos->lock.  When __dso__improve_id() updates it, it holds
dsos->lock for write and clears dsos->sorted.  In perf top,
display_thread_tui calls dso__debuginfo(dso) holding only dso__lock(dso)
while process_thread runs dsos__findnew_id():

display_thread_tui                    process_thread
------------------                    --------------
dso__debuginfo(dso)
  mutex_lock(dso__lock(dso))
  debuginfo__new(dso)
    dso__find_dbginfo_type(dso)
      __dso__read_build_id(dso)
                                      dsos__findnew_id()
                                        down_write(&dsos->lock)
                                        __dsos__find_by_longname_id()
                                          qsort() / bsearch()
                                            __dso_id__cmp()
        dso__set_build_id(dso, &bid)          reads dso->id.build_id <-- ra=
ce

This causes a data race on dso->id.build_id and leaves dsos->sorted stale
when multiple DSOs share the same long_name, which can cause missed lookups
or out-of-order insertion.  Note that dsos->lock cannot simply be taken
inside dso__lock(dso), since dsos__for_each_dso() callers acquire dsos->lock
first.

[Severity: Low]
Can calling __dso__read_build_id() unconditionally here read a build-id from
the current working directory for pseudo-DSOs?

Callers such as hist_entry__get_data_type() invoke dso__debuginfo() on any
mapped DSO, including [kernel.kallsyms] and [vdso].  When symbol_conf.symfs
is empty, __symbol__join_symfs() leaves those synthetic names as relative
paths, so if a matching ELF file exists in the current working directory,
__dso__read_build_id() sets dso->id.build_id from it and redirects
subsequent build-id debuginfo lookups.

Skipping non-object or non-absolute DSO names here, as dso__load() and
builtin-inject.c do, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/0c816fbe-c29a-4874-=
a097-a1bb242e4836@gmail.com?part=3D2
