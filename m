Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379100;
	b=BrCWdo+aaBROJjXcOQg5ceR7WtV2lAPQxIcLA1IoObvzDazxs0Wj2Ys/tdvS2Q3G2zr4
	 Uf92FUhLJfg/hXhz/lD/J5bvyNO1YT9DoHmR6m642lcopXVozvdSjGDfuCvsskqXGHLyW
	 CbwJHOL4YSmr0Oj7pRl8zYj1MZboSFqJpQc8mJFMOHQee4PLpWqfPRlbYWVr3W+pYERy2
	 bea//l4sbRwlOqwUC/enWjpeGiVM9WL5dI3xO/JoGNst2WVQ2djmD1iW2W1HdDkisn3K5
	 wavhBWgX528bfWghZeWVxdsrs4hqSB3G5/azLlJBgHvzahmlW/J2rHxSauzXlVstOsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379100;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9gEHOmBzJQYSIiIYZA+w/5e13/EgbU6wc5AdwPTPWz4=;
	b=T3JyPOLvxograDXZlinmLZeRPM2jYxHMqspeD/xqWt5faw9rFXuTChxWGUBqMsq3T2bx
	 K/ijcHGp7CXBHi/k487Hf+7OIFqrInTbF8kZX2oUF78DFpS44+vJh23hUI50JMI9AoOx4
	 k9Bm69KAhCaYjwBxwqNq/q43v0HjYQhZafycSTr5fbIhqpOIMvrpWk460nxMNDbA5kNHS
	 WX+GgbGSNl4gI0TIf3C6pyIxnoCgSfvC8DS+Mafqkumn1KmFvysG9lOsGaorC9ehw3iCn
	 7k5iNLwoAABYhMX28FbFleXZuhy92PzGgp9CbjJ43YyvU7g775WWODnWkGjFckIhkTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvpXYNuJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8755606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvpXYNuJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BE7F1F01564;
	Tue, 15 Dec 2026 23:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379100;
	bh=9gEHOmBzJQYSIiIYZA+w/5e13/EgbU6wc5AdwPTPWz4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EvpXYNuJfdDyQYnLEnQalS9kHoNwzMnF5qn+kphLguH6NYUmwf1McPHHcvNY6ub1B
	 moI8SatD/v2LciUC5MEfYmGKH0FnjzANVS7uRTfbgOdOTUFmV3Gvdwo+djiRNBJCU2
	 AEdPDYAfSv1Gty02w+Qw/IqCD3uc5tzuNbNoZqDRF5E2aeCIC6Mt0yCgvGnmscPqvg
	 rVmHY5PUZguqnxMbcMZ2edB/NCh588ik+gT8MIguoGDola4Jt8RyXPVor2+FYJXwvf
	 wVp+GtglKwlF/0XZvQ3MEgKasuLg8D6sBpgejXcgUf+yRCr0uG7UHHQ2SXDjJIGX+z
	 PCqQ5Qx8zE5+A==
Message-ID: <sashiko-outbox-271647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/16] perf pmus: Pass struct perf_pmus to find
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215234834.2625121-7-irogers@google.com>
References: <20261215234834.2625121-1-irogers@google.com>
 <20261215234834.2625121-7-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 23:58:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf trace: perf_event_attr___scnprintf() hardcodes host_pmus()
--

commit a546d783490948fa37b29decadfdd42b05004dce
Author: Ian Rogers <irogers@google.com>

perf pmus: Pass struct perf_pmus to find helpers

This commit updates perf_pmus__find(), perf_pmus__find_by_type(), and
perf_pmus__find_core_pmu() to accept a struct perf_pmus * argument, and
updates callers (including perf_event_attr__fprintf() and
perf_event__fprintf_attr()) to pass the appropriate environment's PMUs.

> diff --git a/tools/perf/trace/beauty/perf_event_open.c b/tools/perf/trace=
/beauty/perf_event_open.c
> index bfdf322c6ede7..5977c06f8da2c 100644
> --- a/tools/perf/trace/beauty/perf_event_open.c
> +++ b/tools/perf/trace/beauty/perf_event_open.c

[ ... ]

> @@ -75,7 +76,8 @@ static size_t perf_event_attr___scnprintf(struct perf_e=
vent_attr *attr, char *bf
>  		.bf	 =3D bf,
>  	};
> =20
> -	perf_event_attr__fprintf(stdout, attr, attr__fprintf, &args);
> +	perf_event_attr__fprintf(stdout, attr, attr__fprintf, &args,
> +				 host_pmus());
>  	return args.printed + scnprintf(bf + args.printed, size - args.printed,=
 " }");
>  }

[Severity: Low]
Should perf_event_attr___scnprintf() use the trace session's PMUs instead of
hardcoding host_pmus()?

During cross-machine perf trace -i replay, trace__replay() points trace->ho=
st
at &session->machines.host (whose env is &session->header.env), so passing
host_pmus() will resolve dynamic PMU types against the live analysis host
instead of the recorded environment once perf.data populates env->pmus.

Its sole caller, syscall_arg__scnprintf_augmented_perf_event_attr(), already
has arg->trace and can fetch the machine via trace__host(arg->trace) to pass
perf_env__pmus(machine ? machine->env : NULL).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215234834.2625=
121-1-irogers@google.com?part=3D6
