Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642713;
	b=rlxwP6WDvia1FCqCb3uWF4cCIf9sQDEpyxJuSM01BSFxpUiNXNK96z7ljB78l1fC44gz
	 NcXxaSTHwwHjGhxHq2jV+/WII4nX2CIC5L0sIkTQj3byaVTelYcjY4XdeqZgyQvv2QQVT
	 3J7aGcZeGVZZsq6++UHbF4J7Jot5NfFaSO+hsK8D4vDCRt0eIjD/LQscR2gZWaxQaQtMb
	 cxOJ+hvqyyQKTqQ3P1Jau5oJLNHBnjAF5YClLWgE9uFHXAb88tLtH5SZpGNoz9vmWtk0r
	 o82QbxJoGCH/UMnjEO9bY0yxytRr9bOCiUBt/A7l+RS49dUDThIOps8Ipd+r1BGTuIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642713;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jMQCL4/ye3f5MgP73yud88e7A3L8qAJf1TjXSYwQGbI=;
	b=P2LmH41x3FAmeb5d+LaxPmrJg4vg1tcGaoELzHnsbWmwmcenYDkTu02gTtH+6Q/8jLVP
	 IVtROsprlN0KsQqBIKlnTOphb99h8sHuClx2WNyfZiLhOwSvjf9EkesCnsvRD/bGa0mOg
	 0yDMLsbCY36WPLFzJ0S5nIu0s6tbMU0/GDD0cgHxcHWbtTd1AFMR3SK6ku/FxkNqxSzV5
	 YcR72ul49RGARTjFHQG3SXAV2+N+PDwF5R+LYVVuYvk6sl/+sn7GEGXy7/48gu6IKGrfs
	 xLXmclIrrNH51SSOMvG6cNdEvPCl1YfqIHGIEYdsZbuzhe4s9gX9gv+irFJJ7xgfyJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=eBvtXtZT;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00836606A31D;
	Mon,  7 Dec 2026 11:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00836606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=eBvtXtZT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=jMQCL4/ye3f5MgP73yud88e7A3L8qAJf1TjXSYwQGbI=; b=eBvtXtZTNeb9prYT+fR3icY4Tj
	rBhgn6AM1zPPyYeBkD4LWO/jvCB2cjuYpWFSaJuxVn4grUXYH6WtAqjPHl1QpVGnnFURMBdYgvRh7
	mMJRTv3cb0PoyDZCA50TmWuf2k76PszFTA1bW1Wfs2SM8Tp6HcATACOguZUGriVeMCbozftF/JcO+
	5+Ax7/4mAUiF1cZlZ+9XNkXjCaZWAY7bTGuSAL8vhqC1muCp/LXGVXffGXbw0s4ohrRgbP/9rHp1f
	FjKJLORDbVKaVf0bhKvu5Rp8PFsPHmIGG1MkUMSYIQltGCtNdufD647GR/OTTiianSlNAvVKgUUMh
	xarv91EQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWqA-000000095jo-29LQ;
	Mon, 07 Dec 2026 11:25:06 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id F164B300178; Mon, 07 Dec 2026 12:25:05 +0100 (CET)
Date: Mon, 7 Dec 2026 12:25:05 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Oancea Catalin <john3@mailbox.org>
Cc: Ingo Molnar <mingo@redhat.com>,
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
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: Re: [PATCH v5 2/8] perf/core: Do not account overflows of a
 throttled event
Message-ID: <20261207112505.GN2668564@noisy.programming.kicks-ass.net>
References: <20261205133221.3294-1-john3@mailbox.org>
 <20261205133221.3294-3-john3@mailbox.org>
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
In-Reply-To: <20261205133221.3294-3-john3@mailbox.org>

On Sat, Dec 05, 2026 at 03:32:15PM +0200, Oancea Catalin wrote:
> A throttled group can stay stopped when the tick should start it
> again. Its events then deliver nothing until the task is scheduled in
> again.
> 
> A throttle marks every event of the group with hw.interrupts ==
> MAX_INTERRUPTS and stops it. The tick unthrottles a group when it
> finds that mark on the group leader. __perf_event_account_interrupt()
> counts the overflow of an event which is already marked like any
> other, and that overwrites the mark.
> 
> This happens when a software event throttles the group of a hardware
> leader. perf_event_throttle() marks the leader and then stops it, and
> an NMI of the leader in between accounts one more overflow:
> 
>   software sibling                    hardware leader, NMI
>   perf_event_throttle_group()
>     perf_event_throttle(leader)
>       hw.interrupts = MAX_INTERRUPTS
>                                       perf_event_overflow()
>                                         hw.interrupts++, now 0
>       pmu->stop()
> 
>   tick: the leader is not marked, no unthrottle


>  kernel/events/core.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index da4f217d633e..bfeabcd906f2 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -10778,6 +10778,15 @@ __perf_event_account_interrupt(struct perf_event *event, int throttle,
>  	int ret = 0;
>  	u64 seq;
>  
> +	/*
> +	 * A throttled event can still report an overflow: from an NMI before
> +	 * perf_event_throttle() has stopped it, or one that was pending when
> +	 * it was stopped. Do not account it, that would overwrite the mark
> +	 * which the tick needs on the group leader to unthrottle the group.
> +	 */
> +	if (unlikely(hwc->interrupts == MAX_INTERRUPTS))
> +		return 1;
> +
>  	seq = __this_cpu_read(perf_throttled_seq);
>  	if (seq != hwc->interrupts_seq) {
>  		hwc->interrupts_seq = seq;

This adds more branches to every overflow. Would it not be better to
disable the context pmu in perf_event_throttle_group() instead?
