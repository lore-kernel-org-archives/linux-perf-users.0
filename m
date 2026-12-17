Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492181;
	b=jxSeIE/5+NoNqJ6HJyUEG6LxD5OVEZPXljFz8ob0EIQtaUiJZyGvvo50o4wzBfzrh7PJ
	 qdFqs1FXPYuGpLGxN7LEtTaOzhgYuvOi6JAfG58tWTkKHOIC6VRN7ou3CWji8PIqG+ukG
	 Zmtsz469K1j2v+jGakR/xpERrct8s4KSFLiWYOEeqU9FEbKr/iFZJRqGCT3wHMAHNoda8
	 KzKWTFz/WGXtOCKTXVM3jywI+h7z0LhQKZ/JygxUoPLzbrv7MEmr9niT08P/BFNFTOj5T
	 7gEPW3vuyJ/w33bvX0zrkx4JHXRqwTrePOIObdrL449DccAOanwJlYvAllZJQgUEFCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492181;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=tr+xNhI2JfaxLKO2mny7VkKS02maw4vOqG0QUgNV11I=;
	b=F5aByorYztTLUS5BEnGEg5pyVNUMjugt+fWOb7ynQ9bFcoQ2c+WAXKxo+C6oa9bwJq8Y
	 rQfpjRtM1TEgusZje0zT6pAsXwDV5QckFo7v5rmQLbSVvts/F4lA1CyO8gcHgYhbz/JUO
	 UbO3mRd+ULJbLPq7FPKjYEynPlCYjctxONWvBK6yZ9jYr1kJ9BBxGYZG7+D8b7wyN+Ncv
	 oOzKTg7VgzmJePUX0Pji94C3UuWl1LTp0gK6eo0mbi/UoLudWvmTEEpvxPlr03Fdjze3c
	 4BhQhONmD26NUJaSRTnk5lM1ft6/OgiMdIaQldWFb5LPLodI451Xgn2/GLljx3VXAyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKdTjCWE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2118F606A329;
	Thu, 17 Dec 2026 07:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKdTjCWE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692DF1F01564;
	Thu, 17 Dec 2026 07:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492180;
	bh=tr+xNhI2JfaxLKO2mny7VkKS02maw4vOqG0QUgNV11I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GKdTjCWE+MI3bkPxLAdwvTyS/p7LCswziga1hUqETtBnfaMYnLoXasZln/xIhAG8J
	 7bEV8wETwIsOizzsE0PHYwmgWziohl7NYhZg9Fhc5pDpaWCd7UGcS3wt90SpYhzi0o
	 ThkZ1Eni7Sqrb0ek33n+QT0V0wtdfkXXhmbMfAYHSKLGv/zC2jWuMzQCBv13Ex1ssS
	 AVZwtPiouyW5NqqSUx43e1bRYAuZZ68uhdT2mJLofALAjyDOxkdISgZkEf5E1TQ07O
	 WI5B47b584NcfsivuwhJVnBvR2wiYONU9WI9AudxqQsJ+UoJmVIdHyFmcWQ3DE7CoL
	 uxu90lTdRLciQ==
Date: Wed, 16 Dec 2026 23:22:58 -0800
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
Message-ID: <ayON0mtG1KiZN0AM@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-15-namhyung@kernel.org>
 <CAP-5=fXJg6gGQdu5DW5jP-nU-H9M5t+OKnYAk7u90Ms-8AU0Yw@mail.gmail.com>
 <ayNn-n0oiQDdfuoY@google.com>
 <CAP-5=fUzA36z212B_S3-R+871OiWmD9VeNLSrvTJ9i41qyE2cQ@mail.gmail.com>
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
In-Reply-To: <CAP-5=fUzA36z212B_S3-R+871OiWmD9VeNLSrvTJ9i41qyE2cQ@mail.gmail.com>

On Wed, Dec 16, 2026 at 08:59:34PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 8:41 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 07:28:59PM -0800, Ian Rogers wrote:
> > > On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> > > >
> > > > Add an enum dso_binary_type parameter to dso__data_get_fd() instead of
> > > > assuming dso__find_binary_type(dso), and update existing callers.
> > > >
> > > > Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> > > > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > > > ---
> > > >  tools/perf/tests/dso-data.c        |  2 +-
> > > >  tools/perf/util/dso.c              | 33 ++++++++++++++----------------
> > > >  tools/perf/util/dso.h              |  3 ++-
> > > >  tools/perf/util/unwind-libunwind.c |  6 +++---
> > > >  4 files changed, 21 insertions(+), 23 deletions(-)
> > > >
> > > > diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.c
> > > > index edcecc73235e615c..ad0fb5a904c36fa5 100644
> > > > --- a/tools/perf/tests/dso-data.c
> > > > +++ b/tools/perf/tests/dso-data.c
> > > > @@ -108,7 +108,7 @@ static int dso__data_fd(struct dso *dso, struct machine *machine)
> > > >  {
> > > >         int fd = -1;
> > > >
> > > > -       if (dso__data_get_fd(dso, machine, &fd))
> > > > +       if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso), &fd))
> > > >                 dso__data_put_fd(dso);
> > > >
> > > >         return fd;
> > > > diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> > > > index 4b2153a02e42177e..beba06b1ed4a3983 100644
> > > > --- a/tools/perf/util/dso.c
> > > > +++ b/tools/perf/util/dso.c
> > > > @@ -1129,8 +1129,19 @@ bool dso__data_is_open(struct dso *dso, enum dso_binary_type type)
> > > >         return open;
> > > >  }
> > > >
> > > > -static bool __dso__data_get_fd(struct dso *dso, struct machine *machine,
> > > > -                              enum dso_binary_type type, int *fd)
> > > > +/**
> > > > + * dso__data_get_fd - Get dso's data file descriptor
> > > > + * @dso: dso object
> > > > + * @machine: machine object
> > > > + * @type: binary type of DSO data file
> > > > + * @fd: pointer to store file descriptor
> > > > + *
> > > > + * External interface to find dso's file for @type, open it and
> > > > + * returns file descriptor.  It should be paired with
> > > > + * dso__data_put_fd() if it returns true.
> > >
> > > nit: It may be clearer to say that true is returned on success with
> > > the fd being set to the new file descriptor value. Perhaps the API
> > > would be simpler if the file descriptor were returned, with -1
> > > indicating an error. It makes the 'get' and then 'put' scoping a bit
> > > unusual since the put is conditional on the return value of this
> > > function. Could we just skip inside the put if the fd is -1?
> >
> > I had exactly the same thought at first.  I guess there is a historic
> > reason for that.  IIUC 'get' and 'put' contains internal locking so it
> > needs to be called even if 'get' failed.  Will update the doc.

Well.. actually I was wrong and the comment is correct.  It doesn't get
the lock when it failed.

> >
> > I'd rather not change the API in this series as it's already grown up
> > too much.  We can revisit it later.
> 
> Makes sense. Thanks!
> Ian

But still, I think it's better to leave it.  Thanks for your
understanding!

Namhyung

