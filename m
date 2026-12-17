Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478959;
	b=HZiiF9w1qCGGgD9K8bdBj3IYyurx2fvN6KbyzumwkKiKHPa30oZPfgFwysXPWLOZcErB
	 iL+gRyPfClilY0415A4xq1zmaAQOzO80zlTpNoGpgAAv92s4WvFIAHTkyPDpLlktuNpkB
	 utnfB7ULEFtwSmhWTjV3VjnDLyMVBWZAihAiK4BjIk6uMaAup3Lrv3QzYJVSJIh+ZZPMj
	 amsgeOJRVacE06ww8hdd03R+HFyiXU+L6Ghnd4sa3PalrX6tTFICoK7lbtlcxoyXOtua6
	 3V88vtfGs8hEtevb3DPGequd1w3PlyJN99T4R5rtBWMLQ2Ca3sIXBbLnx+fct2AG4tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iTZ2wF0ovdjiH0pqizhFt7S4tq9RMEODFVQU7o5d4q8=;
	b=bAwl43IMINwtgDeOPj04UBw+OCSWlFaMck8dtICXsNTEBpYCHgM8UI609wICyNWOv3Py
	 5RldLd0mt0nzXJKQm4inwPuNJX/3M8wLz73HHubiXz+rN2v331y3Sc+nGMwuIdkXsSnUI
	 V0LknNkFwpG+at9lKyhosErCaVm9WxZ867Mdylm3H7gQolJxeRQ8lAx2BL8zosVliXtAc
	 mgH5gu4SrqMJdntfqvqbHeH6fLyTrpphabaVWyJ1rZcu5S0xnoHRtMP7TfRhGO/lLh8SM
	 4jVFVNfoA6Z5PYpAcHl4ZAr0qhdReHuyF9KFLD3Ll+Fi9FaB0MELdprt1HzNKRoJf6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YuGwlR88;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F3E606A320
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F3E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YuGwlR88
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55df91cf1e0so200291cf.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 19:42:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478957; cv=none;
        d=google.com; s=arc-20260327;
        b=BfVXifM+ScceriCx2dHqA3NXE4VOXPmlEo+rQE8JiyMbBDS2qkXQq7dIz5fdsUhSnL
         H59RiHW+IfcLFxRQSv8m5cMOzV3lopu9ZlLLehwNaFMNsQhraa3nRBvYxmiRU2QFQjWL
         K3Gqjo5JnSBH1x1ERzJ27MrqnxhJimyZRK9h3hroCgtCYBEy/WwGBlmI0C4T82iV4lWs
         cANDKSb5K9EwOkRiIz2+nOjmpRvZ82j+C4dez23dZ+dvhbJxdHtCnraNNlgJGpXO3g08
         ir0TULTJZUKec5gJ+t0GxMl3Dgi6SjXfw26B1QGTgZswqoA23q4RcoE8u51LAvVipTsA
         3EfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iTZ2wF0ovdjiH0pqizhFt7S4tq9RMEODFVQU7o5d4q8=;
        fh=h9R+BQ32RQEK3BfwO2G38hC2qbpp8v8qm/pnvYjonpc=;
        b=Z+hbCn2TCxFp+iBA9l2B5GiRRKL139c29cqECrH9e2G4s41P7OO7QEDAK4b58jW0Jf
         0JOlKWnRJ+WjVmZzyNRMxp/6FSOHF2HUgDZZvr+r1pe0o49x9iHAV0NGjQCQCg7kZNE2
         twSk/fc+8bebLNANzbdt+zs52xM6XNFANeFd9uwDrAUXhrxJrVCSDXCbo3/i9z/FKJL7
         GAYND8yWuPQHe8JjQKBnE1uN4W1JP5IK0S1TrLFNL+T8KjS9EI0oFOX/gv/KoaOJJT5z
         Z8cZcG84GOcl/QPp6UG6G1/uea6iBtMdowxFmP/COvNfR7IexxXJYE6kkA30AT7hsI2b
         IgmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478957; x=1798083757; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iTZ2wF0ovdjiH0pqizhFt7S4tq9RMEODFVQU7o5d4q8=;
        b=YuGwlR88yDjVm7AakB6VRR/nzLfyJhOTYNtfMYQF+X04C7M57KzvBEwLZD+21nQU3+
         8Syz723H43lR+vYeApJk2VbbRLkm9JFhPb9JUD24dVeEWdNgebY2PAp0GemTdYah+OMR
         jkwUSplcvNO2rQoYWEG4/+T/N9Z9bY0wU0PsmjyGRE17+CKbCcrhwUOPY49ZtE7lgLT1
         Ri4PaL/+Pa8Xeiv0rOW849wm6oJM3dRNSYgx4PuneX3IqlJxZo2uHlOLl05bsGp6ChYT
         RMV5tRwGyxBF6TO/vzxvYD7+v8o+kWJfnaI6xT/wLeQB6oOT+Yg/3Qq5kJk3CeeDghaK
         RI9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478957; x=1798083757;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iTZ2wF0ovdjiH0pqizhFt7S4tq9RMEODFVQU7o5d4q8=;
        b=ySfJ6qWsyFSaupVl1f9D32kSNQx99P9eFdIzhST0dSvaJIO27SwBlnyUoRKQT9NalD
         Gt/0vnSNTi1UlFjIgJvSsnbuBbc+5B1Gl11JKwccWyhiqfdpiT7KMWeo95o3YZ6Nw3yB
         jJUUgq4wOmcPq2hoc5eHk6NzlrKX0qlFuhOOAcpzOBQgSWAp9y6kkRkp8+xCLFOxK364
         SOzCeST8FKmXejvZL9WgIpRK/B9aPIjUghu6iuAR7ZZsInl6oNkiwHVDPPBhRBMFJg05
         rL24r7zlLxl99f+H2KOBJ3Y7Rjc2rgZe2LlPZpXdPEirpOwp34SMQuC4lCOtPyyoUpgC
         4pgw==
