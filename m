Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261952;
	b=rCXtMudGNBgMF9DTWcwVuOM7j64W+s7ybctgBRWYznv0jILw5gsadzIlLv9iRsp+/sbd
	 ymcJh2Sq9936ObWsPKgNcMQG+afXtKATu/WJCjq6hFnpO3r+xVsdelgyJJQznbAyr1Tkb
	 GSen7ErdIs3VI2PfWMpwA2Zd+IsHzCqjuFcMfttkhDUVE7wyUb4/ChqnUUYsPs0AVHzmq
	 PvI6Arw258Ofo2NVlO+2IdbpM5iZ0Mah/x/eyeRjqC6Ah3A5mAyGUwEVJsuX3A8Vr0JLF
	 rpDGCMVDgk3idIezoEUTKSdaxm1r29xzqCXPsZJEg6RBHHg9COsEjx8C0pFgAqc2KLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=stJbvlWWmvBbM1FRTiWbzniMPCLpI2Thh3ooYmRGDmE=;
	b=PQW2avSFwvohtHUx/vMIubPFrksBAPP2W9YjerIszkN9UbmHUxS7eq6dBKciRLbMuNtx
	 BkoGyX8LUgQ8HhAniTwqgIAkpRmdbr5Ri8Cq6TH2pQC8jq8MySUHZOY5Py7nrY+rCSxHC
	 5lfBbQQSWneb4AgFQZZLrsSYyWnZ7CbAdaoivTf58mnEhLUmvjWHif/x+Is3w/S2IgbC6
	 yxsPp1/uf1HbuaR47KCtmYFFRhQktUpYYQWNVuVEx7N8qNl3FouC0KEXeRKhYqh0Xrmib
	 EiDYNpiX6EtjuyA0p97wO4UKABvu+Lv7O0scpG4H9llSESyBk5Ma95cy8CAz+BPsjWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGj7z7w8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB81606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGj7z7w8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3596A1F01563;
	Mon, 14 Dec 2026 15:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261952;
	bh=stJbvlWWmvBbM1FRTiWbzniMPCLpI2Thh3ooYmRGDmE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZGj7z7w8zUVPD7fxRgWZ1vwTIpYBO3kRouUimclLBLXyivquxrjvlrmgX2EVsc+eT
	 uDKmYRp6SNsZpI/k+PbRZWaw+sGD6ZC3tw/hTV0hHbcL0AwZOHiCnOyvQN3vtvzrC4
	 uYlUMQmOZC7BgP1qIyAI0iSrilN6kYzDtXaDvz/+Go+n+dXwvKXyS5WVdmBXt2Oe/a
	 b8rOYtn45VcuoUvZlDZFI4B2gWTn/bioU6uAIlSFR3IMS3OjMCsXYPFxieuf4roDys
	 VFvLSwMGUqnQhYosPvfmjCEwrGxuhY5qn63rMglpzNUE3wtnygIyYyEQi3NRNed2hH
	 HYPW5l75IguLQ==
Message-ID: <sashiko-outbox-268862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/36] perf cs-etm: Use time from Perf samples
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-17-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-17-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:25:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf cs-etm: cs_etm__synth_events() unconditionally sets
  PERF_SAMPLE_TIME
--

commit f9a68ac805c2ba22aabe976158ee183f299479fd
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Use time from Perf samples

This commit uses the timestamp from AUX records for synthesized samples
when virtual trace timestamps are unavailable, replacing
latest_kernel_timestamp.  It also replaces timeless_decoding with
has_timestamps and initializes both timestamp flags together while
respecting --itrace=3DZ.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index 374375b7c55a1..80fcdda324a5b 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c

[ ... ]

> @@ -1905,10 +1925,7 @@ static int cs_etm__synth_events(struct cs_etm_auxt=
race *etm,
>  	attr.sample_type =3D evsel->core.attr.sample_type & PERF_SAMPLE_MASK;
>  	attr.sample_type |=3D PERF_SAMPLE_IP | PERF_SAMPLE_TID |
>  			    PERF_SAMPLE_PERIOD;
> -	if (etm->timeless_decoding)
> -		attr.sample_type &=3D ~(u64)PERF_SAMPLE_TIME;
> -	else
> -		attr.sample_type |=3D PERF_SAMPLE_TIME;
> +	attr.sample_type |=3D PERF_SAMPLE_TIME;
> =20
>  	attr.exclude_user =3D evsel->core.attr.exclude_user;
>  	attr.exclude_kernel =3D evsel->core.attr.exclude_kernel;

[Severity: Low]
Should PERF_SAMPLE_TIME only be forced when etm->has_virtual_ts is set?

For older per-thread perf.data files recorded without -T (before commit
"perf cs-etm: Always enable Perf event timestamps") and without virtual
trace timestamps, cs_etm__resolve_sample_time() maps the missing AUX
time to 0 and perf script prints 0.000000 instead of omitting the time.

Since attr.sample_type already copies evsel->core.attr.sample_type &
PERF_SAMPLE_MASK, setting PERF_SAMPLE_TIME only when etm->has_virtual_ts
is true would keep timestamps whenever either source is present.

At this commit (before commit "perf cs-etm: Decode in order of Perf
samples"), cs_etm__flush_events() also still walks !etm->has_timestamps
queues sequentially via cs_etm__process_timeless_queues(), so enabling
PERF_SAMPLE_TIME here emits non-monotonic timestamps across CPU queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D17
