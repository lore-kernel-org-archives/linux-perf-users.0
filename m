Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262556;
	b=G4816rhby54P7uxF7vm5aUkGPlJoBvkOjbt63Wvd8Ls4sSyDdvS+s87acVSV5I0dSIbN
	 wl2E+6qfROPjd/pjYIVvmL7OnugKhIb3Uzw0c9NqbnjcyjblrtU8veptfm5xeu+hdLxKN
	 suIlDPENH834ASLvmvnmvAV3lRIKHaiz7vV6tsQIorfN+XT3BTgmBtL3R805eUKj+o/Ae
	 vE9vGJZOsBu9QFMEEW2NVEo+WjcnIm8VkPsREwCnIkL2JhvWAXy9dJt5pK3RYF5MgJWdD
	 f4GKEQQx2nECrfVJ2yZNdgx82uYHpQXWGZza6y8l0b7bAZaVf5dpggGEo3uIhnTZ92A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xF1LBapa2qBUW6zvexroyz6MLW/vpy6IhYJdYITllxc=;
	b=JbtaoY20+AUPvwE6ctKDVygS9v4OmnM72WmEUBBHMxTANQmgpz+xW0X7RXJgVIHqrLWs
	 tKUnVN+fDXN4i1mc0dKIkCNgwUCwSCrIBUqaxs7abBxcORM6aaaTPMQTtHSADjeoy1tMb
	 eJamyrkZ7xK+tSjnOfanh6o7O9OUy9mZya+HguH2eE1P6oF4G/pAAxy+8I2lHtI0VLo52
	 1IrXkpvzwk0JaYmv39MuZwmpNnw9G3yRFcr+xRNGbTlSR6nYbZd1JUIz2FFTTxSCRZfGp
	 jEuiIWjpNfp3G/2UxHVKRvSMBRSpuOHstKxjH0VQe0r6f/qgJ8hF2T3FNiLqZ/e79/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Phi/qVGk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98C8606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 15:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Phi/qVGk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E5641F01566;
	Mon, 14 Dec 2026 15:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262556;
	bh=xF1LBapa2qBUW6zvexroyz6MLW/vpy6IhYJdYITllxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Phi/qVGkee6dyqvdVWUkR0Yl2NHPHyfrgutfLZgAxGu/sOM22q6lGqFL8RtUxnmKV
	 SZAdYYdu3Qe0ZQYrNYZCSRIWsE2fRGWqahLO1zG+WbrEDJab+GNtOmzJuJeYvlymlI
	 h/4ypgTJYX5YYPN9ayDbPpj4sWssE2IxzlTur28LbL/xiQRkQlXEry9gCkh0o9Skeu
	 uC9rP71ob9O+aOnD9rF8W6wzX7+hcP56WdoinqCo3ieNBkBybEPNx6TI4Ytx1Adaou
	 5tMII0z6LcWCka9Nuo21WHl3KRhhk02eV8J6TRNnkDToat8a0S+WGJqjo93ONuAb6/
	 qgwdaRk1fu3fQ==
Message-ID: <sashiko-outbox-268893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 19/36] perf cs-etm: Decode in order of Perf samples
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214-james-coresight-jit-v3-19-ded477841da5@linaro.org>
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-19-ded477841da5@linaro.org>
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
Date: Mon, 14 Dec 2026 15:35:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf cs-etm: per-thread.sh tail -n 3 fails on 4-line
  non-virtual-ts output
- [Low] perf cs-etm: per-packet heap and OpenCSD round-trips in timeless
  decode
--

commit 247828a0cd116b8705824d4405e67577a3d32474
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Decode in order of Perf samples

This commit replaces the separate per-thread and timeless CoreSight decode
paths with a single heap-ordered decode path driven by Perf sample
timestamps, and updates the per-thread CoreSight shell test to match.

> diff --git a/tools/perf/tests/shell/coresight/per-thread.sh b/tools/perf/=
tests/shell/coresight/per-thread.sh
> index 8a1ab9d8f1e7d..bc17b6046c4c6 100755
> --- a/tools/perf/tests/shell/coresight/per-thread.sh
> +++ b/tools/perf/tests/shell/coresight/per-thread.sh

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
Can tail -n 3 drop the [000] line here when CPU 2 produces both taskset and
true entries?

Without virtual timestamps, cs_etm__pop_heap() decodes any AUX buffer whose
buffer->time precedes PERF_RECORD_COMM for true while comm is still taskset.
If taskset flushes an AUX buffer on CPU 2 before that COMM record and true
flushes another afterward, uniq emits both taskset [002] and true [002].

Slicing with tail -n 3 then drops the [000] line and causes check_line 1 to
fail on valid output.

> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
> index b6cd263be7cc0..9c0dcf29bcdad 100644
> --- a/tools/perf/util/cs-etm.c
> +++ b/tools/perf/util/cs-etm.c

[ ... ]

> @@ -2936,7 +2756,7 @@ static int cs_etm__process_timestamped_queues(struc=
t cs_etm_auxtrace *etm)
>  		}
> =20
>  		/*
> -		 * Packets associated with this timestamp are already in
> +		 * Packets associated with this timestamp, if any, are already in
>  		 * the etmq's traceID queue, so process them.
>  		 */
>  		ret =3D cs_etm__process_traceid_queue(etmq, tidq);
> @@ -2944,53 +2764,25 @@ static int cs_etm__process_timestamped_queues(str=
uct cs_etm_auxtrace *etm)
>  			goto out;
> =20
>  		/*
> -		 * Packets for this timestamp have been processed, time to
> -		 * move on to the next timestamp, fetching a new auxtrace_buffer
> -		 * if need be.
> -		 */
> -refetch:
> -		ret =3D cs_etm__get_data_block(etmq);
> -		if (ret < 0)
> -			goto out;
> -
> -		/*
> -		 * No more auxtrace_buffers to process in this etmq, simply
> -		 * move on to another entry in the auxtrace_heap.
> +		 * Add the next timestamp or decoded packets to the min heap.
> +		 * Packets will be processed and synthesized during the next call
> +		 * to cs_etm__process_traceid_queue() for this queue/traceID.
>  		 */
> -		if (!ret)
> -			continue;
> -
> -		ret =3D cs_etm__decode_data_block(etmq);
> +		ret =3D cs_etm__add_to_heap(etmq);
>  		if (ret)
>  			goto out;

[Severity: Low]
Does routing timeless decode through cs_etm__pop_heap() and
cs_etm__add_to_heap() regress decoding throughput for large timeless traces?

When has_timestamps is false, cs_etm_decoder__buffer_packet() returns
OCSD_RESP_WAIT after every packet instead of batching, and
cs_etm__etmq_get_sort_timestamp() returns etmq->buffer->time.

Because that timestamp is constant across the entire AUX buffer, every
decoded packet now incurs an OpenCSD wait/flush round-trip and an
auxtrace_heap__pop() plus auxtrace_heap__add() cycle even though the sort
key cannot change until cs_etm__get_data_block() moves to the next buffer.

Draining the current buffer before re-inserting into etm->heap when
has_timestamps is false would avoid these per-packet round-trips.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-james-core=
sight-jit-v3-0-ded477841da5@linaro.org?part=3D19
