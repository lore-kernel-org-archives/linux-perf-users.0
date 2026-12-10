Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921503;
	b=OclSYbGGm6wh3sNW+YbM1jPfFFLrvv6bsMLxaSzBh7C7znamXeJ+pE55L2ILl3X5T999
	 fZGXeCGzRLKVsUVCIdQKZinfMF6JSOHL3H7zQELqBoEhX9IMsQ6x1028NOCvX9+Z5wN0R
	 bxphr/WtcMIHxFZp3VhxX7Q0YDGyRDO2SNIUes48e4OM5rjT72A/2rrKLve5zvNnkWLo3
	 GyvtU1333gNkhR5TFd52A96Cc8geS/kzgpAmfDjKEKQTkVIWv23at3nNhpbvBFBpfIBJk
	 wnRNlJPyQsG4YHhEEZMXrEw42UgpwYanTxVyetqnp9FjnWF9nWE3jZe48Vkm55yE+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921503;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pRGF1ITHbxgpPDifXWRKu9U7KA79zQpb69XpTHwJ178=;
	b=D4RQNvAAP881wnxASDgv7zpqLVyqLV4ogSvThXzDC4isapLToM9RihVvA4/NfmXMHx51
	 QXFis2zzFxFkdy0yLbZmMSnmGAuyMBT6n8xKlc910rUcoO/3oPmzHW8nhNKYhEJoLt+ip
	 LhNm3+KxNNWOzXfn/qmZ0PkICZRZBWi4Si3GPXDd3GbY82uDBxsp4ynkmwGWselaYjUXi
	 f/Xl6/15EyDO9WTRmz8cq7W7JOgZQ1uPOZVXcEP+hzOdtRcc9HS8TnQeb8h+na2sKGH7Q
	 vUhHI5IUA1/Rpj9JZ2LrpKN3Q38T+NSzBTVAEC5HuIf2lpL8wF7YTmMhfCUrgFI3w6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LE0JDAZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F7C606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LE0JDAZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 390A11F00A11;
	Thu, 10 Dec 2026 16:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921503;
	bh=pRGF1ITHbxgpPDifXWRKu9U7KA79zQpb69XpTHwJ178=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LE0JDAZ7hSICnDcA50wqEQNwsJmwiclpSWHYHiRrAALlFCuvjDJoe+HoCTnBE62F2
	 Cr7o1Qhnt5Op1JGcoj4lOdpBTBqgWVogwbtrZ4NhdAe+T7w9b7Sl0TYXyxriBq+pM0
	 iIyBDbrEfhCUC91Djk54JRO8fDceP1qAAjLLOQty5Y0lhpaB+2JMDYQBjJU1JXLjNt
	 b0ZBSB2WVPvuEyxBLE8x5pVEg8AGtj5PWVc4E+WU+bhcUgamR4LLkGFvX1+mQ5+uNZ
	 v5v1qJZWoulyoWKakolM5MStZ0+BZEMgwXemRpsJlgH8mpQKfVavMDbtISeyAzKXx5
	 2bqLhjhDjGWSA==
Message-ID: <sashiko-outbox-261665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/35] perf cs-etm: Decode in order of Perf samples
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-18-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-18-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:51:42 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] perf cs-etm: eager cs_etm__get_data_block() orphans
  per-thread struct thread
- [Low] perf cs-etm: leak heap_array on cs_etm__prime_heap() error
- [Low] perf cs-etm: per-thread.sh tail -n 3 fails on 4-line output
- [Low] perf cs-etm: leak of etm->heap on cs_etm__prime_heap() error
--

commit 1afc27ad8798503e94cae4dab63ac00b0b481deb
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Decode in order of Perf samples

This commit replaces the separate timestamped and timeless CoreSight ETM
decode paths with a single min-heap ordered decode loop driven by Perf
sample timestamps, and updates the per-thread shell test accordingly.

> diff --git a/tools/perf/tests/shell/coresight/per-thread.sh b/tools/perf/=
tests/shell/coresight/per-thread.sh
> index 8a1ab9d8f1e7d..bc17b6046c4c6 100755
> --- a/tools/perf/tests/shell/coresight/per-thread.sh
> +++ b/tools/perf/tests/shell/coresight/per-thread.sh
> @@ -27,22 +27,35 @@ perf record -o "$tmpdir/data" -e cs_etm//u --per-thre=
ad -- \

