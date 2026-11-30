Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044478;
	b=qlElbMQLzSz2zOfUkFjmJ30Da/U4/jvZ0R3fuIld2AOBNQL5KhLeT2vlTcsuqcoWVawL
	 ci8kzMurmPqawKyDY6XvhxcHgUOl1KcijfPtH5hJ13bjo28fUjj2Srkta+d/k0va7rURL
	 zUVKugRv594lgPGJVHIO0oKVpRqFhtrgA4clz2wgPwZrDZUsz1e5dGTgob4wDCchTPN15
	 WgVVq+X4s7cZj695Dbqc9gkboOaEeVs2LyXzX3ZBf6HxMG4O2/iBS4AH1Lc14YQ4k3Sw8
	 /FfZtmdCJXaZx7v2pFMoKd4WDIt1Cm3maF3kYRpFmsQvRsoWSLgfARKIrVOIA3T70ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044478;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nFw/Jqlna/UdGQ88elxsNNJNAa/hKsthxxc8/9AzlDg=;
	b=5M8Lw76G4O9MHxmP/Q/K4HvEdlZnqcilI8HEE4Nx6oqh0EYG+vDeCMVmn7WfqryX4iEy
	 VXouPJFgt/hvYPwzaor+BB2+jh1/AZMoHdjsJZIcGSvY56RKAEyn0mMb8TT4PKzNTEtZt
	 2Px455ZG2d7fNCZhfWYjB2LPnXSbBdlxA9EfC5iyB4LuUCq/ccmNxglLGT6EMS5l332Wv
	 oUQ6/Bhge/smZ8NPBVOfXFGixqXYqPoW11CaF2ACRu6RPqDaRgJYRUWG8xj3w0B5knoBO
	 Fi44IrRqhX4GAlK/XfixcijsKwIHu03K9clr4QYzmHb2PUr+nFpuwys3w7l6VlCjscg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ka8niH5J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35532606A327
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 13:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ka8niH5J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C0A31F0089B;
	Mon, 30 Nov 2026 13:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044477;
	bh=nFw/Jqlna/UdGQ88elxsNNJNAa/hKsthxxc8/9AzlDg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ka8niH5JiOIgeOZtwcNuQ+IDes/Kv9oiKMC6+Wr4BqATUIP8FcSXaJbwGFQF5+2T9
	 O11oY6xV2qG7hKGGRVeB/7V93vBsUzt5JyKNM3qDAyW3ao/tkCZJSzulEICJyt2Xqr
	 SSHkA5TToIcmtOdBD1pYwL9bzmc0JqunfRodY7cz3/3FeM+9zq468t+u2Uwrm0Vv1C
	 dYN1hQfyADnTf8QU1YrSi78Y48Ef51bfdFY21MLkF5leEAQIOp+Cn+7jy1OtjV1pSX
	 /1GDFW0ao9a/s8QS2htCeGhTCn5GQs6UBrRxaTGhPY0qfasxJZSG4uPZgxJFZq3mbd
	 V2AaPerkn2fEg==
Message-ID: <sashiko-outbox-241181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/19] perf cs-etm: Queue partial AUX records
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-13-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
 <20261130-james-cs-unformatted-per-thread-fix-v5-13-f1bcc4d18c9b@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:14:37 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf cs-etm: missing Fixes trailer for commit 83d1fc92d4cd
--

commit f0e75b1ee0980959b314bfde715fc61423d2e906
Author: James Clark <james.clark@linaro.org>

> perf cs-etm: Queue partial AUX records
>
> In snapshot mode AUX records may straddle the boundary of multiple trace
> buffers. Currently we only queue AUX records whose range is contained
> wholly within a single buffer.
>
> Fix it by queuing any partial AUX range that overlaps any buffer.
>
> Reviewed-by: Leo Yan <leo.yan@arm.com>
> Tested-by: Leo Yan <leo.yan@arm.com>
> Signed-off-by: James Clark <james.clark@linaro.org>

[Severity: Low]
As reported by Leo Yan on v2 [1], this fixes the whole-buffer AUX range
check introduced in 83d1fc92d4cd ("perf cs-etm: Split Coresight decode by
aux records").  Should this include:

  Fixes: 83d1fc92d4cd ("perf cs-etm: Split Coresight decode by aux records")

[1] https://lore.kernel.org/r/20260827170936.GO8904@e132581.arm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-james-cs-u=
nformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org?part=3D13
