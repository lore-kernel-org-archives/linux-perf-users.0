Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895021;
	b=CpIcbDK+tWyFLsmZly4+1SABQZFU3kcxwoSSvxblvzZemRcNS3K0tpjkb/UUGlwVWjvr
	 +XeM75eHBsjm7y/q1860RF1cTQnhK2U40P3B7sd8lOjBf2OXGZzF6exFv5iqa7HbCNHZB
	 EkOcezY9eVE3RWsWiXnElHKCLYaxQeCsNaA3PByfUbskMX7RT4tWOsYng0Gqh1w0LfGo4
	 uAr/yyrtVHALOIP9AI+rMVCKEAlsfDd1FRMieVP5f5DqSOMpskUh7Z0rKkdWmMyfhpFaF
	 r3ADpq+djlFtsousx1NZL+uKwM8P5+FFejM7zB5A8WlPt87KDBgZrJRdCdrZ54s5xHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895021;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0EDLqsAf0f9DcLhnkCFR0hevHEt92If3IOg2++ZdCVo=;
	b=xOz1Ln0KTiJFPxbIp6ls3i9itbOMEBltyTwsRyMNphVHe6oOwGKQCXkYM3Y4rh/5Y3sY
	 koojEWwczpWcwg7XCA+tTmxHZPX30zt2xC8/J4bIabBPp4NdTCYE+izW8N3nm8MOFX6jS
	 MjvawAJWkNOqRW/BWeus/x9AF52ZTO/sr8PQaoBdMbilPl3PfidEUilIQEnBxN/pYnFGU
	 Z7Sw4FYVP9rgpNemaWaoB06Ra14r4l/qTi3m3yXv6ee0epSUs2j9TyIHQYC9UCH8pF0yg
	 gxjosE/e8VHfNQFodHGkYvwpc75vKjD4WIRdS5e21+0wgzlKFPX0t8n4KJcy84Zsm9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vDZF0hYh;
	arc=none smtp.remote-ip=95.215.58.6
