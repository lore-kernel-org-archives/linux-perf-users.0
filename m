Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921022;
	b=J4rCg6wVkOo82bIJntBYD2Hih+v804kwyecmhsIfa5YgACxeu9uQG8xGpjcpVSFuqGm8
	 ZVD2QRK6wgRZp7HDKc73+kfd5RI16UTEvfRVr+PQWt7MSsqGLbcuimRjBn+Hxz6C2HKwG
	 lz7jBYOjxhf29Xg9JV4MBIoFttX1g65InJ2tbBmqwH2LWX5ZboEOfnowwruxormmWVzgW
	 MHHl3KIejjwhgHvd1sE6P2Y7WlJ3rO8eTs7laIPC49neTOVlRSicUCfByGxGn+UEYfh1m
	 KqtJuc1TEGKfg9CPk6SxUcRfX0RSd0xeJrPMSrohdqTAfrQQJoA2UzcevdOyNxxYBKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921022;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1zVefQnYAcWuDewp6mjULxdRy73ZVOln8rrCuAHUOZY=;
	b=G26DhIApeKBmIkngwkww1UKbuf8d8QQCAyTDz/aCklV5VPGyRWp45jErLSLqJ2PElfi9
	 RXLVYH5aum+ZDBs4i1fLEi5CbI3v+BdEMI7pxXWTPCDwbPxb22CgnpPd3FIfnG+dewZGB
	 TLos17fnB8jMZYzj3U5tlBUEGE2Eh9wS7E1cz082AU3dJSIzYBkPZ6adfsgpBFEBn6o0Y
	 w0vsJ6xOC/68yZPfttrEyhLAzD67xUHIKqJL22lfPVcrCYiTtTEwaVwnpZyLjN3ghZl3c
	 jugVjkDeHHDf3UcKl6zvrHROhsQEWX2xBlRgs8OrgTOEu5oGH3krNJWZQ6lyAAMg1Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VB7I6AVJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB99606A329
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VB7I6AVJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067851F0092B;
	Thu, 10 Dec 2026 16:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921022;
	bh=1zVefQnYAcWuDewp6mjULxdRy73ZVOln8rrCuAHUOZY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VB7I6AVJ/wwhYIytrlnr4Wiaq2VR1OHL9ZlekBIzFjpd1Tn/rNPNX70gwOXCX9sGu
	 q98ZNsQ05nIpCWfVUUy2CG4rs/H/g5hdNAAz01l84B0PGDSkvtuxUyICvw7RoJRlIs
	 1qyAjoRQhTB8Kt6hRPY1PxzFSRJjWKSpHVW6xZtbnCNsWWdcipo8p1/MmKJOfX6oow
	 UeYAgV8P2agrcPlf8Cy1q+cq0F5PJUtCR1/DHBYxM9V7FUQ/v0ckmV/XNbRB3WChrW
	 rjn7befbu1J1rGxg2NMlEDKcR9SoknhxPJvixgzJVLYjhPq755vzICqBo+53pBgi1R
	 h7mfHaCQ6A0Uw==
Message-ID: <sashiko-outbox-261651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 19/35] perf cs-etm: Don't special case per-thread
 mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-19-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-19-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:43:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf cs-etm: cs_etm__get_data_block() skips TID seeding for
  other CPUs
--

commit b5b4d8746bdabb5644b48e75a4c8bccbab306788
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Don't special case per-thread mode

This commit removes the CS_ETM_PER_THREAD_TRACEID remapping in per-thread
mode so each trace channel ID uses its own traceid_queue.  Instead,
cs_etm__get_data_block() walks etmq->traceid_list to update the thread
context from the AUX buffer TID.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index a4c340685816a..a68ccfcfbbd41 100644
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
Does filtering on cpu_metadata[CS_ETM_CPU] !=3D etmq->queue_nr skip updating
frontend_thread and decode_thread for trace IDs from other CPUs on the same
queue?

For pre-v6.4 per-thread perf.data files, AUX records have cpu =3D=3D -1 and
cs_etm__get_queue() routes all fragments from every CPU onto queue 0, where
etmq->traceid_list contains trace IDs for all CPUs.

When packets for a skipped CPU's trace ID are decoded,
cs_etm__etmq_get_traceid_queue() lazily initializes it with the first
buffer's queue->tid or reuses a stale thread.  With context IDs disabled by
default in per-thread mode, decoding then uses the wrong memory maps and TI=
D.

Dropping the cpu_metadata[CS_ETM_CPU] !=3D etmq->queue_nr check would seed
every trace ID context on the queue, matching the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D19
