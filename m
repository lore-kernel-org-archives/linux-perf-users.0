Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804392;
	b=AzAIv/qaMh4gzqjS29Flw4pfv1uij2hwkiFcb8x/JS08VElJUq3UFTCWZtbJF4adjhu9
	 WfgwSRtf6Q2hw07pA/QxlHGjYkNDn9QkTY6AVIh2W5x+xIoPNFcQKwPH/oreoU+DpdnSw
	 jOD+jMtioB/fAKGOJtGD8kgIzgbBjBdecgSBdvhuw934jm+f7mkIhSwzc1SWOQypEjYww
	 nqYRVfJyE5m+j6LvNUr1cXAaOexijKxlospeE164ktzJT7y3sQiLK6tleeoLwd+BJOhhh
	 ShAPATF7XtTx813nAN+hACxrGr6B8rV6shuQzaMFYgooYAZdzhsymV30jlXkmRskk1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804392;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9Jqmwq2X2277hOuLf88mtnYnz8TIK/lnQ+s9Gzoe0Xc=;
	b=TWxOvk1GcZBYBujilo2y7VPPQjvrjA0gtbOESISL2h/vfXMt2ZHDAls7WjUzmIw5+zHA
	 dzetkVGHE0jmNL9VPyypjBRvT1VtOVyQEgFOat8KmFX6zrZ/IFkMIwXmKXC4aAXhOCRXs
	 UKR1GNNZVSca1XsaaHUJYr5Kutl/CvHo4VBpTkzLxa7fwATezUjj9VGbqkCnjTAAZZOmp
	 fS4qP4f9YVuPt32WNUhBHyACR2g3NBCWEb/kuCuOrvYvg0LJlPF8dKOpYN+BOcVyaY1Gi
	 Xw+IUElSJxiCCLNAuqBZ/0w5/fzFjz2B7lZqCNF+P6KroNW7yHh2MrHVUYwNFfh/njQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=SLH1vVY6;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25030606A31D;
	Wed,  9 Dec 2026 08:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25030606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=SLH1vVY6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=9Jqmwq2X2277hOuLf88mtnYnz8TIK/lnQ+s9Gzoe0Xc=; b=SLH1vVY6m0yqapeyY0VLD0VnXe
	+AEiFGYptoCj49hFMbN40ZyA1rqLQORSYz++JlbVUbKLr3fFTWRPz5Vudtw4HLmQZE1k/EzgPPAEH
	iZi3NBDm+DaNUU+gGuZ04Y0g6oL9858lxfJdCNUPaj+2VVDBrg/ySmT9kJMP/J824NHhMxxuLaKny
	S/jtqD3QhHhSR00egAj+l6Wp/i7LWre7Bzokt44w2svUvo0vZkpSrviXOKndJ8ML2EVMxaWFe4ADS
	GSAQ6Kd1lZ6wEzBGqsfgobIY+/Zhmy9Q+2md8nNFzPHn2EK71LvUhUoXXIvYlKR72f5c6GIG1OQDU
	6E6HXslQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCtp-00000002ipb-1C8N;
	Wed, 09 Dec 2026 08:19:41 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id B746030033D; Wed, 09 Dec 2026 09:19:40 +0100 (CET)
Date: Wed, 9 Dec 2026 09:19:40 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Weiming Shi <bestswngs@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org,
	co+6bf73c6ff8ad908c@bugs.sh
Subject: Re: [PATCH] perf/core: Snapshot cgroup pmu_ctx set across
 perf_cgroup_switch()
Message-ID: <20261209081940.GB2668564@noisy.programming.kicks-ass.net>
References: <20261208081151.347658-2-bestswngs@gmail.com>
 <20261208112650.GU2668564@noisy.programming.kicks-ass.net>
 <CANgPUi0Byb90-0=+pX-HZj6QsPh5Q9exf5uJW-R=TB34kW8qaQ@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANgPUi0Byb90-0=+pX-HZj6QsPh5Q9exf5uJW-R=TB34kW8qaQ@mail.gmail.com>

On Tue, Dec 08, 2026 at 09:05:17AM -0800, Weiming Shi wrote:

> > diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
> > index b52348eca6ef..e21abd652350 100644
> > --- a/include/linux/perf_event.h
> > +++ b/include/linux/perf_event.h
> > @@ -972,6 +972,7 @@ struct perf_event_pmu_context {
> >
> >         /* Used to identify the per-cpu perf_event_pmu_context */
> >         unsigned int                    embedded : 1;
> > +       unsigned int                    disabled : 1;
> >
> >         unsigned int                    nr_events;
> >         unsigned int                    nr_cgroups;
> > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > index b9053434ad0a..9f465d022f51 100644
> > --- a/kernel/events/core.c
> > +++ b/kernel/events/core.c
> > @@ -807,8 +807,8 @@ do {                                                                        \
> >         ___p;                                                           \
> >  })
> >
> > -static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
> > -                             enum event_type_t event_type)
> > +static inline bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
> > +                                    enum event_type_t event_type)
> >  {
> >         if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
> >                 return true;
> > @@ -831,8 +831,11 @@ static void perf_ctx_disable(struct perf_event_context *ctx,
> >  {
> >         struct perf_event_pmu_context *pmu_ctx;
> >
> > -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> > +       for_each_epc(pmu_ctx, ctx, NULL, event_type) {
> > +               WARN_ON_ONCE(pmu_ctx->disabled);
> > +               pmu_ctx->disabled = 1;
> >                 perf_pmu_disable(pmu_ctx->pmu);
> > +       }
> >  }
> >
> >  static void perf_ctx_enable(struct perf_event_context *ctx,
> > @@ -840,8 +843,18 @@ static void perf_ctx_enable(struct perf_event_context *ctx,
> >  {
> >         struct perf_event_pmu_context *pmu_ctx;
> >
> > -       for_each_epc(pmu_ctx, ctx, NULL, event_type)
> > +       for_each_epc(pmu_ctx, ctx, NULL, 0) {
> > +               if (!pmu_ctx->disabled) {
> > +                       /*
> > +                        * Warn if we would want to enable a context that
> > +                        * wasn't disabled first.
> > +                        */
> > +                       WARN_ON_ONCE(!perf_skip_pmu_ctx(pmu_ctx, event_type));
> > +                       continue;
> > +               }
> > +               pmu_ctx->disabled = 0;
> >                 perf_pmu_enable(pmu_ctx->pmu);
> > +       }
> >  }
> >
> >  static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pmu, enum event_type_t event_type);
> 
> 
> Hi,
> 
> This still leaves ctx_sched_in() in perf_cgroup_switch() skipping the
> pmu_ctx once nr_cgroups drops to 0.

I am confused, there are no events left in that context, why would we
need to schedule it in?
