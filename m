Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921253;
	b=fqfnlk/ozspdZjPHG+FI32Cxcs0qZP1DBrAIuZ+5nw8xvPjT7ORRGQ4xC5vkvhaXCZG5
	 V6AsJkFE6EXlLgO2hm9mM8S+N3apln0fGRMxGAPlSkYSKoeCEwqoo7KIecCUCdyWRXSfS
	 VOQQV4RU45zAjbmYU3mAvJy4A46RbQbd99BmJ0T7OHdeeTO1uAXuNZ75LCkQcq6eMTOhS
	 QI+FxFkVGITAsJtMP9DftWz+WKp3851PnXecCJbd9qGp6Yg9m/HtuYqECsWmDRqG4TcOX
	 DV4ThuxMuE7q8DEahs1sl9tDYRubrC6AkQWYrAoXh2ReJCu5BjwN5WK8UmoxDqxpzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZQAyYzd2YyXLbmFgQPjn88ku1jT08enjwO89ob2QRXU=;
	b=ZcRhMtQsdojK8khUBdK7t+nSfMiLSClMCHOfsNLWzkRt99Bn14dGv9XIv/XAxnAQxH8j
	 d03QIfzckZt+HSUpSvm0+D92mwKE26QGyGSaA6trTGWU9FfE1EGRT3oX8YWTysdRo7USW
	 OBxw0Z8TeKOB08RsbPIYwwt8q7KzLB907N0oDo83kN0fEaq+AXx1hfRpMdioFkaH++nP3
	 pbi+o17aODFyn47p021fj440bDcVNoPhaZMPewv1jJ8kRW3uKRLHeQSwtf/nA91jgmEZx
	 oG8jcQmXmigEXl28Hrw5QM2w1Tz9PwyGjvVxWvN6oMGb1bh7HL/kOnU5v8gFw2eVRMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oh2WriJI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBF9606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oh2WriJI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C9B81F0092B;
	Thu, 10 Dec 2026 16:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921252;
	bh=ZQAyYzd2YyXLbmFgQPjn88ku1jT08enjwO89ob2QRXU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oh2WriJIfkVcnM9CHLFrfLU2LnEfMThp7svrRkbQEd7XyR/fb/S8ONm366Qtz010/
	 NAFs3V37PJC7ag3liRCOozzAP1YLOXXzkMcg17dEWUMRN+fTAQpPuGA9TT4BZ2LcbN
	 UDezRb++nTfY1RKIUoDCya4MHOJhdrjMNDuy6Ubhcq+xLXcvh8XVJb38I9CgqSI/N+
	 BT9xS6zQbMd64UeHROr/TIpX1Yz644qO1x3jhhg088LNfsWJFOQfukv+OzHA2bgzKr
	 oro7er7EKMjxHfNOcUKw4vHhriv94j76QdYyjceFHIcQtdMT3r6JQM8zZWkBrHTNjK
	 6JhimQ7oej0HQ==
Message-ID: <sashiko-outbox-261659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 20/35] perf cs-etm: Decode one packet at a time and
 don't estimate timestamps
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-20-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-20-981dc795deb0@linaro.org>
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
Date: Thu, 10 Dec 2026 16:47:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf cs-etm: ordinal 0 or stale timestamp blocks
  cs_etm__pop_heap()
--

commit 68cfead46ace46681177108217b4ed83ac67f983
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Decode one packet at a time and don't estimate timestamps

This commit stops buffering CoreSight trace packets until a timestamp
arrives and removes instruction-count timestamp estimation, instead
using the last known trace timestamp or zero until the first timestamp
is seen.

> diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf=
/util/cs-etm-decoder/cs-etm-decoder.c
> index 895e85a1f54b2..d7b596aeaa412 100644
> --- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
> +++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c

[ ... ]

> @@ -426,11 +343,6 @@ cs_etm_decoder__buffer_packet(struct cs_etm_queue *e=
tmq,
>  	packet_queue->packet_buffer[et].el =3D ocsd_EL_unknown;
>  	packet_queue->packet_buffer[et].tid =3D -1;
> =20
> -	/* Keep decoding until a timestamp is hit or queue fills up */
> -	if (cs_etm__has_timestamps(etmq) &&
> -	    packet_queue->packet_count < CS_ETM_PACKET_MAX_BUFFER - 1)
> -		return OCSD_RESP_CONT;
> -
>  	cs_etm__etmq_set_traceid_queue_ready(etmq, trace_chan_id);
>  	return OCSD_RESP_WAIT;
>  }

[Severity: Medium]
Can returning OCSD_RESP_WAIT before the first trace timestamp head-of-line
block earlier queues in cs_etm__pop_heap() when hardware timestamps are
enabled without virtual timestamps?

When etm->has_timestamps is set without etm->has_virtual_ts,
cs_etm__prime_heap() inserts every queue at ordinal 0.  If queue 0 has an
earlier buffer->time than queue 1, an event between them pops queue 0 once
and leaves queue 1 at heap_array[0], where cs_etm__pop_heap() breaks:

tools/perf/util/cs-etm.c:cs_etm__pop_heap() {
    ...
		if (etm->has_virtual_ts) {
			if (etm->heap.heap_array[0].ordinal >=3D timestamp)
				break;
		} else {
			/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
			if (timestamp !=3D MAX_TIMESTAMP &&
			    etmq->buffer->time >=3D timestamp)
				break;
		}
    ...
}

Queue 0 is then starved until timestamp passes queue 1's buffer->time or
MAX_TIMESTAMP is flushed at EOF.  Intervening PERF_RECORD_MMAP, COMM, or
EXIT events update thread and memory-map state before queue 0 decodes, so
instruction fetches and samples use wrong mappings or process names.

The same stall can happen across AUX buffer transitions, since removing
cs_etm_decoder__reset_timestamp() leaves a queue switching to a later
buffer with its previous buffer's stale cs_timestamp ahead of active
earlier queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D20
