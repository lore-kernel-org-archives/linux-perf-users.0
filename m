Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870345;
	b=WofXsns04pa3V/ll6VNcUwF31Yh0IC83NWUBon8yAHnOdHiADyTyrDGKxiKhX+GjEGoO
	 gS1puQm9L3VZYvvOUqSZEURA62sgYVr5lO5+NBhfJb7xwOf1T34dfDqupKNg63pOW60qh
	 obBhrjCrQrCcbygSEjJEHV8PVmzUZYlMe2jhKPMa19qILu+EhCowZI9kyB5AqLAbC19PH
	 w5Z9lwWvnykQuWh4LtW7kIweBv0wgghhV1sA+iBDJUFHdtGrdfxtB+G7Ilk7xPwCHaqi8
	 HP7vOLghM8N1jFvj799ylj4KldIW6VVcFKHZDjcb0zr0QjIV/UKX977tkOaVmXyL5Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wB00UbDSy090Qcv8JIo3YqJUmYNhwt7mnUS2tdQVV5A=;
	b=4TP3Rimdxt5vFtxMURSVdTdMifPiniP4aLCRgqR9ksRp+mYPkvu7CRH7i5ByDJdMUSfd
	 +Rfj2q46+jpxXtncpnF8RXTroAHEIIxA9oXka0ew37utIGQG56sP/f189A8WofqSRwg5y
	 G4IIdV2vYz4DY5dSmbBsw07fbpOSrbCgnsJdhXg8g6h4P839G8oHm2et0SBlfNtmvOeUB
	 RFwQsWv6APk+3lIHbMkZAnxFaSAbgRTuQ9jM2cSKYxoMti9l+W+jjWJaV8FUwehbIrZSg
	 JQPLF83AYv3ogU2/pHIjmfjNTAEv7lfqyWecU/3YaUskOScEUQlospgnKRlCEb5repA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBSweaVS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C94606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 16:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBSweaVS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DE5D1F000DB;
	Mon, 21 Dec 2026 16:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797870345;
	bh=wB00UbDSy090Qcv8JIo3YqJUmYNhwt7mnUS2tdQVV5A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dBSweaVS2+FEALMgw8WgI+7MAp42wu2+iE5AQu7NDJi3+T85klN/kzhI2UlsSNJdR
	 fMcwddP2kGp2Tv98L/tuJaWx0M1Xx1RAfMZbmlhwv6+aZOsh9NAAhyoUp5xYJPdD+3
	 SHCQD1j0j7EV8HNfuippuI67UVq5soFNr6QCTUQMS2Ze7q9ZAFxzyQGQgKvgKKKvFa
	 jWSM4glI7MHo53iIyT0k4Lta/BQuuvTWpz0d/z+n78oKdXQPrbpU86lVutZ61Oc0sB
	 dYwQKIYxe/OxF69IDBVCW4bSkYlOTDW1pvaZt+LvcZHRvkhfqvS0BezTJBUNjBMFx5
	 74FTYgb6RTRuA==
Message-ID: <sashiko-outbox-281935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/arm_cspmu: nvidia: Preserve legacy PMU matching
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261221161658.4036085-1-jiangtianfeng@linux.alibaba.com>
References: <20261221161658.4036085-1-jiangtianfeng@linux.alibaba.com>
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
Date: Mon, 21 Dec 2026 16:25:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/arm_cspmu: redundant 3-pass lookup in nv_cspmu_match_get()
--

commit 18b70fec0104874da374b1c8d17fc244617029f8
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

perf/arm_cspmu: nvidia: Preserve legacy PMU matching

This commit restores product-only matching for legacy NVIDIA PMUs, adds an
exact match entry for an observed SCF variant/revision, and replaces the
single-pass lookup in nv_cspmu_init_ops() with nv_cspmu_match_get().

> diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c b/drivers/perf/arm_csp=
mu/nvidia_cspmu.c
> index 1e9e52cbec097..89c8a11fbb510 100644
> --- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
> +++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c

[ ... ]

