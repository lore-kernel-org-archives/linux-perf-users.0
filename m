Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193020;
	b=28gRv/0zepvGGNkFtc9dFEvdBz55D71QdydUn3iDF0JaoQAUlzlNbGpyNajsccW4LjBH
	 Ic7LiSpBbt0PMM0Jw9zfpNNn/b/hHCFXFrN9NqoOKoch4Zj0xkuUpVJB3fNCiez3On1WX
	 EJMKlrB9kN1wEJBPrUjjVfkMQlppu/JoUQWr+qa/gN1suetxY20tJlQCwZ+ROHz6OqTdR
	 ytu1EMdQxWrRAhBGh9VXEeO5b3YQI3u0WO1wJMRWGJvc383CBlhIVksLWmSfgXT5jRXhR
	 Ah5twerRBCOceixzOt5UOEH0GbVax/uh+s3Y3YB5/FFAC4lU/oSZ6Qr/1yydhmLi6Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QVKtjkM2BKrvHiyHNSDo7mHhE2J7vR75PsTmGSnPmVQ=;
	b=rRP8Qb3TI1h3egqxaDXtVKrqZoKtAIykGyVz21B2S870gQFlYkhev/8YUYwzh7DiEFQZ
	 OpYKUdkR7hurBG48zjrGrXj+GMk0FNIk/hitqP7ddi6Nrhl41k7zn9j0p1jJaR8iewXB0
	 fE9t8hjK18jpydsp9hNPk7T+koz0NYwo9KEIskeaRiyZ5EgKJfxnWdTv0JTh6HSeVZeJs
	 ovP6eJRsUoyOBFm3cG7gHXWuWhx5rYSgRpllnGKytK5bXRE9knfWuMmJu/wyIdewK7l2F
	 c223SqvLlwLESjJQl3k64J5V+uDS5hrqAZrwUXC/jztUgMNiFawOFo3CVcFxr7sftLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HynSoOJH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB880606A31D;
	Sun, 13 Dec 2026 20:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HynSoOJH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3FA91F01563;
	Sun, 13 Dec 2026 20:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193020;
	bh=QVKtjkM2BKrvHiyHNSDo7mHhE2J7vR75PsTmGSnPmVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HynSoOJHNqbCYYA+XyQyIN9CMY+v3bcJ/AvETAdG0ERIeeIffS2DV/NGJI+/GhZnh
	 9tex5BLn167R5qPv4B2PoHCDXjS8rjgys+HK4hdZh7ZdBS49xNJ+FYjTVfqwi4LHVE
	 ublZeQk0xhJ+GQbFEZ1D/2fVXC64WGPDnXcVzd+48uEcNDbEBfV/kAAIKJHrsrPT/c
	 RRe9HN/WfdgTaUOEzOIlP/S1IHzWTGLowmW2yT/fTzugFjieNGAkYHXyq4kk+gMqMO
	 mdFKbBMuILlgmUld/tqVdoM4hoEuAmxMwPtKhFc7E7ycB1CGaWhfUnlSFplw3/ki2D
	 eOwJZv8N528FQ==
From: Will Deacon <will@kernel.org>
To: mark.rutland@arm.com,
	anshuman.khandual@arm.com,
	robh@kernel.org,
	Sawan H N <sawan.n@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ganapatrao.kulkarni@oss.qualcomm.com,
	trilok.soni@oss.qualcomm.com,
	ashok.raj@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	stable@vger.kernel.org,
	Leo Yan <leo.yan@arm.com>
Subject: Re: [PATCH v2] perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()
Date: Sun, 13 Dec 2026 20:15:47 +0000
Message-ID: <179717924356.1329555.16023789613538087943.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210052104.4141021-1-sawan.n@oss.qualcomm.com>
References: <20261210052104.4141021-1-sawan.n@oss.qualcomm.com>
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

On Thu, 10 Dec 2026 10:51:04 +0530, Sawan H N wrote:
> brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
> CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
> more is undefined: UBSAN reports it during "perf record -j any", and
> in practice the shift count wraps, so exp == 33 yields a tiny cycle
> count instead of a saturated one.
> 
>     UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
>     shift exponent 62 is too large for 32-bit type 'unsigned int'
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()
      https://git.kernel.org/arm64/c/1c1db82745b7

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
