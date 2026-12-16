Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797408602;
	b=DkvCk0FB6UUmD/0NGndLPzc5D6mXT6zpefiXT/pokgcbWHD3qil3Eb0J7L/rYARWSuqr
	 SR5fekPZ9MCD/k5DLspgoRQeF+lUOHVO2ITd5wKnqR30MjFOVYGe5yGIkX5HcQd+fKlPX
	 VVoFDVNCrxqa3pJmiaPV0H5wHg+D5LFWRioCyqxs3iJdHWkr5zQzAc2bzSnxLubPgZ8Wn
	 jiF8agiUfR9yS/a3VXXyOyke7bwFHM5sldEum9ZnIwxEyWMZUvj/0b5B0hfLD3h08a+jb
	 aTVwK0jU0tbqhDay7HHchsPFe7BkJaH1+eUE3Z6qBS6qGSl6QpXZHehmGvfmIX9qjLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zgN4TLb6cLash2dlZJKFctd2qsMoH5/UkvHh1bzRoRs=;
	b=PPylbESkCv+CFzYbmkj8oulfYMogU8q13vBDao5v5QzYLzhOGE3cJpcBNO/xa4t3f5v/
	 DYjqIovK2vgbAeHD21CTM9/+MXBYPUopHUnJaf/GteLYQqT+Hx03OwJGbxYU3jCC/o4zV
	 BvpRt/xDt0nLjLu+DzULnVC6FCCklb+IojgxNq9MnotlLzRmo4KWHf9fkexDp/STa0oVX
	 NXkJ68/pC7vY//O9lQw2vZ9SBgqpksS99QL+gwNEX0ksMuyoohs+jXjir91mNh40EuMRK
	 xb9PV6ra2ngwAs2fsNUSv8lKXxX6X/3AiF+Mp98wEm3NzQNHEtAif4O3Tge+zV70eeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UgEWmM1G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE57606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UgEWmM1G
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56020306a65so146341cf.1
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 00:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797408600; cv=none;
        d=google.com; s=arc-20260327;
        b=SkglNmTwOzKsRLndRhgpi0cSpxXYh4w+SQlu1gUcIShddQHhr+Qvr3/aMt8/aK2rIz
         CRBscjyBRSJhnN0kEPhzoTM9307Aj8LqCYEbJFcMMo2WXgT99Ktil578c6hjAzByJKKb
         4DWvPg88VWG4964dIQV4EC5xUSY+nO1C/UeH2QBacfC3MJOL3+WVSTZJM5eG056I8ptI
         5BANHA/TELHbhktKRgjpN0BeOG4tLn8ZoDFVNAj3uaDG4jO5t9a8q0XW5vppbuZfLXie
         yEgejfgKb7xRtt+jVxQJlvieSyGlgPxyVgQzO9UfKjsLFZUYaSyH9p1zm7lc4XNauTRW
         3B9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zgN4TLb6cLash2dlZJKFctd2qsMoH5/UkvHh1bzRoRs=;
        fh=U3BQPTBhl/wJ4NsO8xsWOqOD+WlcwnTXVDQ3GMvMn3c=;
        b=XFQyHW++R/MzI/v3SvmE70F6cm8J9FazyzVmB4RHQUgFpKIO7ZRLeueY3DRNeBBmjL
         +xhCXAzJCroB/lr8nxqz4CTtGP0gkUbmfW/2xcNr3V3eBAM6fwdY0q1vq9EBbZ5S9srZ
         0X9EZiihfmm/5+v1mBGw1Owy2KhejLroo61z7pQlr6J8s4E8Oa6SRVI+kMe3gE0MMHhv
         uG4IhMPsuj0M2xWG8wItRiPcXDy23wslwCmpV1t111ZbvLKiXTrcURHoHkdDuYvvX4cZ
         SYtPGr3KcgbEd+qnQk8QKyUgXMzXdm/o/Ck+cOuXDsXji2tS6hZPW7DrE0yUCQgrxGo/
         NgpA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797408600; x=1798013400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zgN4TLb6cLash2dlZJKFctd2qsMoH5/UkvHh1bzRoRs=;
        b=UgEWmM1GjPwn3DUCfEhtYx1YauahZ01K6qfm2ukpZuCkFdnBO/k3dlvt9SsUbnXh82
         1bYopk4kc0IKgJJ5r3JFynVhWEiAiJvgyBYUAfU7mZqXOqpHvQIv6GfLX1WV0mBcPUxV
         wIxi9qAUGlqWSUFCqQ/4rm7tuRt9zntm+EqrA5OVNX0mtXkQiEdoVdUdZIJZxnVmu/u3
         r44RlsfZnChPLX4dod4l2TwBlRworLWfmmo6BO/aaoF2sgPE0AIA9iIM4Y/zbe33J5br
         WW06glJekTVXOb0ojuwV/5lDf4nVtu/QKXX0BdXKX3Lj6T7f++O4t7gUInbZFy2b0ftv
         puug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408600; x=1798013400;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zgN4TLb6cLash2dlZJKFctd2qsMoH5/UkvHh1bzRoRs=;
        b=C41M5buHlSTYjJN/dAuidkxyX9tJBRWb5/m3sRGnMM48BhBSAGapJ3I6cCqi2NieLb
         iuFcOm1BBjZXbRpYCRpUxffwvQ4jPNl3AoI9e0+QuIcTMyZdg31+wy3kGQ+xEx5VmL71
         wloEzh+xB56K3s6Ww3E5VJ8Hif84dG9gBz7CUdEa8/9L3D3spbzFSpT62pVGiCPFbPji
         swuRMFCInCllH7iD6rfspde06GCOeL1eWCmnZyH9ikntUhhJ3B0Q0vVa3ABtrhGK6g21
         zrk6HsPrKDj7o6jwOlvn+L6l8aEN0xj3L5DoU1+IPcio7zBBJR/agPjA5eXpF0Zq2g4P
         qLDQ==
