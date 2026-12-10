Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880317;
	b=xjV6B46N17xs0hpRGRYrw70vu7wvhULPzxR7A+xZZ+1obB85WlFie1050KkwcYy0BTHj
	 /i9PzfnplUDA1NsUirEcXSmPL2GfbANNV483KEIV/mMpGzgBVoWT61N7UffdSPe1rOasj
	 KY+kIr7cxlC+v7wfIh3RJYWrMEkrg3+15Z8mgB83TCGU/l/ddAKwzUTOIgFIVTOndnWQ7
	 XpY7K93xXtDeGqmj1edsmOF78TfGLJv4eV6YeCSo2m0JARzWvXFl6xCRQsEgA6cW4SFxa
	 nyFctwd0vfoIH5siB4+99CPtwacBroY+h52qXcFpKlTYy7XrHEfJdn7hd9T91nVQwDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880317;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gp9UdHC3nHG3Fh4RRfHH40ANH8vRzS6DymITBm3F61Y=;
	b=g5/m0YGp6rQFEZK00y77yvyHJjM/aey2SEdyhXsrzNYTx6aLH+laFBU15N3MdSsTD8M4
	 91NFmBbrR4YUCZrYKlY4rdpo36JMpJyPktGNn/NY+dtC016a+S6GlIB1cJCJSthIyRdTS
	 kFwPbSE3ug1HV1siwFoeqU4UWSRDgZJOATrAuv0Y36Oc5Q5KvvixcuzGc7DIuo3gvyoFb
	 1280qrG4GbAwzSLeKzZ99aZTtx2o7zrWdcwpurt9js6+x4rc+wnxDCgvCsNglpkPvt/VR
	 m3Tje+SstH6jMj6WtrfH+d3DXWsljgmKnrurE/+hkUC8kMR0bGMPvjlX78i5Wnf5UZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6RmRyJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F51606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 05:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6RmRyJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8C8E1F0092B;
	Thu, 10 Dec 2026 05:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796880316;
	bh=gp9UdHC3nHG3Fh4RRfHH40ANH8vRzS6DymITBm3F61Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C6RmRyJX1h5+1legvY5amBYs2QwjFuw4vidz1VtpmrYQ/fS/VJNARaHoq/29Nfc0T
	 72VWgidmioVqx642nVzBGBv5O4YioiuiWqFq7D8TcqT2FucB4B2Bm9ShbmqrfWQx2F
	 /3ODw1ZfyH4YOHiEZBBAfRXubvmO+07uhgfGBZ9OkRp/hYDlnxFuSCYO0/JX9R/q7v
	 1uTWateMkU5tUGbB/HCFq8H1rYujreIeJD9sOO3GlNkKoORprUCzs9yyOf9GpyrlvU
	 +hrbnXpUiQkxR7Z2mvWoERiE9jPhOaR6T/0LSWkstjE3FGXFIUMoTs9sAfUdYPO0KV
	 48Z9PgNy8MKrQ==
Message-ID: <sashiko-outbox-260230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/arm_brbe: fix shift-out-of-bounds in
 brbinf_get_cycles()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sawan H N" <sawan.n@oss.qualcomm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210052104.4141021-1-sawan.n@oss.qualcomm.com>
References: <20261210052104.4141021-1-sawan.n@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 05:25:16 +0000

> brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
> CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
> more is undefined: UBSAN reports it during "perf record -j any", and
> in practice the shift count wraps, so exp =3D=3D 33 yields a tiny cycle
> count instead of a saturated one.
>=20
>     UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
>     shift exponent 62 is too large for 32-bit type 'unsigned int'
>=20
> Since (mant | 0x100) is 9 bits, the result exceeds U16_MAX when
> exp > 8. Return U16_MAX for that case before shifting, which bounds
> the shift to 7 on the remaining path. The min() clamp is then
> redundant and is dropped. Decoding for exp < 9 is unchanged.
>=20
> Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record =
Buffer Extension (BRBE)")
> Cc: stable@vger.kernel.org # 6.17+
> Signed-off-by: Sawan H N <sawan.n@oss.qualcomm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210052104.4141=
021-1-sawan.n@oss.qualcomm.com?part=3D1
