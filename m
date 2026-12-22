Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979878;
	b=VyT54JQgAB9rpOLMjyeakJ8gkgUxkTh89u5nyQ5JOnlSmv8r4SeHJcUO4ug0tMouGCip
	 7Np8ViZ22vQ+HWkyTeATHZzkPA/9WNQdsNJBg+k/ALTA8A+QmkYlpa/4Lk0s+KN9zowSt
	 CLP6CKnu19uzbI27Z3FZY+nLi9h/gKgGE8f/NWoZm0ifQi9GWPjIq2d6cYivmdZ/kBMOD
	 yCxMBY0TML5Kk6WVzSUpM1l5VRfbAlGExFXdW6JEs67YP7r4kF6SCNMVKOZSPpbXCPj8h
	 rqrpNb9fJTQmwxyHbtDNofjy4ldwoXnq5RxZu969THosUB8I+x1hvyFcBKqRe3x8A4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979878;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3kfcteQOoZy+M4KTxYeXpp0yXHgUmo0y4ptfCE6KEpE=;
	b=Hv9buBj2TcP9BLc/xCzZoO7vOoVjzloypgFvN4nVgkObWJ2nXdElF1k/mj1xcup2C1e7
	 i3mnrDofeTki8Hz2ThydoKJUhp8iBniRwuSifxMblNtkTwy3COZR3BPAiZ4Qw1KLmpvuV
	 AXLZa+qtjrEsknZFq/t5Y2pVZLAi29eb+7Kro+ogK7ekCZNCOgDrKvwsgU9bfh0PCSGcx
	 ojkGn/v6cmgmmCQQjyDKHOU1PzAQfVL+/8A1stPr8gnC0f8FWMHQj9gCfESFjlaTlzO0y
	 QvA5u8OgxLjaAUUbvQM+e1/YUx9zjbCtk133K9O/5SarjdBsd6uqjRJui/ApwxWNiiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LqyaU49g;
	arc=none smtp.remote-ip=91.218.175.56