> @@ -1014,26 +1033,57 @@ static char *nv_cspmu_format_name(const struct ar=
m_cspmu *cspmu,
>  			impl->name =3D default_op; \
>  	} while (false)
> =20
> +static bool nv_cspmu_product_has_exact_entry(u32 pmiidr)
> +{
> +	const struct nv_cspmu_match *match;
> +
> +	for (match =3D nv_cspmu_match; match->prodid; match++) {
> +		if (match->prodid_mask =3D=3D NV_PRODID_MASK &&
> +		    FIELD_GET(PMIIDR_PRODUCTID, match->prodid) =3D=3D
> +		    FIELD_GET(PMIIDR_PRODUCTID, pmiidr))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
> +static const struct nv_cspmu_match *nv_cspmu_match_get(u32 pmiidr)
> +{
> +	const struct nv_cspmu_match *match;
> +
> +	for (match =3D nv_cspmu_match; match->prodid; match++) {
> +		if (match->prodid_mask =3D=3D NV_PRODID_MASK &&
> +		    (match->prodid & NV_PRODID_MASK) =3D=3D
> +		    (pmiidr & NV_PRODID_MASK))
> +			return match;
> +	}
> +
> +	/* Products with exact entries use generic for unknown versions. */
> +	if (nv_cspmu_product_has_exact_entry(pmiidr))
> +		return match;
> +
> +	for (match =3D nv_cspmu_match; match->prodid; match++) {
> +		if (match->prodid_mask =3D=3D NV_PRODID_LEGACY_MASK &&
> +		    (match->prodid & NV_PRODID_LEGACY_MASK) =3D=3D
> +		    (pmiidr & NV_PRODID_LEGACY_MASK))
> +			return match;
> +	}
> +
> +	/* The terminating entry is the generic implementation. */
> +	return match;
> +}
> +
>  static int nv_cspmu_init_ops(struct arm_cspmu *cspmu)
>  {
>  	struct nv_cspmu_ctx *ctx;
>  	struct device *dev =3D cspmu->dev;
>  	struct arm_cspmu_impl_ops *impl_ops =3D &cspmu->impl.ops;
> -	const struct nv_cspmu_match *match =3D nv_cspmu_match;
> +	const struct nv_cspmu_match *match =3D nv_cspmu_match_get(cspmu->impl.p=
miidr);
> =20
>  	ctx =3D devm_kzalloc_obj(dev, struct nv_cspmu_ctx);
>  	if (!ctx)
>  		return -ENOMEM;
> =20
> -	/* Find matching PMU. */
> -	for (; match->prodid; match++) {
> -		const u32 prodid_mask =3D match->prodid_mask;
> -
> -		if ((match->prodid & prodid_mask) =3D=3D
> -		    (cspmu->impl.pmiidr & prodid_mask))
> -			break;
> -	}

[Severity: Low]
Are nv_cspmu_match_get() and nv_cspmu_product_has_exact_entry() needed here?

In nv_cspmu_match[], the product IDs using NV_PRODID_MASK (0x103, 0x2CF,
0x107) and NV_PRODID_LEGACY_MASK (0x104, 0x105, 0x106) are disjoint, so the
original single-pass loop in nv_cspmu_init_ops() produces the same result f=
or
every pmiidr value.

Hardcoding checks against NV_PRODID_MASK and NV_PRODID_LEGACY_MASK also
defeats the per-entry prodid_mask field: any future entry with another mask,
such as PMIIDR_PRODUCTID | PMIIDR_VARIANT, would be silently skipped and fa=
ll
back to the generic entry.

If an exact NV_PRODID_MASK entry is later added for a product that still has
an NV_PRODID_LEGACY_MASK entry, nv_cspmu_product_has_exact_entry() returns
true and short-circuits to the generic entry, leaving the legacy entry
unreachable.

Keeping the original single-pass masked loop (like arm_cspmu_impl_match_get=
()
in drivers/perf/arm_cspmu/arm_cspmu.c) avoids both issues with less code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221161658.4036=
085-1-jiangtianfeng@linux.alibaba.com?part=3D1
