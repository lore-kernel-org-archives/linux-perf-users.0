Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483587;
	b=I7mRU+MtVrfh5tW4mLnA6aZnMUba9KGRlMd6w5eU7EEano9LNn7uVwOK+UqLrRvXRkFB
	 W3IH/TLvJQXnnUJzjfS/K4lBwDBjEi4TfIoc0Hg/gdtjJiPFUh791D7S+uHZUdDY98P+h
	 n5a9iZ4ruW1FoCsMM76ii0VUMjTCJhYIQza+nHQMQgDJS50Hk2mYKvXtZB1qB8e9gAUdM
	 J/XKMZT1o0/TrNcKEOzCwRON33ewxD0T3Dd0XJlty9ZRhP7V4SGaLvIw0TUpJNjQNcpBA
	 ugqP/ccxh6fiKqM6Uz/An0KibssQQIsuw590TaMlb1IaMBJcdVIs2R8+g0ebvNTIHyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EEXVPbLTzDocZl+gpfaW8Q9xVL1ISm4N6YTKz5EmXI0=;
	b=bGTnA2PWpX5R6mp1s673/p+OJ71LqnCNyJna2kLI9jdBkilFjTRZOEtDYUW1+46TPgrP
	 J47A3PwtTr9Ry1MTrYKSdARzfq/FstbqOqadGImgWHUmrukC+tjTxy3KELXC8cCqoT1In
	 v9xb0nkAOiAEr709dO7acRIPOpidsbpRvYCjvZCLpbejjBd2IgZ25f2WEAW2rtEwX4iSj
	 wnaTS9cP00Ax6r6zM5TWLyun5DvdsB05ITLtbpCJcjpKllCDAR4JrIzhms1FTKVL4kTvc
	 ioCbbLXZBjHGwZEerNjrgwBpu02vGrrkDPZune0pQ0xZY8Q+yL21Uub268YFNLPb5/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqh1ekcK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A724606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 04:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A724606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jqh1ekcK
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-54492d8a988so193951cf.0
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 20:59:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483586; cv=none;
        d=google.com; s=arc-20260327;
        b=XWgn8Cgl9aRkbAtwl0RmAwNEN2aaZJW41HZWrm0wgQGqlRZ0ygEDOwOThi2J23ZSD+
         BDIrSARSlz0ylaP/nnfWaYbx7OMrClNTDxmYX9PVsZbYlRvRpV1EhVCTXsnx3rQL3puQ
         QriZK81A5cMKPuy7o8psdvzX2uxngWGACZQhNm1Xsd5CaCS2WNxSNYFt35/msvb4IbtG
         3Rda31/37mF6YvGPR53p3K/ssmf8EKb2GAe2W79vqZPn8DABSWVCCPjpoGCB+4IRdCci
         Rjon9InmeSZfUoRrEpgZpJQLkLmJxRb+l2xSxbO97gshRID35u3ZNz0TwqKflcNiLfrJ
         cQIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EEXVPbLTzDocZl+gpfaW8Q9xVL1ISm4N6YTKz5EmXI0=;
        fh=hIlT/qX3WXJfBz9a3UK0yXD9Pjonsy0vDuV/eF6W8+A=;
        b=OKzlkRanm6whm9pdDfiwxNq92ZIhnFO+hOXK+Ksmw6+zuUlnXJkk++/XNJgyo47o6w
         2tfmD57n+7gqIxWX8mvVTl3NSltUpQaHKyJpFN4aUMMFlb9zB/v/ND+FlRklpT1EpFOB
         X9Wknxm8yqY5ta8/1FgTJz4hx2hzY79CVl/WGgVjkQ7yZGa4iULPZ0C6Ek/sSUX+ad5R
         yuwR1HfcOILFItBFe6QFVmaYQfSJwfWigsumAw6FIxdZ4JhUcF96LgL+F8+ZIv60G5Lu
         NGz4kvD2LW7amZnaX1By8KB1HoZovpM1b/OL7+fRZEQWgK4YqoCqr0ihq0cvBi3uVpyy
         IvWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797483586; x=1798088386; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EEXVPbLTzDocZl+gpfaW8Q9xVL1ISm4N6YTKz5EmXI0=;
        b=jqh1ekcKwCBODpoWu/jiPtVgmrOhOhQYMiwXiXHEeQ3+PYPK9cZDN51asrL2sUkInP
         dqq8cGs4rgsLp2hUCveKXVG0Kduyd6QBUuqU2p+l4T0UwEaoMkx+jkq5UiO4c6G97Qkw
         nZw5irQXx67PZre39ngD/9+QT5ZcyDuZsOhTt3scQSoZaD9W5NRxRcEaVnTKOSIPy4Ph
         LdXgHb7fwO20BopN4fPpCZkGh16sgOclsqSRQmmuQ4VQsdvLjNAztAoGmvTcQgdUkLey
         tLudX7keJ/E9yXRtKxJw08ga58RhBRhV4HKb4r4HLXQze/oUMUon2+AAJYlCGiqs/82i
         v9RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483586; x=1798088386;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EEXVPbLTzDocZl+gpfaW8Q9xVL1ISm4N6YTKz5EmXI0=;
        b=OKt8407jKuGIrWJmwdbsEKdkeAJ+wPeoTjv3skzkuNkvxvyifYz81xZRhSxGfZn1D2
         JIwzv+oFMFs+zBDHkUSobw8n1Kq/EKYagYbDWEpA1OqNykAHAeJH7IuzJ7D6tHdTn9CJ
         Y/po8Py9sS4LqNPQqeiH8kvUDDUZqc3Uw6N3WrJ27LVVkzPHTm3CoK8U/a8/Z3PIneMj
         0dOOSvf9M5TPbLVQTR5mQ3rj9jVreF1ds8C/X8rc6aSOMlnRYXPTgbrCQNbkG0wlleap
         wjWfwsRbsLQe9gm4pL+kgVtalLOyu+H+pb78+LieVMFkiljOZWdCT3y9IMhpTBBpa4mS
         RyWg==
