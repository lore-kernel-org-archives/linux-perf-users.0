Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481778;
	b=I3jBUwhpIBFksE5D71QuIllFF+1XBuqD1qOQl0yV+uIouSIbo4kg7vJ63dk9K7u/uMcq
	 72WCQkoFCCt/qPMBxxmKc4tVHVCiAdJAkA4stbXvdYD5zkImUs6gXwFEuasxBQFSI+DJc
	 Fw5fGXB/tNxIK4m1SfOKv8+zpPz3vo0J0ekxCaxa2kup1QiXCgs0UfZAPIQdVFAxmGIQO
	 goLRidbT/F4lG22ncJGuCW2BsNJkj+7BOk3FxoWL9h2c2Bn2HhsBi7yO3TYkJ/jNrjcrt
	 6lhjjj7OGnttRKQ+P/Cul6Ejs5rQ5AjRKxibssDotFfY6kjrUwxeTM+QOcq0BnmRmsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481778;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=228Vi4Rx61uNvidE6ZiLcnDscfR9YITL5IgJc3B2AYc=;
	b=wKoKhxTtBbxcQzZ6pd0cVmMuk9SvquXSlZxx6h0N8GVLZ4AD9uNuJ31Ifpxp1l1yGkAa
	 /0a82DSt+Vzdxz8RcgbPgz8JYTs1SZqz2JTlbXAuR8fjTfujoMBEoPMWDwy2AhDJzRBwp
	 sdrmFxPCautb9+UB80Mqb8H/LR+WOgD1pvwdwzTASVuuQNxESlH+DvkoGMzIaqVhCljGk
	 ioXe7KjFXJOkADIZGClxY2XPK4bD7uYwTJ23NdfEGt01Tmr+qESc+HRTzVy2i8yc3qCIF
	 RcbiwSHzEC9xPbrtVJzCzLES7qfRb55PVgnEOBALi2dg4E3v/PLMZEc8mWIpZTdYIuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D27Oy6qG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC7D606A31D;
	Thu, 17 Dec 2026 04:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D27Oy6qG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 023781F00936;
	Thu, 17 Dec 2026 04:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797481778;
	bh=228Vi4Rx61uNvidE6ZiLcnDscfR9YITL5IgJc3B2AYc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D27Oy6qGfyVJQLKTnVyY/k7Ya6rCZxybyIQmU6xqTxWFkNoZRCtsErGwbG8fwTUEf
	 m/hbRNy/lTMDpWMgRTrJVAZg1KlAQY4rUHaoMdMmyhOceVo2DK/JwnmR3lPsTiE5HJ
	 w9TCTYUVxP/N3lNLTR4jKb2NJTwfShW04dxqkvmdS4CdfvrHfPLpIUl82o/5fw9RS6
	 23kURMU/QRXdzx+sPQQht4uMD1ewCj2YPrn56GJazYuSU+ITkH8ScBE91AXaLM6F/a
	 TwgXwH4YpXQLIOXndHyQOsdJFa0EQhqqVnrMeSpuOZrqMvsqFJzEmmqVDAzA12W3nk
	 jZLqyL0RAd9wA==
Date: Wed, 16 Dec 2026 20:29:36 -0800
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
Subject: Re: [PATCH v7 12/29] perf dso: Maintain separate fd and cache per
 binary type
Message-ID: <ayNlMATDKiVgLrhC@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-13-namhyung@kernel.org>
 <CAP-5=fVaQ1a51=up6KHbRaghpNFE29r=BPxJ1vDCx+nMptai0A@mail.gmail.com>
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
In-Reply-To: <CAP-5=fVaQ1a51=up6KHbRaghpNFE29r=BPxJ1vDCx+nMptai0A@mail.gmail.com>

On Wed, Dec 16, 2026 at 07:11:25PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > Move the per-file state (fd, cache rb-tree, and file_size) from struct
> > dso_data into a list of struct dso_data_entry keyed by enum
> > dso_binary_type, protected by dso_data->lock (rw_semaphore).  This
> > allows a single DSO to maintain separate file descriptors and data
> > caches for different binary types (e.g., runtime binary vs
> > debuginfo/symtab) without 64-bit atomics or dso__lock(dso) contention.
> >
> > When closing a DSO due to hitting the open file descriptor limit or on
> > dso__data_close(), close all open entries on that DSO and update
> > dso__data_open_cnt accordingly.  Run check_data_close() before
> > recording the newly opened fd and adding it to dso__data_open so
> > eviction cannot close the new descriptor itself.
> >
> > Also return -ENOMEM from dso__data_set_file_size() when entry
> > allocation fails and propagate it in machine__process_ksymbol_register().
> >
> > Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > ---
> >  tools/perf/util/dso.c     | 386 +++++++++++++++++++++++++++-----------
> >  tools/perf/util/dso.h     |   6 +-
> >  tools/perf/util/machine.c |   6 +-
> >  3 files changed, 279 insertions(+), 119 deletions(-)
> >
> > diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> > index 749eebfb09943d69..368ac76a568587be 100644
> > --- a/tools/perf/util/dso.c
> > +++ b/tools/perf/util/dso.c
> > @@ -523,6 +523,14 @@ void dso__set_module_info(struct dso *dso, struct kmod_path *m,
> >         dso__set_short_name(dso, strdup(m->name), true);
> >  }
> >
> > +struct dso_data_entry {
> > +       struct list_head        node;
> > +       struct rb_root          cache;
> > +       enum dso_binary_type    type;
> > +       int                     fd;
> > +       u64                     file_size;
> > +};
> 
> nit: 'data' and 'entry' are somewhat generic terms, I think some
> kernel-doc would be useful. The commit message describes what's
> happening but I'm imagining looking at the code without that context.
> For example, `type` could describe the file type for the entry, such
> as the executable, debug information, etc. The file_size could say a
> bit about the file it is the size for. IIRC the cache is for
> maintaining a limit on the number of FDs and node will be for the list
> of entries for a dso.

Sure, as dso data was switched to a list, we need to have an 'entry' for
each 'type'.  Note that, as I said before, the type represents a file
location, it can be shared for binary and symbol table if the file
contains both.

The 'cache' is a RB-tree containing the file contents for a given
offset.  And 'fd' and 'file_size' is to access the file.  When it hits
the file open limit, it'd close the 'fd' of entries in the first DSO in
the list.

Thanks,
Namhyung

