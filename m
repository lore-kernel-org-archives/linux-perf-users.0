Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480870;
	b=fO+aT8FvFPcW4JUPg2+zF+PsH8n8Y4LVFGWjtMrjM0x0WxA8LiOBRxzbpRM3gehU4WVH
	 VPNSIksAQqqJvGg2s2UhZxqYJI6/WhrpJbeEZoybDnBDrrKtPAKsVmt23zWmlqC94Nr0u
	 R0qf9les3wYS94cwDwqCusO+NuRw0uuX212Ijpu8PY0aDqDBCNc6kBOlJFvR9nE26VSyy
	 5Y5IxYSqHhHvxrNc2vX2zEYQ+elGk/xn2f/gez+2nSHxIAkAvhzaF3x/vhsRifUVF5Iap
	 lLQ0wTFjclAPQqWN3euFvystG/EJ+GNZ4ScrFu6a2wo67yBYYqjlksmDzLE4OHvnpwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480870;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=WQzD65CXlFwP8fl6bMc7mRN214tV08eGqnh+qhptgVI=;
	b=HO1IG7mL20Wu89heRlpfQIdwGkgA94w5sM1EgvPAWvvAAXMbvb6GqILFfsd4HAgS178O
	 zreRq9MgOBXpQTsWh7rPjFYnJKDei5hkEU0r18p7f+Zjk9u4+1Qn32yA0m29MOji8S5l1
	 Wd+az5F91Oj0lEMfIMCNHfVd92RCCCPjdu9UCxBdvpkrC6xt5eqEDTyIaBa5wfI87CY45
	 hGJnlw3QetRJ9OkBthIVxKGh/K3AYAQcSSsJO2i2Vpht1+eK8ChMc0Jqzeo3mCAMl0jgi
	 WTwFLL8r0V+bJH6r33dH7LK7Tq5Zfuzar38VWdnF6E6Jy0DwNvwKiLfh/TCqbtSofCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeSBiSCl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9067E606A31D;
	Thu, 17 Dec 2026 04:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeSBiSCl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82071F00936;
	Thu, 17 Dec 2026 04:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480870;
	bh=WQzD65CXlFwP8fl6bMc7mRN214tV08eGqnh+qhptgVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XeSBiSClobA8TL1dvxONfVR/Q1xU9uhIAgcvYzB4HGbWerSVUkbruqOKHHI4LHH2s
	 6mAJYVyrVrSfbri0t8TsKsjt/+LD9zSXTjG55Ku8iXuN9yOpJ7y1qkkiDpECQF9LZc
	 bq/1a5W4Ev0uCcVA34+b27n4cCm8kGJIPnMR05VX8Pg58oxwC1u8WujnN7sSjSolzL
	 0ZN9nILyHfEoUiAUm4rHV/H/AmRLIcJapzyBrZB6Cr7Ak0cqwrXZVAbnRohWfq8oq/
	 eNq/tyfoi6Hx3SKUYKk7nMXXJVffjZpi7JyeX7MUgHjsWENJNZiNMTmoQng+aNRlpZ
	 R1g9pEO/2Nweg==
Date: Wed, 16 Dec 2026 20:14:28 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: Re: [PATCH v7 01/29] perf dso: Add lockless fast path in
 dso__find_binary_type()
Message-ID: <ayNhpKjem_g7M1zA@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-2-namhyung@kernel.org>
 <CAP-5=fUeEKw2mHQ8zw6sW29HVsfw0qYy5YVUjVPO6kmcbevC1A@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAP-5=fUeEKw2mHQ8zw6sW29HVsfw0qYy5YVUjVPO6kmcbevC1A@mail.gmail.com>

Hi Ian,

Thanks a lot for your detailed review!

On Wed, Dec 16, 2026 at 07:42:25PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > dso__find_binary_type() unconditionally acquires dso__data_open_lock and
> > dso__lock(dso) before checking whether dso__bintype_searched(dso) is
> > already set.  It also marks bintype_searched before the search loop and
> > updates dso->binary_type in place during each candidate check, which
> > along with sharing the non-atomic bitfield word prevents a lockless
> > check from being race-free.
> 
> Since a dso can later have many binary types it seems strange to have
> an interface that returns a single binary type. Perhaps the API should
> be more like this:
> ```
> for_each_binary_type(dso) {
>  ...
> }
> ```

No, I think the naming is confusing.  We have enum dso_binary_type to
represent what/where the file is.  Probably we need to rename it to
dso_file_type or something.

And there are 3 types for a DSO:
 * binary: for raw binary contents (instructions or data)
 * symtab: for symbol table
 * debuginfo: for annotate, srcline or unwind

