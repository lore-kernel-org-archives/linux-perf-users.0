Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921268;
	b=m8zwWz72pBxshzHUtaYiMsly98ZOXmkZDTzI+Bg3Z028wUlfFBKuIezg/XaJj9ou2VXd
	 yy6SG9lS5OCZtaLoFwqIY2Z743yV4YghKY7U3SzH29bWI8fLyEUrsS4zw+jN8xyNNfTm7
	 9RkzCcmijIjgOuUIL3wpomvjtrxqB39pHrcxeOjfwA0YMvs074b+1rJQSmFueVrcndNTn
	 z9s2fO6qrzfPe0jt2Z1NrdhVOWRuRFER1WJoVrLDjC781ep04VV3dCSTP8mu/6bJ9Zl0W
	 +ng77T+BCzJxnOtGaj9Xo1+RvuD1o/MbqVmvH8DbInkeQRj3pxbEyk09MzZzVl3gY7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/TjNxpl0ASybjQ8vadgnbdhvW/9fgzkX+epZbOl9xCE=;
	b=3iozUNNwwCOr2Ixp/xDF8ic3a8Lc4vFWzUUWKS01nZ+DaO31WgeAZ/X9PH7kE1tWhbMI
	 1WJfi3cbGfDR6o507+qvnx/lJwCAMAaAWB2aFVPeTL0ShiMLQdkJYN8JjGPT5yOFv9UaP
	 BXHGEXK31ugYkcHgcog7u+NWwcNQT6i8CFEXg5uTDYDQBNwMZeGwIJulsCiyHoE/1T9+U
	 j3tAazK1Y8Y7nHkZuCTdIrlpHj7aUAidpEhbJlY0i0YLGXe8//kTKsZOAHjwvy4jU0Bk0
	 iFPT+zDj9n93ButCz6lway6bvnGqdt5bM5asJvQqObXKBY8DjcepBz9AN+0A7LFNq9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kU5BObLy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7272F606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kU5BObLy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0009F1F0092B;
	Thu, 10 Dec 2026 16:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921268;
	bh=/TjNxpl0ASybjQ8vadgnbdhvW/9fgzkX+epZbOl9xCE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kU5BObLy3+xLzLNvXkhxaVAdetQIMYlFvvX5cinDYfWoXvUlPlHqYH9TMJYN4nMnT
	 Vpn2rwb+9h+Irp51N3DIfqnQ6DdaTUbWDb62Yx9du+nyB720PF0q6cgB94xKlYtS1e
	 EUGX53C0FLFYOG4NvfDH8ChARHWSGHlSjK4oY2r444pPZ2YB41DGekc++MFbTY5UT6
	 U5y9ifwGvgON3rGzaJjGJcjfwi42PQjjp10uI1ok3nE5dIVYGiJuVjF3utcY/OQUzf
	 31dAevNMXNeTaYgZEXD7hzJGHoH6yZG6oSlp1eTO0cKL8R2t+hQiVjfhpf37JqBP0A
	 naERt2GoXFrrQ==
Message-ID: <sashiko-outbox-261660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/35] perf cs-etm: Use time from Perf samples
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-16-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-16-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:47:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf cs-etm: 32-bit split buffers drop time in
  cs_etm__queue_aux_fragment()
- [Medium] perf cs-etm: cs_etm__queue_aux_fragment() skips format when
  CPU is filtered
- [Low] perf cs-etm: cs_etm__synth_events() unconditionally sets
  PERF_SAMPLE_TIME
--

commit 8c5138fe322e053a564b3fc6717cd38583fa843f
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Use time from Perf samples

This commit stores the AUX record's PERF_SAMPLE_TIME on each queued
auxtrace_buffer to use as the sample and sort timestamp when virtual
trace timestamps are unavailable, replacing latest_kernel_timestamp and
inverting timeless_decoding into has_timestamps.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index 18e6b8748d08a..ba5cd047eddd8 100644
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

[Severity: Low]
Should PERF_SAMPLE_TIME be set unconditionally here when neither virtual
trace timestamps nor AUX record timestamps exist?

When decoding an older per-thread perf.data file recorded without -T
(prior to commit "perf cs-etm: Always enable Perf event timestamps"),
cs_etm__resolve_sample_time() maps the missing (u64)-1 AUX time to 0, so
perf script prints 0.000000 timestamps instead of omitting the time column.

Since attr.sample_type already copies evsel->core.attr.sample_type &
PERF_SAMPLE_MASK, gating |=3D PERF_SAMPLE_TIME on etm->has_virtual_ts
would preserve timestamps whenever either source is present.

[ ... ]

> @@ -3325,10 +3317,16 @@ static int cs_etm__queue_aux_fragment(struct perf=
_session *session, off_t file_o
>  		pr_debug3("CS ETM: Queue buffer size: %#"PRI_lx64" offset: %#"PRI_lx64
>  			  " tid: %d cpu: %d\n", frag_size, frag_start, sample->tid, sample->c=
pu);
>  		err =3D auxtrace_queues__add_event(&etm->queues, session, &auxtrace_fr=
agment,
> -						 file_offset, NULL);
> +						 file_offset, &buffer);
>  		if (err)
>  			return err;
> =20
> +		/* Not queued because the CPU was filtered out with -C */
> +		if (!buffer)
> +			return 0;

[Severity: Medium]
Does returning early when !buffer leave etmq->format as UNSET for CPUs
filtered out by -C?

cs_etm__map_trace_id_v0() relies on etmq->format =3D=3D UNFORMATTED to skip
TRBE queues.  On a >48-CPU TRBE recording without HW_ID records decoded
with -C (where legacy metadata trace IDs wrap at cpu % 48), filtered-out
queues stay UNSET and collide in cs_etm__map_trace_id() with -EINVAL.

Guarding only buffer->time =3D sample->time with if (buffer) would preserve
etmq->format initialization for filtered CPUs.

> +
> +		buffer->time =3D sample->time;

[Severity: Medium]
Does setting buffer->time after auxtrace_queues__add_event() leave time
at 0 on earlier chunks when a buffer is split on 32-bit builds?

On 32-bit hosts, when a non-pipe AUX fragment exceeds 32 MiB (for example
from perf record -m ,64M), auxtrace_queues__add_buffer() splits it via
auxtrace_queues__split_buffer() while buffer->time is still 0 and sets
*buffer_ptr only to the final remainder chunk.

Without virtual trace timestamps (always true on 32-bit Arm without
FEAT_TRF, or with --itrace=3DZ), cs_etm__resolve_sample_time() then emits
timestamp 0 for samples from those earlier chunks and
cs_etm__etmq_get_sort_timestamp() misorders them against other queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D16
