Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980462;
	b=yCvwms4a9GG1tRbWDANQhf1RqxGc7vBtZgcbvuQ+TTQ2pP+JlvIPJrlt/OAGhGKBrPls
	 qO3tOroK6MlZSf+nnaPuFAoT5fzXnS3S6hLKKh6uViZHmRe6RmtmhnyFSD2/GmAYvs4T1
	 sHy/80U04utBhmRDmb6t2eomfrG9zB+Bp8XQR5BlZSFq+ujt/saHbh9zFpK8Y98IjPZiz
	 BKbh+aYhppGS4xsajdI1Edi0AxP2LKbwdktaryN5/Hmgpl9mPQ7TNbuYqxDbAoPtHF0iR
	 ldfjXjHXGbW7/u7a3/wY4vXbdEoJ7c9H/isBbv3RW8LuLVewooxHdNXDi0/5x13oyVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980462;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pDx5zTfhMDRovP+AUpDkoKbbj2kSCIDxdI0z7BRUT1U=;
	b=v7fZyLFsPNwpe7ASm7VF2aE6hTOR/NKQsZ8Rzd2maQp3eFU0g+iSRhyzr1C3kO4bOYrN
	 5nlhdEeqZF/DmBNnXZZaXPW0qo4tydDqhMtD7MkCKfjazz2/UPYusfjvk47I507S0znBl
	 aWvkzKLEPfxXMP4qAAjVR/gh7l0fMW99zs7ey5+bxESCcYqyvFckgcK2aVfzbWbqLQ0xT
	 nIYUSTpJKiMrrVHjrd46xqkQvhHIGtLrIG3I2LkfGwGtEWqpEJSghs6mm55FNtZGIwq+q
	 qQCo/C2U2HYs6n9zagYtEsZFG2c+EvVrHcyCdcbS8xSwdQ9q9wAPmTkjoMcAOmK+6tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZwGk8PEQ;
	arc=none smtp.remote-ip=95.215.58.199
Received: from mta1.migadu.com (out-199.mta1.migadu.com [95.215.58.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF216606A327
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 09:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF216606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZwGk8PEQ
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kV7lUnCPg6NTbUnKYyPTRaDInk//4QR3uGlzvzB/HVw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796980459; v=1; x=1797585259;
 b=ZwGk8PEQrDH48sPurGO8CikKH42kBoB41iEPtcR50Tmkl4J1CEoJlJzdY6lr+IX2T2jmhM6M
 y6BivGTH1NjDmdrU0h8J7zpsdFkrd0+YfdG21yqYc4sTcK2MQSclMfPK7qFCS6jAm7PF6xyIFSC
 S2DBP7XXvaJuoVjgbxdR9RY4=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9ccadfe464ea8e47;
	Fri, 11 Dec 2026 09:14:19 +0000
X-Mizu-Trace-ID: 9ccadfe464ea8e47
X-Migadu-Flow: FLOW_OUT
Message-ID: <1a89bc07-b216-4a0b-90cb-2d3275d8a451@linux.dev>
Date: Fri, 11 Dec 2026 01:14:08 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 00/20] Add Counter delegation ISA extension support
To: patchwork-bot+linux-riscv@kernel.org, pjw@kernel.org
Cc: linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org,
 anup@brainfault.org, irogers@google.com, robh@kernel.org,
 mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/9/26 12:30 AM, patchwork-bot+linux-riscv@kernel.org wrote:
> Hello:
>
> This series was applied to riscv/linux.git (for-next)
> by Paul Walmsley <pjw@kernel.org>:
>
> On Fri, 07 Aug 2026 01:08:55 -0700 you wrote:
>> This series adds the counter delegation extension support. It is based on
>> very early PoC work done by Kevin Xue and mostly rewritten after that.
>> The counter delegation ISA extension(Smcdeleg/Ssccfg) actually depends
>> on multiple ISA extensions.
>>
>> 1. S[m|s]csrind : The indirect CSR extension[1] which defines additional
>>     5 ([M|S|VS]IREG2-[M|S|VS]IREG6) register to address size limitation of
>>     RISC-V CSR address space.
>> 2. Smstateen: The stateen bit[60] controls the access to the registers
>>     indirectly via the above indirect registers.
>> 3. Smcdeleg/Ssccfg: The counter delegation extensions[2]
>>
>> [...]
> Here is the summary with links:
>    - [v9,01/20] RISC-V: perf: fix resource cleanup on driver probe failure
>      (no matching commit)
>    - [v9,02/20] RISC-V: Add Smcsrind and Sscsrind ISA extension CSR definitions
>      (no matching commit)
>    - [v9,03/20] RISC-V: Add Smcsrind and Sscsrind ISA extension definition and parsing
>      (no matching commit)
>    - [v9,04/20] dt-bindings: riscv: add Smcsrind and Sscsrind ISA extension descriptions
>      (no matching commit)
>    - [v9,05/20] RISC-V: Define indirect CSR access helpers
>      (no matching commit)
>    - [v9,06/20] RISC-V: Add Smcntrpmf extension parsing
>      (no matching commit)
>    - [v9,07/20] dt-bindings: riscv: add Smcntrpmf ISA extension description
>      (no matching commit)
>    - [v9,08/20] RISC-V: Add Ssccfg extension CSR definition
>      (no matching commit)
>    - [v9,09/20] RISC-V: Add Ssccfg/Smcdeleg ISA extension definition and parsing
>      (no matching commit)
>    - [v9,10/20] dt-bindings: riscv: add Counter delegation ISA extensions description
>      (no matching commit)
>    - [v9,11/20] RISC-V: perf: Restructure the SBI PMU code
>      https://git.kernel.org/riscv/c/2d54bac9e935
>    - [v9,12/20] RISC-V: perf: Modify the counter discovery mechanism
>      https://git.kernel.org/riscv/c/d03059d2681d
>    - [v9,13/20] RISC-V: perf: Add a mechanism to defined legacy event encoding
>      https://git.kernel.org/riscv/c/e0cbd78868fe
>    - [v9,14/20] RISC-V: perf: Implement supervisor counter delegation support
>      https://git.kernel.org/riscv/c/14e7a76e9638
>    - [v9,15/20] RISC-V: perf: Skip PMU SBI extension when not implemented
>      https://git.kernel.org/riscv/c/0a44572cfe1f
>    - [v9,16/20] RISC-V: perf: Use config2/vendor table for event to counter mapping
>      https://git.kernel.org/riscv/c/9ef0496c5dfe
>    - [v9,17/20] RISC-V: perf: Add legacy event encodings via sysfs
>      https://git.kernel.org/riscv/c/b2fb86c9da47
>    - [v9,18/20] RISC-V: perf: Add Qemu virt machine events
>      https://git.kernel.org/riscv/c/8aed2e9fc76e
>    - [v9,19/20] tools/perf: Support event code for arch standard events
>      https://git.kernel.org/riscv/c/13c07cf38645
>    - [v9,20/20] tools/perf: Add RISC-V CounterIDMask event field
>      https://git.kernel.org/riscv/c/b06114f8e746
>
> You are awesome, thank you!


Hi Paul,
I have sent a v10 based on riscv/for-next that you can apply directly 
after dropping the existing patches.
If it is too much hassle, please let me know. I can send the fix commits 
for appropriate original commits that
you can squash as well. Please let me know whatever you prefer.

Thanks for rebase and queuing the patches!

