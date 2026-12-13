Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193026;
	b=VXGpEU8R+4GWF9QS2qXkwDLzIJK4YCtO8wo7H0PP406AtUk+EFockU8bd33Y3vL2OJSk
	 36rlPY5+OQaa5ftFprdgUNW0UY7+uc9VIJI8efq7G/EpKbdJX+BfeNSrwMOHQck4Qo2Xb
	 jf9dimEGu+sVutwWTR5Xj90k723//7/mD33Llzd+a47R42/bdckmudRzvgFF/361OFI4d
	 gtUltYii9En6j1zZQOLjILTk0w2k/Qf9rDiTa624J/jX4apijPUP0iU2mrQsMS2fJHsC3
	 +KlDmzeAPGT8+BFAlz4BQzqiLyUuJlXWcbrq2CN54ssQv0yDnCYZG7qAukf/hxsi6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xyJwE8SmWYoKMgyxS6iYoDPZD6cIg5J5Vpy/CBei+bA=;
	b=EKeVhFkAcFNVgKCs9buLBg6CJjj9YJWsko2SdHjU/WckJTxk3RIoFNoUDEaYiRNIZDkz
	 6ogN0MeK8S3PdSBtIPLz6TjGcovZGtvAxo17Tcom7HYv668TFQ3phEL3oknw2n1GZn9SO
	 +vQwKpIAcZyYz9Xbv6KxVU0aPhHShf17X4uHDHf1RWWqaZ5YGyDplkh83YJff/fND3zc5
	 hi/5Nx9shJtP+4Z/0YdnSoQvW6J2AH1tbZTCmhN+i9US1vhs/vrcepwhx4fD1AAXb0Qr2
	 4csyu4Sh4JvZ2dxKMoOGmctiofme11dZXetvS78za0pfDGB7Hh7xElbAcCNwkf5Nb8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YniW2prZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58574606A32F;
	Sun, 13 Dec 2026 20:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YniW2prZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B371F00936;
	Sun, 13 Dec 2026 20:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193026;
	bh=xyJwE8SmWYoKMgyxS6iYoDPZD6cIg5J5Vpy/CBei+bA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YniW2prZojv70UKBFFJAT8rtFaMYz/O360SNhGiCUxkc0qkMwWmo02xrKuyz+EflY
	 bDf6pku09F3dK88ZgnjgmgF6476ku/TZpvU68I5F/VgtHby8ggnTubFQZMyYekvnZc
	 lQOok+2F2taGR0y6iG7fVtfe268fpGlNRu8JZyQaFWCEyZtnZITtlZylTQkpX4Rn7Z
	 eJRAexnjCDErw0xDYxOaLrOH6vo4/DbIXVI4OiY7CegBLmdo3TYxk8mmb5f0NdP9TM
	 M9voul3KkzGEGYWvnMD7OpjJHGTNxvdKV8Pj2GOltfeoySLu0RlmuzLm/QFZtPcLa6
	 VbjT3GrWo5y7Q==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	TAKANO Mitsuhiro <takano32@gmail.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	James Clark <james.clark@linaro.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] arm64: perf: Drop the example the userspace counter section points at
Date: Sun, 13 Dec 2026 20:15:49 +0000
Message-ID: <179717210341.1162557.13528579365801891116.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261125100357.1937729-1-takano32@gmail.com>
References: <20261111034432.2020955-1-takano32@gmail.com> <20261125100357.1937729-1-takano32@gmail.com>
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

On Wed, 25 Nov 2026 10:03:57 +0000, TAKANO Mitsuhiro wrote:
> Documentation/arch/arm64/perf.rst points at
> tools/perf/arch/arm64/tests/user-events.c, in the text and in the link
> target, but that file is not in the tree and no commit in the history
> leading to this base has added one.
> 
> The section already describes how to use the libperf helpers and points at
> tools/lib/perf/tests/test-evsel.c as the example, so the sentence that
> sends the reader elsewhere is redundant.  Remove it and the link target
> rather than pointing at another test, and give the commands to build and
> run that example in the How-to section, next to the reference it belongs
> to.
> 
> [...]

Applied to arm64 (for-next/docs), thanks!

[1/1] arm64: perf: Drop the example the userspace counter section points at
      https://git.kernel.org/arm64/c/0cd91072f367

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
