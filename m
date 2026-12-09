Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805007;
	b=qZ+4gfEG9U8Rgx26kQz52ajhpHjt92sUCZ0/puIgLio2eYXD0OvHWL5totyYB0ZmPDCw
	 Rs5rO7lUb1UxcFTCqhqORJ7JGpPN/OgV5Cii/PUiyDOARwzMRVUNe1g3C+GiggTKXjX7K
	 kriVGkVIrAfv3vnG13SdXJ+7vvszxWXx2KfYgt0QV51/d4poegyfX7L5C/BhROV3BfBG1
	 g25bCsylHpbnrpR3OIS6EiKft+nx9ed01iwmPg1r/66/7cz3dSP1Q01pR9ff7AaKniKMm
	 mAIEhBxbfz20uGhDodlRPQCJaKHVcDW1l6eNTs7I+dg5p2ONSAbeC5V69zqUZlXbGZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=P0Uxr8CViKEb8T7FpEpHZv5VUBQyJGT9V20S+8XQbfY=;
	b=tfVbqS/IBkbMDuqJq4G38xyVcvlsztn8BYfbzrUujvv52QcDsLfw6ZCjhrkBKiedm1V7
	 aGVicaeOJMfkuOXaIZWB8PRUAulgTkvFUkQWkzxB18AcSC69hSTdZ0HwH4zSa319+MD15
	 2aVjP16Yk0Z24JIqEg/+SjRkux7EIcx46514KsD12GWfJGRItKnpclEAA47t7npu7Ay83
	 6I2JyMDzFdmYlfO+mE+elMGfa4ZhkQ+qLjp2LyigNTI3ugvi0GzrmpaRIHklx7P04InmR
	 emkC1D8uMF1YgsPQQTCzaiUEMXcjfa5IedDLcmuEIx2fthb7IOxBLiXJqJhkZr9NVnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cR0LGTa7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55AC3606A33C;
	Wed,  9 Dec 2026 08:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cR0LGTa7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C3F1F00936;
	Wed,  9 Dec 2026 08:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805007;
	bh=P0Uxr8CViKEb8T7FpEpHZv5VUBQyJGT9V20S+8XQbfY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cR0LGTa7/6mE6vsXP7KWaAgzKBaML3avJti+tgAU8OAJeZGV+ikbI9aSJi6yXDbYK
	 YZb3+Tj6s/Yc9F8faswAYchxQsTWkyuEN26sUBUfpvG1YJH/OYVSMrWHMdPCIFhwiF
	 XJ931KmjYIVWDremL+TXB3x9yr5g94NL2rgaTwctazpXhLK5Bk0TOmiP69kDNfaWSL
	 kG+4KqaPKMipq9E2hoqi+5ZiDpJGbAjY+Nk+HDcOrdGD8ICubj5QREPAM5Hm5zhsbv
	 Hhsj8uhlva8v3CTltOdWcA3DnvRMYU880JoRb07I7vQi5s33KhIZfsMjKuRl0a/IEg
	 4BuM/9ul7KqPg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB313808236;
	Wed,  9 Dec 2026 08:30:07 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v9 00/20] Add Counter delegation ISA extension support
From: patchwork-bot+linux-riscv@kernel.org
Message-Id: 
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 08:30:05 +0000
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
In-Reply-To: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
To: Atish Patra <atish.patra@linux.dev>
Cc: linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org,
 anup@brainfault.org, irogers@google.com, robh@kernel.org, pjw@kernel.org,
 mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org

Hello:

This series was applied to riscv/linux.git (for-next)
by Paul Walmsley <pjw@kernel.org>:

On Fri, 07 Aug 2026 01:08:55 -0700 you wrote:
> This series adds the counter delegation extension support. It is based on
> very early PoC work done by Kevin Xue and mostly rewritten after that.
> The counter delegation ISA extension(Smcdeleg/Ssccfg) actually depends
> on multiple ISA extensions.
> 
> 1. S[m|s]csrind : The indirect CSR extension[1] which defines additional
>    5 ([M|S|VS]IREG2-[M|S|VS]IREG6) register to address size limitation of
>    RISC-V CSR address space.
> 2. Smstateen: The stateen bit[60] controls the access to the registers
>    indirectly via the above indirect registers.
> 3. Smcdeleg/Ssccfg: The counter delegation extensions[2]
> 
> [...]

Here is the summary with links:
  - [v9,01/20] RISC-V: perf: fix resource cleanup on driver probe failure
    (no matching commit)
  - [v9,02/20] RISC-V: Add Smcsrind and Sscsrind ISA extension CSR definitions
    (no matching commit)
  - [v9,03/20] RISC-V: Add Smcsrind and Sscsrind ISA extension definition and parsing
    (no matching commit)
  - [v9,04/20] dt-bindings: riscv: add Smcsrind and Sscsrind ISA extension descriptions
    (no matching commit)
  - [v9,05/20] RISC-V: Define indirect CSR access helpers
    (no matching commit)
  - [v9,06/20] RISC-V: Add Smcntrpmf extension parsing
    (no matching commit)
  - [v9,07/20] dt-bindings: riscv: add Smcntrpmf ISA extension description
    (no matching commit)
  - [v9,08/20] RISC-V: Add Ssccfg extension CSR definition
    (no matching commit)
  - [v9,09/20] RISC-V: Add Ssccfg/Smcdeleg ISA extension definition and parsing
    (no matching commit)
  - [v9,10/20] dt-bindings: riscv: add Counter delegation ISA extensions description
    (no matching commit)
  - [v9,11/20] RISC-V: perf: Restructure the SBI PMU code
    https://git.kernel.org/riscv/c/2d54bac9e935
  - [v9,12/20] RISC-V: perf: Modify the counter discovery mechanism
    https://git.kernel.org/riscv/c/d03059d2681d
  - [v9,13/20] RISC-V: perf: Add a mechanism to defined legacy event encoding
    https://git.kernel.org/riscv/c/e0cbd78868fe
  - [v9,14/20] RISC-V: perf: Implement supervisor counter delegation support
    https://git.kernel.org/riscv/c/14e7a76e9638
  - [v9,15/20] RISC-V: perf: Skip PMU SBI extension when not implemented
    https://git.kernel.org/riscv/c/0a44572cfe1f
  - [v9,16/20] RISC-V: perf: Use config2/vendor table for event to counter mapping
    https://git.kernel.org/riscv/c/9ef0496c5dfe
  - [v9,17/20] RISC-V: perf: Add legacy event encodings via sysfs
    https://git.kernel.org/riscv/c/b2fb86c9da47
  - [v9,18/20] RISC-V: perf: Add Qemu virt machine events
    https://git.kernel.org/riscv/c/8aed2e9fc76e
  - [v9,19/20] tools/perf: Support event code for arch standard events
    https://git.kernel.org/riscv/c/13c07cf38645
  - [v9,20/20] tools/perf: Add RISC-V CounterIDMask event field
    https://git.kernel.org/riscv/c/b06114f8e746

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


