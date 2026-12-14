Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262871;
	b=VII5+1G9RkTJEpX7gVOH0PGYw4AhEJA4zJZ6BDl2qcNCbVJkN4vnspPsUgyHak9hvQg1
	 ElXIgn3gKzYXx04y/bhFbzeL8Vd0WxzozvtIRNhfqVXuWa5fZSs1AGgY2jgY22EF6P1dw
	 +jkGHuCUQbE8kawNzbo8Z0QHuXnLhj7ORF8HGioXyEm/0Qlzqr8JqudPh3V+vlN1L6J+7
	 TEP9/Fd+8bMwpeQpMd1qfGXYM681S6Yvx81tju5UWLW3xW0XFIuksMkn1aR1bG70y5N5O
	 wRMOzDJOmnhB9ashemjT5nxp0TMTqlo3KlXsWgl5LqrsLfgOZVPLUMwroAL822+osWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NxhxAmuWPot9PMRFrGP1E5DLbJcxR+cSeoMD2rsHCto=;
	b=R0v+6Kb/U0/xRQzDEwjlcb3ZRBgbCOCU3ftjmo761sSvmWh9GC5cFpMKc6RPtADXgs/d
	 /QRViD39nS7JvTdXQaVPpZ2j3/lHXa0y3N1RBDadFv7xjRfj0LHc93vzPv670xthakaeM
	 OU51ddSwruooIvCC+PsWkzNeX+einzgBuT0dsQpV+phghmC3bHgJF8SN9x2x8KGduMOmM
	 la/hEYZowPoahCHY3JtNSKDwwSDnMMHTUhRTwAsjUIqXCn6IjjU3M1jwHLvT0oNoT29PR
	 8Q9QdOU+QZQFWH9MQ6PY8ieWdP+aCsQ8stoQApxuD2D6s1R9B4K15Dm1M/pXCokHUFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9qUwhGu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C7D4606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9qUwhGu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D663B1F00936;
	Mon, 14 Dec 2026 15:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262870;
	bh=NxhxAmuWPot9PMRFrGP1E5DLbJcxR+cSeoMD2rsHCto=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X9qUwhGu5q/0K+fiG2H5q+sp9jZ95eMI2oG1jr5bvNN75KIB+Z6KMuomVuajgsb9s
	 W4TkWOAIsxawTdyeHfT2e5shKZjnWUiMAIpK2IOzk6XNPefB9u5egmVy+b/JjdIJ14
	 J/Z2MVa7jreE7hpmuTq7e6w5cGEdxKmkn6ioFDgtsRBWQzXb9zOBGVdvgFcPBfLmrh
	 xivqskxdRukKeyAA1YsDzI6PnQtS+BJ2w7fVgAXy3u8R88Hr8GBYfQnvCZgR/PaMDS
	 ZV8flzgMMY4adTDWEz80y17S8gM6crQ3NLvb9WuiJ5MfFo5I6ogeY3KFtxIBtiV14v
	 uXUeOG8jenu1g==
Message-ID: <sashiko-outbox-268905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 29/36] perf cs-etm: Use OpenCSD's re-ordered
 timestamps option
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-29-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-29-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:41:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf cs-etm: missing decoder reset and CONT guard after fatal
  OpenCSD error
- [Medium] perf cs-etm: premature thread stack flush on final queue
  buffer
--

commit 42e50c9f6e77f2ea73bb9b01a9ee7a4c29279315
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Use OpenCSD's re-ordered timestamps option

This commit enables OpenCSD's ETM4_OPFLG_PKTDEC_CONTEXT_TS option to
attach upcoming timestamps to context packets, reworks the decode loop
to send OCSD_OP_EOT before resetting at the end of a block, and drops
the trace ID from the auxtrace heap.

> diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf=
/util/cs-etm-decoder/cs-etm-decoder.c
> index 512e7ae1490ce..35a607b4cff35 100644
> --- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
> +++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c

[ ... ]

