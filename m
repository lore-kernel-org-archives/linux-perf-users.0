Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315946;
	b=ydrQ4PGXnSsvd7NLyTciYDBdVNJFdmBGYPHdC3NoGVxaqfIp4glMcr6Wpuua88P/wEVI
	 I3fFiocZVcnLGi2/xsbOzWYf+Osn4NOzLhFZhde9w6BofVJogLMJoy2OrgEP5IK8bGEhQ
	 ZhP15jqXZTIBXdZiADegtbOrBP3GuIVawfUIr21ZXMpQ6pRuFnX8xXr3G79+KZDMm4z4f
	 b50TlWsfUuZvJzsNewfM0dlDJ1CuWLYl+YSBWnUiOMMSXtt08cTCxEurK/IwOGk1Rf0Ll
	 3C+f2NSBIYWfg/CpPIbh9cSoXCQldKuD7CViz/MXBAWTA8oTf+L1nXz3d4ttgxN35fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315946;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=orgHQ9RuxdaD0buJ0oXw/zzncJpYN2pSsiA8QzGMFoo=;
	b=WieeRwRTnU/JB3gG1Lmp3MRpLIGmv7QYzkB1TzFcVF/WIuT+8JP/VX8mOc2xNHqAMJnL
	 dmXraCfXnAIvF+OayYLEw2RKjv0hWUniUa8wQiRrb8zb5uTaeVxN2glZq/4H+ge8kFEOe
	 RkmI8X+xwBKeYp+AE1CTN+S4KbjU1L12sdzY+JX2FP3v3TJAylnjgVCnwUaIylD6301/b
	 v37bvyXWEa3z21tKnZJMqlXWYC9KaK5Z3ulmmn7TdOAXnbglDbKUMLjDTAbCZmrFZsvIU
	 B3+GDmWJngxYLEsDGeFOOksbJa4z6LbXowz7Dd8PTNIG7RATltjnR4wEm/BkSWeyXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVAcImT1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01998606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVAcImT1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02FB1F00936;
	Tue, 15 Dec 2026 06:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797315945;
	bh=orgHQ9RuxdaD0buJ0oXw/zzncJpYN2pSsiA8QzGMFoo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DVAcImT1q22Dg0U9xPsAc77o1ncsYxi17M8rqj/QWHkRKZfZHt/EFuO8fn3ji51Mq
	 n/Gj0LEIctWx+6VrpXbvb3fCNs17FBRsn80WsrwccWbEiuhH6J0nAsvP5/xeNUtTnf
	 Z66h0LkkCxBTjwPZg1YDU3CFdSO9AfzJ6rQbEprnRU3+NR6w4N/RVBSMcRlqTkyS0u
	 2LHLFlXwaMJ05z+pAQX6mYyFZGjDWU1K0V08q5SFhqh7A/QA2W/FIVYZANnCCtGGI4
	 Ih3XGKMeF0ahkjJikzNFRGX7caNn9JuBU52M15PoKM9eZZqRLFYTPBdaOsFGKikwGI
	 di8by0ruA/4vg==
Message-ID: <sashiko-outbox-270051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/10] perf vendor events intel: Update meteorlake
 events from 1.23 to 1.24
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <df1b2d43233d0f0695ce61d03ece1f269dc3aabe.1797314884.git.irogers@google.com>
References: <cover.1797314884.git.irogers@google.com>
 <df1b2d43233d0f0695ce61d03ece1f269dc3aabe.1797314884.git.irogers@google.com>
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
Date: Tue, 15 Dec 2026 06:25:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: meteorlake LOAD_LATENCY events advertise unavailable PDIST
  counter 0
--

commit a3fe952d78af4a92ec4e6e87cf7da91bcad02ac2
Author: Ian Rogers <irogers@google.com>

perf vendor events intel: Update meteorlake events from 1.23 to 1.24

This commit updates Meteor Lake PMU events from version 1.23 to 1.24,
adding MEM_BOUND_STALLS_IFETCH.LLC_MISS_OTHERMOD and
MEM_TRANS_RETIRED.LOAD_LATENCY{,_GT_2}, updating SQ_MISC.BUS_LOCK's
SampleAfterValue, and fixing a typo in MACHINE_CLEARS.MEMORY_ORDERING.

> diff --git a/tools/perf/pmu-events/arch/x86/meteorlake/memory.json b/tool=
s/perf/pmu-events/arch/x86/meteorlake/memory.json
> index ca2f298e00e26..b46aa0c520372 100644
> --- a/tools/perf/pmu-events/arch/x86/meteorlake/memory.json
> +++ b/tools/perf/pmu-events/arch/x86/meteorlake/memory.json

[ ... ]

> @@ -199,6 +199,18 @@
>          "UMask": "0x9",
>          "Unit": "cpu_core"
>      },
> +    {
> +        "BriefDescription": "Counts randomly selected loads when the lat=
ency from first dispatch to completion is greater than any number of cycles=
.",
> +        "Counter": "1,2,3,4,5,6,7",
> +        "Data_LA": "1",
> +        "EventCode": "0xcd",
> +        "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY",
> +        "MSRIndex": "0x3F6",
> +        "PublicDescription": "Counts randomly selected loads when the la=
tency from first dispatch to completion is greater than any number of cycle=
s.  Reported latency may be longer than just the memory latency. Available =
PDIST counters: 0",
> +        "SampleAfterValue": "100003",
> +        "UMask": "0x1",
> +        "Unit": "cpu_core"
> +    },
>      {
>          "BriefDescription": "Counts randomly selected loads when the lat=
ency from first dispatch to completion is greater than 1024 cycles.",
>          "Counter": "1,2,3,4,5,6,7",
> @@ -238,6 +250,19 @@
>          "UMask": "0x1",
>          "Unit": "cpu_core"
>      },
> +    {
> +        "BriefDescription": "Counts randomly selected loads when the lat=
ency from first dispatch to completion is greater than 2 cycles.",
> +        "Counter": "1,2,3,4,5,6,7",
> +        "Data_LA": "1",
> +        "EventCode": "0xcd",
> +        "EventName": "MEM_TRANS_RETIRED.LOAD_LATENCY_GT_2",
> +        "MSRIndex": "0x3F6",
> +        "MSRValue": "0x2",
> +        "PublicDescription": "Counts randomly selected loads when the la=
tency from first dispatch to completion is greater than 2 cycles.  Reported=
 latency may be longer than just the memory latency. Available PDIST counte=
rs: 0",
> +        "SampleAfterValue": "100003",
> +        "UMask": "0x1",
> +        "Unit": "cpu_core"
> +    },

[Severity: Low]
Should these two MEM_TRANS_RETIRED.LOAD_LATENCY entries advertise
"Available PDIST counters: 0" when Counter is "1,2,3,4,5,6,7"?

Both intel_glc_event_constraints (arch/x86/events/intel/core.c) and
intel_glc_pebs_event_constraints (arch/x86/events/intel/ds.c) restrict
event 0x01cd to counter mask 0xfe, excluding counter 0.

Because glc_get_event_constraints() requires counter 0 for :ppp
(precise_ip =3D=3D 3) and otherwise returns &emptyconstraint,
perf_event_open() rejects PDIST requests for these events even though
perf list --details advertises PDIST counter 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797314884.gi=
t.irogers@google.com?part=3D7
