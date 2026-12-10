Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922004;
	b=V+hCVs/J42rSBVSONHtLLgHxlLJ/7vnZnf0TmEopRGh5PGelY8joc0KB3eTJ4icMu/nS
	 3oINE4gIxhzmMr3hiHQVKyYhVorL7SXwOvt7mI3wwnMKE1A94DR7vEhQucajBxOJpQZie
	 uzM1sTED6zfn8/WeHPYDXpMy+rOq9ae9aDcu/pGdm9vPA8gpnQOy6dLho3dbTNVcDw7cm
	 d/tSMKmqcg/xSXwyi9yULAqyDLmseqaVR6nah8worDJODSGJ3Nx3UvvYS697qNL12mu0Z
	 Ihr7WzVaNejVd9m8iaCgueA0hBQ1Dl2OuTWTdCijIIblAOGrQG8bXogW2c7tZMJoYSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X6AtBW91UCJkRV2UEusLmKDyXMlfULHTiI6WWfPDuOs=;
	b=AOaIRhHmUKlopuIQp3N7f5tlj2JxaruuoQitXwdP+AyBZ7w9Xk9azNXDYTxtHOXENWB2
	 J7u8y+hGdSqIUv6aGEwA36jmIPBbL52o07bsvV9/+VychrGJB07/A8wxYvzavrDmCjT2A
	 MUUFhd/D3rWf+OSLrRAR9pFBGTZqX2er+SaNhjqtxazxMlKO7hNHIQ64QHazNlvPMdOA7
	 FHrbnVkKiGBceU2v1wIQjUltpw5rskYLGpvtqnE8dqTs3eIb1a+lzfGdJvWjzwUskptDu
	 5qYB4R+HJMq8l+EBhtTWsXVCGVAwr9nicYqXdIvV/Emtgdrbu3nyNRzrAWm3gA4+FXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf92GqLF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF30606A327
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nf92GqLF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F10881F00936;
	Thu, 10 Dec 2026 17:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796922004;
	bh=X6AtBW91UCJkRV2UEusLmKDyXMlfULHTiI6WWfPDuOs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nf92GqLFZNxcVy88+lTXQy1YZL4L/kU0ZpGjB9nDB46aduoSaTBO6MoKRCpO4fKog
	 uhw+7fPv+No+d7zL/FFYeBDq8xGf0LBH8T83pqu3uJeGvV8QafoVRgz7UrP2tawnxD
	 C4/WPEYghIojeAjCgVIOP921YrwOeqnhz3+a2O2aMTptDLnLj+6+bUSyFv0h8M2iv1
	 1l36YwtrPL4EdnrKlTIzHlH9ATMiOZbWL1TUN4LrDkJlX4CjqL3RJwHBnJ+4gF7x1i
	 0+XWynFPTmiJpbgGwBawklp9q8BwOnYzxI7QkqAnNZgKE4SQNq7kEbUcbXpcE53tm3
	 l2/Y+S85Tl6DQ==
Message-ID: <sashiko-outbox-261692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 26/35] perf cs-etm: Consume each OpenCSD packet
 immediately
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-26-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-26-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 17:00:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf cs-etm: min-heap stall in non-virtual timestamp mode
--

commit 34db704c541ea3af0d17a1e94df7545a38085b60
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Consume each OpenCSD packet immediately

This commit changes CoreSight ETM decoding to decode and consume one
OpenCSD packet per heap iteration, returning the decoded trace ID
context directly from the decoder backend and priming queues at
timestamp 0.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index deea4c032e69e..815c63a5888a3 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c

[ ... ]

> @@ -2651,20 +2595,31 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrac=
e *etm, u64 timestamp)
>  			goto out;
>  		}
> =20
> -		/*
> -		 * Packets associated with this timestamp, if any, are already in
> -		 * the etmq's traceID queue, so process them.
> -		 */
> -		ret =3D cs_etm__process_traceid_ctxt(etmq, tidc);
> +		ret =3D cs_etm__decode_data_block(etmq, &decoded);
> +		if (ret < 0)
> +			goto out;
> +		if (decoded) {
> +			tidc =3D decoded;
> +			ret =3D cs_etm__process_traceid_ctxt(etmq, tidc);
> +			if (ret)
> +				goto out;
> +			goto add_to_heap;
> +		}
> +
> +		ret =3D cs_etm__get_data_block(etmq);
>  		if (ret < 0)
>  			goto out;
> =20
>  		/*
> -		 * Add the next timestamp or decoded packets to the min heap.
> -		 * Packets will be processed and synthesized during the next call
> -		 * to cs_etm__process_traceid_ctxt() for this queue/traceID.
> +		 * No more auxtrace_buffers to process in this etmq, simply
> +		 * move on to another entry in the auxtrace_heap.
>  		 */
> -		ret =3D cs_etm__add_to_heap(etmq);
> +		if (!ret)
> +			continue;
> +
> +add_to_heap:
> +		/* Schedule the next decode step after consuming the current packet. */
> +		ret =3D cs_etm__add_to_heap(etmq, tidc);
>  		if (ret)
>  			goto out;
>  	}

[ ... ]

> @@ -3316,7 +3271,19 @@ static int cs_etm__prime_heap(struct cs_etm_auxtra=
ce *etm)
>  		return 0;
> =20
>  	for (i =3D 0; i < etm->queues.nr_queues; i++) {
> -		ret =3D cs_etm__add_to_heap(etm->queues.queue_array[i].priv);
> +		struct cs_etm_queue *etmq =3D etm->queues.queue_array[i].priv;
> +
> +		ret =3D cs_etm__get_data_block(etmq);
> +		if (ret < 0)
> +			return ret;
> +		if (!ret)
> +			continue;
> +
> +		/*
> +		 * Add at 0 timestamp. The pop loop will decode the first
> +		 * packet, find its timestamp and re-add.
> +		 */
> +		ret =3D cs_etm__add_to_heap(etmq, NULL);
>  		if (ret)
>  			return ret;
>  	}

[Severity: Medium]
Can priming queues at timestamp 0 stall the min-heap when hardware
timestamps are enabled without virtual timestamps?

When etm->has_timestamps is true and etm->has_virtual_ts is false,
cs_etm__etmq_get_sort_timestamp() orders etm->heap by
tidc->cs_timestamp, while cs_etm__pop_heap() stops popping whenever
heap_array[0]'s etmq->buffer->time >=3D timestamp.

Because cs_etm__prime_heap() inserts every queue at ordinal 0, a queue
with a later buffer->time (T2) stays at heap_array[0] once an earlier
queue (T1) decodes a non-zero timestamp.  cs_etm__pop_heap() then
breaks on T2 >=3D timestamp and blocks earlier queues until T2.

The same stall occurs on buffer rollover in cs_etm__pop_heap(): after
cs_etm__get_data_block() loads a newer buffer, execution falls through
to add_to_heap and re-inserts the queue with the previous buffer's
smaller tidc->cs_timestamp paired with the newer buffer->time.

Intervening mmap, fork, comm, switch, and exit events are then applied
before the stalled trace is decoded, producing out-of-order samples and
stale thread or map attribution.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D26