> @@ -639,43 +653,61 @@ cs_etm_decoder__new(int decoders, struct cs_etm_dec=
oder_params *d_params,
>  	return NULL;
>  }
> =20
> +/*
> + * Decode until a packet is returned. If @reset is set, flush packets wh=
en data
> + * is used up then reset the decoder. The packet decoded is returned in =
@tidc,
> + * which is NULL when there was no data left.
> + */
>  int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
>  				       u64 indx, const u8 *buf,
> -				       size_t len, size_t *consumed,
> +				       size_t len, bool reset, size_t *consumed,
>  				       struct cs_etm_traceid_ctxt **tidc)
>  {
>  	int ret =3D 0;
>  	ocsd_datapath_resp_t cur =3D OCSD_RESP_CONT;
>  	ocsd_datapath_resp_t prev_return =3D decoder->prev_return;
> +	ocsd_datapath_op_t op =3D OCSD_OP_DATA;
>  	size_t processed =3D 0;
>  	u32 count;
> =20
>  	decoder->traceid_ctxt =3D NULL;
> =20
> -	/* Drain buffered output even if the last input byte was consumed. */
> -	while (processed < len || OCSD_DATA_RESP_IS_WAIT(prev_return)) {
> +	while (1) {
>  		if (OCSD_DATA_RESP_IS_WAIT(prev_return)) {
> -			cur =3D ocsd_dt_process_data(decoder->dcd_tree,
> -						   OCSD_OP_FLUSH,
> -						   0,
> -						   0,
> -						   NULL,
> -						   NULL);
> -		} else if (OCSD_DATA_RESP_IS_CONT(prev_return)) {
> -			cur =3D ocsd_dt_process_data(decoder->dcd_tree,
> -						   OCSD_OP_DATA,
> -						   indx + processed,
> -						   len - processed,
> -						   &buf[processed],
> -						   &count);
> -			processed +=3D count;
> +			/*
> +			 * From OpenCSD programmers guide: "After a WAIT, the
> +			 * input side must respond with flush operations, until
> +			 * a CONT is seen again".
> +			 */
> +			op =3D OCSD_OP_FLUSH;
> +		} else if (processed < len) {
> +			/* Must be CONT and we have more data, so feed more. */
> +			op =3D OCSD_OP_DATA;
> +		} else if (reset && !decoder->eot_sent) {
> +			/*
> +			 * Data used up, send end of trace if we're planning to
> +			 * reset. This triggers a full flush, even of streams
> +			 * with ongoing timestamp searches.
> +			 */
> +			op =3D OCSD_OP_EOT;
> +			decoder->eot_sent =3D true;
>  		} else {
> -			ret =3D -EINVAL;
> +			/* Data used up and EOT has completed */
> +			if (reset && cs_etm_decoder__reset(decoder))
> +				ret =3D -EINVAL;
>  			break;
>  		}
> =20
> +		count =3D 0;
> +		cur =3D ocsd_dt_process_data(decoder->dcd_tree, op,
> +					   indx + processed,
> +					   len - processed,
> +					   &buf[processed],
> +					   &count);
> +		processed +=3D count;
> +
>  		/* Return to the input code if processing was paused. */
> -		if (OCSD_DATA_RESP_IS_WAIT(cur))
> +		if (OCSD_DATA_RESP_IS_WAIT(cur) || OCSD_DATA_RESP_IS_FATAL(cur))
>  			break;
> =20
>  		prev_return =3D cur;
> @@ -683,6 +715,7 @@ int cs_etm_decoder__process_data_block(struct cs_etm_=
decoder *decoder,
> =20
>  	decoder->prev_return =3D cur;
>  	*consumed =3D processed;
> +	/* Pass last decoded context back to frontend */
>  	if (tidc)
>  		*tidc =3D decoder->traceid_ctxt;
>  	if (OCSD_DATA_RESP_IS_FATAL(cur))

[Severity: Medium]
Can a fatal OpenCSD response leave decoder un-reset for subsequent
buffers?

When ocsd_dt_process_data() returns a fatal status, this loop breaks
before calling cs_etm_decoder__reset(), saving the fatal status in
decoder->prev_return and leaving decoder->eot_sent true if it failed
during OCSD_OP_EOT.

Because cs_etm__dump_event() no longer resets after its loop,
dump_queued_data() keeps reusing the same decoder.  Without the
OCSD_DATA_RESP_IS_CONT(prev_return) guard, later calls feed OCSD_OP_DATA
into a fatal decode tree, breaking dumps of all remaining buffers.

Resetting the decoder on fatal error when reset is set would keep
subsequent buffers working.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index 4010daf103437..a77a48c22396d 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c

[ ... ]

> @@ -2484,6 +2443,13 @@ static int cs_etm__decode_data_block(struct cs_etm=
_queue *etmq,
>  	etmq->buf_used +=3D processed;
>  	etmq->buf_len -=3D processed;
> =20
> +	/*
> +	 * No packet means the buffer is finished and the decoder was reset.
> +	 * This causes a global trace discontinuity. Flush all thread stacks.
> +	 */
> +	if (reset && !*tidc)
> +		cs_etm__flush_all_stack(etmq);
> +
>  out:
>  	return ret;
>  }

[Severity: Medium]
Does calling cs_etm__flush_all_stack() here prematurely wipe active
thread stacks on other queues?

Previously this ran in cs_etm__get_data_block() only when a next buffer
existed, so a queue's final buffer never flushed.  Now finishing any
queue's final buffer calls thread_stack__flush() across every thread
and CPU slot.

When one CPU queue finishes before others, this wipes active callchains
and last-branch stacks on queues still mid-decode.  During
cs_etm__flush_events(), it also clears stacks before
cs_etm__flush_queues() synthesizes final samples via cs_etm__end_block().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D29
