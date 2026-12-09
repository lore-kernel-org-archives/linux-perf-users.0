Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804402;
	b=bFETzUu2EujGdr1kP9ZVjiuwx376hjIdqi5gr7T2BOvOUx6bOrXCRJktZE7DTrbmeD9b
	 yifGDW3Nrut2ci+t6Q8QW2D4RozlkBoD9l3Ux2xJSNNE+OxwWMXn9p3M6HNWgcT06vgBY
	 NCSAD/LGjEoMi6sbiFVDNPoFjnV6gN300wj/nS2qrvOZqbHpr2lL0mzsdjPQlIiiUF5x1
	 Jwc1MIu0bjlG+LaEPFHIL9NH0Gc7GXSo5/6P5Wtf5SaJFQoRVrxyOGEezXkOKc+3nWBQK
	 b0MGEDM4rZ9LB/iG9THIV99Rvg4r9GuBLfFeRxlD9Mig0Z185XpqZKN6sm6mSsCx1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804402;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=ZPhgTM4+61U3z+q0vk7/ZvFIk5F+hVfBOKfLHuyFaO8=;
	b=2Vz+OwGeCga9gstkcjIgIrfHrVkoCULkSY9MppmLR8xsIPxPT6fGu4hvPGWg7XbL4KCH
	 XpvAsi5+nxs3QdJ410Jvgps2pzqfNL3H2CLBDIv5zGyLp+16LC7b4cFNH0dp8cdM8iILR
	 kX/om3c5/MI6rYFRoFXCu/RCltsaZVNycI/KzacT8tzPn20oHdLU9CL/Nt98AqgsLpvVR
	 jLL3og7lcXS13DqGinmh0cd0XOmdaC/b7llp+/IsPwTvb8b9N7P7HI5+OF8I0vpGyXfW8
	 pQ3IjdazWCWZQQV6NvYr206nMVEEoKCIrcrdOuzFUzA+l+VvZETJNyaTrWlWB1Hbp+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqwsubIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0ED606A32D;
	Wed,  9 Dec 2026 08:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqwsubIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CCD01F0092B;
	Wed,  9 Dec 2026 08:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804401;
	bh=ZPhgTM4+61U3z+q0vk7/ZvFIk5F+hVfBOKfLHuyFaO8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=hqwsubItefKlibADmgH5VZREtNnm0xLd3J/OQxYogClGMRAtyNQAIViHBHNRjBpuW
	 Gk2/ziqXR0XPr/V4T9jYL9SRv5AmZZMIGiJTvAsWjClHpFEJTsCpB6r1Y3+KSYu0cs
	 dO2XPQB+v0WpmNBELgeikjZ1930vAbMvhHZJlNOJeWEx82qR65Bg4Gfhl4xHasTGMC
	 EysHebMDzTIEi9O70KLUdJjIf9vlrWGL7lcigoloH7Uyc/jHbs4SUEzSo6qLych70U
	 Zr8Jutt21XZ4IVdwawbjT+xiACviUxHdWVEt5AzBSmso+8U1lsh4x80XtitP9g/nel
	 Ix01Eq/B9sihQ==
Date: Wed, 9 Dec 2026 01:19:58 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Atish Patra <atish.patra@linux.dev>
cc: Will Deacon <will@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
    Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
    Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
    Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
    Krzysztof Kozlowski <krzk+dt@kernel.org>, 
    James Clark <james.clark@linaro.org>, Namhyung Kim <namhyung@kernel.org>, 
    linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
    Conor Dooley <conor@kernel.org>, linux-kernel@vger.kernel.org, 
    linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v9 15/20] RISC-V: perf: Skip PMU SBI extension when not
 implemented
In-Reply-To: <20260807-counter_delegation-v9-15-58658104e487@meta.com>
Message-ID: <465f760d-9e03-dae3-a8b3-c50bf2bce5c4@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-15-58658104e487@meta.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Fri, 7 Aug 2026, Atish Patra wrote:

> From: Charlie Jenkins <charlie@rivosinc.com>
> 
> When the PMU SBI extension is not implemented, sbi_v2_available should
> not be set to true. The SBI implementation for counter config matching
> and firmware counter read  should also be skipped when the SBI extension
> is not implemented.
> 
> Signed-off-by: Atish Patra <atishp@meta.com>
> Signed-off-by: Charlie Jenkins <charlie@rivosinc.com>

Thanks, queued for v7.5.


- Paul
