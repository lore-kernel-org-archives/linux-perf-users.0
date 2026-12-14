Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262014;
	b=Mas+SZpyW/WBOqldvw6DdlRsSQJUrQvY/a8ROSiI3Y8g6WPN1TM57PzJGkUaZToroMUa
	 JIKtDkT5wsgQIBskHDZjdIBeiDFDdDY+CjYYxnwh+GUPoUCCA1SS64spLS/BlUuAPBfkv
	 cCV7v3KNjtkJffHAkvRqb4A5lLVZz6+lAe3AfzBOF76nEYQzXMMw9eiwCXAWkZVG7ooGM
	 VQGdAojmLnIGoqmxoGGuk3eKuxHIUanev75PZPUAH2BfYArj55jA3P9EFoR2W2V7SR/Dl
	 xhJW9QuC+s6mTOshjTuyMGKqUJSSzviPgLDzcYWyvA03NaUpDRT/89tIMa2V4FpI1Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TxI1csw4tjHzOQCJUw5DmiNbGS/8LCBvTILhHFOXh3I=;
	b=1FPN05dvov2KgvQymSmRAgda5lOZNTsUP8313MlAmEygvvOtYbuOe15k5rX7I6Yfjx0w
	 YT5Dv1gHP6++yUEko3P5vpQIYUHrF6D+EJJ7lQX2HhNvr3e66LyA0PQNtTZ71TD3OhcIq
	 v7nGFLhoOE9QjVlQPMwPfGoCKvrxXe7UcOP5JwxP/P/xjMaPM5rIK8DOt5oZmFgzc4mFL
	 YSWR4njyhfb7L7smad67a0HfJ0UM2yBSUcY1zLBGePlvP5QcTpiUxPxhxDE4uDcZABWHk
	 U4vE59GcvnBiTJ8PgtbDz1/zRxMRqPQmDE+GbIzvOPOopGwTVkJYLELfACiVJ1rwrsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZLvTw5e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28714606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZLvTw5e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB8E1F01563;
	Mon, 14 Dec 2026 15:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262013;
	bh=TxI1csw4tjHzOQCJUw5DmiNbGS/8LCBvTILhHFOXh3I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BZLvTw5eDohE6zbWwYGS3gmRnBbzsEtMMYKOZ4gFiIog04/lsJ9G2R7+qVPI0EC+C
	 CDxY8OcppR4N3PfnVnGiQPiNAAnU69W+sGiycwmDmCe4qdpnlCsGvgP7OF9Qd4iEIr
	 pCR67hStPjbbs9ORiNBAuhK+Nc6FGkRY30lyEkD+YJwgehVhzGB2Xg9294voeXjgXs
	 afSxynkWsLFV7RP3iAVHMrxSIi3h4ALgo6/Y4EuS0i6pHzlZ7n2OXZoSW8d6XXu8D/
	 IbJ/cp1UlvCbavgSNCDtXnXjlmiH7X/Cv1g41bqkzgZa5bYYoXCfzbjFwhW4C7Oq7X
	 XXHFFt67DWzjA==
Message-ID: <sashiko-outbox-268866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 23/36] perf cs-etm: Fold packet state into the trace
 ID queue
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-23-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-23-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:26:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf cs-etm: unrelated cs_etm__pop_heap() change omitted from
  commit message
--

commit 120fb963a89a5a094d7e5113db33a18df461a957
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Fold packet state into the trace ID queue

This commit removes struct cs_etm_packet_queue and moves its
packet_count and cs_timestamp fields into struct cs_etm_traceid_queue,
updating the decoder and frontend helpers accordingly.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index 02daade57840a..c4794c525a1e9 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c

[ ... ]

> @@ -2693,6 +2645,7 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace =
*etm, u64 timestamp)
>  	struct auxtrace_queue *queue;
>  	struct cs_etm_queue *etmq;
>  	struct cs_etm_traceid_queue *tidq;
> +	u64 queue_time;
> =20
>  	while (1) {
>  		if (!etm->heap.heap_cnt)
> @@ -2706,15 +2659,11 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrac=
e *etm, u64 timestamp)
>  		etmq =3D queue->priv;
> =20
>  		/* Don't go further than the trace timestamp or collection time */
> -		if (etm->has_virtual_ts) {
> -			if (etm->heap.heap_array[0].ordinal >=3D timestamp)
> -				break;
> -		} else {
> -			/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
> -			if (timestamp !=3D MAX_TIMESTAMP &&
> -			    etmq->buffer->time >=3D timestamp)
> -				break;
> -		}
> +		queue_time =3D etm->has_virtual_ts ? etm->heap.heap_array[0].ordinal :
> +						   etmq->buffer->time;
> +		/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
> +		if (timestamp !=3D MAX_TIMESTAMP && queue_time >=3D timestamp)
> +			break;

[Severity: Low]
Is this cs_etm__pop_heap() change meant to be part of this commit?

It does not touch packet_queue or cs_etm_traceid_queue, and the commit
message does not mention it.  When etm->has_virtual_ts is true,
cs_etm__flush_events() passing MAX_TIMESTAMP now skips the break check
instead of comparing heap_array[0].ordinal against timestamp.

The moved comment about MAX_TIMESTAMP implying no time on AUX samples
also does not match the has_virtual_ts path, where queue_time comes from
heap_array[0].ordinal.  Should this hunk be split into a separate commit
or described in the commit message?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D23
