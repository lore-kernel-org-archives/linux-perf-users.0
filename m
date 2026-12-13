Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168222;
	b=H6o6HPVe+cbS3fSS8S7dgWVlEBiA4TitWmtQUMw8otqUfRBv+b7Tarrx9JzAj8fO+QhS
	 rvPKSRLnUZuPIM8gpikX0uoB7+FpY0oO8kEG67uUZlXARdEaUL6MeDzn0ayCV2TtLjaSb
	 NBg0I2MJGb+Q2nMdyS/HOXGjlKPpF9WNuocEg47S5kTM/wBxhjW+NshfjygFrkyL119Q2
	 tYAmwdTvrqJyb2ZD98FUjJlyZMtlGJmLUQmykLel0Gwkgdl/Cpx4ehXaEXkvKGoa5Ofm8
	 ngPmm//nKOokbJDz99Qyz2nNdJvZ03GbbIfaEO4OIMXz5SZrP4H7NgllkOO91dpb0Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4CZ3na15quV/5FHGxATYyd4zKRI95Wh9L+7b7Dze1Ao=;
	b=Z2VZP4VkcpRhX/C0xskAGwh+ujMa/yYk5xyhOrDdD45XpYpWe0r3FEbkRp/1MXc7HQIX
	 eWnyGNVGQoil5HvqfG1FvpTwLbsGpIf8g3HeNki1WQbkWLtV5ecDPMJw5yo/aa2Wh4/EF
	 DquF9lXIPuPB9ykbT668jYB0+3tMoepxfb2Eg6EjmPpXJyaaDttubBHWcwlCbAnSyUQzc
	 qtDSVns5+IuNcG+n6rsyCW9NACV59EpLxz6xpO0ZmmuVAP2PN04rSQG2OhgMXNmEfDpOh
	 Zj8LCr3R57OOnPJwg61e7tqCuFHaQ/RsZVTHev4r75zJKC37n7jEB+OH+EZ8AHpjO3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K8/i5X9E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8182A606A327
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 13:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8/i5X9E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AECF1F00936;
	Sun, 13 Dec 2026 13:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168222;
	bh=4CZ3na15quV/5FHGxATYyd4zKRI95Wh9L+7b7Dze1Ao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K8/i5X9EzX0zNX8sRZaLCa08tSTwMAI0C8v3DWJsbLSLC4fyKlzFXj+VqDo9KobPd
	 mtopx9fWgI0y1doDIUSdAHb51Ta12fTe04yTi4NrWz8de/YQMtmjM6oOH45WDBYg1g
	 0LV2Nfa4/EqiVafvbigKD/tOB6SsvLUc9AoPdci82U1xKMsSv2m7gNcT+ufIY9x2fq
	 RJaowICFz00N/T3WR2mt3rNOxPk9hijAdBTDWF3FWZt8BDRD/XCIAtB1qni7miGHjE
	 Ntynu2J1vfoDqVosXm2tTVL5aikuc99dSUJtCIP6NEzO9bTuoQgM2868nMI+pCrT7D
	 4N58ca9b6bt8Q==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-perf-users@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 0/4] perf: Arm system PMU and BMU drivers
Date: Sun, 13 Dec 2026 13:22:47 +0000
Message-ID: <179710226710.2965643.3589287003824980635.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1793986672.git.robin.murphy@arm.com>
References: <cover.1793986672.git.robin.murphy@arm.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Fri, 06 Nov 2026 18:07:42 +0000, Robin Murphy wrote:
> Previously:
> https://lore.kernel.org/linux-perf-users/222d98feab5ca2836fdef69fee9113f6f860167d.1791209460.git.robin.murphy@arm.com/
> https://lore.kernel.org/linux-perf-users/c936505c43275f434bce924b7657e42bfb25579c.1789652832.git.robin.murphy@arm.com/
> 
> As promised, this a resend of the new drivers which missed the boat last
> cycle. No material changes since the respective v3s, just rebasing, and
> I decided I may as well post them together as a series to pre-resolve
> the Kconfig/Makefile conflicts. I've also revived the BMU DT patches
> from v2, as some interest has been expressed from within Arm, but again
> they can still be considered somewhat optional as it's only the first
> two which the AGI CPU folks are clamouring for right now.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/4] perf/arm_cspmu: Add Arm system PMU
      https://git.kernel.org/arm64/c/e5053dfba06a
[2/4] perf: Add Arm Bus Monitor Unit driver
      https://git.kernel.org/arm64/c/25df4a945117
[3/4] dt-bindings: perf: Add Arm Bus Monitor Unit
      https://git.kernel.org/arm64/c/c1f7337ae888
[4/4] perf/arm-bmu: Add Devicetree support
      https://git.kernel.org/arm64/c/cdfe50a8084e

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
