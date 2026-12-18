Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579959;
	b=bNGVKMxspEIUimSfm5/dKTCBY1wukpwcl+LIa91ucsvj/Xin2fVVhwoR+PjqkN/lrVLp
	 l8bI2+LFt04ng0ecL5gc/vDlAeUQ1TvAYwkVwOmUFRLBMg6pjgNUj+1h7BJaD+taLlLOC
	 WwS7h6gjlQmOB4A47Lzur14raK4hL6mBtso270ZXvZZoHNKpaZWhavNTCWSyORXhF5iZg
	 GAhWE1rbJJevtcALzha6l77ujcvF9wpqT94ioE99E0X1bN8zsxGk9h+gBBCgdcLWopE4o
	 xYOyX/xOFWlURBu0Glg4XHnxUKvymZkCJFXY6izNLvQR4w+ATdpAYJ/1ttRZtgOM3hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579959;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yZtibaK5tOXKjiDlstFn1T2IOiQ7/rR+sWnG0DLfytg=;
	b=z/J7VcfmA4tHln7MF4hor1p3DbQlf98hN58+F8BeMzw7dbXAw8opLkIJFeNmebYoA8uI
	 Rnlfe41oR/E1ILB37XcAGEA8Td2ORWGrm6ZGSFoCu2qagoq3lcWHflL+gTJjYCHq5KgHc
	 HMQ2GPHM66kPLzZaIygcP2vr5NDt5768jf8nT9REjsWJ9aaJmDCGCrUEeQbcvsumiHA3X
	 e0CZRXm5A8HOrD17pQxQuMpr7f3abR++xr8prf5QFVHkGVa4C5JkDhjevG3JfmHCOwQq9
	 HjXSXa78pSy1kQ2RPiZ2bVUhUqiGoINlZ0W8YgNaOupch3ZtoFtCCARKhGa4p40D8ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yhs9PgJi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F28DA606A32F;
	Fri, 18 Dec 2026 07:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yhs9PgJi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380C11F000DA;
	Fri, 18 Dec 2026 07:45:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579958;
	bh=yZtibaK5tOXKjiDlstFn1T2IOiQ7/rR+sWnG0DLfytg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yhs9PgJiGdZmSvvW97P+9CXxcz7k7vcBHOEIL6Uexcd7ZlngDhV8BW6XiqsyyEq7L
	 QkFdWvYXzGTZPHeO/PBbx3Tf1ZvbHO1yTNcNTE7z/4VbVnqb0vEz+Jfkp2zKhz2Fdq
	 dsSr3LviSvGu8+1Q0fsoflLxipeCa19/bY2w0PM09lmW6BcsHZkJJIoYEsaabE8KBy
	 eQB9ueiJ7ihJvH8zlFjybpDBpkJJW26pFffvRQnnXQ8ltg9pRUJsPDJ9t4RNUXaCja
	 TWJAH/QON/MZc+MsMELTdsUdE8oZ2Jwhx/+mxjzE59oM+/jaSiq9uT+hcHUODIUQUA
	 muqpv2ImEXPJQ==
Date: Thu, 17 Dec 2026 23:45:56 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Ian Rogers <irogers@google.com>, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v5 06/16] perf pmus: Pass struct perf_pmus to find helpers
Message-ID: <ayTktJLp_S8vu6t8@google.com>
References: <20261215234834.2625121-1-irogers@google.com>
 <20261215234834.2625121-7-irogers@google.com>
 <sashiko-outbox-271647@kernel.org>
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
In-Reply-To: <sashiko-outbox-271647@kernel.org>

On Tue, Dec 15, 2026 at 11:58:19PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf trace: perf_event_attr___scnprintf() hardcodes host_pmus()
> --
> 
> commit a546d783490948fa37b29decadfdd42b05004dce
> Author: Ian Rogers <irogers@google.com>
> 
> perf pmus: Pass struct perf_pmus to find helpers
> 
> This commit updates perf_pmus__find(), perf_pmus__find_by_type(), and
> perf_pmus__find_core_pmu() to accept a struct perf_pmus * argument, and
> updates callers (including perf_event_attr__fprintf() and
> perf_event__fprintf_attr()) to pass the appropriate environment's PMUs.
> 
> > diff --git a/tools/perf/trace/beauty/perf_event_open.c b/tools/perf/trace/beauty/perf_event_open.c
> > index bfdf322c6ede7..5977c06f8da2c 100644
> > --- a/tools/perf/trace/beauty/perf_event_open.c
> > +++ b/tools/perf/trace/beauty/perf_event_open.c
> 
> [ ... ]
> 
> > @@ -75,7 +76,8 @@ static size_t perf_event_attr___scnprintf(struct perf_event_attr *attr, char *bf
> >  		.bf	 = bf,
> >  	};
> >  
> > -	perf_event_attr__fprintf(stdout, attr, attr__fprintf, &args);
> > +	perf_event_attr__fprintf(stdout, attr, attr__fprintf, &args,
> > +				 host_pmus());
> >  	return args.printed + scnprintf(bf + args.printed, size - args.printed, " }");
> >  }
> 
> [Severity: Low]
> Should perf_event_attr___scnprintf() use the trace session's PMUs instead of
> hardcoding host_pmus()?
> 
> During cross-machine perf trace -i replay, trace__replay() points trace->host
> at &session->machines.host (whose env is &session->header.env), so passing
> host_pmus() will resolve dynamic PMU types against the live analysis host
> instead of the recorded environment once perf.data populates env->pmus.
> 
> Its sole caller, syscall_arg__scnprintf_augmented_perf_event_attr(), already
> has arg->trace and can fetch the machine via trace__host(arg->trace) to pass
> perf_env__pmus(machine ? machine->env : NULL).

I'm not sure if cross platform trace is ready.  For now, I guess we only
support native syscall tracing.  This can be updated later with a new
patchset for the cross platform support.

Thanks,
Namhyung

