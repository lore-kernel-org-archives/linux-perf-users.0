Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881031;
	b=ts7q3M6mJUZfFWdzRJcp17I/JPSLP3F8FJ+2JbcHfV1JCiXEnfMxWaUneba4SZF9fxCI
	 OdF+XNAIPP+NsvaXeaNt1EbQXiCwVzlecVQBN5josaJ1jJU09q9ksUlI1AwVY7Dx97JTc
	 KvYlmdIVov9RTyVifoUA4yKKXrdZaaWX80uNwKryFixXsBTyoipTvFy7Zi9C6uiBWIX5y
	 3yrm0Cz439HvD0T4tIDwkuBgfYsAUSr68PqESr9aBZHzib72TQS2Rl3jjWv7slwVla9lR
	 Tsy6qAnDq1ywY2/rGwjOnvTxGfQ52l9dswa+PU/G74jFMlaIbeaKvG1+lUqwu+22Umw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881031;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qkeO0dyJTiBL5Qv2bIxV2Yv5rKYqBOo/L1/nJw2/QNA=;
	b=zVkS8DD5wwmQJFkVeB7Flb0qOjp6RqpikIbxxo8CMpIXWsEoJcwZl397rSDTowIYpYSa
	 JDW3LSDAhpyctOj71z5x4bh9uj1IzeHkzhBYCLj8klZKUD4ykrcDGkcN8QAqqT1BDQruX
	 rKPtNTP67QEqwsjYAtyKS+C0vV4QJxj2nSTT2UBcYpJniLNjaZ91Rm3GeBKX0GvEgfSjM
	 Wat6r97hHnWNExvIHscC3mtIKPrYT2Akg18Cm2eNIJCCJa4nxVPNUz3dG9eAZp0LTQkdQ
	 BJbFjI2fgDJYoc3B4pxGIblOz+7/xPRLZ1Xr/LNz86wFKk8yoLB8zsAW8mmzO1J7zBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFi0lq6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0735F606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 19:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFi0lq6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79E451F000D9;
	Mon, 21 Dec 2026 19:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881030;
	bh=qkeO0dyJTiBL5Qv2bIxV2Yv5rKYqBOo/L1/nJw2/QNA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cFi0lq6qAtYqV1mm24WpUPNLj7CsoQ47M2QYMmaev6XL8Fz0OpxQvRC6YU6I1fhCE
	 OHSfgBf6abHZX162f4q9kGKG510WenQhIV0LA2PN+U3jYeRgiC3QF3AY74lzB8yq6X
	 NtJec9sI3eHDMFmT5TeQVa+MSZAizphhDTl/px7Cob70XJUzEfC3ibtYMIaUuxEf5E
	 rf+Jw8wvCRhRx32xU+0INjTaKOvA6dPmQ/UCDWph6kRQ6YEqZu1rJ7nbFE0eVMHkPI
	 B+Hpx0mXMG4WcF2I3MQEBrEYpjG0py4FehINMP9svzVtYMcJmBmtpTlRfr5UU/i/Dp
	 FJDJg2OF2Gq8g==
Message-ID: <sashiko-outbox-282838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] perf/x86: Activate back-to-back NMI
 detection for arch-PEBS induced NMIs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261221171316.1184659-815-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-815-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:23:50 +0000

> From: Dapeng Mi <dapeng1.mi@linux.intel.com>
>=20
> [ Upstream commit c34db2f950940fe8732899a8cc9ba12942be3ba9 ]
>=20
> When two or more identical PEBS events with the same sampling period are
> programmed on a mix of PDIST and non-PDIST counters, multiple
> back-to-back NMIs can be triggered.
>=20
> The Linux PMI handler processes the first NMI and clears the
> GLOBAL_STATUS MSR. If a second NMI is triggered immediately after
> the first, it is recognized as a "suspicious NMI" because no bits are set
> in the GLOBAL_STATUS MSR (cleared by the first NMI).
>=20
> This issue does not lead to PEBS data corruption or data loss, but it
> does result in an annoying warning message.
>=20
> The current NMI handler supports back-to-back NMI detection, but it
> requires the PMI handler to return the count of actually processed events,
> which the PEBS handler does not currently do.
>=20
> Thus, modify the PEBS handlers to return the count of actually processed
> events, thereby activating back-to-back NMI detection and avoiding the
> "suspicious NMI" warning.
>=20
> Suggested-by: Andi Kleen <ak@linux.intel.com>
> Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
> Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
> Link: https://patch.msgid.link/20260824082731.1013973-23-dapeng1.mi@linux=
.intel.com
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-815-sashal@kernel.org?part=3D1
