Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804499;
	b=KmiZxRRp5okncCU2/kAVvjEb1jwf8rgFvCGFjJq5DJzSkTwkzUioS67m/auadIrTRVrL
	 yUp6woAgw46Gp+vnbZ+tGrL8GqPc1idehwZc93EKOMa8nhzFOc44Xdkf7tetaxp1IZTU+
	 1sNceFHzU7s6HIMwd6rl3vhZ+uVThlTvo+uoZrh/RwatSfh7qjDoyQL5Usi+3mbTB1c7d
	 5ISVeME9Nxoh++jYbLgoQi2y+o+jruKaUSepMFqqalRAVVFsO21TjbqpL0Rl9s/JwkBYz
	 1B1RKiV5c6Fc3jpum4UzdkY31HumFfhTjMmHA9+3qPBb+1aft6/m7/JEsC9NBsfj60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804499;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=ANhi8GcM8wRy1QvVlCXGMLRgm8iLWskXyQCH2Xqe/jA=;
	b=d5eOuhQHcwrC7BiRfHmoyHazVdL5H98Qj14d/88apc1WFo8PKuRmBD63pekmRXhm1vxP
	 DLZ8yLobtJae8WiFMtbirZbcuEwpZy5Qi1M7zSRr1ayPFRmMO19aBa9sbRzT/XXEqZ9Xu
	 CL4f+ic1LIOKpPwpdx2kVOwt50KwuLLr62uc4ksNm64HJg56XADFRyUpxwuSioYbEHB8B
	 9NQ5yIdNcBVmUAEy1siySLHVbAATt3H8nQk+ly2wt0LIxZqMSc2zSUVsNWxCxasUoAlkk
	 Z3YYzQF54GJSqCVbKYCLj+ezJbZv8zyHF51oHC6z/jyinOYWRmHGBOpp0zZbgvmmJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIvPfALb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCDA606A31D;
	Wed,  9 Dec 2026 08:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIvPfALb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573F71F0092B;
	Wed,  9 Dec 2026 08:21:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804499;
	bh=ANhi8GcM8wRy1QvVlCXGMLRgm8iLWskXyQCH2Xqe/jA=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=IIvPfALbUBBrVopYa85LTquKoPun/1TTRZE5PXygOQ0ujtpyMpIFsaF8YtBHXTCwv
	 LkzXYbEGQoBn5Q7xZYsSJy4/zjeC9LlynqS/3vWnCd9764tx8ufwPCD/KWSleFhtYw
	 tNVZuhrxLfb2DzZM8ZP3ph7dSDw4YQJt5vmzqo+aOB43ZDVqYFALusMZ9fwczy0M0e
	 R4gy9fG1pt4Eun/kNwr13ZzZBIYbCvUr/Fsy113QeET8XDaEGPIgBcgS/RrT/dEj78
	 SZyFjMTwb1sVrG8I0Azb6c1xoXe7d4SmxiWgs2re2BMpqRTM/IGpnNWon74HWWh+zD
	 R52qL5QP9aD7w==
Date: Wed, 9 Dec 2026 01:21:36 -0700 (MST)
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
Subject: Re: [PATCH v9 16/20] RISC-V: perf: Use config2/vendor table for
 event to counter mapping
In-Reply-To: <20260807-counter_delegation-v9-16-58658104e487@meta.com>
Message-ID: <ea180188-1bdb-6cc3-8f31-ce81eeb34553@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-16-58658104e487@meta.com>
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

> From: Atish Patra <atishp@rivosinc.com>
> 
> The counter restriction specified in the json file is passed to
> the drivers via config2 paarameter in perf attributes. This allows
> any platform vendor to define their custom mapping between event and
> hpmcounters without any rules defined in the ISA.
> 
> For legacy events, the platform vendor may define the mapping in
> the driver in the vendor event table.
> The fixed cycle and instruction counters are fixed (0 and 2
> respectively) by the ISA and maps to the legacy events. The platform
> vendor must specify this in the driver if intended to be used while
> profiling. Otherwise, they can just specify the alternate hpmcounters
> that may monitor and/or sample the cycle/instruction counts.
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>

Thanks, queued for v7.5.


- Paul