Received: from mta0.migadu.com (out-56.mta0.migadu.com [91.218.175.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F7D606A333
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 22:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F7D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LqyaU49g
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MO3gDJhKvqKwCu+ScrjfCIrf0a/H9t48bXMwW4G/buY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797979876; v=1; x=1798584676;
 b=LqyaU49g2OugSS4GDmp5v7UJOtKCpjMvkfH0u0K/8/7+/Ss+oPEBbAqMQUJfoZOk6hfBGdJI
 /gtGguL8zr/nZdlEUfn/DLSEd0vfPUj51WrRDyOOkxLrUeyn6wS0AwVjqsltSGSR7DgZ4RFalRi
 lgOHUsZQVlLqRPxNEQN3fuYs=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2cc069afb8447558;
	Tue, 22 Dec 2026 22:51:15 +0000
X-Mizu-Trace-ID: 2cc069afb8447558
X-Migadu-Flow: FLOW_OUT
Message-ID: <1e73b6d3-6eeb-4de7-a47f-6bd1838b9152@linux.dev>
Date: Tue, 22 Dec 2026 14:51:07 -0800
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
Subject: Re: [External] [PATCH 0/7] drivers/perf: riscv: Fix various issues
 reported by sashiko in counter delegation
From: Atish Patra <atish.patra@linux.dev>
To: yunhui cui <cuiyunhui@bytedance.com>, Paul Walmsley <pjw@kernel.org>
Cc: Anup Patel <anup@brainfault.org>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Charlie Jenkins <thecharlesjenkins@gmail.com>,
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
 <CAEEQ3wnfO97pc5tTCjrw0H7aWEw9uCgEtvV2WhneHCC0nSE8EQ@mail.gmail.com>
 <821fcc22-5390-4dd1-a03a-46c18d257f04@linux.dev>
Content-Language: en-US
In-Reply-To: <821fcc22-5390-4dd1-a03a-46c18d257f04@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/22/26 11:47 AM, Atish Patra wrote:
> 
> On 12/22/26 2:38 AM, yunhui cui wrote:
>> Hi Atish,
>>
>> On Tue, Dec 22, 2026 at 5:33 PM Atish Patra <atish.patra@linux.dev> 
>> wrote:
>>> Address the issues reported by Sashiko's AI review [2-5] against the v10
>>> counter delegation series [1] currently in riscv/for-next, as noted in
>>> [6]. Most of the issues do not affect any regular functionality but 
>>> are needed
>>> for correctness and to avoid unintended side effects of 
>>> misconfiguration.
>>>
>> The seven Fixes tags point to v10 commits in riscv/for-next.
>> If v10 is reworked, those commit IDs could change. Is the idea
>> for the maintainer to fold the fixes into the corresponding v10
>> commits, or to send them upstream as separate commits alongside
>> v10? My understanding is the former.
> 
> I am fine with either way. The fixes tag are temporary because
> I was not sure when Paul is going to send the the PR to Linus.
> 
> If this series misses the merge window, then the fixes go in RC
> window and fixes tag will be updated as per the shas present in 7.5-rc1
> 
>>
>> Since v10 can still be updated, could you send a v11 directly,
>> with these seven fixes and the earlier patch
>> "drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase"
>> folded into the corresponding v10 patches? That would give the
>> maintainer a complete series to pick up and let us review and
>> test the version intended for upstream.
> 
> That's what I said below and sending v11 soon.
> 

The 7.5-rc1 PR is already merged in last hour. So I will squash the
"drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase"

and send v2 so that it can be sent for rc fixes.

> 
>> Thanks,
>> Yunhui
>>
>>> This series applies on top of riscv/for-next independently of [7].
>>> Pre-existing SBI PMU bugs (such as the unprivileged exclude_kernel
>>> bypass via config1) are left out intentionally and will be a part of
>>> a follow up series.
>>>
>>> The patches end up in a bit larger cleanup that I expected so I will
>>> squash these to v10 and send a v11 in case Paul prefer that approach
>>> as well.
>>>
>>> Tested in QEMU with OpenSBI across SBI and counter delegation modes
>>> (non-retentive idle, kdump, KVM with/without SBI PMU, and SBI v2.0).
>>> RV32 changes are compile-tested only.
>>>
>>> [1] https://lore.kernel.org/r/20261211-counter_delegation-v10-0- 
>>> f1cf3eba83ab@meta.com
>>> [2] https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
>>> [3] https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
>>> [4] https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
>>> [5] https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
>>> [6] https://lore.kernel.org/r/4ea46c9f-8b54-4d53-925a- 
>>> ca541548366d@linux.dev
>>> [7] https://lore.kernel.org/r/20261215-riscv-pmu-restore-sbi-fixes- 
>>> v1-1-c4fb790358e7@meta.com
>>>
>>> ---
>>> Atish Patra (7):
>>>        drivers/perf: riscv: Fix cyclecfg and instretcfg writes for 
>>> counter delegation
>>>        drivers/perf: riscv: Fix legacy user access with counter 
>>> delegation
>>>        drivers/perf: riscv: Reject raw event codes wider than hpmevent
>>>        drivers/perf: riscv: Fix counter state inherited across kexec/ 
>>> kdump
>>>        drivers/perf: riscv: Reprogram delegated counters after suspend
>>>        drivers/perf: riscv: Handle missing or pre-v3.0 SBI PMU with 
>>> delegation
>>>        drivers/perf: riscv: Unify counter mask lookup and fixed- 
>>> counter selection
>>>
>>>   drivers/perf/riscv_pmu_sbi.c | 279 +++++++++++++++++++++ 
>>> +---------------------
>>>   1 file changed, 144 insertions(+), 135 deletions(-)
>>> ---
>>> base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
>>> change-id: 20261216-riscv-pmu-cdeleg-fixes-52a4d8d03a32
>>>
>>> Best regards,
>>> -- 
>>> Atish Patra <atishp@meta.com>
>>>
>>>
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv

