Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856036;
	b=hMZb1aDQy4n0gWdUG2Q0b5rjyyltCUJYcChni0ysRXguZvyn4MyeWYun6IuswOjxdsDG
	 Q851A/WWuxeRLOijJYysIUh5Cj7vrlie1XzIDMj6U+GAf0VjcfFV4RS1vbeHuotzZ5088
	 bDkXQigXYBhvcuhdHpq2/JabENz1S46xnwGYWSDOnGA0uof29xPy6qVdpUtV0WMbZC406
	 PCJEyVmp14jnzH7wufP7oe6kHxIlX4L94Nup804UdooC3iJ0L3Bk55ety2fxJgYZ+Zfsu
	 TE3xkG8ayQeSl4UvuHh0CrYoM5d+6d03iJuweLg3gdthwHP6CdNUKBcy/ONohWtoFsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pVbs0sYfTiPdZfP+44J0wWqpp4ujk5zePUha8E5jSRw=;
	b=thxigF6oGfG2Cp/SfoI+SBob20b4ay5q/horC/G+8mue+Q+aBe5OtVjSqkLT376Xp9qe
	 8sGBGueH4+JpMtzyoTDyNq8VE5n5ISsPpDi7QGwRkPfSPrTV+ViXXiu/bqp+on4nRlVHj
	 gXkjvC4HXAi+pbnjsPnVJNamlYwsQfeSN0G/LVsP0x8D6YFSY1EFhsXfDeS/F1V94KVgw
	 XI0KY2MNFwXMPnCgKzdHmAZ7JzXACB3yOI8qt9lfMD2VikOZAlp82rCpwTI4uSCu0qFYZ
	 Gvu2dR3BR5T28ojdi8QW6rfeOa1Xoq8YdkaUImLFrStPHBJb63kcOH7YG2MKw7fCpDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8AsQUPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F97606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 12:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8AsQUPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 066A31F000D9;
	Mon, 21 Dec 2026 12:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856036;
	bh=pVbs0sYfTiPdZfP+44J0wWqpp4ujk5zePUha8E5jSRw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k8AsQUPBnrDpjpjLi5/uQR7xoUZl09h2cmGodPdVrYJcnfJZOTuwh2MVAqnHGoOgI
	 0UCj+NgCyfbNIFrhmI0OV1HVnhr5MmpbwtaBT42eh93i+FQGng+X8m7THi7quH5dZA
	 WXGErlgpMMAHvFBNbjW8GCfMRo98aArb0TTSw/Sg7L2bUaLmuM7BB3uycfUEwP+feo
	 py8UmEbwFVbSBtAzNExuaqtYw58JLR3kd0xXFm1BVWPh2elkwtT6AJtl+iYwceZ8eZ
	 BSdopABu+Zul6TxihQrwtaLfDB31co8Tux3N/vuuB6Gg+56od4V2KEqeZ8lqqSOh82
	 YMDDWevdekVLA==
Message-ID: <sashiko-outbox-281615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf: arm_brbe: Freeze on PMU overflow only when
 kernel branches are recorded
Reply-To: sashiko-reviews@lists.linux.dev
To: "Puranjay Mohan" <puranjay@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261221120756.2634760-1-puranjay@kernel.org>
References: <20261221120756.2634760-1-puranjay@kernel.org>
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
Date: Mon, 21 Dec 2026 12:27:15 +0000

> BRBCR_ELx.FZP is set for every branch stack event, so the branch records
> stop at the counter overflow, while the sampled IP and callchain are
> taken when the interrupt is taken. Branches in between make the newest
> branch record disagree with the callchain leaf.
>=20
> The freeze keeps the overflow handler's branches out of the records,
> which only matters when EL1/EL2 branches are recorded. With only EL0
> recording enabled, neither the handler's branches nor the exception into
> it and the return from it are recorded, since exception and exception
> return records are only enabled together with kernel branches.
>=20
> Set FZP only when the merged BRBCR value, which is shared by all events
> on the CPU, enables EL1/EL2 recording. The driver already leaves
> PMCR_EL0.FZO clear, so the counters keep counting after an overflow, and
> with FZP clear BRBE keeps recording too. With FZP clear, BRBE is no
> longer already paused when the interrupt handler calls brbe_disable(),
> but the ISB in the PMCR write that follows it still orders the pause
> before the records are read, so only the comment needs updating.
>=20
> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
> bogus traces with the freeze, and none without it.
>=20
> Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record =
Buffer Extension (BRBE)")
> Suggested-by: Kunal Pathak <kupathak@meta.com>
> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221120756.2634=
760-1-puranjay@kernel.org?part=3D1
