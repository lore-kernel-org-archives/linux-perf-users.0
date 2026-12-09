Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804359;
	b=a5E6cF1fv6b9LdQB09JBkP4U3fMucilPEJQ+OMKMw8/YSlZmrY0be4u6ckr3M8OhhFE1
	 mFfh+UzFuCXBJnRozfAOd+YsVoISE+5skHEBcDd8pXmE6U338ldbB7gucZDLVyJfwQHar
	 WDkMWIULKl4LN9Ibop1Pz1llMUvVTRYQpcmsN/1huvGrJmzHWqmL4FMzKRuZwNypCGB3h
	 8Ew4V+y0RTwv60ZpVwF12IheN8fMaRxO/UJIP1gonCK5QaCWp+FeLA2Deb1IHK5TVEDS9
	 BLTIos8NEgegQW0k9K3bwHJ5IYwUb1Q+RlRil+qQZ+hDOMoa7BPNVRsFG1SlGctgSyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804359;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=930gDToug3PbnQTBMMReB7Q2yEmRE0gS0231mDMi3Yo=;
	b=zGyO2yrX9ELYCAi47Gals+N6Vofa6w5XQM91pJCRnUryDAvCqs420eUqXQ1reOqxM4ab
	 azsi9b3XyoKlrgHDqgQE/YKqLrun8/mT1Hxw32Ns4OG6U+1lV6VYguljqrnCiNUuqkqxM
	 XGElRBDGopmslqP/EYL1+KgKXCoGcziZC9Q3Fe7gr2qnafVVCTuWJoHyGZBJWjq4Ypdf5
	 qrU3OuZcUMGQvnH5bko83jIH7S1sLZgKODbFQL+ksj7x1Ki6NOBs2hcSvThlizAm/Ajmq
	 HmKjnipIJpx8CVkdP3QeabAwBs+knyEkxkUKImZ/ssVb8eM+51a0F5/y7twTRZ0xLoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlAJj97G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A91606A32D;
	Wed,  9 Dec 2026 08:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlAJj97G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879491F00A04;
	Wed,  9 Dec 2026 08:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804359;
	bh=930gDToug3PbnQTBMMReB7Q2yEmRE0gS0231mDMi3Yo=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=YlAJj97GFXP9DTzaP+QvnIhXDoO/YhZa3CCQ3q2UVX2sbs2Y/xd1DEQtxpIqeiKqw
	 BcVBGl/MbGA6Qr1cjqtrZe5pDEo6kJzcsaSRl1ocgd+p8pyNEK9lFOcRouzUv0W9d9
	 ixRveOgXy0OyFsjufjVCphrML20nUHxXLrXL+T8U3LENsuZnhfvh1z7ZftFSHD9wfr
	 Swx5HVBmo/Prex40GCNjlMCgaDRcTUSy9HRyOmhjWk15M75BZ3MLYq3VFD/3gtxtsb
	 PGzgLpThrC4I+GA+49dbKsepUUx8JZIDwQcDl/oWCYKXpXQ0mzm3G6Ua7BWe7wHrYg
	 oIBqaXsvj06HQ==
Date: Wed, 9 Dec 2026 01:19:16 -0700 (MST)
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
Subject: Re: [PATCH v9 14/20] RISC-V: perf: Implement supervisor counter
 delegation support
In-Reply-To: <20260807-counter_delegation-v9-14-58658104e487@meta.com>
Message-ID: <af832d45-c73f-8ccc-45a5-d9e2633ef7da@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-14-58658104e487@meta.com>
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
> There are few new RISC-V ISA exensions (ssccfg, sscsrind, smcntrpmf) which
> allows the hpmcounter/hpmevents to be programmed directly from S-mode. The
> implementation detects the ISA extension at runtime and uses them if
> available instead of SBI PMU extension. SBI PMU extension will still be
> used for firmware counters if the user requests it.
> 
> The current linux driver relies on event encoding defined by SBI PMU
> specification for standard perf events. However, there are no standard
> event encoding available in the ISA. In the future, we may want to
> decouple the counter delegation and SBI PMU completely. In that case,
> counter delegation supported platforms must rely on the event encoding
> defined in the perf json file or in the pmu driver.
> 
> For firmware events, it will continue to use the SBI PMU encoding as
> one can not support firmware event without SBI PMU.
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Charlie Jenkins <thecharlesjenkins@gmail.com>
> Tested-by: Charlie Jenkins <thecharlesjenkins@gmail.com>

Thanks, queued for v7.5.  As with some of the previous patches, I had to 
make some changes in order to apply it, so I'd appreciate it if you could 
take a look at what was applied.


- Paul
