Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237136;
	b=XX21cnIG9EV5+v5R6gLovhgTQqsEjEDUXvcH+Xfpq8otQmIANpsXh/cHsPYsbNWcn8PW
	 K/zlAgN96NKzpP2JlqJ3loFgTN8mGKpn50poE9omZ8TltfdhHpwLTDDSfcwmQf10GY5cD
	 krTWodW4Qsd97RIaRhqz2XuHmpoBnuot0l2Si+G67xfRRSzcKfr5y53IqBL/0Ev9GVcug
	 nI/FEMLfHSAglirONkhylv0ODxBWdE3JnzgnWy6HNdRcRN5B+GmAlgToTB8WhB67SBYPq
	 iFwiQQILZcvhy9yvalb9XzZJuoFV9ictE3A3urCxzlE/zvihrjtBdYIwI8m1CGCSstA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237136;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=0ILwladnmujynTFvC/NVOdKSqee0w96KWV43rN7n5Vw=;
	b=3QM57AGxPT3MrBn6yFexys9g9+dK88B7u5VFSiJrAA7V6JXgk/3nLvIRNw/dTypqENCT
	 ucuuzYIYESfxGRv4EKILuL/uKDH/WLoNnV+y6kCQyKTmESR1l8EI4s6cJvgg5mw88aZLQ
	 b8dF7nqzeF205w3z3ff/fkoganAsk+LNGJScGzhYWvUYOLgtZ8eXf3kU29RFoQDjTFWKD
	 /VMqbwu+OyYoGve5x/0SJkjko8Iu1q2CkeSQUVzCD5KzWfaCX4ASRoCKZuKAz+8C9UeAV
	 IWQd3OambN24w/R3d3rZLvf/eCdiW3f/qWrT2oImva939jF/fGJak6D11y2JgHUxkhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dY8LhZTn;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7274606A31D;
	Mon, 14 Dec 2026 08:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7274606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dY8LhZTn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=0ILwladnmujynTFvC/NVOdKSqee0w96KWV43rN7n5Vw=; b=dY8LhZTnSYyVoy8hT9hjLZH8or
	IHHSwQBmOc+qJJqpHFE+Ak7FfhXIBsYUR87G1XjcQVSxyZH6zpXO7DmKE0/hm49Zj97RjimzhXwNh
	QqGNIHIsUI1GgnZgfWm/Su+oPdUKQ27u02rLxhxY2rv/5XLVvfKjP6ObClovumBukd3/qZr8w/56e
	zK4+Vf9f9vRzyEe/XzsxYiczuH5V/NbM0ynnpErcpvW9bT76AmRoljW6ISgLo5G1pfZfLQMqhHbkY
	KfJoW4NSTAzwtsA69JjN3C9fqtn7ZbiIWSSjmn8kq3LT3CsovfVJwpPL15+3lFobkwXA0UwoTEwl/
	7v2ofZsQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1TY-00000004QNS-1KYu;
	Mon, 14 Dec 2026 08:32:04 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 92BE8300462; Mon, 14 Dec 2026 09:32:02 +0100 (CET)
Date: Mon, 14 Dec 2026 09:32:02 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf/core: Expedite the grace period that enables
 perf_sched_events
Message-ID: <20261214083202.GI2668804@noisy.programming.kicks-ass.net>
References: <20261214-feat-perf-sched-events-expedited-v1-1-77080f702c9e@linux.dev>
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
In-Reply-To: <20261214-feat-perf-sched-events-expedited-v1-1-77080f702c9e@linux.dev>

On Mon, Dec 14, 2026 at 02:48:01AM -0500, Qiliang Yuan wrote:
> account_event() enables the perf_sched_events static key when the first
> event that needs the context switch hooks is created, and waits for an
> RCU grace period so that every CPU runs the hooks before the event is
> installed. The key is disabled again one second after the last such
> event is gone.
> 
> A perf_event_open() for a task issued after that idle second, as done
> by every "perf stat <cmd>" run, therefore waits a full grace period of
> several milliseconds, while an open with the key already enabled takes
> microseconds.
> 
> Use synchronize_rcu_expedited(). The key is enabled at most once per
> idle period, so the extra IPIs are rare.

So I loathe the whole expedited crap with a passion. Its just wrong.
Also nothing here explains why its a problem this first event takes a
little longer.
