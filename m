Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973694;
	b=mIBeBdyCzIP86mZ1jCyc4SF7XriNKBvM121Pr0SPGXpy+7OSv8xNaeCGi6d7ceRAItZa
	 sl/Q+oYKn8exuFXzSZQsRDgL0L7tev5adbsL/V9VcdwbZ8WAg8otYgN/Spv0eDJUU/FLP
	 ujhCFxlevIHqZqy29TOs/vMEaC07uEzKUDwX17/BhEzV6D7nq61X4yYomht5bTtsVYgyX
	 8JeoVHqjeghRp36nCH+k+RTmDg8BTtZlVQ65qF2kHicjVuSc7eSE5vA6Zn5nx2Te+RNUz
	 DLGXUUsDv3vee97Qf/ppd6ZSH/jFfiVEPmiFCFYXqUpjsQoZoS7v72vk8rtnSfrJNAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973694;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WDP5NBqJdb27N/Xho2FLJWtQlwoOhdG+hDWtQBtQiQg=;
	b=dRJuSia6p3GgTu5ldejISwsVbo7MR8fsfrFBjgoDmti+aMbs3Ge4jGICw4uq9NhLcoOT
	 CL+IHUhnBRZmzTxI8ezFelj+YPAUDcQ2SShQEF/L7a5nY1mCvZ1QJf4G9Y947BT6osyka
	 uigUv6smSlSeTUQwhNuCOT1WQZZfwiRvtDlUjDFK1TvVem7TKV2yBOxuWbZ+Cj63vMnC2
	 xTdaTDUKVCuy/5Vwo/Pwoup8aV5fJzdAZ3PeyBRFAr9YeAChBLzqdtEOnrn4OKHCfh/pW
	 LL6yO8kctFNWpu61xODD6qXL8fH2QCMw3JaDxoo1io4pWWxuNvBXrbaWxhoUxVfYHUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VoZEdO3F;
	arc=none smtp.remote-ip=95.215.58.141
Received: from mta1.migadu.com (out-141.mta1.migadu.com [95.215.58.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A82D606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 07:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A82D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VoZEdO3F
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=E7GfxTJgcye98zKklsO2jmOWd8Yf5oKCm4U3MPLf8i4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796973692; v=1; x=1797578492;
 b=VoZEdO3FjGAxVyQXS+eYxhajjk7k8NFrh3vlRR4lVLKTRmG2l9GQneGXBO0A7n54whNWqYai
 pP+0YhL8xOopUo2Zc7V28dyggaEv4g9yXty1u29UHeg7MwRAauyZuV9j01gLHTC/Py7nwktRhh3
 +e7mBNVeGvHt2RVG6Xra2Np4=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ff050886e6aeaf9b;
	Fri, 11 Dec 2026 07:21:32 +0000
X-Mizu-Trace-ID: ff050886e6aeaf9b
X-Migadu-Flow: FLOW_OUT
Message-ID: <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
Date: Thu, 10 Dec 2026 23:21:23 -0800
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
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: yunhui cui <cuiyunhui@bytedance.com>,
 Yicong Yang <yang.yicong@picoheart.com>
Cc: anup@brainfault.org, will@kernel.org, mark.rutland@arm.com,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 thecharlesjenkins@gmail.com, linux-riscv@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
 <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
 <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/10/26 7:46 PM, yunhui cui wrote:
> Hi Yicong,
>
> On Thu, Dec 10, 2026 at 4:44 PM Yicong Yang <yang.yicong@picoheart.com> wrote:
>> On 2026/12/10 13:50, Yunhui Cui wrote:
>>> After unbinding the riscv-pmu-sbi driver and attempting to bind it again
>>> through sysfs, a subsequent perf_event_open() dereferences NULL in
>>> pmu_sbi_ctr_get_width().
>>>
>>> The built-in driver initializes a single PMU at boot and has no remove
>>> callback. Unbinding therefore leaves the original PMU registered.
>>> Rebinding fails with -EEXIST, and the probe failure path frees and clears
>>> the global pmu_ctr_list still used by the original PMU.
>>>
>>> CPU PMU drivers generally do not need manual binding or unbinding. Set
>>> suppress_bind_attrs to disable these sysfs interfaces.
>>>
>>> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
>>> ---
>>>   drivers/perf/riscv_pmu_sbi.c | 1 +
>>>   1 file changed, 1 insertion(+)
>>>
>>> --- a/drivers/perf/riscv_pmu_sbi.c
>>> +++ b/drivers/perf/riscv_pmu_sbi.c
>>> @@ -1587,6 +1587,7 @@
>>>        .probe          = pmu_sbi_device_probe,
>>>        .driver         = {
>>>                .name   = RISCV_PMU_SBI_PDEV_NAME,
>>> +             .suppress_bind_attrs = true,
>> reason for not fixing the legacy driver as well? the
>> issue also exists there.
> In my opinion, the legacy driver may be cleaned up separately later.

I think it's time to remove the legacy driver altogether. It was added 
because there
were not many platforms supporting hpmcounter at that time.

I think there are enough boards available now-a-days in RISC-V that I 
doubt if legacy
driver gets used at all. I am all for deleting it completely.

I will take a stab at it once the counter delegation series is merged in 
7.5 unless someone
objects to it.

> Thanks,
> Yunhui
>
>> thanks.
