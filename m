Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259189;
	b=mnOPZCUR8MP/Cg140nI5qzpgBKaagHvFX0TRKU6bjFfVG+sX5chsCKVwOsiXBgg38eq2
	 U4kkKUN4KQmt10cuFQVoHLxXbTHItN1NYUDXiroQCKMdAcSt1mNf6KX9sl9Keqloihec4
	 oLPpT7SVO4Nrs1idGeHnxHfgQMTcL0DWAx47W37QZhbBCX6ywEhPaXMBjUY0SE4d6wIKa
	 op2xoF/p01jGLMHmy1YuqXD9R9iV+lJRa51SQ74hPYN0FBC/AEu6NzUQRwLIPvlnKb68K
	 i1zmE3SlXlF2kxhfvkaZqbDFN+vaMs4jPRUjbusvlsRhnVclklyjlQtesxJx6Z13gKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259189;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+9kq+h7b+EwVIl/0isrh7O+f8myVoOfCJfvd1EOZq2I=;
	b=XcWcKVdV0r7yMzAmUj/h9lLFnW5u48Ou6a9oFL0iB3duiDXM/TR1mtvbdd47+LgnJZUc
	 IdSpYbWTv/fQQ3aN+rtu3Sr3ucNluA5cPa6hnW7c07rudQQdPgWierHS1gheGy/DmHOcK
	 Ko7GL03kFD5t96+kNjYiuxGy7D3jcT4Kkm723eG4KHl7JDq26D2+oO6rmoV0ldmlWf3z9
	 VH4SirmiaHozflxNO5MRo6ZItTA3kLJH5FHb3nY6IYABykwnEzPVM83nAOrNlwRfIJKtM
	 Nbf3Xfb9ySYazss5j/kTK9J3DlNcKsTYP9aZm8rAXzy59vkrd+Ko6+GntMT+cxlEwYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkP4XljD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B463606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 14:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkP4XljD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E2B1F01563;
	Mon, 14 Dec 2026 14:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259188;
	bh=+9kq+h7b+EwVIl/0isrh7O+f8myVoOfCJfvd1EOZq2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SkP4XljDmrTBO0tieYE+TJW1Y/hUuNbNPu9d2lTwaR9ZEKsrmC+yaONlazRkvItSW
	 z9i0+I/dSlIVfW0BR+5Sd8gI34On/pa9+p6oKgvkpAceIdkB7kvD3B50dqFdPUsEzo
	 OnM0FWWY5zwDjxmCVaP2DSovBAH/Zbdvp4SfjutrHHSzk3Q7+vhtu/+D9WZ/HWrsrQ
	 8NSLCOXjocbdo+riZbeDgDIohcOEZvyXRPIfsKQeHQE9uxsiUT8PbrpwO2NHa7kqvL
	 P4NWMzhh1mRiAb/bBRp0TSqpRAMZsV/HoQwABFXyGIebr7S997UL1mUtw+OyWujcKy
	 ovQMEtLm3mTtg==
Message-ID: <sashiko-outbox-268729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
Reply-To: sashiko-reviews@lists.linux.dev
To: "Puranjay Mohan" <puranjay@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214143216.238361-1-puranjay@kernel.org>
References: <20261214143216.238361-1-puranjay@kernel.org>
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
Date: Mon, 14 Dec 2026 14:39:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf: arm_brbe: missing Fixes trailer for unconditional
  BRBCR_ELx_FZP
--

commit 22fae95781fbcd39e94237dc767d40b65c60d4ca
Author: Puranjay Mohan <puranjay@kernel.org>

> perf: arm_brbe: Freeze on PMU overflow only when kernel branches are reco=
rded
>
> BRBCR_ELx.FZP is set for every branch stack event, so the branch records
> stop at the counter overflow, while the sampled IP and callchain are
> taken when the interrupt is taken. Branches in between make the newest
> branch record disagree with the callchain leaf.
>
> The freeze keeps the overflow handler's branches out of the records,
> which only matters when EL1/EL2 branches are recorded. With only EL0
> recording enabled, neither the handler's branches nor the exception into
> it and the return from it are recorded, since exception and exception
> return records are only enabled together with kernel branches.
>
> Set FZP only when the merged BRBCR value, which is shared by all events
> on the CPU, enables EL1/EL2 recording. With FZP clear, BRBE is no longer
> already paused when the interrupt handler calls brbe_disable(), but the
> ISB in the PMCR write that follows it still orders the pause before the
> records are read, so only the comment needs updating.
>
> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
> bogus traces with the freeze, and none without it.
>
> Suggested-by: Kunal Pathak <kupathak@meta.com>
> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>

[Severity: Low]
This fixes unconditional BRBCR_ELx_FZP setting in branch_type_to_brbcr(),
which broke user-only branch stack sampling.  Should this include:

  Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record =
Buffer Extension (BRBE)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214143216.2383=
61-1-puranjay@kernel.org?part=3D1
