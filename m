Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920791;
	b=ASSRmwWPfCXeGG6/S7I1slxcPIXtZ3xhwZyONPBauFIEKSMj8XxdkAhMJVPGZ6sqQt8X
	 txW0gKprR4V1oJnBOvEhbw3a1gmUOC5JedmugYl/Mo8dsQKnkuSBTSngUW3hmWpsqN1IJ
	 7LnE+idRVhiEfT3ZW4OhLvxXP8zVdWU8uLg1LSvQ6vgXDL83YTxH5pTi9RSAIhI/UisR5
	 3qbCwa9DRYpalsr2PlUmFhAAFogoj6x2Oa2DHszVUdEN9CK224zC3xUhUhs3tJ6rvteOa
	 AiNeqHxaiQ240R5eTAT4oeEcpfO99+HeClCQaXUDCJuPI/3r2oI675HuOLTDpii5VsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G5o4fryEt/p3KAMGbQxd7AiLCRshAS8/05coKAYJtjU=;
	b=uFqMjJOGsPXe9CYJtFOazHE6afvCc6B5uAVMAsqgEGSxun3rnMhp/5PpxLDEBJfvZ0Yw
	 CxCE5DdkO9+b8iORvUEBiYtcnXkBhQQOaeA3I/IJFNthGY/eEEqqsB08y8V7Pzc/p5dun
	 bg02k4c8QCLxRelFT7SlNHIFrihK1VNbl6D5/ZiyRBigojllR4C1nDk7T2J9svhjdSDQO
	 TzXbhJ3LUA+NL4rBuMNQbGIYUx/Q44Lpnc3FBtcnM8bt0+lSD5ln/7PJthKmKKhcrQAkr
	 B9EJ6AR4WCBD67xiRhgkXfNcVP81Dc+6h/6rgpre0NwnjL5IEXsfvKFK4GPEJrJ8NWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZK76GM6i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC85606A335
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZK76GM6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 372F81F00A13;
	Thu, 10 Dec 2026 16:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920791;
	bh=G5o4fryEt/p3KAMGbQxd7AiLCRshAS8/05coKAYJtjU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZK76GM6ir4pVrC57t+BBl2UC6ybyKjgJeI+QLkyiyRhBUDeBh1uKLm8A5UOvA4dlS
	 bjBea0Kxce488+Yj6R7sr8HgdKuaH6lyQRgZVz5sPSFsZPDP6K4nt8vKR4m522ujqj
	 AeJ85OLbPVr6bkE2/gdKEBajIKQOOpxRVz2+oq9TOwxAq361oTRUrjDh13zu8RJTCl
	 MKq6I1cTn9maaSqI4KDF5JMQw5M18UtfnFbKCbUcSt6isDTgqStr9MFlYQekc7zJ2+
	 tEARd7fl21pWKHEspf02K3R0Xts4M/43uLPqu5HRbPA+RnDyScm/zZ71aEDO5lv08A
	 +UiUca8wqiHFQ==
Message-ID: <sashiko-outbox-261622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/35] perf cs-etm: Always enable Perf event
 timestamps
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-15-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-15-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:39:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf cs-etm: mixed timestamped evlist breaks ordering in
  per-thread mode
--

commit 72871ab424ce3d75347de132db710691b1de0ec2
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Always enable Perf event timestamps

This commit unconditionally enables PERF_SAMPLE_TIME on the CoreSight ETM
event and the tracking dummy event in cs_etm_recording_options(), including
in per-thread mode, and updates the comment about the -T option.

> diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util=
/cs-etm.c
> index 5a64c17cf2547..28aaaabf36bce 100644
> --- a/tools/perf/arch/arm/util/cs-etm.c
> +++ b/tools/perf/arch/arm/util/cs-etm.c
> @@ -456,6 +456,9 @@ static int cs_etm_recording_options(struct auxtrace_r=
ecord *itr,
>  	 */
>  	evsel__set_sample_bit(cs_etm_evsel, CPU);
> =20
> +	/* Need the time of AUX events */
> +	evsel__set_sample_bit(cs_etm_evsel, TIME);
> +
>  	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus)) {

[ ... ]

> @@ -495,9 +498,8 @@ static int cs_etm_recording_options(struct auxtrace_r=
ecord *itr,
>  	evsel->core.attr.freq =3D 0;
>  	evsel->core.attr.sample_period =3D 1;
> =20
> -	/* In per-cpu case, always need the time of mmap events etc */
> -	if (!perf_cpu_map__is_any_cpu_or_is_empty(cpus))
> -		evsel__set_sample_bit(evsel, TIME);
> +	/* Need the time of mmap and sched events etc */
> +	evsel__set_sample_bit(evsel, TIME);

[Severity: Medium]
Can setting PERF_SAMPLE_TIME on only cs_etm_evsel and the tracking dummy
event break event ordering when recording another event alongside cs_etm in
--per-thread mode without -T?

In per-thread mode, evlist__config() sets opts->no_inherit, so
evsel__config() leaves PERF_SAMPLE_TIME unset on sibling events such as
cycles.  During decode, timestamped tracking records are queued in
ordered_events, while untimestamped samples return -ETIME.

perf_session__process_event() then delivers those samples immediately via
perf_session__deliver_event() ahead of queued FORK/COMM/MMAP2 records,
breaking comm, map, and symbol resolution.  Enabling PERF_SAMPLE_TIME on
all evsels in evlist would keep the stream consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D15
