Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877839;
	b=qbJPZtvUjNhtyx3OdBibE1DLaEKXqZ4RfkFjsWJI/j5N9ugStwR7MCRU6CFbM6UlgY6w
	 gb5VeuHMTrjOVVHsMbmSDyHDe2ROcJB2rjkDtpoBT2uPvgtcpIBS9Bt6UA8L4D4ruBUwJ
	 Ppj8mC76AkdWC/GiX2xkUbS0Hhxm+9WEqhBTWj+9l1kz4Epo6WzralQLl6AcJIkgkrmJX
	 v2ELl29qHRbU3DRbrgQ2BupmLNNjlWSqzDzv25mk78JyQGcwsOdYx/SRfajzcqudN1A1u
	 wHqlNpKAKeRzw5a00MWagX2hw77TtI/YWYPQBjuuy9ni3RXqUSjMiCSkiXLm3cfPKhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y7Y8Ltj8QmvYoFte+7mFzEO1noyyI/BlA6bT5xrsoz8=;
	b=lxAqOhQwp827reNQtnJlko/YTVtpVM+g9xrweDAhG0VX8SXP0ittVefUPGILssWPFFT/
	 fDb9F/QnSLLmbsbxBmJ/gdT5I3xj0pz598EyQ6iuhtNrp7skLOEtqKcejIVFqMvB/Ms4j
	 Uzl2Gz2QWX0zZoeLmfVkGOuJQ0TiM1+8dJL1AvO+N29PM4QBMIuagmxKur9c+S79YAC0/
	 jcifPeGy1ayU3IR5pzo3svt3DcLrmimS0Jkh1gj0OTWRbCc/CkpvClOGOEuKPtj/kl1Mh
	 Xev9Vi3ULSsmUfUXqVOp0OYcv4HKOaSQR9roviiQG6ChVAFa4SZmX985Jgml3zJfGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZkreMVZe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029BF606A31A;
	Thu, 10 Dec 2026 04:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZkreMVZe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DD1C1F00936;
	Thu, 10 Dec 2026 04:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796877838;
	bh=y7Y8Ltj8QmvYoFte+7mFzEO1noyyI/BlA6bT5xrsoz8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZkreMVZeIi1pfewuhFp9BEBqz0i8IRBa/prA5xXjhRLc1RIQJP2003J3riIOACxNP
	 HNDlR7ntbRLjDMfNURIRTofh+OY0PYPIndk44zT+4YbsREimYaUt4zz+EwNOwlSS/Q
	 zKMQJB13at00UCf8omEXIYyRK27RG+eVGzQE6t8TFmEIC3/ISz8YVB9RrI4OKnBQ/s
	 puZyCbdw+7uotL+5MzgJWKyEKwKFp8Ow5JpZ6WwBxc6nkjqJFtbfVpY8MxLJT3DBX0
	 j1Npy8vpyYtrRkPZ5Y4rE6MBgBXiy8dUvsjC2G0ZPPfd4KAEUV/lPKmjGo/ypbTdz5
	 uigbiua9OEgtg==
Date: Wed, 9 Dec 2026 20:43:57 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Alireza Haghdoost <haghdoost@uber.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 18/21] perf dso: Add lazy_lock for lazy symbol loading
Message-ID: <axouDeJ_tIFl2fea@google.com>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-19-namhyung@kernel.org>
 <20261208214508.2300690-2-irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208214508.2300690-2-irogers@google.com>

On Tue, Dec 08, 2026 at 01:45:08PM -0800, Ian Rogers wrote:
> On Sun, Dec 6, 2026 at 2:47 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> > index 15c59ed67c1d0cc2..9055a2d564cc13d6 100644
> > --- a/tools/perf/util/dso.h
> > +++ b/tools/perf/util/dso.h
> > @@ -324,6 +324,7 @@ struct auxtrace_cache;
> >
> >  DECLARE_RC_STRUCT(dso) {
> >         struct mutex     lock;
> > +       struct mutex     lazy_lock;
> 
> I'm concerned about the idea and name of a "lazy lock" (dso->lazy_lock /
> dso__lazy_lock()): it sounds like a try-lock or deferred-locking primitive
> with an unusual name, rather than a mutex protecting lazy symbol name
> loading.
> 
> If we do keep a separate lock here, naming it after the data it guards
> (e.g., symbol_names_lock or lazy_names_lock) would be much clearer. It's
> also worth considering whether we can avoid adding another unconditional
> struct mutex (40 bytes on x86_64) to every struct dso (including
> kernel/anon DSOs and runs with lazy loading off) -- for instance by
> keeping it in a lazily-allocated struct when lazy names are actually
> pending, or seeing if the dso__data_open_lock -> dso__lock(dso) dependency
> in __open_dso() can be broken instead.

Fair enough.  I can rename it to lazy_names_lock, but I'll check if I
can do it without introducing the lock first.

> 
> > @@ -1149,9 +1149,9 @@ static struct symbol *dso__resolve_symbol_name(struct dso *dso, struct symbol *s
> >         if (!symbol_conf.lazy_load_symbols)
> >                 return sym;
> >         if (sym && symbol__needs_lazy_name(sym)) {
> > -               mutex_lock(dso__lock(dso));
> > +               mutex_lock(dso__lazy_lock(dso));
> >                 dso__load_symbol_names(dso, &sym, 1);
> > -               mutex_unlock(dso__lock(dso));
> > +               mutex_unlock(dso__lazy_lock(dso));
> >         }
> 
> As Alireza also noted on patch 20/21, dropping dso__lock(dso) around
> dso__load_symbol_names() starts here: dso__load_symbol_names() reads
> dso__symtab_type(dso) without dso__lock(dso), while symtab_type:8 shares
> a 32-bit bitfield unit with mutable fields (binary_type, dbginfo_type,
> has_srcline, hit, annotate_warned, debuginfo_searched) updated under
> dso__lock(dso) in multithreaded perf top. Moving symtab_type out of the
> bitfield into an _Atomic u8 (matching binary_type) resolves this cleanly.

Yep, sounds good.

Thanks,
Namhyung

