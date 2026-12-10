Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920949;
	b=fDOkZrY6blIjnHKAkTw4SGlZkIfOWbj42Z5b/beP0XPUOmZ4H1ngvs1wCvWsRJ8KSolb
	 Kyyu50d7OE/uqgcfJ3v8Q7B7qi5DttdxwA5EfOcJpwYY5EgrqXqQPFIwd1drm8pYDqhqu
	 Llsj1YmC8HrKckP1j1qfgd4f1SXjpSddrq9sVO9eGW/gVV0g8BOht0vbsAk6t3zxvkOV9
	 nOpnNxPviHWR88mv6e+DcunQCvCTftVw/14DJ9+jEQKaBt/JxiycI39mrSakdJBvILDO9
	 pjOZtsjWAMuZE2mAf4b8oku0gfB+AxYG1rzH0wFKCBcieOcPPsj7x7vd1gtLDXJV++g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=im6lPVDkYPQ5noQdFR5qRDvDpBtTGA23Gk92K3XI6tI=;
	b=S/WI/rrj9tf6di/wEbjPkRWI9Ts1AE+ndP70lNFk2ClE4S1fn300cLqG/UkzSuNOxdx4
	 rKi/EiLdzRZXHM+HWakCLSC5nnlvjK3ZmZCgA06UkKK5aJrLUWNwMuGws6zQiENG+4xd4
	 XdIYbOAt2GA3ig12pRWTbP0OlCoYpHIGReLPyz/mUm2QTpoKURBgFqKlw5fu65pPp5apA
	 ugcYtozUKKBuPqbxga+AH53bggPUpMnD+1D2uJsHR83xABlyFpMC2zVLxeeAJgI7UgNGb
	 vbhZAXgR7qXPxabpzua5N3+XeUYycnd6D8y96AJHZBMM3aj0xd27tbuF/zAjdtmTJVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD04ygE1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB7F606A33B
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:42:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD04ygE1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 583601F00936;
	Thu, 10 Dec 2026 16:42:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920949;
	bh=im6lPVDkYPQ5noQdFR5qRDvDpBtTGA23Gk92K3XI6tI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mD04ygE1vpmULrEb1lHnnvUEfTEns8t9X+4zHiUlwlaX44CElnWRcUIScKVbdqRfr
	 rsAYNgUD6NCpu3NA2gv+ONOp47QD7VBqLQkZWo7EMdHiUHbjHNZy9N4cj8KV5KBBDd
	 rKDNX7H4ShvMeHPDwLSfJ6C0z2lIYsmNxpqO8YbfBWFozn9HhtJIXadzLg7bjU7POV
	 zbwYRpTJjTu1cThcVPqmJ/jSeNc1jTUmDCs6+o3VL8IuJ3n7rPPgfjvesjAxYzAyJm
	 wWNgshxRDr5jQPAbBtXFyGwHyBudqAgv9wEZjItwpuuFBYIwyc6FkpnvTz7502f6Gh
	 yDi8+ABEWikVw==
Message-ID: <sashiko-outbox-261639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 22/35] perf cs-etm: Fold packet state into the trace
 ID queue
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-22-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-22-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:42:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf cs-etm: min-heap stall in cs_etm__pop_heap() without
  virtual timestamps
--

commit 15ede46d9b79b6e10ccab19340a1265c863b3891
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Fold packet state into the trace ID queue

This commit removes struct cs_etm_packet_queue, moves its packet_count
and cs_timestamp fields into struct cs_etm_traceid_queue, and simplifies
the queue time check in cs_etm__pop_heap().

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index 1143c3fbb1007..d4fefb4e94985 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c

[ ... ]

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

[Severity: Medium]
Can etm->heap stall earlier trace queues here when hardware timestamps are
present without virtual timestamps?

When etm->has_timestamps is set and etm->has_virtual_ts is false,
cs_etm__prime_heap() adds every non-empty queue to etm->heap up front
using cs_etm__etmq_get_sort_timestamp(), which returns tidq->cs_timestamp
(0 before the first timestamp packet).

The min-heap is therefore ordered by raw CoreSight timestamp rather than
etmq->buffer->time, yet cs_etm__pop_heap() breaks out of the loop whenever
heap_array[0] has etmq->buffer->time >=3D timestamp.

With an early queue A (buffer->time =3D 1000) and a later queue B
(buffer->time =3D 5000), both start at ordinal 0.  Once queue B sits at
heap_array[0] (initially, or after queue A decodes a non-zero timestamp),
every Perf event between 1000 and 5000 hits queue_time >=3D timestamp.

Queue A then stalls until timestamp reaches 5000 or flush, so intervening
mmap, comm, and switch events are processed out of order before queue A's
earlier trace, corrupting map, symbol, and thread attribution.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D22