X-Forwarded-Encrypted: i=1; AL+hErFR5v9iveu3REl/PhTqcQVPR0QGNA8vp+Ao4UlsIsNlpyeFX7ZU9IyBFXGzQX5apu0kcLQVPqQj6OakN2vCl7vZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEb7LUlkEmajNu5rnBJ+lwaVVQlbItchprRj+rnumZ31spoAREn
	+w3uowMIhjT04lGM9YpjDhJkQzHY90aZJ/YtZOvjc1UEuHWiJMJ/tZS60/fQ2nTbwTpg8c/DrZz
	lGFJC2tb4X19eK8LucZjcx0f0tB5x8lWZZG9w7UDM
X-Gm-Gg: AZFdTZfsFfs06k/tb7Al//Y1jrZDEElDEB/izNSj/zy/1jeFd0NE/z7C6N+rMD7TeQK
	xwmBF/3xi5XSYVCO5O2sj8Em6xqNlV6rnDVXOJWl2FWKeHA7UqKe7bscyF5wnTmG8KCpuUvn0Kb
	GsVSLdYq94nvCZYNrDOlMvdtEvjleIUm8XMEifQ8MVttzSZrPCfRs+4mxDFNRMi9/ro3inlxACy
	Z0hfo5DW3EZyW+SG2Xu+aZniJzy6BEL+8oDCjDF1RxGUMpqyUy9qSg62hX3uKpJ7kEp7RxXCa32
	0SckukagWNxv6YDN3ovSIE3k8Nu/tRvauMYIJ2OtT0wExmnMTqUwEIp3eKHn+bdi73RD4j1ARBr
	PBsv2ZW0o2EZMnLyC8DPwt3i97MyodKtBQGvoWP5mrn4ih1e4hKrHjoIio6jSXtE7flHZYqdCME
	p+kgs=
X-Received: by 2002:a05:622a:244a:b0:55e:ac38:d3c with SMTP id
 d75a77b69052e-5604af06fb6mr5713111cf.29.1797478956693; Wed, 16 Dec 2026
 19:42:36 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-2-namhyung@kernel.org>
In-Reply-To: <20261216210357.1287996-2-namhyung@kernel.org>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 19:42:25 -0800
X-Gm-Features: Aa3M54oNXX4t-zlY1cM2HXyZlrOFsvEU2cHkjmL2sdgX9qm6UU-BeSIOT8W8cfg
Message-ID: <CAP-5=fUeEKw2mHQ8zw6sW29HVsfw0qYy5YVUjVPO6kmcbevC1A@mail.gmail.com>
Subject: Re: [PATCH v7 01/29] perf dso: Add lockless fast path in dso__find_binary_type()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org, 
	Alireza Haghdoost <haghdoost@uber.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> dso__find_binary_type() unconditionally acquires dso__data_open_lock and
