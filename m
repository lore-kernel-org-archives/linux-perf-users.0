Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261989;
	b=JsogeFpEmiy9/hclAggiiqJH194KhJO1pcTje9Npjwcz8LMjDB4rKWcCPKCgitC0oZiS
	 +aWk3ob/uTjfqgkvNd8tjzaX3zKVBXquSs/O6AKXESwl+55wAYZlC2U5JiF2K4q8nYpmE
	 5GeEmZZw8QTiPDVCxwZgSWGjJs2MMWa+IkkPjC5BlwByd9SzsLCCnTjqf7g8TsBsf6ITg
	 6CKfeop0oYeJOxdNYy0gfhEcjmU5BxysyPL+Nw5xRqcWbIp4UtbAwKJaIkNlklnI+MUt8
	 owVJo6j7MxxVNS4U46hecQibm8HlOzVoj3GR/E+pUUjlG7MCysMVuHgbuAuOjNlwBCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WanXMuuKNqjhvyFw+MmW77e2piGzEL+DHBUhWsbMw/w=;
	b=5gjwT71Cmzq3YUftlREm7uRcv+/eEK7X2xDYTM7GjUsY/Ep0sCkj3HK+OGDZJkRJdWfw
	 jIQOtOdWeRrbz4UW5NRuypWSnqpHwO/rP2XghEhHkXtoHGqWcBov0i7/G5BDUwNgf/C7O
	 NI1Z/p157V1HdG/t8/YMFjaoviGUsywnyw4mYBsvcBfBMYmBOxsjNwTDUAdFUMuc78i6m
	 eM2n7euNCqXc9nR8S5ylMwx0DIvoR9teyCgNXymPKlAqs06GYUeLAnwYEvP1nhB9goOUX
	 /JpZ0hWcNJYJAOwbU+y000/q5slrWvHpUzn1ZPDXn/1t9xIcaRkLlxTW0556+iwdW5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmCWBdUP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7717A606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmCWBdUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B96E1F01563;
	Mon, 14 Dec 2026 15:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261989;
	bh=WanXMuuKNqjhvyFw+MmW77e2piGzEL+DHBUhWsbMw/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TmCWBdUPWdq5b/O5fUu2GyKVVBcvACXj+7VuAElnvAFoi9dbAEZ8imdbgvN2n9ldm
	 4k5lDuK08qkKQxVYW6aXrxe/lbtPCopKx2fSvLPIq5awwSBzrUUhVA1LXSLul5ngc2
	 kJf/CXI4s5k6dllNr4D9O3S6o0itNpVJXkN/sDExyXy0O8vt7e8TtZybGlcp+FLYVx
	 PnBPA64BTgkFlhk+/LTPk3yJ2prywCpymtVVMeO22OnBEoR/t5M07Zwx+36qPtWGBk
	 8q8pBPhfxrMZiyT4eCGFY3zFsiybc0UK9XhuSpTfDz0U+SFPoVhTaDqMk3bqivD+t0
	 rBaT/dol6Ue+g==
Message-ID: <sashiko-outbox-268863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 20/36] perf cs-etm: Don't special case per-thread
 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-20-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-20-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:26:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf cs-etm: cs_etm__get_data_block() skips TID seeding for
  other CPUs
--

commit 73d06ad848371b6f5f040efbf239514d09b6a46d
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Don't special case per-thread mode

This commit removes the CS_ETM_PER_THREAD_TRACEID redirection so per-thread
decoding uses per-trace-ID queues instead of aggregating all trace IDs onto
trace ID 0. It updates cs_etm__get_data_block() to refresh thread contexts
from etmq->buffer->tid by iterating etmq->traceid_list.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index 9c0dcf29bcdad..debc23bf8b28a 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c

[ ... ]

> @@ -2198,17 +2185,27 @@ static int cs_etm__get_data_block(struct cs_etm_q=
ueue *etmq)
>  	cs_etm__flush_all_stack(etmq);
> =20
>  	/*
> -	 * Per-thread mode still uses a queue for each CPU, but that CPU can run
> -	 * different threads. When the TID from the AUX record on a CPU changes,
> -	 * re-initialize the thread using the AUX record/buffer fragment TID so
> -	 * we can start decoding even if the context ID packet was cropped or
> -	 * they're disabled.
> +	 * When the TID on the trace buffer changes in per-thread mode, use it
> +	 * to re-initialise the thread on the context associated with that CPU.
> +	 * This allows us to decode accurately even if the context ID packet was
> +	 * cropped or they're disabled.
>  	 */
>  	if (etm->per_thread_decoding) {
> -		struct cs_etm_traceid_queue *tidq =3D cs_etm__etmq_get_traceid_queue(e=
tmq,
> -							CS_ETM_PER_THREAD_TRACEID);
> +		struct int_node *inode;
> +
> +		intlist__for_each_entry(inode, etmq->traceid_list) {
> +			struct cs_etm_traceid_queue *tidq;
> +			u64 *cpu_metadata =3D inode->priv;
> +
> +			if (cpu_metadata[CS_ETM_CPU] !=3D etmq->queue_nr)
> +				continue;
> +
> +			tidq =3D cs_etm__etmq_get_traceid_queue(etmq, inode->i);
> +			if (!tidq)
> +				return -ENOMEM;
> +			if (thread__tid(tidq->decode_thread) =3D=3D etmq->buffer->tid)
> +				continue;
> =20
> -		if (thread__tid(tidq->decode_thread) !=3D etmq->buffer->tid) {
>  			thread__zput(tidq->frontend_thread);
>  			thread__zput(tidq->decode_thread);
>  			tidq->frontend_thread =3D machine__findnew_thread(

[Severity: Medium]
Does the cpu_metadata[CS_ETM_CPU] !=3D etmq->queue_nr filter skip updating
decode_thread and frontend_thread for other CPUs' trace IDs present in this
queue's buffer?

For pre-v6.4 per-thread files, cs_etm__get_queue() maps AUX events with
cpu =3D=3D -1 onto queue 0, and shared CoreSight sinks such as TMC-ETR can =
also
flush multi-CPU trace frames into a single queue's AUX buffer.

Any skipped trace ID stays pinned to queue->tid from the first buffer
queued instead of etmq->buffer->tid.  Without context ID packets, decoding
then reads the wrong process maps and attributes samples to the wrong threa=
d.

Removing the CS_ETM_CPU check seeds every trace ID in etmq->traceid_list on
this queue, matching the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D20
