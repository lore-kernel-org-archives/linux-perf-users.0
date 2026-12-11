Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962106;
	b=c8Iu7o7oSuPjFrE2SnF5vWHhXDTWYXRiqSSC8f61ecpYr1mnZniew5FgY/N2gz+MAFA+
	 FxxJ6Jy307mI1nE0AeZ3zeKFvZMe2StAveNCTqlJ8xoQHBU8aAxtSvIHXc3hFAhaxJHRl
	 qo6+krSDGdPYUxGXp+drCnnfDqSzLNygYdxUHHAqgZzxyPtcaDm3om5zGG48BS+60Tz/9
	 Uuxb+OuFYbDIuEGoKMCT2m7okp6Zupeqr5dePJh8knFhZKbv2o893D8H5WNvaCS3YbxLa
	 85NapvGEwyUy0yHhQqCLmcVzgoWZMtXY7is9lRAseBfnWrel9I7Uadj9xl4smFB9ovQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962106;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AaMtqdWgu0I/3OIIaGPTJLwuHr9rHLUI/8g1WCEw3mg=;
	b=xZlDRtroxkASaI3A07rU+u0aL+/FpqEnyRsJrgYJifEoHIlPpcp/Iv6yZBMI+rUzfpCC
	 uxmck4nGJztoKqsAXtdnLD4FM5PccO4t9fu92vBXnFtQCYiTryFql+hX3PmcGgHHBjnae
	 6qbrBE0B2eZh9fzaHNe2avwvQ5y7pYDQGqI0g6HIOmvbXsaLFE0VM+sPSMJEPej4ehXWV
	 36566LcPnqSONeB9eIGoNvbDK3c3Cb7jpku2JBJ0QYuNpCYJM4pKhZr+Ao7t7S9eWEIaF
	 sRQdtmi0dPMcze0hbopoa9t3tPi+0iYTCTu2M3+7pokntq1vHygoqIARV+ZrpJi5SEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frbR5U2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B518606A327
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 04:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=frbR5U2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 554091F0092B;
	Fri, 11 Dec 2026 04:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962106;
	bh=AaMtqdWgu0I/3OIIaGPTJLwuHr9rHLUI/8g1WCEw3mg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=frbR5U2mZKhqlL0Ci2K8/ML6WGJ4p5pOBy4pCzORSdu2Oc2V44wQyJ2y7htRnu2yC
	 I2qdiNB173T5M6yiOizvaqR6U09GP/mc5mrTspaiZEgHC9YwvvF9NhtFcrDWyWgK91
	 beNfqFJ5kHG06CxMSvyuiZJRzuRqLe4O22+7ezXx4w3qPi87LiwkH6heg32BJ3T7nh
	 OtwaOakRcmmUV03CutfyI7bFSf34zze+4AjaIKWPhQOkAT6gHNtZ4k1CHgVZC7pZOs
	 DS1R7nyXYcIIYWm7GrsmL3k5+GzmUV7urNUA+Wqu/i4lGXk/4Z7adEEx2vzw8Bk00i
	 JkZH9ByBaVAGQ==
Message-ID: <sashiko-outbox-262550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Lin" <tsehanlin@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211035632.2181390-2-tsehanlin@google.com>
References: <20261211035632.2181390-1-tsehanlin@google.com>
 <20261211035632.2181390-2-tsehanlin@google.com>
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
Date: Fri, 11 Dec 2026 04:08:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/core: Fixes trailer cites refactoring commit instead of
  2667de81f325
--

commit 8fd6436078f003e5a0ffd6cc428c17fdcf4a21ae
Author: Hans Lin <tsehanlin@google.com>

> perf/core: Clamp wakeup watermark as unsigned long
>
> In perf_mmap_rb(), event->attr.wakeup_watermark (__u32) is passed
> unvalidated to rb_alloc(), which currently accepts a signed long
> watermark and forwards it to ring_buffer_init().
>
> On 32-bit kernels, any wakeup_watermark >=3D 0x80000000 converts to a
> negative long. ring_buffer_init() then computes min(max_size, watermark)
> as a signed comparison, storing a negative value in rb->watermark
> instead of clamping it to max_size.
>
> Change the watermark parameter of rb_alloc() and ring_buffer_init() (and
> max_size in ring_buffer_init()) to unsigned long, and clamp rb->watermark
> to LONG_MAX as well. This keeps the clamping unsigned and ensures
> rb->watermark is always non-negative (<=3D min(max_size, LONG_MAX)) on
> both 32-bit and 64-bit kernels.
>
> Analysis and this changelog were prepared with assistance from an AI
> coding assistant (Google Gemini).
>
> Fixes: d57e34fdd60b ("perf: Simplify the ring-buffer logic: make perf_buf=
fer_alloc() do everything needed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hans Lin <tsehanlin@google.com>

[Severity: Low]
Should the Fixes: tag point to 2667de81f325 ("perf_counter: Allow for a
wakeup watermark") instead?

d57e34fdd60b ("perf: Simplify the ring-buffer logic: make perf_buffer_alloc=
()
do everything needed") only refactored perf_buffer_init() into
perf_buffer_alloc(); the signed long min_t() clamping of wakeup_watermark w=
as
introduced in 2667de81f325 ("perf_counter: Allow for a wakeup watermark").

  Fixes: 2667de81f325 ("perf_counter: Allow for a wakeup watermark")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035632.2181=
390-1-tsehanlin@google.com?part=3D1
