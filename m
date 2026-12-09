Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804486;
	b=F9DSsnWueoCbdjy36hGYLFBDBhBXPNKrXdrsXxGuhUzfuVig+FMgQPuvEexsvuxA5D4M
	 5uKMevV2d/2Tlch91i+c5GKEnPILX7w8HXKZw10toq9My0dB8MeQ07PYPdeE0MAW6Kk3X
	 bQOMwc8K8sQC5yqMhmTf6+giE1Xi8gWc3J3HB/cRfaaT4vbfAdTd6sIpxnwwT3LRUFnrs
	 /dsr6RBWTSaJUYqkXQn7baBDm1H9cTQUsx4BauKP9OunjEZet5S0x8GI3fTf5yK53BRj4
	 RpKePiNhsE3U+098pUV7R22DpP21yd9SsnhjdX10LBdbkW9xJFNbWcl2jFoXzilZoLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804486;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=GfltduVfOviI6dujCZoyo2TyZHe8n0g2M9d9BmWxfl4=;
	b=aSzqWVoy+aMutgOOfLENL9/0ynC51m12EXCYroNfHjXlxsG8t8dnvnpEPHiNb4uSsL+/
	 BdtVcZwji4Ux8DpNfu7y7lAfSl830DKYEQMHoplpDXo3T3xRmdFPOse3guAsyX16r1Mly
	 U89zMNaCwT/JClcI9G+N7tidMo/5E3hz+lEtqsf4xJhhdhv1HwaAU7ZEXsWHMWakX55OZ
	 VVtLFUfo+mBtJ0LKKSGKcr5ISnZVtICNGICjyyHI/6bulwXkXJ6REtIcWjkI+mN7SRsB3
	 UvRPCunvMhOkzJaZP3d/26g1U6S2Pin0JfQcOVRGARfqJJ4EsWQYk7wuTmNSIf0UQYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=JOtKghPl;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F92C606A334;
	Wed,  9 Dec 2026 08:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F92C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=JOtKghPl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=GfltduVfOviI6dujCZoyo2TyZHe8n0g2M9d9BmWxfl4=; b=JOtKghPlNGcTC9h6+E4+FlIdBU
	EFXGI/dJzUxagC5bGSZPlnTmNI2XREk/++L8QWKJfITeGm0f7cp+ZeGqSpw+GutojGtN0AiLvUnCZ
	jIYCaZbJV8QqRbKDUpzgOGCfEATa9SR2D+e7IZxBykRZv+G2yjD3vF3t1n2dAja4iCit4SOK5V76q
	Ao0hcwoQcZCf9d23r19QB0/jur5JYmux5c9N8cvbSNw6ZHJDCklhrnOK1vaRsGfTvgvQjCt45e3Ii
	+4wrNXlTXLgFpupACDhvS1h1s0wpIWxYv9pmRHwCL0+kNgxidERRO1FOpkXzjXReRC7Uc0cLO//+W
	IvXIbH2A==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCvS-00000002m0E-0LXF;
	Wed, 09 Dec 2026 08:21:22 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id A09E03003DE; Wed, 09 Dec 2026 09:21:21 +0100 (CET)
Date: Wed, 9 Dec 2026 09:21:21 +0100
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
Message-ID: <20261209082121.GC2668564@noisy.programming.kicks-ass.net>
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

> This still leaves ctx_sched_in() in perf_cgroup_switch() skipping the
> pmu_ctx once nr_cgroups drops to 0.
> 
> ctx_sched_in() also walks for_each_epc() with EVENT_CGROUP, so if
> ctx_sched_out() (or the EVENT_PINNED pass) drops nr_cgroups to 0,
> ctx_sched_in() skips that pmu_ctx and leaves any non-cgroup per-CPU
> events that ctx_sched_out() just scheduled out stuck in INACTIVE. With
> your diff as-is, a non-cgroup flexible event on CPU 0 stops counting
> after the cgroup switch.

Ah, reading is hard. Let me wake up and think a bit about this.
