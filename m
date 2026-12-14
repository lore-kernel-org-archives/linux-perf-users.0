Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262577;
	b=NoqjmUSHXSejaI4daUtJt9IXKNM+BCJfrsAOB0EwsSs20L2Bchixopr4AKY0cRXq2xkp
	 XYa7BLiXlAcRgn3J6fxpH52ZT3XHQ3dwwxXSAOKwzpJLN2r1TtfW5qXryaAKo9O9MQCwM
	 1k/oK+zcVcuLOdR2DnEJ7E9NVCEbvzYuuYSCGsaRFbpgSuBBOXMGANJGQdT8wRd73xReX
	 h0nFkpiheZvZn8h+wV7isMNEjWoh/e9kEYsCkhBbQMAG+tQDvW41xLO05QkI4wzgDt0Vn
	 efoC+T+TDvd7l/B51ekq0RISL1YVdLo8uysJGrSdGPSEhtpxYLwRpBd4QLj+WubjJdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262577;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qUiT9SnkCbqdVUg4bwpFwZ53J2khVPA6/wMJFNxAFfU=;
	b=m8Yf4i6ce++xRteo5UWeyrqmpopCurpa0kA5GXa8oSdPC9RRXECZ1cNhW8NgPR44AJon
	 Ij/Wn2Hw3R6x3+KCsbflsn+3GeYor+J/2TID4n9+8cueNr0xC1NduA1p/v4QmKhOeJccZ
	 +79mPZRMyFAs5XaRaG3FZDR13nb2voxd1WjaYU9JSrP9PUe86XcDHJ4A59GOrMtihbCiC
	 8eq50WSx+EGAk5HcdfmLSJUUB2keLw/dZOUgqBX2LAQSJbKTZngAnehjly6MM+URFgTuo
	 lhbtAEQCexTLCgGNxSuktQlpLJXnh5glBo+f3HMspb1a1j68bW7omD4myT/1VBOViHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOHvJBo7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BAA2606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOHvJBo7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C91E81F01564;
	Mon, 14 Dec 2026 15:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262576;
	bh=qUiT9SnkCbqdVUg4bwpFwZ53J2khVPA6/wMJFNxAFfU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NOHvJBo7fRdRfMnLsuwiAuESg/N/7g8QA253LFCizltNaRxAOIs0e0zw32o5cT8t7
	 D9rkTT+oFBojdHyt5ZF7R6lCLxhqhYxdaG7DkaA79yM6hlhuPjvj/u/PRyHGK+g73H
	 L7pbTxe056k4ROZ68Y1dv2qvXdA4URi2Gp+27l9McWB38uSuy4JmvVTCkyLRMhwHwW
	 yz0NmAbL3PcoVgnejP+400cp08IsCBE5AqjxjQqQnKnp3bpXk7PIfl0SjjpgwPmLhS
	 Imm7PUiBO5UIk71LW4z1ToP+VIFJEZ5qHaS/qqNJHN9oeIrFB7TUv6TaiQ4Vlke70y
	 iItQNvil0GV3Q==
Message-ID: <sashiko-outbox-268894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 30/36] perf cs-etm: Invalidate OpenCSD's cache on
 MMAPs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-30-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-30-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:36:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf cs-etm: missing cache invalidation for kernel
  code-modifying events
- [Medium] perf cs-etm: redundant cache invalidations in
  cs_etm__process_event()
- [Low] perf cs-etm: cs_etm__process_event() gates MMAP cache flush on
  has_virtual_ts
- [Low] perf cs-etm: cs_etm__process_event() flushes cache on MMAP_DATA
  events
--

commit d864f02c4f22dca364dff0faea458f245a50aee2
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Invalidate OpenCSD's cache on MMAPs

This commit adds cs_etm_decoder__invalidate_cache() and calls it across all
active queues in cs_etm__process_event() on PERF_RECORD_MMAP and
PERF_RECORD_MMAP2 events when virtual timestamps are enabled.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index a77a48c22396d..3d5d8b1aacc24 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c
> @@ -2682,6 +2682,25 @@ static int cs_etm__process_switch(struct cs_etm_au=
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
> @@ -2723,8 +2742,21 @@ static int cs_etm__process_event(struct perf_sessi=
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

[Severity: Medium]
Should this also invalidate OpenCSD's cache on PERF_RECORD_TEXT_POKE,
PERF_RECORD_KSYMBOL, and PERF_RECORD_BPF_EVENT?

machine__process_text_poke() overwrites kernel instructions in place via
dso__data_write_cache_addr(), and PERF_RECORD_KSYMBOL /
PERF_RECORD_BPF_EVENT add or replace executable BPF JIT and trampoline maps
without emitting MMAP/MMAP2 records or a context switch.  Without
invalidating on those events, OpenCSD can continue decoding stale cached
kernel instructions.

[Severity: Low]
Is gating cache invalidation on etm->has_virtual_ts safe when AUX buffers
are ordered by etmq->buffer->time?

When etm->has_virtual_ts is false, cs_etm__pop_heap() still orders buffers
against MMAP timestamps via etmq->buffer->time.  If an address-reusing MMAP
lands between two buffers without a context switch, cs_etm_decoder__reset()
only sends OCSD_OP_RESET, so OpenCSD can serve stale cached instructions for
the next buffer if OCSD_OP_RESET does not flush its memory-access cache.

[Severity: Medium]
Does this trigger redundant O(MMAPs * CPUs) cache invalidations during
startup synthesis and MMAP bursts?

Synthesized startup MMAP/MMAP2 records arrive after
cs_etm__process_auxtrace_info() allocates all CPU decoders, with
sample->time =3D=3D 0.  Because cs_etm__invalidate_cache() sits outside the
sample->time guard, every synthesized MMAP loops over all nr_queues decoders
to invalidate empty caches.

In addition, cs_etm__invalidate_cache() does not track whether a queue has
decoded since the last flush, and cs_etm__end_queue() leaves etmq->decoder
non-NULL, so back-to-back MMAPs and post-EOF MMAPs keep invalidating clean
or finished decoders.  Moving invalidation inside the sample->time block and
tracking a per-queue dirty flag cleared on flush and in cs_etm__end_queue()
would avoid this regression.

[Severity: Low]
Can this skip non-executable mappings marked with
PERF_RECORD_MISC_MMAP_DATA?

When tracing with attr.mmap_data enabled (for example --call-graph dwarf),
frequent data mappings carry PERF_RECORD_MISC_MMAP_DATA while executable and
jitdump mappings do not.  Filtering out PERF_RECORD_MISC_MMAP_DATA avoids
flushing every queue's instruction cache and forcing unnecessary
__cs_etm__mem_access() refills on data maps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D30
