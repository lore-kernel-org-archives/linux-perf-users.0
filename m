Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492838;
	b=rt5S5MglHGfc4qnP2xhPhzRSMKwLK9fvrh3dePInVkxp8TVIsqgt1UhWjZwyiJmnMb3s
	 nZasHFybWmaj3Gu4+i4oVivJpODRTpYINAL1WB53SFsDVR1Zhv9XMOAkYGv9m5fWzV/GZ
	 MWDXadoUYuaG/TmBeBB9gJBfBHWVRbvIQ35EARnq1uC2heFM7sbgUu+r59DwWmtsCU2Ae
	 ApkgGLyXvvcZZJV4KGa2fofM4xDxRGO4K5yczxxDbhEQg756Wwkso1k7wvHNouUC5yRcM
	 26sI2ZCNotQAxDrOfeJOZNo7bVYu+snXtkhMCwqcCKTJbgadge0N17qbK7ocY8yDjnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492838;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nW+olFM5O9mMe3EIkRRqZoaHTRjTeuvn25rjJBcGz1k=;
	b=P3othcJqJVFYuaWlCwyER23AhrX61ocebk6fSQO7RdDLsdnzLKsPMu5bW1JzEUOtpleA
	 oIVNB2Zb7Mt5NRD8Kq0PINsOsb84MbGrYTvJYnhQVHAxx1tAm3tzht/EGLBkX321RNBsd
	 zvugshfoMRO8M4IP6NkncsMEa7h+WftIm921+4T0Ix1LIK6N/Ib22Gms0RTZMkqHNpz+N
	 RA+2GwpsObJPRFi6AQsmbNPhkvu1L3fj6S7AI1QNRTUNjaE/uyCuizu2w/Y8KxamR0oak
	 f+D6ZxWmcuv9zRYVQVd6K3J9bItRUB4tD/vU71bQdVzAYacYyvnQxLPltV6P7PvV9+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dASm0cMR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F672606A31D;
	Thu, 17 Dec 2026 07:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dASm0cMR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69EB31F01564;
	Thu, 17 Dec 2026 07:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492837;
	bh=nW+olFM5O9mMe3EIkRRqZoaHTRjTeuvn25rjJBcGz1k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dASm0cMRDmAplYj4OdkU0SwzxyWWmwseQXSIRA4FADwP/xe2+X95ahvC+dwFulXUN
	 mdEaiowBS2D6KWuY7fv+jpBJhJQOLEbMuAGpuMRSjcwJvXNOcAmDb5S+xQ/JU4GcPS
	 +36qoOxUme8FoGe/eZWoC12aItqglkoQRUk5Fs3KflcTaaYo02rsmh/mpdsU4ZnM0T
	 XKu0SceBi2R16loXzOmihQxrmEN6lXuD0iPfmo3bF39l+4+z49IXEgErZK2D2YAx/l
	 xyaNFGUUbxvJAvbRqLPQuwHnmEHsXdAkCDlrhpx2/sx0oA2+7HsNPvfUllwJXmq9mf
	 0xNag5DAAItEQ==
Date: Wed, 16 Dec 2026 23:33:55 -0800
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
Subject: Re: [PATCH v7 00/29] perf dso: Per-binary-type DSO data cache for
 lazy symbols
Message-ID: <ayOQYzzgNX6Ye6Uo@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <ayM7pgYnAnQ1eLXT@google.com>
 <CAP-5=fU17B7=ZZX4TDqFR1yVdpZcD1DtAzCqJVeFovdXaRfhxA@mail.gmail.com>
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
In-Reply-To: <CAP-5=fU17B7=ZZX4TDqFR1yVdpZcD1DtAzCqJVeFovdXaRfhxA@mail.gmail.com>

On Wed, Dec 16, 2026 at 09:02:56PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 5:32 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 01:03:28PM -0800, Namhyung Kim wrote:
> > > Hello,
> > >
> > > The DSO data cache currently keeps a single file descriptor, page cache,
> > > file size, and error state per DSO, assuming all reads target the same
> > > binary type.  In practice, a DSO may need cached access to more than one
> > > backing file -- for example, the runtime binary for annotation or trace
> > > decoding alongside a separate debuginfo/symtab file for lazy symbol name
> > > loading.
> > >
> > > To avoid interfering with the cached runtime binary, lazy symbol loading
> > > previously reopened, read, and closed the symbol table file on every
> > > lookup.
> > >
> > > This series generalizes the DSO data cache to track independent state
> > > per binary type and switches lazy symbol loading to use it:
> > >
> > > 1. Lockless type lookup and lighter cache locking (patches 1-4):
> > >    Make binary-type lookups lockless once resolved, switch DSO data
> > >    locking to a reader-writer lock to reduce contention, and include
> > >    related prep fixes.
> > >
> > > 2. Data cache state encapsulation (patches 5-10):
> > >    Hide DSO data status, size, and open state behind helper interfaces
> > >    so callers do not reach into internal fields directly.
> >
> > Ok, I think it's ok to merge up to this point.  Will address other
> > issues in v8.  Please tell me if you have concerns.
> 
> Sgtm. Other than nits, for 1 to 10:
> 
> Reviewed-by: Ian Rogers <irogers@google.com>

Thanks for your review!

I don't want to send the full series again just for this.  I'll process
first 10 patches in v7 and address your comment for atomics later with
other callsites.

Thanks,
Namhyung

