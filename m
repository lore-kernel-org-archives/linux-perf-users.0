Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921770;
	b=qjIiLtDHqjQl/fY/v+nUdJjcQvphNaK4XPGgGPiy4B9xEjHnqiPJC0w675VCmId/HNqr
	 mw3ckDxKF8m7gcOGhA3phF3avLPhTk4OR5hcokmvtbQxCUrIfr7ChftAZp8tL2eICkjFq
	 JWlEqSRu03ohG67XA5c/xgHex1SA8+NbZpzpvt0DKjnT3oVQzYfkG+56wniKUHWboQUka
	 Id58CbuX0iPJYsIZy91RnltL3VxC506LHC2fZEPkqKry1/5UgjJjCM1Z471GvlQ2PviGs
	 aibhWWYW8xa/UIxNdTMUeqbZhuS+GSgQHRKPe327Ja6xXq6Ljb1VLqUQeZnVVo5oCLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R9Zwyirc+Xj94roZhV+t/2W6UkTnMKwEwwJ6YEkitqs=;
	b=CDD27lPJTh7TiUmdmvfvrWg2YliDUZlbQTwYMgyIKdU7/8Ajos8hwb0Dq+1QdHdrecFh
	 nd+0vQTDgL1acF/sXVI57V4xC9UHP5ebvSmWcBY5j/t4a3wnlpJWBziqV2tiJ/6YliysO
	 LmwrMfmORNEc+fe+jr8F9ADqYTpiFd4+/0ew5/6Vsl9Pe0Bz3EZmHDskRtnloNQv1B9i1
	 qyhOD0tVIMIQZmts9ZBoEY2Umm20Jyw3nr/PPrulVb7S1gTxcd8zPHq+aja/UuH5zCUci
	 wKD+C3u1GTpoxuR1OLBae2jqWUCN50M9rWJfYQ5taktLuWa0n3JjdO+F620bs396jtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz1rx03M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFBC606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bz1rx03M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6E91F0092B;
	Thu, 10 Dec 2026 16:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921770;
	bh=R9Zwyirc+Xj94roZhV+t/2W6UkTnMKwEwwJ6YEkitqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bz1rx03MsINri5ya8PmbhoS9B5K9Sdr7g1EEpTs1lUm/R+5o8c1Q1YSOB8uXFJz/Z
	 WmyUXmfxLtu/54jKzia1Xf/5ttI9RDZAUkqGZOzt+lAaSYgpMZ48iNChZBxNbEa8KQ
	 pWgkKcJkD18egXhZcHD68IDLqzwAi+ulzkTyWrRHmfgBlOa62kHCkmWiqsqIWoHgGe
	 mC3rUDzZlLfmVJ1RdYxtFKzEeCuMzRLC4ONVdbJpwkB5erI4gmPzeJKhq824veXzji
	 QGv1Jo8vKCgbE6i5EPvUOtHa+ERMKsJ9ZdkRHVPTwucjYuzsMF0V/LeEwie//Xn5yn
	 ybQn76Jiils5g==
Message-ID: <sashiko-outbox-261672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 29/35] perf cs-etm: Invalidate OpenCSD's cache on
 MMAPs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-29-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-29-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:56:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf cs-etm: redundant cache invalidations in
  cs_etm__process_event()
- [Low] perf cs-etm: cs_etm_decoder__invalidate_cache() returns -1
  instead of errno
- [Low] perf cs-etm: cs_etm__process_event() gates MMAP cache flush on
  has_virtual_ts
- [Low] perf cs-etm: cs_etm__process_event() flushes cache on MMAP_DATA
  events
--

commit 16e66b456cc9fd6ca92799aa378970f9e753647e
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Invalidate OpenCSD's cache on MMAPs

This commit adds a helper to invalidate OpenCSD's memory access cache and
calls it across all active CoreSight decoder queues on PERF_RECORD_MMAP and
PERF_RECORD_MMAP2 events when virtual timestamps are enabled.

> diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf=
/util/cs-etm-decoder/cs-etm-decoder.c
> index f7d61f85c8531..752fb11e72539 100644
> --- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
> +++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
> @@ -74,6 +74,15 @@ int cs_etm_decoder__add_mem_access_cb(struct cs_etm_de=
coder *decoder,
>  	return 0;
>  }
> =20
> +int cs_etm_decoder__invalidate_cache(struct cs_etm_decoder *decoder)
> +{
> +	if (ocsd_dt_set_mem_acc_cacheing(decoder->dcd_tree,
> +					 OCSD_MEM_ACC_CACHE_INVALIDATE, 0, 0))
> +		return -1;
> +
> +	return 0;
> +}
> +