X-Forwarded-Encrypted: i=1; AL+hErHA5r+gmtTcFjc2DWBIR5eIl2cn+HQS64z25ohGpr4aLjZOACoZp6q1d2aEaPkBvqUhCL2boL3Nstwg2SKC2wK0@vger.kernel.org
X-Gm-Message-State: AB4q+uHOFejS+lCBpUJvHJBaMxK25qFmQxOLAYVJ4GtgaqViQZehR9Uy
	eluMMr+ahvjva6qlBvkAilXItm0epkAP5+bpwYozWaK16REiZbRz3JF5XGI0aVaPMxCELceFHyM
	AJS2TTKrYNbmWwYZmWV6fdjDcEPQw/7Q2xLYD35P+
X-Gm-Gg: AZFdTZcO7ieqBq+KQONqp+M22N/LL658/M7cFm8IjInRTVOIIyseNs+1vd9pGZNkPEt
	5kXktmBTIPmR6UmCx82+6BLWwYyrz3GMcrGwE6MjxVW79VqJc2CCC5Ia9Y6JKen5cksOakTBKsh
	6vEnJZoicIgAq8uGL8E9igPSIUXNrEDF4sD39g5pwXI8woGCJ+N+t4EBu/RhQZp0PCvjNYzpcz4
	/5mGPrQVrRQKKz/kS3IlFW2drWnkGVIXoSXqJh7s9lTR8WaCxfktEichl7W0P4PqN36QVV4pVIl
	zoTYaH4qesePGMqESAl3MOz5+EgpuSZbdeIIc95iFBC+ccPmxSHkooDteETzA4FK8n5NayeXJZG
	DkCM7yv38rZhtdw0xLpTzvZkmLy+wXJG/q1Cx5soTgUZxUzTYHr292wb5vw==
X-Received: by 2002:a05:622a:5e0e:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-56049fef42dmr7745651cf.4.1797483585386; Wed, 16 Dec 2026
 20:59:45 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216210357.1287996-1-namhyung@kernel.org> <20261216210357.1287996-15-namhyung@kernel.org>
 <CAP-5=fXJg6gGQdu5DW5jP-nU-H9M5t+OKnYAk7u90Ms-8AU0Yw@mail.gmail.com> <ayNn-n0oiQDdfuoY@google.com>
