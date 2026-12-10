Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921905;
	b=if0WCGmZj93DdYFNtrhYTjoP4teqZRnaCPkvlP/7p6vIuSxKG1r0Fa5QTjHffuSaxojb
	 nzqX5OpUvwwn5v10woDoc+nXNYaSsGdpqLwtz597oeFYXtE6fGD7Pj5CmT2M4Mt6u7Peg
	 aChHbultjfmjvZ9BYvBACeZzntDIEq6VP5WQBZBCWh9qG/PrT4vSUYkhIgdO6xSjxaJJo
	 yCyPrGaFP57eq+yw7QwUkMqDZK29iw36fBTYhGx6pW7Xe9idm2ATupVlIU4AZJRsuTz/m
	 eubuGoTmHKtkUqqC51GCe6mxAXU4zpaAIXL+DMlwakBWV0jN5KvIlsKx7LKdr4Sly7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jtbc7L77960r3iIfFTngs4E7A1NJUiFN1c5zPumEuVU=;
	b=1HzzaittMbGo6DgRq2BtZGAGD+Ku2m6BmAJiIncc8fyhqZgOKleUxmP1hEtZiaW7jFxI
	 R3rutjhfmr9ukPQeg8W32Gizp3rGfycz2jJW+wZaxubDsMj0Dqztm+fr6QqYc0KMG1oOO
	 aS/FgwVL0TGn6GhshEIwadBjTQiUwKKjJjTbQejqA+VQVXcQEcoyra+uJVhNHus41ncTX
	 MK+7mzAm3Jht8rAp08b+tVdw3to9gcvWrxOEaRLEBIw2AXjBYz3rRvJ1hWZQU9bqquSPg
	 51gcSLwIYiLi2AUt4Zhfp4ognNOmNqTDCQBDy9xfqiWGAJ1qTUrkJEY5pYxNoChclAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+AC4FqE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36600606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+AC4FqE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F41971F00A07;
	Thu, 10 Dec 2026 16:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921905;
	bh=jtbc7L77960r3iIfFTngs4E7A1NJUiFN1c5zPumEuVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H+AC4FqEp1d8HmdKMhE5tWDMcn1K+yGwzo6v9UjOqP0XJ3M2vdSUYtUAh5QfwJ05P
	 W+N1I1w6dyvNfuhAbHHabeUeN7sAWS2L3luG+RBwT5GaK4LuDT4QAEZKPJ4xIr2XL9
	 HSAvKmecaPRhBouUipaNH+fQ0r/LUQf1pym2jdIZmu2sAOk+Qe5TB0WT04DlRH5my5
	 /utuCNlur+Ygz+Hudx1iWRqU9+PXqboQm7U3Ncpm/QjcPvasW1h7Nk64OHCCVCWDFW
	 pMVDuEKdlSNY6cDAP6SfyjONgeO9gLsh+8x+ZMISTkX+EwQr59JaAQeSEy6ogWKpjJ
	 SAnhC5F7EaLRw==
Message-ID: <sashiko-outbox-261688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 28/35] perf cs-etm: Use OpenCSD's re-ordered
 timestamps option
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-28-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-28-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:58:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf cs-etm: missing decoder reset and CONT guard after fatal
  OpenCSD error
--

commit 0f961b56b81139129e06f3435ca274625c1980ac
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Use OpenCSD's re-ordered timestamps option

This commit enables OpenCSD's context timestamp option so timestamps are
resolved before contexts, moves end-of-trace flushing and decoder resets
into cs_etm_decoder__process_data_block(), and simplifies the heap to
store only the queue number.

> diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf=
/util/cs-etm-decoder/cs-etm-decoder.c
> index 1638a505038dc..f7d61f85c8531 100644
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
Can a fatal OpenCSD response leave decoder un-reset and poison subsequent
buffers on the same queue?

When ocsd_dt_process_data() returns a fatal response, the loop breaks
without calling cs_etm_decoder__reset(decoder) even when reset is true.
That leaves the fatal status in decoder->prev_return and, if it failed
during OCSD_OP_EOT, leaves decoder->eot_sent set to true.

Because cs_etm__dump_event() no longer calls cs_etm_decoder__reset() after
its loop, a fatal error in perf report -D leaves etmq->decoder un-reset
when dump_queued_data() moves on to later buffers on the same queue.

With the OCSD_DATA_RESP_IS_CONT(prev_return) check removed, the next call
feeds OCSD_OP_DATA into a decode tree still in a fatal state and skips
OCSD_OP_EOT if decoder->eot_sent remained true.  Resetting decoder on a
fatal response when reset is true would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D28