[Severity: Low]
Should cs_etm_decoder__invalidate_cache() return a negative errno such as
-EINVAL instead of -1?

cs_etm__invalidate_cache() and cs_etm__process_event() propagate this return
value directly back to reader__read_event(), which assigns errno =3D -skip =
and
formats [%m], turning -1 into EPERM ("Operation not permitted").

[ ... ]

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index f8a2b3eaa7301..15657d7d8b440 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c
> @@ -2675,6 +2675,25 @@ static int cs_etm__process_switch(struct cs_etm_au=
xtrace *etm,
>  	return cs_etm__associate_tid(etm, sample->pid, sample->tid);
>  }
> =20
> +static int cs_etm__invalidate_cache(struct cs_etm_auxtrace *etm)
> +{
> +	unsigned int i;
> +	int ret;
> +
> +	for (i =3D 0; i < etm->queues.nr_queues; i++) {
> +		struct cs_etm_queue *etmq =3D etm->queues.queue_array[i].priv;
> +
> +		if (!etmq || !etmq->decoder)
> +			continue;
> +
> +		ret =3D cs_etm_decoder__invalidate_cache(etmq->decoder);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
>  static int cs_etm__process_event(struct perf_session *session,
>  				 union perf_event *event,
>  				 struct perf_sample *sample,
> @@ -2716,8 +2735,21 @@ static int cs_etm__process_event(struct perf_sessi=
on *session,
>  		break;
>  	}
> =20
> -	if (sample->time && sample->time !=3D (u64)-1)
> -		return cs_etm__pop_heap(etm, sample->time);
> +	if (sample->time && sample->time !=3D (u64)-1) {
> +		ret =3D cs_etm__pop_heap(etm, sample->time);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	/*
> +	 * Invalidate _after_ popping and decoding. Perf only updates the map
> +	 * after returning from this function, so that way decoding doesn't pull
> +	 * the old map back into the cache again.
> +	 */
> +	if (etm->has_virtual_ts &&
> +	    (event->header.type =3D=3D PERF_RECORD_MMAP ||
> +	     event->header.type =3D=3D PERF_RECORD_MMAP2))
> +		return cs_etm__invalidate_cache(etm);
> =20
>  	return 0;
>  }

[Severity: Low]
Should cache invalidation also run when etm->has_virtual_ts is false?

Even without virtual timestamps, cs_etm__pop_heap() orders AUX buffers
against Perf events using etmq->buffer->time from PERF_RECORD_AUX.

When two buffers straddle an address-reusing MMAP without a context switch
in trace, cs_etm_decoder__reset() only sends OCSD_OP_RESET between them, so
if OpenCSD retains its cache across reset, the second buffer can decode
stale instructions.

[Severity: Medium]
Does this run redundant O(M_mmap * N_cpus) cache invalidations during
startup and MMAP bursts?

record__synthesize() writes PERF_RECORD_AUXTRACE_INFO before synthesizing
kernel, module, and thread MMAPs with sample->time =3D=3D 0.  On playback,
cs_etm__process_auxtrace_info_full() creates all CPU queue decoders before
those MMAPs arrive.

As a result, cs_etm__process_event() skips cs_etm__pop_heap() yet still
invalidates every queue's empty cache on each startup MMAP, and does the
same across consecutive runtime MMAP bursts with no trace decoded in
between.

Gating invalidation on valid sample->time and tracking a per-queue dirty
flag (set on decode, cleared on invalidation or queue end) would avoid the
redundant OpenCSD calls.

[Severity: Low]
Can this skip non-executable mappings marked with
PERF_RECORD_MISC_MMAP_DATA?

When a trace is recorded with attr.mmap_data enabled (such as with -d or
--call-graph dwarf), every heap, stack, or anonymous data mapping flushes
every decoder's instruction cache, forcing later decoding back through
__cs_etm__mem_access().

perf_event_mmap_output() only sets PERF_RECORD_MISC_MMAP_DATA on
non-executable VMAs, while executable mappings including mprotect(PROT_EXEC)
and jitdump records omit it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D29
