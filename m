Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796236184;
	b=JFPtnBpuZCSf6er20sX5bbf+2CxnwnE1XkrNkrffx696fu9Z/JMgAuQeQmL9mhkCFwCH
	 jF2iXNi/yoyQCRhvNkqqe3Wpg+dNMs8FnnACWgE/iMMd5VehJGm9Y4cyHTstpfRgJ2J2t
	 zrH6hqOWFhDksI1jo4CJfFzCsYE2iHSiWR98/4tZFdUSgPHbd1qYpIv1sPsJzdNT2TJp3
	 9ymD+ZQ4Pm5CI4RFnAoLVIPS2RYr5IQ0kPxxYticMR93/X39fR65eohf83Drz2XrE64zY
	 19PVC3KCnzKE/4ZkWPahSIxmQDzbVw6Z9K4sgncGRpphZVtBnle010nX5OaWaP1ONjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EqSNJCh1FP3NNaXX4rAzSFmZnQ0T3i+o6GVgHplNkm0=;
	b=tQFih8tNBnhnDf8SugrdB+VBrtMvYTediM6JeSbVRfhuK8g2OP7RlNQM48mAMsNe8x3y
	 s9tHqnoO8YvVTr1bw3RdVKmw4eliCEbFkb6+gh3lfq8uQsWoJsLOQo2bmaxR4dFPSOmrm
	 5lD2FIhqX/WRlxtjqqXxLUw5v681wA2hkH6RC74OQMp0GlxNuL+P6PubLKcqqNiNKwr+P
	 3kQYqANP+eIj/S+XkG+8fOZ9KKYDfO/qPdwkiD3jmgO4gEPDHDwNBJv9PabxkpMoGzBCR
	 iB/jEEq5vHsA8zMjAVjxPOk3n040aGMQigzrVFIOFrvMyBSgiqc8Vmb2e48B4iGZvPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSa4XeGt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20177606A698
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 18:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSa4XeGt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83261F000C1;
	Wed,  2 Dec 2026 18:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796236183;
	bh=EqSNJCh1FP3NNaXX4rAzSFmZnQ0T3i+o6GVgHplNkm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MSa4XeGtc7bfRjlrY/i5TPTwFvW/L9pXAcFf7Hx5vlQblBFA3+xG2ddBIHmQD5vHH
	 MDga7YE7GzL0hSHtIpbDzRstFqwhBYNhI0r5bgjTrIC9C9atrR29lD8/StJ9FVkBMz
	 xoqFRwGXIyKWZbIZJRu7C5QTmGfWljYPumSfugF82j3f+ZequUCMGdReCm49QavSP6
	 9/Ymr0z7Z2FVQqjwaC01CiD5cENbJVUtXs5AZVgvgoyZio2l8GdCfiTu1KFUwXQozQ
	 lRBHQVPSxdSH5Y9QT467UClTSFoqxf4hhpDuVlYhkF8TdTXZ1tFvdqhvZtmOkr6D1z
	 LQE4nFosNOYIA==
Message-ID: <sashiko-outbox-246433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: mark the lockless accesses to event->state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202181303.4161440-1-zhangjiayi1014@gmail.com>
References: <20261202181303.4161440-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 18:29:43 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/core: incomplete marking of lockless accesses to
  event->state
--

commit 7ea3a71bbe57ca5b794d6e4edb2f4bb6a7568125
Author: Jiayi Zhang <zhangjiayi1014@gmail.com>

perf/core: mark the lockless accesses to event->state

This commit wraps reads of event->state in perf_poll(), is_event_hup(), and
perf_event_release_kernel() with READ_ONCE(), and wraps stores to
event->state in _perf_event_enable() and perf_event_release_kernel() with
WRITE_ONCE() to address KCSAN data-race reports.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 602b56b884e71..0e5826ba40601 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
[ ... ]
> @@ -5991,10 +5991,10 @@ int perf_event_release_kernel(struct perf_event *=
event)
>  	 * Thus this guarantees that we will in fact observe and kill _ALL_
>  	 * child events.
>  	 */
> -	if (event->state > PERF_EVENT_STATE_REVOKED) {
> +	if (READ_ONCE(event->state) > PERF_EVENT_STATE_REVOKED) {
>  		perf_remove_from_context(event, DETACH_GROUP|DETACH_DEAD);
>  	} else {
> -		event->state =3D PERF_EVENT_STATE_DEAD;
> +		WRITE_ONCE(event->state, PERF_EVENT_STATE_DEAD);
>  	}
> =20
>  	perf_event_ctx_unlock(event, ctx);

[Severity: Low]
Should the remaining reads and writes of event->state outside ctx->lock
also be marked with READ_ONCE() and WRITE_ONCE()?

This store of PERF_EVENT_STATE_DEAD under ctx->mutex pairs with
is_orphaned_event(), which is called from inherit_event() under
parent_event->child_mutex without parent_event->ctx->lock, yet
is_orphaned_event() still uses a plain load:

kernel/events/core.c:is_orphaned_event() {
	return event->state =3D=3D PERF_EVENT_STATE_DEAD;
}

Similarly, da916e96e2de ("perf: Make perf_pmu_unregister() useable") added
several other event->state <=3D PERF_EVENT_STATE_REVOKED checks outside
ctx->lock (in _perf_ioctl(), perf_mmap(), perf_fasync(),
__perf_event_set_bpf_prog(), perf_event_set_output(), and inherit_event())
that remain unmarked plain loads and can hit the same KCSAN data-race
reports against event_sched_in() and event_sched_out().  Other unmarked
accesses outside ctx->lock also remain in __perf_read(),
__do_sys_perf_event_open(), and live-event state resets in
perf_event__state_init() (via move_group) and __perf_pmu_install_event().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202181303.4161=
440-1-zhangjiayi1014@gmail.com?part=3D1
