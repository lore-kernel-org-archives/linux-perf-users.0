Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579755;
	b=GDF6N3H23Uyy/cYxHwvQq7fP/mLBYO/HZ85e3X4rC5fxZ3QTJOYRH//ditFX0fZlq3J9
	 kKlzBegdy9IFNhsZqd2J6RTEuy77Xuf6qaHqwUOuvW6j+ggqbTKu97UlykMrdRSP/8ilO
	 KpFFQIY1qdcJzAIRU9Xkiec78xR7W8UqXMydJqGsIUV6ENo4zhUi0V9CLFX6H1WwoZtTP
	 Y3HPs/4eCMxUXPy1yn4TB1CrwrziBcsbgHI6dflAuHz1LDzyYHRhVNdmdFpCuOqDQxwmZ
	 JcFjfUcykOcZCdaBm2ArzUpqWwHJG6imGx3D4HtRiE2z5QpbK/1qvzCFayMxXetaD/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579755;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=rXerwiqMNrZYB59+wQ/xH70Ygp2HbEs3vVDKUfXV6hk=;
	b=o3mS8CsPSfC3ssdDOZFh7bKbKhI2erOZDPGi5QoqCF/9wzetKQMQc2bjZ2OUf8Gj+GW7
	 YbrTjPod6B1csx/GqPuQW2cE2jhTmWSDfDt7mIm/61oIgnHsjRqOw2tN62ehnkqZ1v4Io
	 OVCpaj2szITMtapGaDECIgiNt3CCHPQ5vMnIpnZeiq9uDsBStMuNJbgr6YRdqzWKt37cE
	 rrFQrqokYtpOYCydwFJcm31ps8dsezPDulBspRi9IS6ZSxRd8Bfrmey4i1bub0uRR9Wna
	 pzvgBx9KTeGVbL6IX1fXH8ZQZcs7EHdlm9TBJ5Jq8VKgnQAe5AJiHfzxpMjV5S74WHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1JGqY3b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB774606A32D;
	Fri, 18 Dec 2026 07:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1JGqY3b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C1E61F000D9;
	Fri, 18 Dec 2026 07:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579754;
	bh=rXerwiqMNrZYB59+wQ/xH70Ygp2HbEs3vVDKUfXV6hk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o1JGqY3bO6psmyJ5HsWP02R2GCkrkRhC/JjQgI2IT/73OtsPbEPxffYnvrkKVShMH
	 2Ivh028Bjd9JT8He3oF4QFyDksbrYFltjUEJRw6qpAtBdLldg3kHQjxdLq4vFdMcJo
	 Yrbgb77UPmNg+NONe6jQZ2o/wLNKOlEg/8colRFqH/uVVJGnnuNuJSJQWv3fYk97oD
	 /vj9+KZoR2uQdNX+9KGIQaoCdc7Z6SPuXoRVE4qjgIKcMe1igK18T4MoTWr0dz8EBw
	 VUkeVNreTpTaIMC2Yfl69bHsEMVlRzU8OvF/gfSPPuknVmuiZcbGXmnPXXVJRPNUTT
	 qjzrdYQn2h5dw==
Date: Thu, 17 Dec 2026 23:42:32 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Ian Rogers <irogers@google.com>, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v5 04/16] perf pmu: Add from_env parameter to
 perf_pmu__init()
Message-ID: <ayTj6MmztDq4Sp8h@google.com>
References: <20261215234834.2625121-1-irogers@google.com>
 <20261215234834.2625121-5-irogers@google.com>
 <sashiko-outbox-271649@kernel.org>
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
In-Reply-To: <sashiko-outbox-271649@kernel.org>

On Tue, Dec 15, 2026 at 11:59:20PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf evsel: missing from_env guards in prepare_open, enable, and
>   disable
> --
> 
> commit 25e5b4cf49a7fcada35f2cf076e7fdca49300a91
> Author: Ian Rogers <irogers@google.com>
> 
> perf pmu: Add from_env parameter to perf_pmu__init()
> 
> This commit adds a from_env flag to struct perf_pmu via perf_pmu__init()
> so PMUs reconstructed from perf_env headers do not probe live host sysfs
> or dispatch to live hardware, hwmon, drm, or tool PMU operations.
> 
> > diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> > index 72f34098e1e56..e8b030438eb88 100644
> > --- a/tools/perf/util/evsel.c
> > +++ b/tools/perf/util/evsel.c
> > @@ -2303,6 +2303,9 @@ bool __evsel__match(const struct evsel *evsel, u32 type, u64 config)
> >  
> >  int evsel__read_counter(struct evsel *evsel, int cpu_map_idx, int thread)
> >  {
> > +	if (evsel->pmu && evsel->pmu->from_env)
> > +		return -EINVAL;
> > +
> >  	if (evsel__is_tool(evsel))
> >  		return evsel__tool_pmu_read(evsel, cpu_map_idx, thread);
> >  
> > @@ -3027,6 +3030,11 @@ static int evsel__open_cpu(struct evsel *evsel, struct perf_cpu_map *cpus,
> >  	enum rlimit_action set_rlimit = NO_CHANGE;
> >  	struct perf_cpu cpu;
> >  
> > +	if (evsel->pmu && evsel->pmu->from_env) {
> > +		err = -EINVAL;
> > +		goto out;
> > +	}
> > +
> >  	/*
> >  	 * A failed attempt being retried after evsel__fallback() would
> >  	 * otherwise keep group members out of their group in get_group_fd().
> 
> [Severity: Low]
> Should __evsel__prepare_open(), evsel__enable_cpu(), evsel__enable(),
> evsel__disable_cpu(), and evsel__disable() also reject from_env PMUs with
> -EINVAL?

I think it's enough to reject it from open.  Without open, it cannot
enable or disable the event.

Thanks,
Namhyung

> 
> The tool PMU callbacks for prepare_open, enable, and disable guard on
> pmu->from_env, but these central dispatchers do not.  When evsel->core.fd
> is NULL on a non-tool from_env PMU, xyarray__max_x(NULL) is 0, so
> evsel__enable() and evsel__disable() return 0 and flip evsel->disabled.
> 
> Similarly, __evsel__prepare_open() allocates evsel->core.fd and sets
> evsel->open_flags even for from_env PMUs, and public evsel__prepare_open()
> succeeds and mutates evsel->core.attr for non-tool from_env PMUs.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261215234834.2625121-1-irogers@google.com?part=4
