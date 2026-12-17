Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491751;
	b=rONzNSCojPwlq5ugN/PT32NnZHaiWN5dUWCMt/DL01ScNSC2vT2HDhigiJ4FV/MU/B0q
	 ITg4P+WuWTVSZIU6yAb+/hPrVV5iSgaRBgKQYqVpDqj7WTshcGdH6u3CkWKLM3wMOjVv2
	 NCeqKog4a3eGgiMT/8ORFVO8plgIaj8FSTI9mYnBZPPcd2uAyqDqoJt13eevxF/nZxWP3
	 jb0o+57Oz0MQhEMDQDzMqA8omxGGfSkbgs9KFWp8jITlVPbG0DxIRGdUFDOdROwTp74RX
	 0QNZrq7+VIdDIZTDgVnzLaHUTnQE6hZGPsO6Hfj4lgJLlp0D7EMofgCMJ1MMjuhOZIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491751;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nudY/rnOfNTaDVzTkDxM0Us35f2KV6aDVJ2LxDa8/jk=;
	b=lNorPHHIlCtqOSBRrV/m/73mfNVJAArLDZsT2J5q91EcxIrdUXLt6zOcw7vCiOgkSwkW
	 k+qpSXzda2RZHGlhH25xQtjskf3k3caL1BScsGeSc/RciJ7id6qpkYHKYYUQhb331s0PS
	 jC1KRMuZjE/OHQUcznoZjACznJYIYC1Vl1GJaGG0HFD7bEaMDFadml9Nu1Lk6avGm7L3z
	 QYEt0+MtgEvMx5in3cpLapBtKzPZahUFc47Y3i/X9UgWIDEeRvZsRS/gf+yPL18rmhdzJ
	 oX+4Tz/FOHwtJ8kz04RicLWzEbKkCd3D30vIpU8ctlBBcliFiXC3e3CZoCzvtJ3ZfpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tw/QDNxs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A415606A31D;
	Thu, 17 Dec 2026 07:15:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tw/QDNxs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1341F0156F;
	Thu, 17 Dec 2026 07:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491751;
	bh=nudY/rnOfNTaDVzTkDxM0Us35f2KV6aDVJ2LxDa8/jk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tw/QDNxskDpHlZe1Jc/fe+SbPkQQEq0znDqVtn+W03LWZVYn9OtTOARkrfcwTIG1Y
	 YJE3nmz3LCZxeQsID7Z+QcEJyzeRZqNUaeEhCRkrFyoxnZqQdQsL3sY4Oqt2Euv6Wq
	 42H9E+m0LkhqXz6dNams5G4IyrlWTPTFk3SbfvyCvrgC7MSjOejTJj/gfn0wyeOtON
	 Bq9PT/yyWn1Icq3dIt40fyrzsldZbHSAQ6OBHArUqgRq7R8bON/dosK1qpjbxb4u5+
	 +k2qFmijhDepn3ABdLf/wmQ7eod7UwyLv5dEnhElQqU5alRN/r0j0hoZh/5+yURGsP
	 P4QZrSL8swWIw==
Date: Wed, 16 Dec 2026 23:15:48 -0800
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
Subject: Re: [PATCH v7 21/29] perf dso: Allow standalone DSOs in
 dso__list_add()
Message-ID: <ayOMJMAUUMoJRDi3@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-22-namhyung@kernel.org>
 <CAP-5=fVktEzPESq=69VXFg00Z__Pf-s3-oBgJcQK6S7btWfxpA@mail.gmail.com>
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
In-Reply-To: <CAP-5=fVktEzPESq=69VXFg00Z__Pf-s3-oBgJcQK6S7btWfxpA@mail.gmail.com>

On Wed, Dec 16, 2026 at 07:44:36PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > dso__delete() calls dso__data_close() before freeing the struct dso,
> > ensuring dso_data is removed from dso__data_open before release even
> > when the DSO is not part of a struct dsos list (such as dso__new_map()
> > or unit tests).
> >
> > Drop the assert(dso__dsos(dso)) in dso__list_add() so lazy symbol
> > loading and other callers can use the DSO data cache on standalone DSOs.
> 
> Eww. If we have a standalone dso why not have a standalone dsos owning
> it? The assert's intent is to avoid leaking a DSO.

Ok, I'll add a standalone dsos then.

Thanks,
Namhyung

 
> > Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > ---
> >  tools/perf/util/dso.c | 11 ++++++-----
> >  1 file changed, 6 insertions(+), 5 deletions(-)
> >
> > diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> > index a047cb45da77c9f3..19bfd39da927ed26 100644
> > --- a/tools/perf/util/dso.c
> > +++ b/tools/perf/util/dso.c
> > @@ -543,13 +543,14 @@ static void dso__list_add(struct dso *dso) __must_hold(&dso__data_open_lock)
> >  {
> >         struct dso_data *dso_data = dso__data(dso);
> >
> > -       if (list_empty(&dso_data->open_entry)) {
> > -               /* Assume the dso is part of dsos, holding it live while on dso__data_open. */
> > -               assert(dso__dsos(dso));
> > +       /*
> > +        * dso__delete() calls dso__data_close() before freeing dso, so
> > +        * dso_data stays valid while on dso__data_open.
> > +        */
> > +       if (list_empty(&dso_data->open_entry))
> >                 list_add_tail(&dso_data->open_entry, &dso__data_open);
> > -       } else {
> > +       else
> >                 list_move_tail(&dso_data->open_entry, &dso__data_open);
> > -       }
> >         dso__data_open_cnt++;
> >  }
> >
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
