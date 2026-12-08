Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690656;
	b=kyyjd4ADifS9fPd+opkg0sH5+w/eXElXrTc0JcREySwyK+VhKNgw9LRauwsC89udz09S
	 B+1wiHvdhz8zA27232lhJhGBorEPuAhx2WvjwGjsxjYlHvN/JJllJe0VJ/dxdXH3wO0th
	 4inUOfedVcrl+h3JIQfYRZb54CmCmwUfl5TfYkXbxehg02p8EyBKck8rGcr97Cwdk1r44
	 /8ZWLODVTcI7XCbpAPhRf62+ZK74WAXDZhT25Cku4s1i8VFSubwIJ9H59us8DMgrKuA5Y
	 A5+e/bLTc2tpq+/RxdECThpu2OiAvJsazFr9BjqPZtgzmW84YqNBmvCsgXsxibtHYQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690656;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UpiIRF556K1YBm0XHnG+YB7MGdg0l+NtnH+YDqC4o9A=;
	b=rDcTcTig4D9g9ON7zkJ5ZzTh2Y7v253PcO8I6OUQx8YBJNQ3x/cRMmxzYsUoPcogxlcT
	 MAEs3CgnQSqyGhPylPLuYzonNiHgW3MsUhHXszwg4bo3btRE7okfixykbFoG/j970bLKf
	 kH5kPGyH4H2YnLn21gpjUBl50JEmRPiwfevCbgpll66QLITT8ZRcOc4QqQwWxDePJngT+
	 NfxibwFv5lncYJcQVH0xbH9vRlwQ4R+8vgCcSOp0yde45AI9j/uFND/dzr/Yg6WULZvIt
	 yVUqeacFZqAdrH9Qr9KVLKukgU4UcdEIkyWXtAaRwKAAhKBhtwgbeg6LN2jY/mg0iZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxevlpB1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD25606A338
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 00:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxevlpB1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02CEA1F02809;
	Tue,  8 Dec 2026 00:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690656;
	bh=UpiIRF556K1YBm0XHnG+YB7MGdg0l+NtnH+YDqC4o9A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fxevlpB1JnxSIKDVUaFMDOnCtt1BMLZwwXbm9PnXs0WEEMANQRZ/CMC5Y6FPIiMN6
	 C7mIiGV36UB7QNGXwN4Dy2GhAYkYgJhn9UZvlnwsoL46z3UjXxXOAKsdSX7Q3KnpQ4
	 mK5Cu7bYf1egQqgwkGBaIk1fcMX18ZRXC0Z8SOkXmvOveZ4idvUi/RZWk9j+DNtdex
	 qdTTRzIjJCok7Fm8W37sZLm7IN1/z9z/hulYSskF6AkECHIrZLlvuaQzi4+1+zkX/H
	 ooFSTg1e7uiwQggjOGf+0uEoVn6RGR+aS+Uc4WeUJVGVPoCMy1upG515DgwkpKvTEE
	 cgzPJl+6eCw7w==
Message-ID: <sashiko-outbox-255480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read
 hit/miss metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chun-Tse Shao" <ctshao@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208003233.2129953-1-ctshao@google.com>
References: <20261208003233.2129953-1-ctshao@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:44:15 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> Add L3 (System Level Cache, SLC) read access rate, hit rate, and miss
> rate metrics to NVIDIA Tegra410's uncore-ucf.json using UCF_SLC_ACCESS_RD
> and UCF_SLC_HIT_RD. On Tegra410, the SLC in the Unified Coherence Fabric
> (UCF) serves as the per-socket unified L3 cache.
>=20
> The metrics are placed in MetricGroup "UCF_SLC;l3":
>=20
>   ucf_slc_rd_accesses: L3 (SLC) read accesses per second.
>   ucf_slc_rd_hit_rate: L3 (SLC) read hit rate (%).
>   ucf_slc_rd_miss_rate: L3 (SLC) read miss rate (%).
>=20
> Clamp the denominator of ucf_slc_rd_hit_rate and ucf_slc_rd_miss_rate to
> max(UCF_SLC_ACCESS_RD, UCF_SLC_HIT_RD) so hit rate stays <=3D 100% and mi=
ss
> rate stays >=3D 0% under counter multiplexing or boundary skew, while
> keeping ucf_slc_rd_accesses on the single event UCF_SLC_ACCESS_RD.
>=20
> Signed-off-by: Chun-Tse Shao <ctshao@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208003233.2129=
953-1-ctshao@google.com?part=3D1
