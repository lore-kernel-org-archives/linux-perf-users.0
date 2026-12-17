Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482764;
	b=pRtaS4rRD2UtamWXZ3fo7ekx9YJWdX8w6ACUp0xeeuOfdIolR7rzdPFt0xNjUiG6xWEn
	 Nyq5MNtNCwqVcQBvPC0KC8JdZAwOtcPhtlwLaaBeH8zMR5Ozpr0HGA53wVZsCd9KqJc0V
	 kRUKlChEo6zo09l09B0TEWe3gpeQ9KZWWI8qLEcq2FZMDyk8+oQtCmGTCgBDs+7Vh0JHD
	 h7lfH5UREpgevFWWnbsFr7bcAa54UblkLmlBc7DZjgLzfkXarbGz3uDWD12+R0JspRwn8
	 5NU/xzMOBkdJASu8UtDB6NX0YGiWYyOdGfu0k51cMvBqIlKQneEwIIwDh1TT3rT9NOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482764;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=yHtmnnH1QmXmXt/gOU5rvxf60cTvWZLSOMq4+YkzlKQ=;
	b=hfto0KMSdjKNy8FoxUbsn4GnWcm0tq2YXys8Bc+nl2BXMzbBJGoXGMZ9ALORxpP/UZeI
	 hGksNtDDNAxNQLkD1JBWdGxg6/WvHHak1oEcvh+KxPxNzaGsKiJeRfA8wqCcOtQc4au79
	 v3Drrz82uOE95YB4ce50FEknRXMRwbEXjUJ30LX2dezqlksOcnk7LanGx3X5QDOo22Jzp
	 d6ZSf2MHCnEBYm2gtBAyO7wD5xt53DdMe1/qPg9vPpBb1LV1COhC4azQG6MT12wvGE8So
	 CQX6lHuIphg4KBKBuAFWU9DliHW8fkyaLgDDuh56Q6tU1YHA0MzBbjBurxsomrRxaQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWOmW5tE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02176606A31D;
	Thu, 17 Dec 2026 04:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWOmW5tE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37DDB1F00936;
	Thu, 17 Dec 2026 04:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482763;
	bh=yHtmnnH1QmXmXt/gOU5rvxf60cTvWZLSOMq4+YkzlKQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AWOmW5tEVZ/d1xdjno29nzn03PzGfTZPftPX2cy7L3vMco9NFAjlMBYMKXu8nw5Ji
	 J98sA93EZWReQV85yXpk7LnVZXwao0enORn7JloZXbROMR9p0z3zQl7Gcv671V0CuT
	 8mvT1ghcxv0Pf+hKW1dq4meALjViqIoTkGh2m2zK/mlGCPXgI8I3KYgDOVG0uINBzD
	 C0cY1uOpqi8h2JjM+dwhUvGeXs/4WEH/uSYFQQNoiUaQj9zhdct67FArk8HOJODuLv
	 Fz53A/xU9i7Lvx/5MMPwMw9PLA6XULlchk394ioCK+IZS5H6d8QhNh9+tNwQB6Gs40
	 Ch5Jyp4+xB9KA==
Date: Wed, 16 Dec 2026 20:46:01 -0800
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
Subject: Re: [PATCH v7 15/29] perf dso: Pass binary type to dso__data_size()
Message-ID: <ayNpCTvpZ4j2EMyi@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-16-namhyung@kernel.org>
 <CAP-5=fWbhxE8KTbEFsVetNf892pwWqBpow9UNzFh0fi42Uzm3g@mail.gmail.com>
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
In-Reply-To: <CAP-5=fWbhxE8KTbEFsVetNf892pwWqBpow9UNzFh0fi42Uzm3g@mail.gmail.com>