> dso__lock(dso) before checking whether dso__bintype_searched(dso) is
> already set.  It also marks bintype_searched before the search loop and
> updates dso->binary_type in place during each candidate check, which
> along with sharing the non-atomic bitfield word prevents a lockless
> check from being race-free.

Since a dso can later have many binary types it seems strange to have
an interface that returns a single binary type. Perhaps the API should
be more like this:
```
for_each_binary_type(dso) {
 ...
}
```

> Move binary_type (as u8) and bintype_searched out of the bitfield block
> in struct dso, defer setting them until the binary type search
> completes, and use acquire/release ordering on bintype_searched with
> relaxed atomic accesses on binary_type so dso__find_binary_type() can
> return locklessly without racing with post-search dso__load() writes.
> Also pass is_kallsyms=3Dfalse to __dso__build_id_filename() for build-id
> cache lookups so deferring binary_type does not fall back to kallsyms
> for unloaded kernel DSOs, and guard the EMFILE fallback so it does not
> clobber a concurrently set binary_type.
>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> ---
>  tools/perf/util/dso.c | 36 ++++++++++++++++++++++--------------
>  tools/perf/util/dso.h | 12 ++++++------
>  2 files changed, 28 insertions(+), 20 deletions(-)
>
> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 56fac827e0d4753d..9ac93fe3ab4e1c34 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -165,12 +165,14 @@ int dso__read_binary_type_filename(const struct dso=
 *dso,
>                 break;
>         }
>         case DSO_BINARY_TYPE__BUILD_ID_CACHE:
> -               if (dso__build_id_filename(dso, filename, size, false) =
=3D=3D NULL)
> +               if (__dso__build_id_filename(dso, filename, size, false,
> +                                            /*is_kallsyms=3D*/false) =3D=
=3D NULL)
>                         ret =3D -1;
>                 break;
>
>         case DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO:
> -               if (dso__build_id_filename(dso, filename, size, true) =3D=
=3D NULL)
> +               if (__dso__build_id_filename(dso, filename, size, true,
> +                                            /*is_kallsyms=3D*/false) =3D=
=3D NULL)
>                         ret =3D -1;
>                 break;
>
> @@ -857,6 +859,7 @@ static int dso__find_binary_type_locked(struct dso *d=
so)
>                 dso__symtab_type(dso),
>                 DSO_BINARY_TYPE__NOT_FOUND,
>         };
> +       enum dso_binary_type type;
>         int i =3D 0;
>         char *path;
>         bool found =3D false;
> @@ -865,9 +868,9 @@ static int dso__find_binary_type_locked(struct dso *d=
so)
>
>         if (dso__bintype_searched(dso))
>                 return dso__binary_type(dso);
> -       dso__set_bintype_searched(dso);
>
> -       switch (dso__binary_type(dso)) {
> +       type =3D dso__binary_type(dso);
> +       switch (type) {
>         case DSO_BINARY_TYPE__KALLSYMS:
>         case DSO_BINARY_TYPE__GUEST_KALLSYMS:
>         case DSO_BINARY_TYPE__VMLINUX:
> @@ -876,13 +879,13 @@ static int dso__find_binary_type_locked(struct dso =
*dso)
>         case DSO_BINARY_TYPE__GUEST_KCORE:
>                 /* Nothing to do with kernel images */
>                 WARN_ON(!dso__kernel(dso));
> -               return dso__binary_type(dso);
> +               goto out;
>         case DSO_BINARY_TYPE__BPF_PROG_INFO:
>         case DSO_BINARY_TYPE__BPF_IMAGE:
>         case DSO_BINARY_TYPE__OOL:
>         case DSO_BINARY_TYPE__JAVA_JIT:
>                 /* Same for the special DSOs */
> -               return dso__binary_type(dso);
> +               goto out;
>         case DSO_BINARY_TYPE__GUEST_KMODULE:
>         case DSO_BINARY_TYPE__GUEST_KMODULE_COMP:
>         case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE:
> @@ -908,10 +911,9 @@ static int dso__find_binary_type_locked(struct dso *=
dso)
>
>         do {
>                 struct nscookie nsc;
> -               enum dso_binary_type type =3D binary_type_data[i++];
>                 bool nsenter =3D false;
>
> -               dso__set_binary_type(dso, type);
> +               type =3D binary_type_data[i++];
>
>                 errno =3D 0;
>                 path =3D __dso__get_filename(dso, "", &decomp, type, &nsc=
, &nsenter);
> @@ -930,18 +932,19 @@ static int dso__find_binary_type_locked(struct dso =
*dso)
>                         nsinfo__mountns_exit(&nsc);
>
>                 if (found)
> -                       return type;
> +                       break;
>                 else if (saved_errno =3D=3D EMFILE)
>                         goto open_err;
>
> -       } while (dso__binary_type(dso) !=3D DSO_BINARY_TYPE__NOT_FOUND);
> +       } while (type !=3D DSO_BINARY_TYPE__NOT_FOUND);
>
> -       return dso__binary_type(dso);
> +       dso__set_binary_type(dso, type);
> +out:
> +       dso__set_bintype_searched(dso);
> +       return type;
>
>  open_err:
>         /* Too many open files.  Allow retry after closing one. */
> -       RC_CHK_ACCESS(dso)->bintype_searched =3D 0;
> -       dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
>         return -1;
>  }
>
> @@ -966,8 +969,10 @@ static int __dso__find_binary_type(struct dso *dso)
>
>         if (ret =3D=3D -1) {
>                 mutex_lock(dso__lock(dso));
> +               if (!dso__bintype_searched(dso) &&
> +                   dso__binary_type(dso) =3D=3D DSO_BINARY_TYPE__NOT_FOU=
ND)
> +                       dso__set_bintype_searched(dso);
>                 ret =3D dso__binary_type(dso);
> -               dso__set_bintype_searched(dso);
>                 mutex_unlock(dso__lock(dso));
>         }
>
> @@ -979,6 +984,9 @@ enum dso_binary_type dso__find_binary_type(struct dso=
 *dso)
