Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223978;
	b=l+CyjSf3I9e3pVQc6PJEhs8lVXxIygFcVEc6249Q+pMaTgB8dPGYchp/SxBsplqIox75
	 DXi9gLh1JgprSzSV9QzZCV3ZpFwdMVzPyfTQLFOeCXH8ch21xj9R+t9gO7WpSluw/WanE
	 Yh3KAVITM8a4hL+jWTcZ+0bMBAOTekBB9JrXrBjtpXpPSSu0yQl7z7LnFyVNUAzvlVhVG
	 LGUT365PEpW9zhGNLBWsxJTY5RbQNHta60icOre6tLtzlOiaPg47KnGbFQlU3/J1585mk
	 +oyw6ouLTGNMSMdAJhqm4HolZ9YSjgVLnlQv3VOObGtxsZyyExHtWYjiaQgEBIB6ceA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rLhB6lqqkh+icTSGdoyKiv4MEkkpayNQjTICc+zECnM=;
	b=UP6t/twbFNfCuIDdlqbv724gw1/X/UvDHfxC1GixaDLx+SxBhevhvmMTLuZefXD6lLPO
	 KpWqLABICEUOU2s2T1V2zry9WGBlsoJ6rku4fmqhihQ+syxr+1HvdDo6qffvW/nzgAqWb
	 /MkqsSpzVuIvDeVz0B5p8qcYCVx10p7dkvty38IlR6HjsHhH1hpQRF8Az7eJvEBkhblJl
	 nYXLqYwHQCG315ssrUOBt8AVhW2a5bZmtUZ9hUc0ZOIdA09Ly0VrYMXjliuD3Z7j9IzAs
	 WkvsoCcM/qqTbtO5S1WfL62b7WcZAJCM+TXzvuQilxfH19vsYp4098iJmTgmVqL8Nuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kr7+l3NM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD859606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 04:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kr7+l3NM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AEDF1F00936;
	Mon, 14 Dec 2026 04:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797223978;
	bh=rLhB6lqqkh+icTSGdoyKiv4MEkkpayNQjTICc+zECnM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kr7+l3NMvkfkmxYXFeCIne5LV7Fqemun5SUUzYYgApOwgU6opon2BcA8oG5C5ihoz
	 RG0wVJyFMTd01IyNP0mrfF6hb+bfrSc7AiJzr3PF+yBtd/bikbumVZq4f+NOx9w5R3
	 3JUnegiShixXsuZv5bzmo04J31qSHIs2yJD2wfO3M0D3pY6X3mC0MQu3TqVOgrDLOq
	 /tn2eq+UNpGYCQOgQgQ1PrGbyxX0ReJ1GedABWG6jOCF+Byzas/FBSmOGsVL76k/5R
	 tyTchE1VgdakONPLReoOiJ3UMLygieUCpl919zI43qkjtxrXEZdhQvy7JUtWC5G6Jq
	 YtPHpSehS+UeA==
Message-ID: <sashiko-outbox-267809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] perf/core: Don't loop forever on a bad pmd in
 perf_get_pgtable_size()
Reply-To: sashiko-reviews@lists.linux.dev
To: "JunYoung Lee" <ljyoung04@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214043722.109440-3-ljyoung04@gmail.com>
References: <20261214043722.109440-1-ljyoung04@gmail.com>
 <20261214043722.109440-3-ljyoung04@gmail.com>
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
Date: Mon, 14 Dec 2026 04:52:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf/core: perf_get_pgtable_size() retains dead retry loop on
  local pmd
--

commit 7e5face12fcbffe849df5a079a6a1c39722f8835
Author: JunYoung Lee <ljyoung04@gmail.com>

perf/core: Don't loop forever on a bad pmd in perf_get_pgtable_size()

This commit adds a pmd_bad() check in perf_get_pgtable_size() to return 0
before calling pte_offset_map(&pmd, addr), avoiding an infinite retry loop
on bad pmd entries such as x86-64 espfix entries.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index b8f6f81e7397e..2ba548dc31709 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -8709,6 +8709,14 @@ static u64 perf_get_pgtable_size(struct mm_struct =
*mm, unsigned long addr)
>  	if (pmd_leaf(pmd))
>  		return pmd_leaf_size(pmd);
> =20
> +	/*
> +	 * pte_offset_map() fails on a bad pmd and only clears our local
> +	 * copy, so retrying would read the same entry again and loop
> +	 * forever with interrupts disabled.
> +	 */
> +	if (pmd_bad(pmd))
> +		return 0;
> +
>  	ptep =3D pte_offset_map(&pmd, addr);
>  	if (!ptep)
>  		goto again;

[Severity: Low]
Should this also replace the "goto again;" retry with "return 0;" and drop
the again: label?

perf_get_pgtable_size() passes a local stack copy (&pmd) to
pte_offset_map(), so __pte_offset_map() cannot fail transiently from
concurrent page-table updates.  With pmd_present(), !pmd_leaf(), and
!pmd_bad() already checked, the retry path is dead code today.

If __pte_offset_map() ever gains another NULL-return case, "goto again;"
would re-read the same *pmdp entry and spin forever with interrupts
disabled.  Keeping the pmd_bad() check avoids pmd_clear_bad() logging,
while returning 0 on !ptep matches gup_fast_pte_range() in mm/gup.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214043722.1094=
40-1-ljyoung04@gmail.com?part=3D2