On Wed, Dec 16, 2026 at 07:38:15PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > Add an enum dso_binary_type parameter to dso__data_size() instead of
> > assuming dso__find_binary_type(dso), and update existing callers.
> >
> > Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > ---
> >  tools/perf/util/auxtrace.c | 2 +-
> >  tools/perf/util/dso.c      | 7 ++++---
> >  tools/perf/util/dso.h      | 3 ++-
> >  tools/perf/util/intel-pt.c | 2 +-
> >  4 files changed, 8 insertions(+), 6 deletions(-)
> >
> > diff --git a/tools/perf/util/auxtrace.c b/tools/perf/util/auxtrace.c
> > index a5d87ff05c065db7..cc8a30f69d6029c2 100644
> > --- a/tools/perf/util/auxtrace.c
> > +++ b/tools/perf/util/auxtrace.c
> > @@ -2962,7 +2962,7 @@ static int find_dso_sym(struct dso *dso, const char *sym_name, u64 *start,
> >
> >  static int addr_filter__entire_dso(struct addr_filter *filt, struct dso *dso)
> >  {
> > -       off_t size = dso__data_size(dso, NULL);
> > +       off_t size = dso__data_size(dso, NULL, dso__find_binary_type(dso));
> >
> >         if (size < 0) {
> >                 pr_err("Failed to determine filter for %s\nCannot determine file size.\n",
> > diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> > index beba06b1ed4a3983..546999993b057d28 100644
> > --- a/tools/perf/util/dso.c
> > +++ b/tools/perf/util/dso.c
> > @@ -1625,16 +1625,17 @@ int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type,
> >   * dso__data_size - Return dso data size
> >   * @dso: dso object
> >   * @machine: machine object
> > + * @type: binary type of DSO data file
> >   *
> >   * Return: dso data size
> >   */
> > -off_t dso__data_size(struct dso *dso, struct machine *machine)
> > +off_t dso__data_size(struct dso *dso, struct machine *machine,
> > +                    enum dso_binary_type type)
> >  {
> >         struct dso_data_entry *entry;
> >         u64 size;
> >
> > -       if (__dso__data_file_size(dso, machine, dso__find_binary_type(dso),
> > -                                 &entry, &size))
> > +       if (__dso__data_file_size(dso, machine, type, &entry, &size))
> >                 return -1;
> >
> >         /* For now just estimate dso data size is close to file size */
> > diff --git a/tools/perf/util/dso.h b/tools/perf/util/dso.h
> > index dce71154b9ef01d9..011b2d80b5239d34 100644
> > --- a/tools/perf/util/dso.h
> > +++ b/tools/perf/util/dso.h
> > @@ -947,7 +947,8 @@ void dso__data_put_fd(struct dso *dso) __releases(&dso__data_open_lock);
> >  void dso__data_close(struct dso *dso) __must_not_hold(&dso__data_open_lock);
> >
> >  int dso__data_set_file_size(struct dso *dso, enum dso_binary_type type, u64 size);
> > -off_t dso__data_size(struct dso *dso, struct machine *machine);
> > +off_t dso__data_size(struct dso *dso, struct machine *machine,
> > +                    enum dso_binary_type type);
> >  ssize_t dso__data_read_offset(struct dso *dso, struct machine *machine,
> >                               u64 offset, u8 *data, ssize_t size);
> >  uint16_t dso__read_e_machine_endian(struct dso *optional_dso, int fd, uint32_t *e_flags,
> > diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> > index 95769d0fc8e5afb4..3791ce5ec23dc464 100644
> > --- a/tools/perf/util/intel-pt.c
> > +++ b/tools/perf/util/intel-pt.c
> > @@ -585,7 +585,7 @@ static unsigned int intel_pt_cache_size(struct dso *dso,
> >  {
> >         off_t size;
> >
> > -       size = dso__data_size(dso, machine);
> > +       size = dso__data_size(dso, machine, dso__find_binary_type(dso));
> 
> So I assume the way this is going is that eventually
> dso__find_binary_type will go away so that you can get different types
> of binary depending on your need say annotating code, or reading debug
> info. It would be nice if the commit message could cover this as
> otherwise it just likes the change is trying to make encapsulation
> worse.

A good point.  I think I only said the purpose of the patchset in the
cover letter.  I'll update the commit message.

Thanks,
Namhyung

