Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920824;
	b=uBTfOpJ+HHVkNS/wyoW5W5uKCVeL6ikMHsq7pUEAgxh12NuCCRxYHfOXkAHMkRM4w3XK
	 InjI4k90G52hI1//i0tAdyBeMQQVEgZScykPU6wn0GpR5yFp8n5oq1uhSTwhsI8nLdUw2
	 Dhp8/RfW5hnFup+DjUIj1Z7Gahg9A5QawzAVsv/6IzTn4E359aOXeNRt6vCn+hip1liGZ
	 1UZvGYTXoAaujtPJXb1nZZimBYyNDHnWA6J+mL895yHfvYRBP82J0MCPfhX7c4N24MPar
	 +bgd0K15ov9J9+Zxdk6qeUZchMSv0UguIPtqs7jarfUWJLlz691SEZbtU5HJ8gHjyRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fSLbsnSyctvdpMblEc9lwYpD5l5ppX9eO35VG7K/E2Y=;
	b=dt3IkWqjYnvrzbHq9ANqHozemyMCKs1fFiXD5ghu6DLphhybgli0/hXONWQgqYYSWvBk
	 ophzpdNpGX6ySuVBv5MJBAL0P7NK7J4J0PJh9q5fqSbxvR0mM2edJ/h90py1WhHz4x7yZ
	 XqGlBlEPdUCI2D2tLegTBc85OKkM6FAHF2h8WWd9gfC9osohjXplz+wJzH2EoRapBmvml
	 oZImIMDACtJaMM6dtysG8VI+uL6+uErCBbPW5r33DuM2+rd14O0Ij/vN2hv+C1zZMILEC
	 TcK4X9/x+IJDtPWkbplMk/2jWKxaggtOOklu0mMovucwcsBGNATZ/u7Mu/wgK/a9qPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtollZKb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47435606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtollZKb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0C131F0092B;
	Thu, 10 Dec 2026 16:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920823;
	bh=fSLbsnSyctvdpMblEc9lwYpD5l5ppX9eO35VG7K/E2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NtollZKb7pf8oawR53lAQ3T5Wnn79ynu3BIkbL1A8iiWpttd8zFrnN6a1FWyoZhhk
	 b7uev7GKAW7AvCaappwDpeS3800wS4aO/ffqYoF9ZYZCHcBr8K7qsh/1dNjZhTRROp
	 YgXnGDsFawzxEgqbuOtnKLEF/4ugQ4krswRd4PYX3IDup3vniSEvh82oKu72R3phKI
	 C6zLogSu4Bf0WtJkMWKNIVG02QtI3K8K+j+zm8iivZzQek9IIvCCF84L2fFtC2l+js
	 RkpZzJwsRQ3xM0+rj4zoOzvQd9Fwa0xw1PRVX7OMe1tngs2RMqK6TKujxQkVEIZNJ3
	 f/vhPLoC6TB4w==
Message-ID: <sashiko-outbox-261625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/35] perf cs-etm: arm-spe: Use arch timestamp in HW
 tracers
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-9-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-9-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:40:23 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf cs-etm: cs_etm_record_init() forces arch timestamps on
  32-bit ARM
- [Low] perf arm-spe: missing stdlib.h include for setenv() in arm-spe.c
--

commit 25d4a40b6654422ccde8a69deeaac5c0968e0475
Author: James Clark <james.clark@linaro.org>

perf cs-etm: arm-spe: Use arch timestamp in HW tracers

This commit sets JITDUMP_USE_ARCH_TIMESTAMP in cs_etm_record_init() and
arm_spe_recording_init() so JIT dump records use architecture timestamps
that can be correlated with CoreSight ETM and Arm SPE hardware traces.

> diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util=
/cs-etm.c
> index 84a5d7392a5fa..809da6f1a892f 100644
> --- a/tools/perf/arch/arm/util/cs-etm.c
> +++ b/tools/perf/arch/arm/util/cs-etm.c
> @@ -909,6 +909,11 @@ struct auxtrace_record *cs_etm_record_init(int *err)
>  		goto out;
>  	}
> =20
> +	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
> +		*err =3D -errno;
> +		return NULL;
> +	}

[Severity: Medium]
Should this setenv() be guarded with #if defined(__aarch64__)?

cs-etm.c is built for both 32-bit ARM and arm64, and
auxtrace_record__init() calls cs_etm_record_init() on both.  In
tools/perf/jvmti/jvmti_agent.c, get_arch_timestamp() only supports x86
and __aarch64__, returning 0 on 32-bit ARM.

Setting JITDUMP_USE_ARCH_TIMESTAMP=3D1 on 32-bit ARM makes the JVMTI agent
set JITDUMP_FLAGS_ARCH_TIMESTAMP with zero timestamps on every record,
so perf inject --jit either fails in jit_open() when time_conv.time_mult
is 0 or injects zero-timestamped records that break trace correlation.

[ ... ]

> diff --git a/tools/perf/arch/arm64/util/arm-spe.c b/tools/perf/arch/arm64=
/util/arm-spe.c
> index 8d6a2bde28922..53899c7de8466 100644
> --- a/tools/perf/arch/arm64/util/arm-spe.c
> +++ b/tools/perf/arch/arm64/util/arm-spe.c
> @@ -521,6 +521,11 @@ struct auxtrace_record *arm_spe_recording_init(int *=
err,
>  		return NULL;
>  	}
> =20
> +	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
> +		*err =3D -errno;
> +		return NULL;
> +	}

[Severity: Low]
Does arm-spe.c need an explicit #include <stdlib.h> for setenv()?

Unlike cs-etm.c, arm-spe.c does not include <stdlib.h> directly and
relies on transitive inclusion, which can break musl builds or future
header cleanups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D9
