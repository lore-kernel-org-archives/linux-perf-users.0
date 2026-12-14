Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261428;
	b=XQ0I+iuChIqGCGi+xhQA4m6JJeFK/Fg2IfCagHCsNcPj9TyCuX+/jG8+2Px0UD8Vvvaz
	 d+14tiBce8N9bdZfVijvPAeVlZ2UO4t2zWPsg8GRCw+uxyQtlFoS8AA4Pz8JhzWQRFxJw
	 v6Ae4ZRy9bf1OemSijhnyuDT6MvNCDYVAkN74PyZ/15yHdF0y7qvokhVmFzpki6EGemJP
	 jjiTtAZNEBrITRZb4LmnlhJjDh40PGvatzABIV+HigS4UAHS37kNpq6CgEo1jqosWTegT
	 qH/T10AVK+Qk38fbe4Idc/N4PkMLS8Xu4JiT7c7oiFgiqY3AihSyksZ56Eg9QOEvKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261428;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2VxFNxt5gqJwscNb/9U78StK3KQZbvTUNt0prSDBBgo=;
	b=DzFPeC7uAneETGuQFkGC4DeVWfBUmQzVxQ5HfG+HtFrYM5Mdx3cmj08jdyUOX4Nvnkcd
	 fMuyZcMDXluV8/wBfyuAchbgMe8o9HWPvmZgyDZg/RgZwzC+Ldd5RnQeEw+vqJwPiUw+V
	 SVm3DGg3faqtFyT+Gx1ECqTbQR/x7OjJtc/6JeyIM5z9mQJOEQbNEiDx4XGiVvmAN85O4
	 EK+mZXBwXyPVwbmFLTkUULB6aCt/cguPvkBhA6PwxX4rS/X6/Hmw5Bh1px9KqQU4Uj2Ss
	 cB+A+VB/WKugQpE2cf0oi8xsf+GwLmsYzzSkF0tbTIohXys036/aykqfxwGZTrzks3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EZPRQFP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98901606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZPRQFP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25E671F01563;
	Mon, 14 Dec 2026 15:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261428;
	bh=2VxFNxt5gqJwscNb/9U78StK3KQZbvTUNt0prSDBBgo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EZPRQFP/NvjlMUqwzytTZlDi8EzZzPN173fIJ16HoHxctOcl+aGi4TIuzfXYVC3fT
	 SdpgA77AjdgrGV1SJcA7oiXCdN9kV/85vBnoHzcjUSW8mj91JmtLAe9Y5XlJL7hJGj
	 4GK0YLYTZ66mnaF1hjzoaZtCqKNZ3Ib8khxUujBAOaNErWYwW3q5gommUPzZPDUMy/
	 AJgmDwZ83W5J6Q9tBA+cEK19AK4Gwtm+m84ws8CYKrLVJgJGrobKAHKvx1QuY1TgwI
	 +MkOVPAkQ9D9O/ph6ANmHVl4P1nC6csLnbiCJqk/rfZDDqtbFkg7+hPr64l/UGXvXH
	 fxVKDtON7gtxA==
Message-ID: <sashiko-outbox-268839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/36] perf cs-etm: arm-spe: Use arch timestamp in HW
 tracers
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-9-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-9-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:17:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: forced JITDUMP_USE_ARCH_TIMESTAMP breaks 32-bit compat ARM
  jvmti
--

commit 55e187ac9f2f3e27e8a3a3e7cb9e08173fbdcf7f
Author: James Clark <james.clark@linaro.org>

perf cs-etm: arm-spe: Use arch timestamp in HW tracers

This commit sets JITDUMP_USE_ARCH_TIMESTAMP=3D1 during CoreSight ETM (on
arm64) and Arm SPE recording initialization so that JIT dump records use
architectural timestamps matching the hardware trace.

> diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util=
/cs-etm.c
> index 84a5d7392a5fa..d061173e581c3 100644
> --- a/tools/perf/arch/arm/util/cs-etm.c
> +++ b/tools/perf/arch/arm/util/cs-etm.c
> @@ -909,6 +909,14 @@ struct auxtrace_record *cs_etm_record_init(int *err)
>  		goto out;
>  	}
> =20
> +#if defined(__aarch64__)
> +	/* The JVMTI agent only supports arch timestamps on arm64 */
> +	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
> +		*err =3D -errno;
> +		return NULL;
> +	}
> +#endif
> +
>  	ptr =3D zalloc(sizeof(struct cs_etm_recording));
>  	if (!ptr) {
>  		*err =3D -ENOMEM;
> diff --git a/tools/perf/arch/arm64/util/arm-spe.c b/tools/perf/arch/arm64=
/util/arm-spe.c
> index 8d6a2bde28922..186e0d3c7f7bc 100644
> --- a/tools/perf/arch/arm64/util/arm-spe.c
> +++ b/tools/perf/arch/arm64/util/arm-spe.c

[ ... ]

> @@ -521,6 +522,11 @@ struct auxtrace_record *arm_spe_recording_init(int *=
err,
>  		return NULL;
>  	}
> =20
> +	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
> +		*err =3D -errno;
> +		return NULL;
> +	}
> +
>  	sper =3D zalloc(sizeof(struct arm_spe_recording));
>  	if (!sper) {
>  		*err =3D -ENOMEM;

[Severity: Low]
Can unconditionally forcing JITDUMP_USE_ARCH_TIMESTAMP=3D1 in
cs_etm_record_init() and arm_spe_recording_init() break 32-bit compat
Arm workloads using libperf-jvmti.so?

When a 64-bit arm64 perf binary records a 32-bit compat Arm child, the
child inherits JITDUMP_USE_ARCH_TIMESTAMP=3D1 and overwrite=3D1 prevents
overriding it to 0.  In tools/perf/jvmti/jvmti_agent.c,
get_arch_timestamp() only handles __aarch64__ and returns 0 on __arm__.

jvmti_open() warns when perf_get_timestamp() returns 0, but still sets
JITDUMP_FLAGS_ARCH_TIMESTAMP and writes zero timestamps for every JIT
record.

When perf inject -j later passes 0 to tsc_to_perf_time() on arm64
(where cap_user_time_short is set), (0 - tc->time_cycles) & tc->time_mask
wraps around and silently injects bogus future PERF_RECORD_MMAP2
timestamps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D9
