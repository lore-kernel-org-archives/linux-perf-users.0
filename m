Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482492;
	b=Csju5ABorzhBzQuMEnh6Tea54hc5QEmFKguuCurre8BuXfwmxeP1HR0p0nNJeKoxqJOI
	 Y0qr7tQp4aHU8N4spyiS9iugt3gn5c7wAa8ewKtJlyuwsZLyLt1IFgChEStWqsplUwYOS
	 c1GlMIkIsH3fGUSk4/thF0dscc+H5+Xv6LvTWBDOOH4xIihtOJVxc37rHptinWWAwO9yO
	 ZKHaYipeLrRatQBfYwcvAa4PS2mOnMXFTA0E2UZ3EzHSHvS93LxbylvEwzfnOBUkWJIY6
	 1LJspwvhZtcoZ7YPgMHaIl3nJvcv9G2mInZPbuK8EyecxGgNaBD3uhFYa3qpbjrVr6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482492;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vcZpuosopBQ03dghaw5JXD2uZxxTCHTR2cVLVOGe7i8=;
	b=kKYd/LUa2leUDmvb5t8tpenX7dzB97rbRlBMq0QdhjU9NRtAjY2LmCo0mJ4s8go7exfJ
	 Ek0fhQ64wcVcfAzGjinIsqlBtdjBlffy1cPrToqEGtIkTR6JzxH0W7epgzeTaFXmxpm+G
	 D+AVhVFy74bfqn0VJX9tJtweYPyfL9cf2KBG0f5CVhnu12I58P6fo+i8eqWdmsELi5YHb
	 /af4MQ+I7uak7eDZVXCESd44LH3yvXeyJaRz9FtUbsoUcalCw28uKIuDx7EMnCkAs8qkr
	 IuSUhjJhf5TZHQtHJDvaJV/sSNzALj6FlHqrX6x1b45wuJg0MNxuSWBWpx9i75HYMMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WQHq/pfU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2795606A31D;
	Thu, 17 Dec 2026 04:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQHq/pfU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19CC41F00936;
	Thu, 17 Dec 2026 04:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482492;
	bh=vcZpuosopBQ03dghaw5JXD2uZxxTCHTR2cVLVOGe7i8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WQHq/pfUDQQh0H/qDsi0UTYEA5iWclrVMBJoMRPHgqnE7wf1rEvMnWqQXnSEcTUc+
	 riXPK3+5N+3aP/vt61S5IvjjsJZolK5cRI+NwZEpRq9jW9EC5w3WhdlQPqe33UhfHW
	 hE43M3w9/XPB0HgP7w14jx8eAumhqn9leRK3w6kKEvXbNsWUzaPHLjM3inmXB05EUW
	 PfiZFcUKEbPjqBOO8tjiDxvovu81k6buTQGiGDXG6eZC1cZrEXSNEsOIur8H8IHLHo
	 V+XoouwvSrmYCRC60mNEIGECXvSzUAuxGNIJnsnTbrRKO6zTWUDu0Kk6bUL75lE171
	 dhiGkJKcWkSUg==
Date: Wed, 16 Dec 2026 20:41:30 -0800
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
Subject: Re: [PATCH v7 14/29] perf dso: Pass binary type to dso__data_get_fd()
Message-ID: <ayNn-n0oiQDdfuoY@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-15-namhyung@kernel.org>
 <CAP-5=fXJg6gGQdu5DW5jP-nU-H9M5t+OKnYAk7u90Ms-8AU0Yw@mail.gmail.com>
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
In-Reply-To: <CAP-5=fXJg6gGQdu5DW5jP-nU-H9M5t+OKnYAk7u90Ms-8AU0Yw@mail.gmail.com>

On Wed, Dec 16, 2026 at 07:28:59PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > Add an enum dso_binary_type parameter to dso__data_get_fd() instead of
> > assuming dso__find_binary_type(dso), and update existing callers.
> >
> > Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > ---
> >  tools/perf/tests/dso-data.c        |  2 +-
> >  tools/perf/util/dso.c              | 33 ++++++++++++++----------------
> >  tools/perf/util/dso.h              |  3 ++-
> >  tools/perf/util/unwind-libunwind.c |  6 +++---
> >  4 files changed, 21 insertions(+), 23 deletions(-)
> >
> > diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
> > index edcecc73235e615c..ad0fb5a904c36fa5 100644
> > --- a/tools/perf/tests/dso-data.c
> > +++ b/tools/perf/tests/dso-data.c
> > @@ -108,7 +108,7 @@ static int dso__data_fd(struct dso *dso, struct machine *machine)
> >  {
> >         int fd = -1;
> >
> > -       if (dso__data_get_fd(dso, machine, &fd))
> > +       if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &fd))
> >                 dso__data_put_fd(dso);
> >
> >         return fd;
> > diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> > index 4b2153a02e42177e..beba06b1ed4a3983 100644
> > --- a/tools/perf/util/dso.c
> > +++ b/tools/perf/util/dso.c
> > @@ -1129,8 +1129,19 @@ bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
> >         return open;
> >  }
> >
> > -static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
> > -                              enum dso_binary_type type, int *fd)
> > +/**
> > + * dso__data_get_fd - Get dso's data file descriptor
> > + * @dso: dso object
> > + * @machine: machine object
> > + * @type: binary type of DSO data file
> > + * @fd: pointer to store file descriptor
> > + *
> > + * External interface to find dso's file for @type, open it and
> > + * returns file descriptor.  It should be paired with
> > + * dso__data_put_fd() if it returns true.
> 
> nit: It may be clearer to say that true is returned on success with
> the fd being set to the new file descriptor value. Perhaps the API
> would be simpler if the file descriptor were returned, with -1
> indicating an error. It makes the 'get' and then 'put' scoping a bit
> unusual since the put is conditional on the return value of this
> function. Could we just skip inside the put if the fd is -1?

I had exactly the same thought at first.  I guess there is a historic
reason for that.  IIUC 'get' and 'put' contains internal locking so it
needs to be called even if 'get' failed.  Will update the doc.

I'd rather not change the API in this series as it's already grown up
too much.  We can revisit it later.

Thanks,
Namhyung

