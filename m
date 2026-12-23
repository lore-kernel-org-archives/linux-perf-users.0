Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034677;
	b=1ebbUBrcFFlaGprJt9qZ8c5DAGMvvkBwofBouY6fOjAcWD2yjPWYbefTBj68JQvTJRtu
	 1tV5Or4hLe3yAXVBYeoRriRsBaA8Vq0c/2lzgJJBRlzhg4lDJppxH6oYT6WUpQvwUQG6B
	 gzRZvV+VAjvV1wfTeyIq+vwb+nLPUySZRnBCEfLQt/iUyuGr49RxuquLcezmZ/KoWdz57
	 Z7IiDev2BJzGjT5goEWOjPC+CM5Owc4Cm4XH4+8rgC+OzYNNWl59h8wc88XcBQujjIMO+
	 DktMLoo9cI+uTQBMox4NikYdBOC0y/IKZOLCrGAswY9Mjn3lsDDasJWiGcSoe4p/hnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fVc0vM9aFaVgs+r/kbud92G7TRwFr7U901XDN2hVIhI=;
	b=Ce7BdMEgSsVnzneNbMHJ5RgMVFB1vtowwv86TuP2rqePOOGWOrUXLdeIs8bpj9y5WEBh
	 K1U0zLO/AJ98fcKWEce6bzkUVpvKLJ12Z7KE+vBqQa9JIGp5TGS7b3tnG7uiHb/zCZ72Q
	 pZMDLMycCk1w8NGQfLet7Soos+nGi4zMtmQBJVepP9dlL2BpMdBopJ6RRCh0nul1lImnz
	 GeXH7m3k7tGkYOvE1mShtlWB86P+y1YyQY72SZpPdpnE7pp1odRAQiWIhqLZaw+cX+2e3
	 jTMhE8IDZcUH8N3BxGDw/62xzAa0Gc0IlMU5XdVw78d67n2k5GiSpFx7sgRkQlC7j5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0yCDlcC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525A6606A31A
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 14:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0yCDlcC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B9121F000D9;
	Wed, 23 Dec 2026 14:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034677;
	bh=fVc0vM9aFaVgs+r/kbud92G7TRwFr7U901XDN2hVIhI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o0yCDlcCJES98O08acDLarZFpYXeF5WtdDrrLi/2aQ2x/mYFRmYJ5oZAixKGWU5au
	 0cY7ieOmZ6Vwt3qdWNFyZ4VkUhrsdQPIbZIKH1XX2eYaJZ9UiMOzSFyujsL7T+FS34
	 44EUBL6qkbdfDocGeAGeKJzrNfVR8dhqdkHz+DZC7Afz6XplnAQmKaMCBZxA3/nXKI
	 s1IlvHSaGE6Ni9yBoJ0lznQAnMxT3mUZ6pBESule4i3/Rwqq1zfL2fz1+IFhEse3U6
	 HboI348l3kItYu08iwXKz0TMquEW9YvkucFf2IgJgfoFbmkrZHcPmrQWtPML/Fj+9K
	 PRtNsanJhr4Vw==
Message-ID: <sashiko-outbox-286272@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf: nvidia: Fix sparse and unavailable C2C GPU
 filters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261223135204.3238104-1-jiangtianfeng@linux.alibaba.com>
References: <20261223115752.2334645-1-jiangtianfeng@linux.alibaba.com>
 <20261223135204.3238104-1-jiangtianfeng@linux.alibaba.com>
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
Date: Wed, 23 Dec 2026 14:04:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: nvidia: get_filter_mask() checks (u32)config1 instead of
  gpu_mask
--

commit 484fd7fbac1967846c994761d9266e6a6432ef54
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

perf: nvidia: Fix sparse and unavailable C2C GPU filters

This commit builds filter_default from the enabled GPU peer slots,
iterates over C2C_NR_PEER_MAX when reading counters, and avoids falling
back to filter_default on GPU PMUs when a nonzero request has no enabled
peers.

> diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t41=
0_c2c_pmu.c
> index 8130dac67154a..5174b98156a25 100644
> --- a/drivers/perf/nvidia_t410_c2c_pmu.c
> +++ b/drivers/perf/nvidia_t410_c2c_pmu.c
> @@ -169,11 +169,13 @@ static inline u32 get_event_type(struct perf_event =
*event)
> =20
>  static inline u32 get_filter_mask(struct perf_event *event)
>  {
> -	u32 filter;
> +	u32 filter, request;
>  	struct nv_c2c_pmu *c2c_pmu =3D to_c2c_pmu(event->pmu);
> =20
> -	filter =3D ((u32)event->attr.config1) & c2c_pmu->filter_default;
> -	if (filter =3D=3D 0)
> +	request =3D (u32)event->attr.config1;
> +	filter =3D request & c2c_pmu->filter_default;
> +	if (filter =3D=3D 0 &&
> +	    (request =3D=3D 0 || c2c_pmu->peer_type !=3D C2C_PEER_TYPE_GPU))
>  		filter =3D c2c_pmu->filter_default;
> =20
>  	return filter;

[Severity: Low]
Should request extract only the gpu_mask field instead of casting
event->attr.config1 to u32?

nv_c2c_pmu_gpu_formats defines gpu_mask as config1:0-1 and
nv_c2c_pmu_event_init() does not validate config1.  Checking the low 32
bits makes unexposed bits 2-31 suppress filter_default and return 0,
while unexposed bits 32-63 still fall back to filter_default.

Any future format attribute placed in config1:2-31 would also cause
events that leave gpu_mask unset to silently return 0.  Masking request
to GENMASK(C2C_NR_PEER_MAX - 1, 0), or rejecting reserved config1 bits in
nv_c2c_pmu_event_init(), would match the declared format.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223135204.3238=
104-1-jiangtianfeng@linux.alibaba.com?part=3D1
