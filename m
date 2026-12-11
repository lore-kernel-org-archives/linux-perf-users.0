Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962556;
	b=JkSK6HoVo/Bpj563lOdGVSOm8CZU6aEmyxojEGo89172qzRq41XYUd6M4EJtlTXwCjdt
	 qVm7FBKqdruAaw3U9wIV+eY5S9N3ae9z9KYvodNCFiijpv6BwCIWagtVK41deH5K5gpXb
	 jnGkngH/SRVwOiRz2tmUruD9T5Z3Txmn8Z+Z48c3rGu/g3bcVFrnofbdu7pdTaPQ7rw4y
	 OBjTQUZtftnWi4oCyihLLb0T2oV1y+pBqhFpwWIBiRA6gPboT52f5PoG76gFIRhrWIBjT
	 xoIRgMOfxfMTNm4b+Nb9ajKIykIvzdoH7TGoFupSPIUS7A7zlOJGYgVtve96d+EEuPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H2PJIAWGh6AFLJC7kMHlnyua9250fElfjBebQrO/pNI=;
	b=TTnnU2FQasB9GfmZ1MiWsoKo3ilRGJ2kepe8bicPuKqRiS+SKiH6Qs0bugG8VOUYX1QN
	 FmDHH/3mgOPDHBlfLgUaj5mAWCcLgiK39b/N8oGOEY/jTJc6LWC9FPLlqKPKPn4715ud1
	 +kleHq8+PiDO1LuSNLXAJSt25ofkoXFgD9HhCcg5hBK4gBcZOOnC5hFm/SLj0Zww42jTQ
	 3WNt9ckSXDEXI5NB3FdhE/6sDz/UiC91HFh5N5Q72/MSmKKpIoNHYFOGJlzaC3dUpgh1Y
	 Wy1hbX5RKIo4+YlubVOdh4cgVwW7DnbNrZ6Bv/wamkVfSH2QvD1YEOdDkbfEm/aopSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHkE2puf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCCF606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 04:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHkE2puf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424311F0093B;
	Fri, 11 Dec 2026 04:15:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962556;
	bh=H2PJIAWGh6AFLJC7kMHlnyua9250fElfjBebQrO/pNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WHkE2pufttVQKNnM5qvBCNV1LsRQ4PiMsibxe5oV8JTf9g9izcFds/Jq+qXRCIx/d
	 yLptnX+G1EPyWcmAiRY9SHnKfifTfq7DU5ChkBDIAGrS46E7jMhM8cc3kyP9hr0W2E
	 4MlE0GHENOzGs5f+U+teReqpSvPyenDCv64v60JF2YuRRZ2ZnWMSwetRzqalImnBod
	 QGpkZCSsa3wMmIDXJ3xfkeJ2n2bL7dasUhU+Ji+R68SO9IrjjUlUQI8pPxc9Wm1HwC
	 o2cjWb0gjuytcIXnfSlW8oIQ9/l+ZKXkljPlAAsDsqlsarBAaTgZ+3bGWmsLIpQCfd
	 X7zBU+SDooSFQ==
Message-ID: <sashiko-outbox-262565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] perf/core: Prevent rb->wakeup from drifting behind
 head
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Lin" <tsehanlin@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211035632.2181390-4-tsehanlin@google.com>
References: <20261211035632.2181390-1-tsehanlin@google.com>
 <20261211035632.2181390-4-tsehanlin@google.com>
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
Date: Fri, 11 Dec 2026 04:15:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf/core: clamping wakeup to head - watermark causes
  spurious wakeup
- [Low] perf/core: clamping rb->watermark to LONG_MAX breaks signed
  wakeup check
--

commit ab719eef31095079f639de166cd5e77b64100696
Author: Hans Lin <tsehanlin@google.com>

perf/core: Prevent rb->wakeup from drifting behind head

This commit clamps the updated rb->wakeup value in __perf_output_begin()
to head - rb->watermark when head - next still exceeds rb->watermark,
preventing rb->wakeup from drifting behind head when records are larger
than rb->watermark.

> diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
> index c89b98fb99099..81752f0c1ff50 100644
> --- a/kernel/events/ring_buffer.c
> +++ b/kernel/events/ring_buffer.c
> @@ -237,9 +237,13 @@ __perf_output_begin(struct perf_output_handle *handl=
e,
>  	 */
> =20
>  	wakeup =3D local_read(&rb->wakeup);
> -	if (unlikely((long)(head - wakeup) > rb->watermark))
> -		local_cmpxchg(&rb->wakeup, wakeup,
> -			      (unsigned long)wakeup + rb->watermark);
> +	if (unlikely((long)(head - wakeup) > rb->watermark)) {

[Severity: Low]
Can this signed comparison break watermark wakeups when rb->watermark is
near or equal to LONG_MAX?

In ring_buffer_init(), commit "perf/core: Clamp wakeup watermark as
unsigned long" clamps rb->watermark to LONG_MAX.  On 32-bit kernels where
a 2 GiB ring buffer is reachable (such as 32-bit User Mode Linux, which
has separate kernel and user address spaces), rb->watermark can reach
LONG_MAX.

A signed long is never greater than LONG_MAX, so wakeup notifications
stop permanently at LONG_MAX, and values within one record size of
LONG_MAX allow head - wakeup to wrap directly to negative values and
suppress wakeups for the next 2 GiB.

Clamping rb->watermark to at most LONG_MAX / 2 in ring_buffer_init()
would avoid both boundaries.

> +		unsigned long next =3D (unsigned long)wakeup + rb->watermark;
> +
> +		if (unlikely((long)(head - next) > rb->watermark))
> +			next =3D head - rb->watermark;
> +		local_cmpxchg(&rb->wakeup, wakeup, next);
> +	}

[Severity: Medium]
Does clamping next to head - rb->watermark guarantee a spurious wakeup on
the very next record?

After an oversized record (> 2 * rb->watermark, such as an 8 KiB user
stack sample with a 4 KiB watermark), perf_output_put_handle() wakes
userspace for data up to head while leaving head - rb->wakeup equal to
rb->watermark.

Any following small record then unconditionally pushes
(long)(head - wakeup) above rb->watermark, triggering a back-to-back
perf_output_wakeup() via irq_work_queue().  For records up to
3 * rb->watermark, this does not eliminate the spurious wakeup.

Setting next =3D head in this branch instead preserves normal overshoot
accounting for records up to rb->watermark while avoiding the immediate
second wakeup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035632.2181=
390-1-tsehanlin@google.com?part=3D3