They can be all the same or different.

And we have 3 different accessors for them like:
 * dso__binary_type()
 * dso__symtab_type()
 * dso__dbginfo_type()

So dso__find_binary_type() and bintype_searched are specific to the
binary type.. but yeah, it's confusing.

Thanks,
Namhyung

> 
> > Move binary_type (as u8) and bintype_searched out of the bitfield block
> > in struct dso, defer setting them until the binary type search
> > completes, and use acquire/release ordering on bintype_searched with
> > relaxed atomic accesses on binary_type so dso__find_binary_type() can
> > return locklessly without racing with post-search dso__load() writes.
> > Also pass is_kallsyms=false to __dso__build_id_filename() for build-id
> > cache lookups so deferring binary_type does not fall back to kallsyms
> > for unloaded kernel DSOs, and guard the EMFILE fallback so it does not
> > clobber a concurrently set binary_type.
> >
> > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > ---
> >  tools/perf/util/dso.c | 36 ++++++++++++++++++++++--------------
> >  tools/perf/util/dso.h | 12 ++++++------
> >  2 files changed, 28 insertions(+), 20 deletions(-)
> >
> > diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> > index 56fac827e0d4753d..9ac93fe3ab4e1c34 100644
> > --- a/tools/perf/util/dso.c
> > +++ b/tools/perf/util/dso.c
> > @@ -165,12 +165,14 @@ int dso__read_binary_type_filename(const struct dso *dso,
> >                 break;
> >         }
> >         case DSO_BINARY_TYPE__BUILD_ID_CACHE:
> > -               if (dso__build_id_filename(dso, filename, size, false) == NULL)
> > +               if (__dso__build_id_filename(dso, filename, size, false,
> > +                                            /*is_kallsyms=*/false) == NULL)
> >                         ret = -1;
> >                 break;
> >
> >         case DSO_BINARY_TYPE__BUILD_ID_CACHE_DEBUGINFO:
> > -               if (dso__build_id_filename(dso, filename, size, true) == NULL)
> > +               if (__dso__build_id_filename(dso, filename, size, true,
> > +                                            /*is_kallsyms=*/false) == NULL)
> >                         ret = -1;
> >                 break;
> >
> > @@ -857,6 +859,7 @@ static int dso__find_binary_type_locked(struct dso *dso)
> >                 dso__symtab_type(dso),
> >                 DSO_BINARY_TYPE__NOT_FOUND,
> >         };
> > +       enum dso_binary_type type;
> >         int i = 0;
> >         char *path;
> >         bool found = false;
> > @@ -865,9 +868,9 @@ static int dso__find_binary_type_locked(struct dso *dso)
> >
> >         if (dso__bintype_searched(dso))
> >                 return dso__binary_type(dso);
> > -       dso__set_bintype_searched(dso);
> >
> > -       switch (dso__binary_type(dso)) {
> > +       type = dso__binary_type(dso);
> > +       switch (type) {
> >         case DSO_BINARY_TYPE__KALLSYMS:
> >         case DSO_BINARY_TYPE__GUEST_KALLSYMS:
> >         case DSO_BINARY_TYPE__VMLINUX:
> > @@ -876,13 +879,13 @@ static int dso__find_binary_type_locked(struct dso *dso)
> >         case DSO_BINARY_TYPE__GUEST_KCORE:
> >                 /* Nothing to do with kernel images */
> >                 WARN_ON(!dso__kernel(dso));
> > -               return dso__binary_type(dso);
> > +               goto out;
> >         case DSO_BINARY_TYPE__BPF_PROG_INFO:
> >         case DSO_BINARY_TYPE__BPF_IMAGE:
> >         case DSO_BINARY_TYPE__OOL:
> >         case DSO_BINARY_TYPE__JAVA_JIT:
> >                 /* Same for the special DSOs */
> > -               return dso__binary_type(dso);
> > +               goto out;
> >         case DSO_BINARY_TYPE__GUEST_KMODULE:
> >         case DSO_BINARY_TYPE__GUEST_KMODULE_COMP:
> >         case DSO_BINARY_TYPE__SYSTEM_PATH_KMODULE:
> > @@ -908,10 +911,9 @@ static int dso__find_binary_type_locked(struct dso *dso)
> >
> >         do {
> >                 struct nscookie nsc;
> > -               enum dso_binary_type type = binary_type_data[i++];
> >                 bool nsenter = false;
> >
> > -               dso__set_binary_type(dso, type);
> > +               type = binary_type_data[i++];
> >
> >                 errno = 0;
> >                 path = __dso__get_filename(dso, "", &decomp, type, &nsc, &nsenter);
> > @@ -930,18 +932,19 @@ static int dso__find_binary_type_locked(struct dso *dso)
> >                         nsinfo__mountns_exit(&nsc);
> >
> >                 if (found)
> > -                       return type;
> > +                       break;
> >                 else if (saved_errno == EMFILE)
> >                         goto open_err;
> >
> > -       } while (dso__binary_type(dso) != DSO_BINARY_TYPE__NOT_FOUND);
> > +       } while (type != DSO_BINARY_TYPE__NOT_FOUND);
> >
> > -       return dso__binary_type(dso);
> > +       dso__set_binary_type(dso, type);
> > +out:
> > +       dso__set_bintype_searched(dso);
> > +       return type;
> >
> >  open_err:
> >         /* Too many open files.  Allow retry after closing one. */
> > -       RC_CHK_ACCESS(dso)->bintype_searched = 0;
> > -       dso__set_binary_type(dso, DSO_BINARY_TYPE__NOT_FOUND);
> >         return -1;
> >  }
> >
> > @@ -966,8 +969,10 @@ static int __dso__find_binary_type(struct dso *dso)
> >
> >         if (ret == -1) {
> >                 mutex_lock(dso__lock(dso));
> > +               if (!dso__bintype_searched(dso) &&
> > +                   dso__binary_type(dso) == DSO_BINARY_TYPE__NOT_FOUND)
> > +                       dso__set_bintype_searched(dso);
> >                 ret = dso__binary_type(dso);
> > -               dso__set_bintype_searched(dso);
> >                 mutex_unlock(dso__lock(dso));
> >         }
> >
> > @@ -979,6 +984,9 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
> >  {
> >         int ret;
> >
> > +       if (dso__bintype_searched(dso))
> > +               return dso__binary_type(dso);
> > +
> >         mutex_lock(&dso__data_open_lock);
> >         ret = __dso__find_binary_type(dso);
> >         mutex_unlock(&dso__data_open_lock);
> > diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> > index 75483598e093fb1b..1423a7348ae79993 100644
> > --- a/tools/perf/util/dso.h
> > +++ b/tools/perf/util/dso.h
> > @@ -369,7 +369,6 @@ DECLARE_RC_STRUCT(dso) {
> >          * the binary or the debug file.  Let's separate them.
> >          */
> >         enum dso_binary_type    symtab_type:8;
> > -       enum dso_binary_type    binary_type:8;
> >         enum dso_binary_type    dbginfo_type:8;
> >         enum dso_space_type     kernel:2;
> >         enum dso_swap_type      needs_swap:2;
> > @@ -384,8 +383,9 @@ DECLARE_RC_STRUCT(dso) {
> >         u8               short_name_allocated:1;
> >         u8               long_name_allocated:1;
> >         u8               is_64_bit:1;
> > -       u8               bintype_searched:1;
> >         u8               debuginfo_searched:1;
> > +       u8               binary_type;
> > +       bool             bintype_searched;
> >         bool             loaded;
> >         /* Under the DSO lock. */
> >         enum dso_lazy_names lazy_names;
> > @@ -979,22 +979,22 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso);
> >
> >  static inline enum dso_binary_type dso__binary_type(const struct dso *dso)
> >  {
> > -       return RC_CHK_ACCESS(dso)->binary_type;
> > +       return __atomic_load_n(&RC_CHK_ACCESS(dso)->binary_type, __ATOMIC_RELAXED);
> 
> nit: Try to avoid compiler atomics and use stdatomic.h.
> 
> Thanks,
> Ian
> 
> >  }
> >
> >  static inline void dso__set_binary_type(struct dso *dso, enum dso_binary_type bt)
> >  {
> > -       RC_CHK_ACCESS(dso)->binary_type = bt;
> > +       __atomic_store_n(&RC_CHK_ACCESS(dso)->binary_type, (u8)bt, __ATOMIC_RELAXED);
> >  }
> >
> >  static inline bool dso__bintype_searched(const struct dso *dso)
> >  {
> > -       return RC_CHK_ACCESS(dso)->bintype_searched;
> > +       return __atomic_load_n(&RC_CHK_ACCESS(dso)->bintype_searched, __ATOMIC_ACQUIRE);
> >  }
> >
> >  static inline void dso__set_bintype_searched(struct dso *dso)
> >  {
> > -       RC_CHK_ACCESS(dso)->bintype_searched = 1;
> > +       __atomic_store_n(&RC_CHK_ACCESS(dso)->bintype_searched, true, __ATOMIC_RELEASE);
> >  }
> >
> >  static inline bool dso__is_vmlinux(const struct dso *dso)
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