X-Forwarded-Encrypted: i=1; AL+hErGodvWZ10nVD7gAYVIe7LHePtz4d+RjxpRWR/lSW2NwllIctY2qK6WkGaD/iORQGtbkua5aWYvLZBMM/J9YrRSM@vger.kernel.org
X-Gm-Message-State: AB4q+uFDqZ136sYEuOALGyerw0rK+rkumKJXWRuacsEwJm7NaGZ1t8oz
	vHEMWa0hudMt1xk1znG7K58OU6iik8cuB1ppVciJ5JYGYAbHMio0BjasVe5S5YqcflWqPh4XWkG
	5jBuKo4/l+SaUwLgR3p4q8Q0wxqpVHIfuLJG4CXVMJ+UjZpfzg9Wgpkkb
X-Gm-Gg: AZFdTZexHv9jV8XiYRPT46sbmyxPgUoXRWJZqft0RiZbHYjdadotrKcJZDEb7144Jjx
	Ma7mwVDPTj4ul9LKAJRMDs8fXgN1dJFnXzRtY83lF7xsnbHB9BPOlGYKeMsx2TCYnhJaeEvqZe3
	ai0cHJFJelgoU3oiyX72oB1YeXX1AGZpSJVZd4xaO1ixvryUksVZKNNCKIXj+Alvih8Uwh45XvR
	1l3iQjM2Bks1mec6KFJuucvI2lj8ZLR/6mcG4gNcy4OZG1A5shMdfNNnyUY3M6OFyk15cbMnPsB
	pDE9NlDI8166vAAEDALPR+KtFgLc/gbuK3Vg2WnkL8o/wM9Yr/TeNcj33U2coVEslz1T/gdEtyO
	5mVXZaB11F5DSovU1+C5DVBryDnUk+i5KYoiodC/IhkMaYvZ1FmOcGBa/mUF13hCcWweIlUPrbO
	ZB4N4o
X-Received: by 2002:a05:622a:6d02:20b0:560:2907:1a80 with SMTP id
 d75a77b69052e-5603d7d74d2mr8834761cf.8.1797408600077; Wed, 16 Dec 2026
 00:10:00 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216055313.281856-1-irogers@google.com> <20261216055313.281856-12-irogers@google.com>
 <sashiko-outbox-272356@kernel.org> <ayJGEuN2NDvVMWUO@google.com>
In-Reply-To: <ayJGEuN2NDvVMWUO@google.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 00:09:48 -0800
X-Gm-Features: Aa3M54rzEhhoxfGOMZK8rUT4EIHuNRjlrKzNbmgB0E6XvwMVi6bc0ugBfgEMA3E
Message-ID: <CAP-5=fWXy4Xi-GmFQJ03-jiDhrJcFrriQetwLXFFNfw8cdLc1Q@mail.gmail.com>
Subject: Re: [PATCH v14 11/24] perf config: Add core.lazy-load-symbols config
 and CLI options
To: Namhyung Kim <namhyung@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, linux-perf-users@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:04=E2=80=AFAM Namhyung Kim <namhyung@kernel.org>=
 wrote:
>
> On Wed, Dec 16, 2026 at 07:10:16AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] perf bench: unreachable lazy_load_symbols restore in
> >   bench_symbols()
> > --
> >
> > commit 36965c61691284292f8b7443b8370ed60c64e835
> > Author: Ian Rogers <irogers@google.com>
> >
> > perf config: Add core.lazy-load-symbols config and CLI options
> >
> > This commit adds the core.lazy-load-symbols configuration option and ex=
poses
> > --[no-]lazy-load-symbols on several perf subcommands and the internals/=
symbols
> > benchmark.
> >
> > > diff --git a/tools/perf/bench/symbols.c b/tools/perf/bench/symbols.c
> > > index c5043fc081982..0dcdd09762117 100644
> > > --- a/tools/perf/bench/symbols.c
> > > +++ b/tools/perf/bench/symbols.c
> >
> > [ ... ]
> >
> > > @@ -238,17 +240,21 @@ int bench_symbols(int argc, const char **argv)
> > >     char exe_buf[PATH_MAX];
> > >     const char *path;
> > >     bool orig_demangle;
> > > +   bool orig_lazy =3D symbol_conf.lazy_load_symbols;
> > >     bool skipped =3D false;
> > >     int err;
> > >
> > >     argc =3D parse_options(argc, argv, options, bench_usage, 0);
> > >     if (argc) {
> > >             usage_with_options(bench_usage, options);
> > > +           symbol_conf.lazy_load_symbols =3D orig_lazy;
> > >             exit(EXIT_FAILURE);
> > >     }
> >
> > [Severity: Low]
> > Is the restore of symbol_conf.lazy_load_symbols after usage_with_option=
s()
> > unreachable?  usage_with_options() is declared __noreturn in
> > tools/lib/subcmd/parse-options.h and terminates the process directly, s=
o
> > this assignment can never execute.
>
> Ok, I can delete it while processing the series.
>
> Ian, I think it's ready up to this patch and the later would conflict
> with my changes.  I plan to merge 1-11 first and rebase my series on
> top.  I'll drop the first 4 of the v13 from the tmp branch.

Sgtm. I can rebase the shrinking changes afterwards.

Thanks,
Ian

> Thanks,
> Namhyung
>
