Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316107;
	b=EFihb83s1BPoEe3DZpwZDi1vaslIExz7IZOH5l/qU7tzMmkNQDzSL/GFTOpowLPJw0sr
	 2d+gNE0eZDKsVrqjxSak/+GGvvIK3ofZyFNRpo0p2A7xQLMPe14pVfpamQMEYAh5jPsn4
	 OBMqn4t1jFhJ89vCAzDt0/dF9RrKzsli7uIvOXgEtAAncihQ1eMmuxk1XMyFe/Td1ZRhN
	 5b9p+ljRmmfBrd7lkjbFW7SbtPLCmkVvV32KLBQD1eqUVqCQdI3irN1Zz+pngyRjgi0iQ
	 EPO4p82oduXhcOg98HPiu4Gme27tileiBLQTTBjIVjJ3gK7n2UX7b1WfgBkEzb+dPtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mmULllgFhKoWIrSguU4GI0pb876V/tih5ufIXihptbQ=;
	b=qvqDau6LBCUeofs0ADyCDjpPmBb2B/e5BvVVsjvQ+dA1skCsMyIRMiS2pN87ImlX2Sn/
	 pI6TSrpe3/TunSa8fL5b9vTpPKtixoHYanrlo205w9oKZtHFPuLyEVa16hqd0Nc6ZHpLO
	 zp6zN56uPb+beUlRHzA+IFWq5S9hmhg+lD8tlGum2hgfSFvakx7cw8oyYpogvzb3+xa5v
	 6ZJd/mJ4T8zOnJCpzB9RNnoDD/e5OXBiThdBTeBBhz6ypD9zBHbBssEkf6po+0ur4VPL+
	 GL4OYeelYuPg7umSqJiPyqYDEqtjKUoTFH3dLC19DF9cZh+0BWuicU+6cW+MMUkONxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4Q5CBAF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6C7606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4Q5CBAF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B81EC1F00936;
	Tue, 15 Dec 2026 06:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316106;
	bh=mmULllgFhKoWIrSguU4GI0pb876V/tih5ufIXihptbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P4Q5CBAF0+3yIRiLg+lcWGPwO6Pg2aIQA9VrZyLbimx/UuO/FrV1SUN09MMIvGwea
	 34ntw7jLQaEsZtW72zztXwcBp+lUXK0HkfNZUV+8sSycuBVy5/KF6LcKApwo90zTPf
	 1xCrke9e8iNzU+pNypBz70+JLm5M05ccM8fyNwbT3jbUSh8NUCUMgGmT2F7E27YFM9
	 hcXQzGDNqmPKQy1/zHegnvDaxJZeAWh8hji3FF6uUQe22uNQ+lsGEosRHsp2DsLy2d
	 +EguFWZFbFGkV1EeCFHNRg0qfhKZgWKbiPed3PFeCY75qTSomPidkaUtKci1xJW3ec
	 DzJ4r/37jSJcw==
Message-ID: <sashiko-outbox-270054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/10] perf vendor events intel: Update diamondrapids
 events to 1.03 and add metrics v1.0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <1fc500c6e9673ceaf2ea8e55c803fd6b87e861bf.1797314884.git.irogers@google.com>
References: <cover.1797314884.git.irogers@google.com>
 <1fc500c6e9673ceaf2ea8e55c803fd6b87e861bf.1797314884.git.irogers@google.com>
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
Date: Tue, 15 Dec 2026 06:28:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf: diamondrapids UNC_SNCU_MSG_RCV.VCR_WR UMask 0x100
  exceeds 8-bit format
--

commit 30fcb180cb81532724484f313c066a01abd6744c
Author: Ian Rogers <irogers@google.com>

perf vendor events intel: Update diamondrapids events to 1.03 and add metri=
cs v1.0

This commit updates the Diamond Rapids event tables to v1.03 and adds
v1.0 platform and uncore metrics regenerated from the Intel perfmon
repository.

> diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-intercon=
nect.json b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnec=
t.json
> index b5723a69725a9..31601565a120b 100644
> --- a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.js=
on
> +++ b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.js=
on

[ ... ]

> +    {
> +        "BriefDescription": "Message received by SNCU: VCR writes",
> +        "Counter": "0,1,2,3",
> +        "EventCode": "0x02",
> +        "EventName": "UNC_SNCU_MSG_RCV.VCR_WR",
> +        "Experimental": "1",
> +        "PerPkg": "1",
> +        "PublicDescription": "UNC_SNCU_MSG_RCV.VCR_WR",
> +        "UMask": "0x100",
> +        "Unit": "SNCU"
> +    },

[Severity: Medium]
Can perf open UNC_SNCU_MSG_RCV.VCR_WR with a 9-bit UMask of 0x100?

In arch/x86/events/intel/uncore_snbep.c, dmr_uncore_sncu leaves
.format_group NULL and .event_mask_ext as 0, inheriting the 8-bit umask
format (config:8-15) from generic_uncore_format_group.

As a result, pmu_config_term() rejects umask=3D0x100 with -EINVAL because
256 exceeds the 8-bit maximum of 255, making the event unusable on
Diamond Rapids.  Even if bit 8 were placed in upper config bits,
uncore_pmu_event_init() masks them out because event_mask_ext is 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797314884.gi=
t.irogers@google.com?part=3D5
