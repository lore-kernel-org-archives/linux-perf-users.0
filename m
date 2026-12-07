Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625758;
	b=otIECQM3hWYzGHJfoho36hOTZ68OuDpVcQey46IhHtCrPfgzeOsKGOXYAOBgE88eEEB6
	 GUdqoB1RNyZOyeYOLFmLWanH53j8rvXq6XKBc9KpeULTwTQkxlN81ywVj2raJPI3Q/qnB
	 8/beYtK6surhZuqR/43JxkDt+uEGeLKe9SfLAy+AwROz6JYZuapcZ3kVz/icX6QWJEqnj
	 BFAR1m9qFbmGZP+Qu79MLOyC8v3rLK8IBJaFhZZtxK6qhFC7EHJ7KY3it5r8RR4hqHFYS
	 nUSya5j/m5XiitYwEUOIOILShrmbaHWEI1aR8Yl1w2xYdFIfocVnhkZKyDu5P26GM3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625758;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qfHG4vqkANy7G+kMFPYcYzOg4V+cGn8KO0K/SXWaxXc=;
	b=2qfGoP4gvzUJFV9OfZpXX5tAFBlMnt7R828C0+Q+JrF7trGMYKFidgTrIC9bJes0UBfI
	 nlq9jjq2607xhRvEBT79jVpPVNfEatwAFGzOqG61wT2XjyebaTh3bhMjjlo6JURTX9aNL
	 PNi4ay1vJPlsLpRftoXsrDIRf9sOFflJlQOBEjHCczpJi5Qp/uhIPqZ/1e5B6cO3XJ9iq
	 R2UtWTxTsCL85ln6279eu9wr0cz7uh5XpLr11Z4bLSIcfk3H0pVINl+mCT7raoSeNQuIN
	 DoeKnq5kVhVrDCrGxC3PER6rzVv3n33FxbH6ChXvGdIhrwPHGhthnOeWGj2NjL9zkUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yk8JX7Xb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B320606A686
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 06:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yk8JX7Xb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBA951F00A07;
	Mon,  7 Dec 2026 06:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625757;
	bh=qfHG4vqkANy7G+kMFPYcYzOg4V+cGn8KO0K/SXWaxXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yk8JX7XbV/Tg9XbTxvNcDE8Jx55y8WVFpBxjRJUNdcDEt4E1VYYWjLEtZEb93rCJC
	 KBVM7uFv6tevkcvRA3LQ5kEbe7B97lQKIaNNlAY5QFIYAIjq6xwgT2N9D9261DtQ+G
	 LzRfqecKieeB7j9hAQI4Gtr+rTVWWhQ17Lyc4S4f1nk+SvYbO6AYBDnI+XtUTVm0GL
	 yp5Rk3VsIN6+DYmPROcDfORALMFAb+V1CWhoD3FaAlRbq4M/642bArquzPRHa8snTL
	 NK2TEstLbYc81bvsklHAbbumyw+7jXvWY2wNviB5bULU0uYDaB9MSSyd+A/UpMysQB
	 k31JEUomDg5sA==
Message-ID: <sashiko-outbox-253413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/16] perf pmu: Probe execution and AUX area
 features
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043534.1163844-8-irogers@google.com>
References: <20261207043534.1163844-1-irogers@google.com>
 <20261207043534.1163844-8-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:42:37 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf pmu: unbatched probes in __perf_pmu__probe() cause RCU
  stalls
--

commit 2ef903680957649be06c4d77defd3b3f4b708543
Author: Ian Rogers <irogers@google.com>

perf pmu: Probe execution and AUX area features

This commit extends __perf_pmu__probe() to probe event execution, grouping,
auto-counter reload, and AUX area features via perf_event_open() and
PERF_EVENT_IOC_ENABLE.

> diff --git a/tools/perf/util/pmu.c b/tools/perf/util/pmu.c
> index 58bc9d0551463..ebeeb36a4cd4f 100644
> --- a/tools/perf/util/pmu.c
> +++ b/tools/perf/util/pmu.c

[ ... ]

> @@ -3803,6 +3888,264 @@ static void __perf_pmu__probe(struct perf_pmu *pm=
u, int pmu_cpu)

[ ... ]

> +	{
> +		struct perf_event_attr inh_attr =3D base_attr;
> +		int fd;
> +
> +		inh_attr.disabled =3D 1;
> +		inh_attr.inherit =3D 1;
> +		/*
> +		 * Inheritance only applies to task events, CPU events (pid
> +		 * -1) accept but ignore it, so probe with the current task.
> +		 */
> +		fd =3D sys_perf_event_open(&inh_attr, /*pid=3D*/0, cpu, -1, flags);
> +		if (fd >=3D 0) {
> +			close(fd);
> +			pmu->probed.can_inherit =3D true;
> +		}
> +	}
> +
> +	if (pmu->probed.can_sample) {
> +		struct perf_event_attr freq_attr =3D base_attr;
> +		int fd;
> +
> +		freq_attr.disabled =3D 1;
> +		freq_attr.freq =3D 1;
> +		/* A low frequency is below perf_event_max_sample_rate. */
> +		freq_attr.sample_freq =3D 1;
> +		freq_attr.sample_type =3D PERF_SAMPLE_IP;
> +		fd =3D sys_perf_event_open(&freq_attr, pid, cpu, -1, flags);
> +		if (fd >=3D 0) {
> +			close(fd);
> +			pmu->probed.can_freq =3D true;
> +		}
> +	}

[ ... ]

> +	{
> +		struct perf_event_attr lost_attr =3D base_attr;
> +		int fd;
> +
> +		lost_attr.disabled =3D 1;
> +		lost_attr.read_format =3D PERF_FORMAT_TOTAL_TIME_ENABLED |
> +					PERF_FORMAT_TOTAL_TIME_RUNNING |
> +					PERF_FORMAT_LOST;
> +		fd =3D sys_perf_event_open(&lost_attr, pid, cpu, -1, flags);
> +		if (fd >=3D 0) {
> +			close(fd);
> +			pmu->probed.can_format_lost =3D true;
> +		}
> +	}

[Severity: Low]
Could these six single-flag probes (can_inherit, can_freq,
can_write_backward, can_pinned, can_exclusive, and can_format_lost) be
combined into a single perf_event_open() probe with fallback to individual
opens on failure, similar to probe_sample_types()?

On kprobe and uprobe PMUs, each local perf_event_open() allocates an unshar=
ed
trace_event_call, so every close() blocks on multiple synchronous RCU and
SRCU grace periods.

perf_kprobe_destroy() runs tracepoint_synchronize_unregister() and
unregister_kprobes() (3 grace periods per close), while perf_uprobe_destroy=
()
runs uprobe_unregister_sync() and tracepoint_synchronize_unregister() (4
grace periods per close).

Probing these six flags individually adds 42 synchronous grace periods acro=
ss
kprobe and uprobe, adding hundreds of milliseconds to over a second of
latency to privileged perf sysinfo runs.  When pid =3D=3D 0, these attribut=
es do
not conflict in perf_event_open(), so a combined fast path saves 35 of them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043534.1163=
844-1-irogers@google.com?part=3D7
