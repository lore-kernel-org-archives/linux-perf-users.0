Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479424;
	b=0lNVD+KDrNjM4dLD79jQjb01OryxC81VFedIFVbd1q1HWURyI3s0ZrybF9p+9MqU1MLd
	 zvl297xGeTmq7O2AGhP4f/A8svAj3xGgJZKc4nfdcuas83k9L/skF+Db2MW9swg7S+BIR
	 3eHygV2ZBu2hskKxkpS1D24hydhRBtymIgm/bjtxM54ZAB1Ur1yRbVbUHcuI41rUbXA41
	 1DSmvbKW4ZSJCpMG+fFKUCKkfG3r4llUe2bQNMRXQ0syb3SMmKjAFymhRTYexnlqAO8ui
	 bTZEt8FCxWzGCnC+ZkSRRTVbYv8kKkzDCh96tAbHfua841So3CCKhCexj1DxvsoxgGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pu0feXpkqmaM0hqwm4gLcKZWBbZryt2ZPEYftD0lUs8=;
	b=PMnsvQAwMpF4pFRrCArTgFd9Z/o+dhH3OhcILrvHcgkr1bIDLj4r3ggIER5RKCaSWri1
	 gqRSzpauBtGZ/I6yElaqVLyFJxDvgrrHTmWHOW0DLWsvgFB2E1wYGxcSyQ+A5C7flSFbV
	 j36dqP43kiqYOv0ymqF54hQ+tNGYcpV1awWm+RBK9HDrvtBvOJYLg49GgMXVyoj6yA1mO
	 TcWQ4mnkDrQl3JLk2iGR37AxJHRg3ru4X6aczQc1HszQBD9WdNIlHQIfXOI37FNIcckqi
	 ajAXNkM/+BU3bRm3Yskoo82A97OWfsInhDne5XL1vmAAuUWvIT7AiZJkLTzb+UF+AKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUuZVy4m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB28606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 03:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUuZVy4m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F009E1F00936;
	Thu, 17 Dec 2026 03:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797479424;
	bh=Pu0feXpkqmaM0hqwm4gLcKZWBbZryt2ZPEYftD0lUs8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iUuZVy4mcBS+BjcToFA3IM7VDB2AKyFLWlAYiqxkCsSjeCiKaM3QLZB1TIqd9AgYB
	 ihMmeCVyZNhPuNj+8e6q6seM98yz3H+7J9SO9oz/5tmRW7k8Bo6DDZYeuFG134J9u3
	 Vj9QKtHbioU3fq27RLPj4PTrGJmmeEncic0Cjb0Rhu0K0mn5NrrJFUSIJqQLGu6fbA
	 UI4/Hs/tHtFaIz4XWmOWSed1za0w2UTTrqCUHmfQ+ijI3xpswOC6MiRp35nYjb5OWH
	 gV2PoxZlwjKn7EmGffDU1ehN7jKpF4SBSrYky/MGG25enK66RKpO+9T8uTfA/Zsq14
	 +KecPYR07QSGA==
Message-ID: <sashiko-outbox-274425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] perf/core: Clamp wakeup watermark as unsigned
 long
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Lin" <tsehanlin@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217033839.4044509-2-tsehanlin@google.com>
References: <20261217033839.4044509-1-tsehanlin@google.com>
 <20261217033839.4044509-2-tsehanlin@google.com>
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
Date: Thu, 17 Dec 2026 03:50:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/core: ring_buffer_init() omits LONG_MAX / 2 cap on default
  watermark
--

commit f64c3d72a9bccfaef7c28b70e6b10ab37733d232
Author: Hans Lin <tsehanlin@google.com>

perf/core: Clamp wakeup watermark as unsigned long

This commit changes the watermark parameter of rb_alloc() and
ring_buffer_init() (and max_size in ring_buffer_init()) to unsigned long,
and caps rb->watermark at LONG_MAX / 2.

> diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
> index 95f4fbdfd2764..cfb0ab9fe8b52 100644
> --- a/kernel/events/ring_buffer.c
> +++ b/kernel/events/ring_buffer.c
> @@ -311,12 +311,12 @@ void perf_output_end(struct perf_output_handle *han=
dle)
>  }
> =20
>  static void
> -ring_buffer_init(struct perf_buffer *rb, long watermark, int flags)
> +ring_buffer_init(struct perf_buffer *rb, unsigned long watermark, int fl=
ags)
>  {
> -	long max_size =3D perf_data_size(rb);
> +	unsigned long max_size =3D perf_data_size(rb);
> =20
>  	if (watermark)
> -		rb->watermark =3D min(max_size, watermark);
> +		rb->watermark =3D min3(max_size, watermark, LONG_MAX / 2);
> =20
>  	if (!rb->watermark)
>  		rb->watermark =3D max_size / 2;

[Severity: Low]
Does the default watermark path bypass the new LONG_MAX / 2 cap?

When event->attr.watermark or event->attr.wakeup_watermark is 0,
perf_mmap_rb() passes watermark =3D 0, so ring_buffer_init() skips min3()
and sets rb->watermark =3D max_size / 2 directly.

Because max_size is unsigned long, max_size / 2 can exceed LONG_MAX / 2
whenever max_size exceeds LONG_MAX, leaving the default watermark larger
than an explicitly clamped one (0x40000000 vs 0x3fffffff on a 2 GiB
32-bit buffer).

Computing the default first (if (!watermark) watermark =3D max_size / 2;)
before applying min3(max_size, watermark, LONG_MAX / 2) would enforce the
bound on both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217033839.4044=
509-1-tsehanlin@google.com?part=3D1