>  {
>         int ret;
>
> +       if (dso__bintype_searched(dso))
> +               return dso__binary_type(dso);
> +
>         mutex_lock(&dso__data_open_lock);
>         ret =3D __dso__find_binary_type(dso);
>         mutex_unlock(&dso__data_open_lock);
> diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> index 75483598e093fb1b..1423a7348ae79993 100644
> --- a/tools/perf/util/dso.h
> +++ b/tools/perf/util/dso.h
> @@ -369,7 +369,6 @@ DECLARE_RC_STRUCT(dso) {
>          * the binary or the debug file.  Let's separate them.
>          */
>         enum dso_binary_type    symtab_type:8;
> -       enum dso_binary_type    binary_type:8;
>         enum dso_binary_type    dbginfo_type:8;
>         enum dso_space_type     kernel:2;
>         enum dso_swap_type      needs_swap:2;
> @@ -384,8 +383,9 @@ DECLARE_RC_STRUCT(dso) {
>         u8               short_name_allocated:1;
>         u8               long_name_allocated:1;
>         u8               is_64_bit:1;
> -       u8               bintype_searched:1;
>         u8               debuginfo_searched:1;
> +       u8               binary_type;
> +       bool             bintype_searched;
>         bool             loaded;
>         /* Under the DSO lock. */
>         enum dso_lazy_names lazy_names;
> @@ -979,22 +979,22 @@ enum dso_binary_type dso__find_binary_type(struct d=
so *dso);
>
>  static inline enum dso_binary_type dso__binary_type(const struct dso *ds=
o)
>  {
> -       return RC_CHK_ACCESS(dso)->binary_type;
> +       return __atomic_load_n(&RC_CHK_ACCESS(dso)->binary_type, __ATOMIC=
_RELAXED);

nit: Try to avoid compiler atomics and use stdatomic.h.

Thanks,
Ian

>  }
>
>  static inline void dso__set_binary_type(struct dso *dso, enum dso_binary=
_type bt)
>  {
> -       RC_CHK_ACCESS(dso)->binary_type =3D bt;
> +       __atomic_store_n(&RC_CHK_ACCESS(dso)->binary_type, (u8)bt, __ATOM=
IC_RELAXED);
>  }
>
>  static inline bool dso__bintype_searched(const struct dso *dso)
>  {
> -       return RC_CHK_ACCESS(dso)->bintype_searched;
> +       return __atomic_load_n(&RC_CHK_ACCESS(dso)->bintype_searched, __A=
TOMIC_ACQUIRE);
>  }
>
>  static inline void dso__set_bintype_searched(struct dso *dso)
>  {
> -       RC_CHK_ACCESS(dso)->bintype_searched =3D 1;
> +       __atomic_store_n(&RC_CHK_ACCESS(dso)->bintype_searched, true, __A=
TOMIC_RELEASE);
>  }
>
>  static inline bool dso__is_vmlinux(const struct dso *dso)
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