Received: from mta1.migadu.com (out-6.mta1.migadu.com [95.215.58.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C00606A331
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 09:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C00606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vDZF0hYh
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GQMQagUqwP3laZuw5/UgwKPrAguKjCUSj2cll6Ch+1Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796895018; v=1; x=1797499818;
 b=vDZF0hYhUuYgNWDqwCoFdNdjHNqtHQ+zRsNR3ZKuQVhNrUq+ERrsoON3/6eq7pDOpw1oQkZv
 zMKjTrRQ4TDYsIWLvueNSRtoMtDYiW5E+2ttJ01ie0an5crUV2Pq91X9jVzrdBqpuk4Burk8TFC
 Am6YpShTDOGTl5+7qRxrhlks=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3c701d27d8796d15;
	Thu, 10 Dec 2026 09:30:15 +0000
X-Mizu-Trace-ID: 3c701d27d8796d15
X-Migadu-Flow: FLOW_OUT
Message-ID: <7e287e7a-2aac-4afe-8259-cd124c1e316a@linux.dev>
Date: Thu, 10 Dec 2026 01:30:08 -0800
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
Subject: Re: [External] Re: [PATCH v9 00/20] Add Counter delegation ISA
 extension support
To: yunhui cui <cuiyunhui@bytedance.com>, patchwork-bot+linux-riscv@kernel.org
Cc: linux-riscv@lists.infradead.org, will@kernel.org, acme@kernel.org,
 anup@brainfault.org, irogers@google.com, robh@kernel.org, pjw@kernel.org,
 mark.rutland@arm.com, jolsa@kernel.org, krzk+dt@kernel.org,
 james.clark@linaro.org, namhyung@kernel.org,
 linux-arm-kernel@lists.infradead.org, conor@kernel.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com>
 <179680500590.1711737.8437743032289997375.git-patchwork-notify@kernel.org>
 <CAEEQ3wmS6Lg5HiEcPMYBpRigS5dMTUiAhDWBa72eV2XHSjkhYg@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3wmS6Lg5HiEcPMYBpRigS5dMTUiAhDWBa72eV2XHSjkhYg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/9/26 4:20 AM, yunhui cui wrote:
> Hi Paul,
>
> On Wed, Dec 9, 2026 at 4:30 PM <patchwork-bot+linux-riscv@kernel.org> wrote:
>> Hello:
>>
>> This series was applied to riscv/linux.git (for-next)
>> by Paul Walmsley <pjw@kernel.org>:
>>
>> On Fri, 07 Aug 2026 01:08:55 -0700 you wrote:
>>> This series adds the counter delegation extension support. It is based on
>>> very early PoC work done by Kevin Xue and mostly rewritten after that.
>>> The counter delegation ISA extension(Smcdeleg/Ssccfg) actually depends
>>> on multiple ISA extensions.
>>>
>>> 1. S[m|s]csrind : The indirect CSR extension[1] which defines additional
>>>     5 ([M|S|VS]IREG2-[M|S|VS]IREG6) register to address size limitation of
>>>     RISC-V CSR address space.
>>> 2. Smstateen: The stateen bit[60] controls the access to the registers
>>>     indirectly via the above indirect registers.
>>> 3. Smcdeleg/Ssccfg: The counter delegation extensions[2]
>>>
>>> [...]
>> Here is the summary with links:
>>    - [v9,01/20] RISC-V: perf: fix resource cleanup on driver probe failure
>>      (no matching commit)
>>    - [v9,02/20] RISC-V: Add Smcsrind and Sscsrind ISA extension CSR definitions
>>      (no matching commit)
>>    - [v9,03/20] RISC-V: Add Smcsrind and Sscsrind ISA extension definition and parsing
>>      (no matching commit)
>>    - [v9,04/20] dt-bindings: riscv: add Smcsrind and Sscsrind ISA extension descriptions
>>      (no matching commit)
>>    - [v9,05/20] RISC-V: Define indirect CSR access helpers
>>      (no matching commit)
>>    - [v9,06/20] RISC-V: Add Smcntrpmf extension parsing
>>      (no matching commit)
>>    - [v9,07/20] dt-bindings: riscv: add Smcntrpmf ISA extension description
>>      (no matching commit)
>>    - [v9,08/20] RISC-V: Add Ssccfg extension CSR definition
>>      (no matching commit)
>>    - [v9,09/20] RISC-V: Add Ssccfg/Smcdeleg ISA extension definition and parsing
>>      (no matching commit)
>>    - [v9,10/20] dt-bindings: riscv: add Counter delegation ISA extensions description
>>      (no matching commit)
>>    - [v9,11/20] RISC-V: perf: Restructure the SBI PMU code
>>      https://git.kernel.org/riscv/c/2d54bac9e935
>>    - [v9,12/20] RISC-V: perf: Modify the counter discovery mechanism
>>      https://git.kernel.org/riscv/c/d03059d2681d
>>    - [v9,13/20] RISC-V: perf: Add a mechanism to defined legacy event encoding
>>      https://git.kernel.org/riscv/c/e0cbd78868fe
>>    - [v9,14/20] RISC-V: perf: Implement supervisor counter delegation support
>>      https://git.kernel.org/riscv/c/14e7a76e9638
>>    - [v9,15/20] RISC-V: perf: Skip PMU SBI extension when not implemented
>>      https://git.kernel.org/riscv/c/0a44572cfe1f
>>    - [v9,16/20] RISC-V: perf: Use config2/vendor table for event to counter mapping
>>      https://git.kernel.org/riscv/c/9ef0496c5dfe
>>    - [v9,17/20] RISC-V: perf: Add legacy event encodings via sysfs
>>      https://git.kernel.org/riscv/c/b2fb86c9da47
>>    - [v9,18/20] RISC-V: perf: Add Qemu virt machine events
>>      https://git.kernel.org/riscv/c/8aed2e9fc76e
>>    - [v9,19/20] tools/perf: Support event code for arch standard events
>>      https://git.kernel.org/riscv/c/13c07cf38645
>>    - [v9,20/20] tools/perf: Add RISC-V CounterIDMask event field
>>      https://git.kernel.org/riscv/c/b06114f8e746
>>
>> You are awesome, thank you!
>> --
>> Deet-doot-dot, I am a bot.
>> https://korg.docs.kernel.org/patchwork/pwbot.html
> One issue in the applied 14/20 (14e7a76e9638): the firmware-counter
> branch from the v9 patch is missing.
>
>      } else if (pmu_sbi_is_fw_event(event)) {
>              ctr_mask = firmware_cmask;
>      }
>
> Without it, rvpmu_sbi_ctr_get_idx() only searches *rvpmu->cmask, so a
> firmware event can never match a counter. Together with the
> uninitialized cinfo in 12/20 (d03059d268), firmware perf events are
> unusable.

I think there are couple of minor ones missed based on my glance on next 
branch.
Let me send a v10 based on next branch for easier merging.

> Since the applied patches differ from the v9 posting, Sashiko only saw
> the v9 code. If the applied versions were posted, Sashiko could review
> what actually goes into v7.5.
>
> Sashiko still lists a number of findings on the v9 posting:
> https://sashiko.dev/#/patchset/20260807-counter_delegation-v9-0-58658104e487%40meta.com
>
Most of them are repetition of sashiko report on v8 which I replied. Let 
me check again if
I missed some.

> Thanks,
> Yunhui
>
>>
>>
