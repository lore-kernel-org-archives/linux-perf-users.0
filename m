Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241903;
	b=fbqovo1FTsSbz4bX2NjQGPGAKAwRTTcoNlCUS+8Rol/bgpghOi2Avlfd5ETmMuv4HoKn
	 NS378w9W5oRSOs/Oxh+NG8vhNpsLtHHa2qPBhMxZ9JEvKYrklzHWkKw4bd2X9HUtihWXk
	 ZDjxoNq+7eoUzcQLZ4Omst1Ttcc7EVQIuL8gUe4vct4YTEOKEPncElThvbsGsjqNZTEgs
	 k9IgtkOE3qo2tN5pLSfSeHuNgPN4OGXHsqaNJwyXvdAxGjz8hQzl0PVvWVuyEhICLPwrv
	 sPs7n+nUvjZRS/va4cF4B6hIwLYFqAS9QdM8/GbLVvJkXv92Zbh8NXB+9bjr9IoL4EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241903;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oK5d8H0+tGNVE/Lmqsyv2NAZqjHJvIek9KJ+LjX7S+Q=;
	b=nuicTik9IiLHP76xY8HpXnlew66bPujlKmHOMb+kPrpx8F+ExD5anvWNzInXcKab/0y7
	 Eh2zQFsT/vsisdPGVQ+GBT0Qpi2oswdWbRe0s4Vc77e6n+VCaqpfnpEfofH+IeO9ZTzHV
	 tylBvsLpv0IReL9GKz7G7W0+hah2hcHbthHgkQzbprRP2SG5ifRG+zfE1YF4u2ba2Hi1s
	 0w642ZAszYqXLbnPM1ykY3cib1jl5hWRHZvCUWmM4hDFXBbaI7TNVEjPLylDQVCrWQjP3
	 Ke/et7boPTlDSarE/I82wkaSZvhFAZMZLbyClapTxJ/fbxlOgTIhbTIxL8yq3w271Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVE2jOz8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F33C606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 09:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVE2jOz8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9E771F00936;
	Mon, 14 Dec 2026 09:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241903;
	bh=oK5d8H0+tGNVE/Lmqsyv2NAZqjHJvIek9KJ+LjX7S+Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eVE2jOz8AYTr07i+gukoh1/g7V0yQZUD1jpQvWdl+2S+ync6XAxvtJ//BWn5YbaXI
	 WRxtc0x3pLGGpCo/31PlfbuFA3MsYDglo2mVygNSkHjjqRhntV1DT51GtzII19jnJa
	 6nmv/AK2kScoeD04Rbm1azjuN/HZ5MMyvnkzPNIUz4aG74aen1n1aIVT8iTfMxQQYi
	 Gs+rquIsv+7/fftKFL46wuwu9W35DiT8lhCbPdTJ/LhkPaB+t94SdGr7FXDU635w0j
	 kpwrlRXCSjRkHnrOX4O25kfX3jjfSuPR2CQBFC12z+8cFjpAxfX7DfokSzNaKY5+8c
	 sdco5YzGh8HEw==
Message-ID: <sashiko-outbox-268224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19] perf stat: Refuse a group mixing tool and kernel
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214093243.3941497-1-takano32@gmail.com>
References: <20261214054839.3680780-1-takano32@gmail.com>
 <20261214093243.3941497-1-takano32@gmail.com>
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
Date: Mon, 14 Dec 2026 09:51:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf stat: check_unopened_in_group() misclassifies
  retire-latency events
--

commit bf1110e4771e78786836cd9a4bc9a90a3b066eea
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit adds check_unopened_in_group() to refuse perf stat event groups
that mix non-perf_event_open() PMU events with kernel events, updates
get_group_fd() and evsel enable/disable helpers to handle missing fds, guar=
ds
weak group retries in record__open(), and adds a shell test and documentati=
on.

Link: https://lore.kernel.org/all/sashiko-outbox-227849@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-231330@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-232396@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-249097@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-249088@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-260106@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-265944@kernel.org/
Link: https://lore.kernel.org/all/20261111-tool-pmu-leader-v2-1-3faa0fb98c5=
1@gmail.com/
Link: https://lore.kernel.org/all/awC_aZXD5FBGu4mO@google.com/
Link: https://lore.kernel.org/all/awTXdgY38s2bijW5@google.com/
Link: https://lore.kernel.org/all/20261123071913.653315-7-irogers@google.co=
m/
Link: https://lore.kernel.org/all/CAP-5=3DfUOaOWU2bk5tzYGcbbY30-py9een3R7Ai=
tMw8eTN13+aA@mail.gmail.com/

> diff --git a/tools/perf/builtin-stat.c b/tools/perf/builtin-stat.c
> index 37752d6bfef45..202d2dcfa058e 100644
> --- a/tools/perf/builtin-stat.c
> +++ b/tools/perf/builtin-stat.c
> @@ -2469,6 +2469,126 @@ static int parse_tpebs_mode(const struct option *=
opt, const char *str,

[ ... ]

> +static int check_unopened_in_group(struct evlist *evlist)
> +{
> +	struct evsel *evsel, *leader;

[ ... ]

> +		pos =3D leader;
> +		evlist__for_each_entry_from(evlist, pos) {
> +			if (pos !=3D leader && !evsel__has_leader(pos, leader))
> +				continue;
> +			if (evsel__is_non_perf_event_open_pmu(pos)) {
> +				if (!unopened)
> +					unopened =3D pos;
> +			} else {
> +				has_kernel =3D true;
> +			}

[Severity: Low]
Does check_unopened_in_group() misclassify retire-latency (:R) events as
kernel perf_event_open() events?

evsel__open_cpu() dispatches :R events to evsel__tpebs_open() before
allocating core.fd, so leader->core.fd is NULL and get_group_fd() always
returns -2 with EINVAL.  A strong group like {cycles:R,cycles} thus bypasses
this check and exits 0 printing <not supported> instead of being refused.

Conversely, {user_time,cycles:R} sets has_kernel on cycles:R and is refused
with exit 22, even though neither event uses perf_event_open() and
evsel__read_counter() reads them via tool/tpebs helpers.  This contradicts
perf-stat.txt, which says a group with no perf_event_open() event is accept=
ed.

Allowing :R only as a non-leader member under a kernel leader would keep
{cycles,cycles:R} working without treating :R as a perf_event_open() event.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093243.3941=
497-1-takano32@gmail.com?part=3D1