[ ... ]

> +else
> +	# No virtual timestamps means decoding is in order of AUX records, which
> +	# are not guaranteed to be in order of COMM records. The last 'true'
> +	# will be correct because tracing is always stopped after the last
> +	# process was started.
> +	tail -n 3 "$tmpdir/script" > "$tmpdir/procs"
> +	check_line 1 '(true|taskset) \[000\]'
> +	check_line 2 '(true|taskset) \[001\]'
> +	check_line 3 'true \[002\]'
>  fi

[Severity: Low]
Can tail -n 3 drop the CPU 0 line and fail check_line 1 when CPU 2 emits
both taskset [002] and true [002]?

If taskset flushes an AUX record on CPU 2 before PERF_RECORD_COMM for true
and another AUX record after true starts, uniq produces four lines (taskset
[000], taskset [001], taskset [002], true [002]).  Taking only the last
three lines then puts taskset [001] on line 1, causing a spurious test
failure even though the decoded output is accurate.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index 63d0636688548..a4c340685816a 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c

[ ... ]

> @@ -3623,6 +3411,23 @@ static void cs_etm__timestamp_opts_init(struct cs_=
etm_auxtrace *etm)
>  	}
>  }
> =20
> +static int cs_etm__prime_heap(struct cs_etm_auxtrace *etm)
> +{
> +	unsigned int i;
> +	int ret;
> +
> +	if (dump_trace)
> +		return 0;
> +
> +	for (i =3D 0; i < etm->queues.nr_queues; i++) {
> +		ret =3D cs_etm__add_to_heap(etm->queues.queue_array[i].priv);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can eager cs_etm__get_data_block() calls here orphan the cached struct
thread in per-thread mode and cause decoded trace to be dropped?

In record__synthesize(), PERF_RECORD_AUXTRACE_INFO is emitted before
__machine__synthesize_threads() synthesizes PERF_RECORD_FORK and
PERF_RECORD_MMAP2 records (for example with perf record -e cs_etm//u
--per-thread --pid <PID>).  Calling cs_etm__prime_heap() during
PERF_RECORD_AUXTRACE_INFO invokes cs_etm__get_data_block(), which calls
machine__findnew_thread(&etm->session->machines.host, -1, tid) and caches a
mapless struct thread in the trace ID queue.

When the subsequent PERF_RECORD_FORK arrives, machine__process_fork_event()
marks that pre-created thread exited, removes it from machine->threads, and
creates a new struct thread with separate maps that receives the following
PERF_RECORD_MMAP2 events.  Because per-thread mode disables contextid by
default and cs_etm__get_data_block() skips refreshing while
thread__tid(tidq->decode_thread) =3D=3D etmq->buffer->tid, the queue stays
pinned to the orphaned mapless thread, so cs_etm__decoder_mem_access() fails
with ADDR_NACC discontinuities and drops trace.

The same premature thread lookup happens in cs_etm__pop_heap() when a queue
finishes one buffer and eagerly calls cs_etm__add_to_heap() for a later
buffer belonging to a child thread whose kernel PERF_RECORD_FORK has not
been delivered yet.

[ ... ]

> @@ -3861,6 +3666,10 @@ int cs_etm__process_auxtrace_info_full(union perf_=
event *event,
>  	if (err)
>  		goto err_free_queues;
> =20
> +	err =3D cs_etm__prime_heap(etm);
> +	if (err)
> +		goto err_free_queues;
> +
>  	return 0;
> =20
>  err_free_queues:

[Severity: Low]
Does the err_free_queues unwind path leak etm->heap.heap_array when
cs_etm__prime_heap() fails after adding at least one queue?

cs_etm__add_to_heap() allocates etm->heap.heap_array via
auxtrace_heap__add(), and neither cs_etm__free_queues() nor the
err_free_queues error path calls auxtrace_heap__free(&etm->heap) before
freeing etm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D18
