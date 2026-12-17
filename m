Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482980;
	b=H8tdY91pEGIsewCbSl5CaIWSsfCAYMWzsVaXA+tjAbVozqG0q4f74Sz3dh2bFEfZcsa4
	 QXI+H5BgnAp2MXSGuAFWbyHBxRSLQKSQXuvU3PmkgfQDx0RT+9jo+RH2F4hhicbV9/245
	 IEJ+xZnte1Bg2ukzli/H/HUTxFzoESYAYFM4QvG06I+Eqwc+Qq0TL4Ncn8OzenoA4loke
	 n9bPceArCpRz7RFDEXGWUz2OOCzGSbIWz8wssEp3JZpFy1DbLWEM2rNjpeQWHM2maY2I0
	 CBpCokyewMU2IL3abyw7dxv0dtUx6b/iuseOYQSEvb2jVFe9IZQShuqGdmjOPUiXZrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482980;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=qgLXpAObxPY22S1v5cxoFhbJPOZA1rPoZpTqZG8WOXQ=;
	b=UD/0buKyYADJbImt8iAWXUT0y0lp/8CLVal88w7K8TmzFFRFYpzX/xJ8AJcf1TXG6PcW
	 JgAS/fTKeHPfocyQPT6ZC19Jtrg99rOJhH6Eklt3WScbKHgj8mUnj0YnJONSH2DqD03zh
	 uovSAaSUcaBTPsgiaXgHGitJua1z6v1nkOdsmZedTBUzwkfm8fXrHhZhf7Ul53x+tEoCR
	 oGtq4AjJquGtZjVDx1D5j9CPXeyPEyp1amWPnMePAMpy6sI8NXXi0gsv8YtpFo9aoo0fa
	 g+lzdDeCkAp3EQjtby8q29h+Issv6ePBorAtbXUY29DAXICbtueWMQIlRYzb8nkvnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iC83QndF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43583606A31D;
	Thu, 17 Dec 2026 04:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iC83QndF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BECE1F01564;
	Thu, 17 Dec 2026 04:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482979;
	bh=qgLXpAObxPY22S1v5cxoFhbJPOZA1rPoZpTqZG8WOXQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iC83QndFX1tU52Y1AendFnx/HxKn0P8nq3VlQv04xo0rmruT+hPI0sW7lyLfO2wXf
	 RKm6YNULVSggP5zmbQ+v5RqkKsUhAWBq9nj+7myvxMHtQiJnnWS+ANU9f0FAFtCIiz
	 89IIk2YhPKpOHxxKG3WhRJFpMGcJkr7EnXLoVIkAsGoAHuSB42A4Qei5Gaafrb6I2Q
	 dWwYjRpo1GXu5FLZK8prcDNLr99iuVhzjqLpYVb41nWx4GYsDju9lASnQqbEaV6A2G
	 nCvuOjmQAGIENPEFWspGdtm+qXDRWRZIeJsge9LAfQtL7GYYT3QG32JHkR+4r5Yqsy
	 RpwNNF2j9Xt2A==
Date: Wed, 16 Dec 2026 20:49:38 -0800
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
Message-ID: <ayNp4g674DqYt6G0@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-21-namhyung@kernel.org>
 <CAP-5=fVFrrdh_Kas2wUmmVimdFqT9Y1fVfPvjYtDwcuaCFUBsA@mail.gmail.com>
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
In-Reply-To: <CAP-5=fVFrrdh_Kas2wUmmVimdFqT9Y1fVfPvjYtDwcuaCFUBsA@mail.gmail.com>

On Wed, Dec 16, 2026 at 07:46:50PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > In __libunwind__find_proc_info(), resolve binary_type once via
> > dso__find_binary_type() and pass it to read_unwind_spec_eh_frame(),
> > unwind_spec_ehframe(), and read_unwind_spec_debug_frame() instead of
> > calling dso__find_binary_type() repeatedly.
> >
> > In intel_pt_cache_size(), intel_pt_cache_add() runs after map__load()
> > and dso__find_binary_type() have resolved binary_type, so read
> > dso__binary_type() directly instead of re-checking
> > dso__bintype_searched() via dso__find_binary_type().
> >
> > Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > ---
> >  tools/perf/util/intel-pt.c         |  3 ++-
> >  tools/perf/util/unwind-libunwind.c | 27 +++++++++++++++++----------
> >  2 files changed, 19 insertions(+), 11 deletions(-)
> >
> > diff --git a/tools/perf/util/intel-pt.c b/tools/perf/util/intel-pt.c
> > index a7da72f79563786f..44ab9eb7e489b960 100644
> > --- a/tools/perf/util/intel-pt.c
> > +++ b/tools/perf/util/intel-pt.c
> > @@ -585,7 +585,8 @@ static unsigned int intel_pt_cache_size(struct dso *dso,
> >  {
> >         off_t size;
> >
> > -       size = dso__data_size(dso, machine, dso__find_binary_type(dso));
> > +       /* intel_pt_cache_add() runs after map__load() and dso__find_binary_type(). */
> > +       size = dso__data_size(dso, machine, dso__binary_type(dso));
> 
> So we're changing dso__find_binary_type to dso__binary_type, why not
> just lazily compute the binary type? What happens when there is >1
> binary type?

dso__binary_type() is cheaper than dso__find_binary_type() and we know
it's already computed at this point.

Again, this is specific to *binary* type... sorry for the confusion.

Thanks,
Namhyung

