Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642387;
	b=a9LJ4oq1Sbvli6qixOmVaujgSvnOf07yNhXCEBpLLyqWH2ZjDOa7jz49fty8XKcs8UoM
	 BzikZ/e9Wz+wiczNQQ1lhHWwmrrogNKarxe6PTwR8eEC0KPD27a0IgaNlyj6hGkLOkPds
	 1gAHyXPOXl+X2Ig2ABZK59UU95Q8T/vGIMLUwSEzoB1loI8tfU73M3+XxVpv/5Hemcv8u
	 +b8gUgb5MonS88jxNEm1hJnQeoIZeszI33peHtjk2vdbulqzH82pMF2glXAx1hyJpnzwG
	 cz5xSAuSkDlcbRyrLJ2OAUpFeX+/LVZnL7h499gB19VQ8RFPmUnS86MzhjYF/OLYcHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642387;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yDqaPMm4XJUnJdibNVFge+BCVY6+PkwarolUHQaC78s=;
	b=3/6YDZvO/OjEHBd6TSH6SIHgJtcTxGos1cGNCyI9p3DWrXyXluF7R88yF/hoYntsh5fK
	 DpQ365wtpcbN2QaDoKx89TdR8YzleBqRFEu+MlPDVVuFGA3V6PcQAJPq86ociUvrIbQPM
	 qw5FOgTFfhgwzaZLcG+f+xXOCS2lJ/lW9X8qy0onZviKgqBOKCCdPUFP/2UC+Mx1k9gLH
	 MsFSp9QjkKiXyad0D0aZtQEC0KogWa0nLNtUNrhpHMd5LnRbKdL7btaZvTbcIQNY6I9Ke
	 yAim0W4kYU1cC4HZRJly6gMvxCfowFg0lspQSZ4ngd1l585vPSXQyQRQAqxZQuxlNXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=g6VoHQpQ;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9133E606A31D;
	Mon,  7 Dec 2026 11:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9133E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=g6VoHQpQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=yDqaPMm4XJUnJdibNVFge+BCVY6+PkwarolUHQaC78s=; b=g6VoHQpQD4+yD0fdEPU6L3RXVk
	1jSG6dZke8/YEeSaG+4Q/1zmK9q8h9LMYD0rdsUvGAztm+OhimGjIqhdUsHjOkQEQKhUVX/Fc3GuQ
	IYHTuBI+vaADwZSiJNX06KCtmJWY/m1AQRk9mhYPvoJVMNZ7cJfhvqWS3XsNFuqWw2wJtpkQeWv2m
	trcPblS7GUyvJtSt/ue7KkKkQ8akzyELEm2u0MDf6Kq+/bg1BvAfnqvCbs/rY59SyzIIbj6MrCKqk
	eSIVdLJgwteO+UPAWSL8gR3KrcMEWOiAKqafr4PVI8KJXCuSAp2J8Dn8IGl/v62RwK7pVSduUG/SU
	X3e3aLyA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWkt-00000008xQ2-0XbS;
	Mon, 07 Dec 2026 11:19:39 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 0165B300178; Mon, 07 Dec 2026 12:19:38 +0100 (CET)
Date: Mon, 7 Dec 2026 12:19:37 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
Cc: Oancea Catalin <john3@mailbox.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org, shicenci@gmail.com,
	Ravi Bangoria <ravi.bangoria@amd.com>
Subject: Re: [PATCH v5 1/8] perf/core: Disable the PMU of the context in
 __perf_event_period()
Message-ID: <20261207111937.GM2668564@noisy.programming.kicks-ass.net>
References: <20261205133221.3294-1-john3@mailbox.org>
 <20261205133221.3294-2-john3@mailbox.org>
 <6f73dfb0-7948-44e0-a4e7-1d6e05d4ad2d@linux.intel.com>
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
In-Reply-To: <6f73dfb0-7948-44e0-a4e7-1d6e05d4ad2d@linux.intel.com>

On Mon, Dec 07, 2026 at 09:38:50AM +0800, Mi, Dapeng wrote:
> On 12/5/2026 9:32 PM, Oancea Catalin wrote:

> >  kernel/events/core.c | 9 +++++++--
> >  1 file changed, 7 insertions(+), 2 deletions(-)
> >
> > diff --git a/kernel/events/core.c b/kernel/events/core.c
> > index 4ab3919ac78e..da4f217d633e 100644
> > --- a/kernel/events/core.c
> > +++ b/kernel/events/core.c
> > @@ -6564,7 +6564,12 @@ static void __perf_event_period(struct perf_event *event,
> >  
> >  	active = (event->state == PERF_EVENT_STATE_ACTIVE);
> >  	if (active) {
> > -		perf_pmu_disable(event->pmu);
> > +		/*
> > +		 * Disable the PMU of the context, which for a software event in
> > +		 * a group with hardware events is theirs: their NMI must not
> > +		 * throttle the group while it is unthrottled below.
> > +		 */
> > +		perf_pmu_disable(event->pmu_ctx->pmu);
> 
> Is it safe to only disable the event->pmu_ctx->pmu? If the event is a
> software event like the cpu-clock, it's add into a hardware event group.
> Although the hardware event PMU is disabled, the software event PMU is not
> disabled. It may be not safe to iterate the group in the unthrottle.

It is safe vs cpu-clock because that is an interrupt, and we have
interrupts disabled here.

It will not be safe vs anything that uses perf_sw_context but generates
NMIs and is not disabled by whatever hardware events it is grouped with.

So this will mostly work, but has sharp edges that might bite. The safer
option is indeed to disable both PMUs.

> >  		event->pmu->stop(event, PERF_EF_UPDATE);
> >  	}
> >  
> > @@ -6580,7 +6585,7 @@ static void __perf_event_period(struct perf_event *event,
> >  		 */
> >  		if (event->hw.interrupts == MAX_INTERRUPTS)
> >  			perf_event_unthrottle_group(event, true);
> > -		perf_pmu_enable(event->pmu);
> > +		perf_pmu_enable(event->pmu_ctx->pmu);
> >  	}
> >  }
> >  
