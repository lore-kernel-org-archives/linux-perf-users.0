Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481844;
	b=2yVg9fXwn6euOgFPBMBH/7uih6qP0sHKSjo4msJUNxNXDzYadWYg/sMOsnkBg8VQIqw6
	 dEyOvOTBdrqFWixaXe2ZhivhK8neyInE4CcqSUbEt/uqFxtKzH6dtewT0Cf30sikvxMi3
	 DfgHCx9UoEFSsB6FE+A8uiGcFgaxAQpBMzMcACYookHDdmIn4WO3KJUZSlQUphZvfSGtS
	 //DvmEvowa+g64JsYUJQOZq9/1eHa+3PZw8PTe1x7oq3AlmM349S5yMm6/PMYUhH8B28x
	 tYpx9gm5BnnDUb9ceoS0nFUiDx3ffSoUT7nqm9hfTlXHBAGrIYS7RJPvrbdN1MaVXdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481844;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=aNSPlAwq2x5dvzNDEtxwyyYIf5wgHgSrTv9MlOXuhZk=;
	b=gBsL5tEmkm8j5l8igk2iRDpGfdshv9RyMpFpTayHML/X7GXAgM73a/bchhddRcB5lf5q
	 YbCOqkmc6rsUNthggiBPg/lIdX9lGKyez9smWiTUyqlsWuQNO6fX4hmjY45B3Qslw3Kdg
	 pZ+NpEC+0Km8gw1G11G6W5jLBK4YY5qAGR+S2xQMVs7HPYnrPbIb4tdc3mO6RW1fp+fPl
	 DpeL91DzwlWIydYPnl86lBCdGEtLbhBMdke6Hk9Zla6jxo4mc5Hud9e9iwRKzSwzmuhwV
	 OCVRm3bBF+KkFLETZ1xHoN26EecKYcQP3g4wtHoYA4Oz38506Nz8CdI+lW/WSqxMXxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQqhqGhW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC27606A31D;
	Thu, 17 Dec 2026 04:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQqhqGhW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D2D81F00936;
	Thu, 17 Dec 2026 04:30:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797481843;
	bh=aNSPlAwq2x5dvzNDEtxwyyYIf5wgHgSrTv9MlOXuhZk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nQqhqGhWqoGL/kPVXwIZF9teWudyuLM+gK/ie+YfGLCKorkoc7z13qmLvhUjVxKbQ
	 KA+jWSHlw5EeAQCf6v2bQmcjWTc5Dwkr84mFhsiwThrvDHc/bxbLNAJ+T4A49NqUk7
	 Kdj38N7V3Rr18ONvrVVhhXKRMNUQmGr9CTer8piXkW7z/UEVIiVKSf+o/RkMBAqKwg
	 /lwZr5ylVWCLeeddu+3VOO3e6o2zY/FIAWaIj9rrYAW5ZtaHkJ70RZxjm5Amw+Pu3h
	 rW8L4ZDdJiwrz5F0FUtSSATGXzw4WbLBFoBv7Q8Hl140Zl0l7FwkJlf3XIaSRRp+aF
	 hEQGrDWyDreQg==
Date: Wed, 16 Dec 2026 20:30:42 -0800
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
Subject: Re: [PATCH v7 13/29] perf dso: Add read fast path to
 data_read_write_offset()
Message-ID: <ayNlcr-KxPBW5i4F@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-14-namhyung@kernel.org>
 <CAP-5=fXBejkx3cJ6G4rzg=+PyhVe9ardg7TOOqhn7FN6Q=mcow@mail.gmail.com>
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
In-Reply-To: <CAP-5=fXBejkx3cJ6G4rzg=+PyhVe9ardg7TOOqhn7FN6Q=mcow@mail.gmail.com>

On Wed, Dec 16, 2026 at 07:23:36PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > Every cache hit in data_read_write_offset() previously acquired
> > dso_data->lock for reading in __dso__data_file_size() and then acquired
> > it again in __dso_cache__find().
> >
> > Factor out __dso_cache__find_locked() and add a read fast path in
> > data_read_write_offset() that looks up the entry, checks bounds, and
> > copies cached pages under a single down_read(), falling back to
> > cached_io() only for uncached remaining bytes.  Also reject negative
> > sizes upfront and clamp size to file_size - offset so reads crossing EOF
> > (such as 4 KiB-aligned symbol tables) return cleanly from cache without
> > falling through into an unnecessary cached_io() call at EOF.
> >
> > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > ---
> >  tools/perf/util/dso.c | 74 +++++++++++++++++++++++++++++++++++++------
> >  1 file changed, 64 insertions(+), 10 deletions(-)
> >
> > diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> > index 368ac76a568587be..4b2153a02e42177e 100644
> > --- a/tools/perf/util/dso.c
> > +++ b/tools/perf/util/dso.c
> > @@ -1293,16 +1293,14 @@ static void dso_cache__free(struct dso *dso)
> >         up_write(&dso__data(dso)->lock);
> >  }
> >
> > -static struct dso_cache *__dso_cache__find(struct dso *dso,
> > -                                          struct dso_data_entry *entry,
> > -                                          u64 offset)
> > +static struct dso_cache *
> > +__dso_cache__find_locked(struct dso_data_entry *entry, u64 offset)
> 
> nit: Could we carry forward the compiler context analysis annotations
> something like `__must_hold_shared(dso__data(dso)->lock)` ?

Ok, will do.

Thanks,
Namhyung