In-Reply-To: <ayNn-n0oiQDdfuoY@google.com>
From: Ian Rogers <irogers@google.com>
Date: Wed, 16 Dec 2026 20:59:34 -0800
X-Gm-Features: Aa3M54pELluh2ZiWYyv5mx7fXmNBfXXAknq3I2FgEbOiap0yqjnpOlE3omhl3e8
Message-ID: <CAP-5=fUzA36z212B_S3-R+871OiWmD9VeNLSrvTJ9i41qyE2cQ@mail.gmail.com>
Subject: Re: [PATCH v7 14/29] perf dso: Pass binary type to dso__data_get_fd()
To: Namhyung Kim <namhyung@kernel.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>, 
	LKML <linux-kernel@vger.kernel.org>, linux-perf-users@vger.kernel.org, 
	Alireza Haghdoost <haghdoost@uber.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:41=E2=80=AFPM Namhyung Kim <namhyung@kernel.org> =
wrote:
>
> On Wed, Dec 16, 2026 at 07:28:59PM -0800, Ian Rogers wrote:
> > On Wed, Dec 16, 2026 at 1:04=E2=80=AFPM Namhyung Kim <namhyung@kernel.o=
rg> wrote:
> > >
> > > Add an enum dso_binary_type parameter to dso__data_get_fd() instead o=
f
> > > assuming dso__find_binary_type(dso), and update existing callers.
> > >
> > > Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> > > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > > ---
> > >  tools/perf/tests/dso-data.c        |  2 +-
> > >  tools/perf/util/dso.c              | 33 ++++++++++++++--------------=
--
> > >  tools/perf/util/dso.h              |  3 ++-
> > >  tools/perf/util/unwind-libunwind.c |  6 +++---
> > >  4 files changed, 21 insertions(+), 23 deletions(-)
> > >
> > > diff --git a/tools/perf/tests/dso-data.c b/tools/perf/tests/dso-data.=
c
> > > index edcecc73235e615c..ad0fb5a904c36fa5 100644
> > > --- a/tools/perf/tests/dso-data.c
> > > +++ b/tools/perf/tests/dso-data.c
> > > @@ -108,7 +108,7 @@ static int dso__data_fd(struct dso *dso, struct m=
achine *machine)
> > >  {
> > >         int fd =3D -1;
> > >
> > > -       if (dso__data_get_fd(dso, machine, &fd))
> > > +       if (dso__data_get_fd(dso, machine, dso__find_binary_type(dso)=
, &fd))
> > >                 dso__data_put_fd(dso);
> > >
> > >         return fd;
> > > diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> > > index 4b2153a02e42177e..beba06b1ed4a3983 100644
> > > --- a/tools/perf/util/dso.c
> > > +++ b/tools/perf/util/dso.c
> > > @@ -1129,8 +1129,19 @@ bool dso__data_is_open(struct dso *dso, enum d=
so_binary_type type)
> > >         return open;
> > >  }
> > >
> > > -static bool __dso__data_get_fd(struct dso *dso, struct machine *mach=
ine,
> > > -                              enum dso_binary_type type, int *fd)
> > > +/**
> > > + * dso__data_get_fd - Get dso's data file descriptor
> > > + * @dso: dso object
> > > + * @machine: machine object
> > > + * @type: binary type of DSO data file
> > > + * @fd: pointer to store file descriptor
> > > + *
> > > + * External interface to find dso's file for @type, open it and
> > > + * returns file descriptor.  It should be paired with
> > > + * dso__data_put_fd() if it returns true.
> >
> > nit: It may be clearer to say that true is returned on success with
> > the fd being set to the new file descriptor value. Perhaps the API
> > would be simpler if the file descriptor were returned, with -1
> > indicating an error. It makes the 'get' and then 'put' scoping a bit
> > unusual since the put is conditional on the return value of this
> > function. Could we just skip inside the put if the fd is -1?
>
> I had exactly the same thought at first.  I guess there is a historic
> reason for that.  IIUC 'get' and 'put' contains internal locking so it
> needs to be called even if 'get' failed.  Will update the doc.
>
> I'd rather not change the API in this series as it's already grown up
> too much.  We can revisit it later.

Makes sense. Thanks!
Ian

> Thanks,
> Namhyung
>
