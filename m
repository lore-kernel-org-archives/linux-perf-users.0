Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492607;
	b=zCRwG6x1rqAIqvwkQmVUYbLndUWjpkKJkzkbIor9uLbKopt8jPRJEN3Auu6O6Ij6XqLH
	 jcKLHOCuBLTDXzFiB4/c4tskYT6rScSgPvwZWDp18cfAYX2yrsDNfJH658PfgTnnL23x6
	 +sYkx8L800mvo6SakpScGqa7Ro2eqMeHWI+qpu6X7RjnkXMxtfSAnG+BuKGEL9uH7ydC+
	 CmW3gaTiZxktvwO+kRhPYu2n++yc0en6QdB/NRi/hs1DUAsdzmuYgIwsX97AGkwWJKLFf
	 RMU9D8bwZnKfznkoxNEz+lrZrAGRlyriutCwO6IeU4wPZ9w9Q7kIY4l0LNX58/nzH5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492607;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ZQIDUpIbwBqzrJ8fdmxoZEKYFIkd1ukn8DxlKLc9OIM=;
	b=BeeFPHBHWPRBa+cilI8dUEYPd2Twz/0Rx9ynADghzrWArh55Sm5PIpu+AV0g4X3M5abu
	 64Ta1h/OrTi68Bd63h4J7OrxOo4ZLXXBKk3hvXepUCUacScFNg8ClXyZg9c5qPxHT2J5P
	 s6vIeiaOnETbjZWT+IytvLxl46I7S3vXkKv2PwQ1166QLdsRt5B3APkkCmWjnoA1Ha1dA
	 7aRHYuZpPU5OJIZq4C8v70FmWDA5fFTKN/amlQ1b2J7WiaajSjSNY7amoC6Dz/4iiyxaE
	 3cwZj7nwzZOErDzKBGlV0uNPLs3yUvPNReHU5rNh0imQe/l56L9qHXoU0XDcBpkrWxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTEqloOl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03360606A31D;
	Thu, 17 Dec 2026 07:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTEqloOl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53B241F00936;
	Thu, 17 Dec 2026 07:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492606;
	bh=ZQIDUpIbwBqzrJ8fdmxoZEKYFIkd1ukn8DxlKLc9OIM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KTEqloOl1D7eEz6nVzlgTyE8Wv9IRevU4efE1HwK9/ASUKDmiKEaj1vyTBhuuBe6V
	 hW/XhfBMcAavQWLwBWWMO7NIlJVlMAny2SU/zZclsTzQVNGoz9oQZ5kv17Sql5kSnJ
	 ZWbLHxPfc2Sm06zfnKVDN5udzdvpFSKHsG3lM6dQlUJvVHLvbKmjTlvhqqCFKbE7xw
	 jY4DgppCb08RyjXA+dD+6T+IcKUwCYUQ7QwNXPohLzLAQKhkzBTq5qzXONRk08y89V
	 colRAXlAlIbXAClQQXYKqyRf8xFIiC0SY/Tr8b//UfHhOCTf/XPiwN/Z6t1qSGgnaf
	 kogAMjC1YxwIw==
Date: Wed, 16 Dec 2026 23:30:04 -0800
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
Subject: Re: [PATCH v7 20/29] perf dso: Reuse resolved binary_type in unwind
 and intel-pt
Message-ID: <ayOPfFNwEmDZh4pf@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-21-namhyung@kernel.org>
 <CAP-5=fVFrrdh_Kas2wUmmVimdFqT9Y1fVfPvjYtDwcuaCFUBsA@mail.gmail.com>
 <ayNp4g674DqYt6G0@google.com>
 <CAP-5=fVv+vVe4Y58Hw-dQ4rMSbpaxc0W-Gdq+VJeLgvBsr7jCA@mail.gmail.com>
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
In-Reply-To: <CAP-5=fVv+vVe4Y58Hw-dQ4rMSbpaxc0W-Gdq+VJeLgvBsr7jCA@mail.gmail.com>

On Wed, Dec 16, 2026 at 08:58:56PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 8:49 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 07:46:50PM -0800, Ian Rogers wrote:
> > > On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> > > >
> > > > In __libunwind__find_proc_info(), resolve binary_type once via
> > > > dso__find_binary_type() and pass it to read_unwind_spec_eh_frame(),
> > > > unwind_spec_ehframe(), and read_unwind_spec_debug_frame() instead of
> > > > calling dso__find_binary_type() repeatedly.
> > > >
> > > > In intel_pt_cache_size(), intel_pt_cache_add() runs after map__load()
> > > > and dso__find_binary_type() have resolved binary_type, so read
> > > > dso__binary_type() directly instead of re-checking
> > > > dso__bintype_searched() via dso__find_binary_type().
> > > >
> > > > Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> > > > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > > > ---
> > > >  tools/perf/util/intel-pt.c         |  3 ++-
> > > >  tools/perf/util/unwind-libunwind.c | 27 +++++++++++++++++----------
> > > >  2 files changed, 19 insertions(+), 11 deletions(-)
> > > >
> > > > diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> > > > index a7da72f79563786f..44ab9eb7e489b960 100644
> > > > --- a/tools/perf/util/intel-pt.c
> > > > +++ b/tools/perf/util/intel-pt.c
> > > > @@ -585,7 +585,8 @@ static unsigned int intel_pt_cache_size(struct dso *dso,
> > > >  {
> > > >         off_t size;
> > > >
> > > > -       size = dso__data_size(dso, machine, dso__find_binary_type(dso));
> > > > +       /* intel_pt_cache_add() runs after map__load() and dso__find_binary_type(). */
> > > > +       size = dso__data_size(dso, machine, dso__binary_type(dso));
> > >
> > > So we're changing dso__find_binary_type to dso__binary_type, why not
> > > just lazily compute the binary type? What happens when there is >1
> > > binary type?
> >
> > dso__binary_type() is cheaper than dso__find_binary_type() and we know
> > it's already computed at this point.
> >
> > Again, this is specific to *binary* type... sorry for the confusion.
> 
> Don't all files contain binary data? :-) Is binary a synonym for text,
> or code, .. is debug information not binary? I guess the naming is a
> legacy thing, perhaps some kernel-doc could clarify this.

Yep, please see my comment in the patch 1.  I guess it used to have
dso->binary_type only, then added ->symtab_type and ->dbginfo_type
later.

There is a comment in the struct dso but it could be improved.

Thanks,
Namhyung

