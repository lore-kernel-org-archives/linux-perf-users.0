Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968842;
	b=jVPrqchFdOeij/QzjORHBUxMcvxQk+h0VwlW8aL2dcDyxjYJRFpHD/YOcRLVvDLsnf/i
	 CFH68bfM4X/rgEUig592kFNhCWc/jFVXrXk7d+n+E2JZWjQRpTo8ChddzccjnC2vGzbTv
	 fJWtOv4x9qZ9IJw9kPhK4zEjw8OKBDBPNY7JDsOZ53VMJl8g2BxRraWz80tMTPpHj1ztw
	 uvqGjVew7tW6btxAjgt9LDBTi41aqKsZkQ4J748ch4iK9gGnGIKF+xiqSrWNIhDHGzD7j
	 7+0JBM41LilkQp9FMmmtirPnDG9CLx1qP2Ix6o/VM0JJYsgLQTmtnGNgY8A6xFs4+mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968842;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=gDy08Dxqt5M8gRBKgMZB5Mgc9/NWs5qPQfcOCih0LUY=;
	b=cW2T2P6fNTq2K/ET3y7TNo3nYMGqfTyFj8dhVNxKCbFkjqLdUpreuTNwoimQDrAZ94x0
	 McvQ3MhA5ggF37jGKgV25OsXEPp/fhuRGId3pfZZvV+pUAQMgndfbRCIaZ1HhuwzD/RSN
	 /z5g7++N2Y1v3NgppxdesQoQCsJGT9/G/OygLo1g2a197n1tWzvTsQ9/VMfVz2eRbXsPI
	 CzRRClZzrz/QZVcIYDEhWBwrnGNhktNdSwYrvjZ+Ol09lszWwJrpFSoaCalMCUpiVWA/u
	 qWM1IbTp0vTWc73+qdulxy3sTc22lZJVwv3o0QQ4OGZaqc5+Te60z3BU7gQ32M7b6Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ObwV9I+h;
	arc=none smtp.remote-ip=95.215.58.246
Received: from mta1.migadu.com (out-246.mta1.migadu.com [95.215.58.246])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05EA606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 19:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ObwV9I+h
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Fs6cX6VlDiHjrJdPjpAc23cQTAzp1rjzntJa0AW146g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797968838; v=1; x=1798573638;
 b=ObwV9I+h7ZXCjqEyl3ZNL9GIxI/ErPKh/Tlpwg4RcaBqnooQqvBUTOOQQOPi8E1SCLqT2Wgl
 QiFcTmVxGsAxZn/9zdksIgQPHv1HpcWw4qau0A/PtluhBE4SViT9QD17aZpAQ3IOkyRzFJQapcV
 2CkmD9ORIRImmWdEs3U+ePcg=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9c90cb4060db6ef8;
	Tue, 22 Dec 2026 19:47:18 +0000
X-Mizu-Trace-ID: 9c90cb4060db6ef8
X-Migadu-Flow: FLOW_OUT
Message-ID: <821fcc22-5390-4dd1-a03a-46c18d257f04@linux.dev>
Date: Tue, 22 Dec 2026 11:47:12 -0800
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
To: yunhui cui <cuiyunhui@bytedance.com>
Cc: Anup Patel <anup@brainfault.org>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>,
 Charlie Jenkins <thecharlesjenkins@gmail.com>,
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Atish Patra <atishp@meta.com>, Sashiko <sashiko-bot@kernel.org>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
 <CAEEQ3wnfO97pc5tTCjrw0H7aWEw9uCgEtvV2WhneHCC0nSE8EQ@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3wnfO97pc5tTCjrw0H7aWEw9uCgEtvV2WhneHCC0nSE8EQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/22/26 2:38 AM, yunhui cui wrote:
> Hi Atish,
>
> On Tue, Dec 22, 2026 at 5:33 PM Atish Patra <atish.patra@linux.dev> wrote:
>> Address the issues reported by Sashiko's AI review [2-5] against the v10
>> counter delegation series [1] currently in riscv/for-next, as noted in
>> [6]. Most of the issues do not affect any regular functionality but are needed
>> for correctness and to avoid unintended side effects of misconfiguration.
>>
> The seven Fixes tags point to v10 commits in riscv/for-next.
> If v10 is reworked, those commit IDs could change. Is the idea
> for the maintainer to fold the fixes into the corresponding v10
> commits, or to send them upstream as separate commits alongside
> v10? My understanding is the former.

I am fine with either way. The fixes tag are temporary because
I was not sure when Paul is going to send the the PR to Linus.

If this series misses the merge window, then the fixes go in RC
window and fixes tag will be updated as per the shas present in 7.5-rc1

>
> Since v10 can still be updated, could you send a v11 directly,
> with these seven fixes and the earlier patch
> "drivers/perf: riscv: Restore SBI PMU fixes lost in a rebase"
> folded into the corresponding v10 patches? That would give the
> maintainer a complete series to pick up and let us review and
> test the version intended for upstream.

That's what I said below and sending v11 soon.


> Thanks,
> Yunhui
>
>> This series applies on top of riscv/for-next independently of [7].
>> Pre-existing SBI PMU bugs (such as the unprivileged exclude_kernel
>> bypass via config1) are left out intentionally and will be a part of
>> a follow up series.
>>
>> The patches end up in a bit larger cleanup that I expected so I will
>> squash these to v10 and send a v11 in case Paul prefer that approach
>> as well.
>>
>> Tested in QEMU with OpenSBI across SBI and counter delegation modes
>> (non-retentive idle, kdump, KVM with/without SBI PMU, and SBI v2.0).
>> RV32 changes are compile-tested only.
>>
>> [1] https://lore.kernel.org/r/20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com
>> [2] https://lore.kernel.org/r/sashiko-outbox-263201@kernel.org
>> [3] https://lore.kernel.org/r/sashiko-outbox-263247@kernel.org
>> [4] https://lore.kernel.org/r/sashiko-outbox-263282@kernel.org
>> [5] https://lore.kernel.org/r/sashiko-outbox-263325@kernel.org
>> [6] https://lore.kernel.org/r/4ea46c9f-8b54-4d53-925a-ca541548366d@linux.dev
>> [7] https://lore.kernel.org/r/20261215-riscv-pmu-restore-sbi-fixes-v1-1-c4fb790358e7@meta.com
>>
>> ---
>> Atish Patra (7):
>>        drivers/perf: riscv: Fix cyclecfg and instretcfg writes for counter delegation
>>        drivers/perf: riscv: Fix legacy user access with counter delegation
>>        drivers/perf: riscv: Reject raw event codes wider than hpmevent
>>        drivers/perf: riscv: Fix counter state inherited across kexec/kdump
>>        drivers/perf: riscv: Reprogram delegated counters after suspend
>>        drivers/perf: riscv: Handle missing or pre-v3.0 SBI PMU with delegation
>>        drivers/perf: riscv: Unify counter mask lookup and fixed-counter selection
>>
>>   drivers/perf/riscv_pmu_sbi.c | 279 ++++++++++++++++++++++---------------------
>>   1 file changed, 144 insertions(+), 135 deletions(-)
>> ---
>> base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
>> change-id: 20261216-riscv-pmu-cdeleg-fixes-52a4d8d03a32
>>
>> Best regards,
>> --
>> Atish Patra <atishp@meta.com>
>>
>>
