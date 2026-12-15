Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359527;
	b=FIhvOJbgdjuwugkDKIpwS5qSpSCw8pOLIkg1wP+Zm09F55fI/3mNlaclAREVKTtIt7uk
	 89GyEhrACaM5d5MjbAXN0U9ppWQAkEARd6R8xI6MYWEIwRtS+5iBtf4UMQoWKXWNHl7dM
	 4WI0AFHDBFTzw0laZSO74dvf44YffD1hVxKudBZ7VpoDVsmi0Em2rnwcV/AuhZyP4UvVM
	 Pp7fc6snvcunc4xqSzkq+CPUH8eZJYDX1pobglqxr7hIgP0yFTAHL32tgvWwQl5wCOVzu
	 3Y8YDFFgEqVC34R08qhUICN0q9ZXIbWAQZKO4bY4rzywzQ8ioSKb7hargaguZGk57tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FLgHk1ldtlfzjK0J23PDk8y1uh47IQQP9utn6CqFBQk=;
	b=GNWpmAskDITcmCr2l6XslPOy3+6DARxd5PAEg+ed3QfxK2XPJXodaWhoa3KqHKCXdJ9F
	 Kex2qk67awbG2PRSNps7W+0JWMGV4mSY55IzvDyL203tVvScarsge3QiB6sU8U4oQL28K
	 oypBG72UIqe7OqD+QpFLtv6RoZshgyoXBam73sAsPNNpcOZfk7Elcq2HtytJj0BqKKD5k
	 jGnGjdi3X1zGa7IaKMqVkr9x5US2atVxQtcx1HyK/1/Gj+Est+PZ/MTc95Y6NSHZ9x+f8
	 r7CYMseViK5oJ9iiiB7Bb/pFTJGNxmUbmUCZ+2b2vm1eenUrDNW4QBbKJb4yRsOvcNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FT1O9dhK;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59921606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 18:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59921606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FT1O9dhK
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso920800f8f.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 10:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797359525; x=1797964325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLgHk1ldtlfzjK0J23PDk8y1uh47IQQP9utn6CqFBQk=;
        b=FT1O9dhKKiqnQJq+KVZ5KpguLseZNkxPkvyPDqOZXDDmN6ufadTupOxuX0fsWnRzAB
         yRgWtPOlsXYr1IRQhXH8Sde64/JiFC9NuF2FP4Uflr96zT+pQwLlKmbeJD7d4B8gkDxO
         NYlFe21QwBn3YDldRak9sUpNVXTxoleidxJ+pS+Jd4n+hKoEOUW5vAMuLJrikKGyD8im
         Sft0IYY+HtS8e7bGipSJLEJLpuihM/kQTc7I9RSU1f/G9iq9Wk5Azjk1pUBbPbXipTEN
         o/YJZcYZXKKPtPkYyDPlhjD50hQrhgvMMOcshyWl7PiW26p0MGa2draI3JcWL9eQ9dxW
         goug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359525; x=1797964325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FLgHk1ldtlfzjK0J23PDk8y1uh47IQQP9utn6CqFBQk=;
        b=kxZAQyDlnlivx2Ri54nilo/wxl5QcBrsSS69tW7DmQf2uzAgMsStGh+KxPCmsZM3Lk
         w3Q0rT1HBQNSCOcKVqFgC2VhCAdodXxwUekA3tkA41yPbX9ilDmgOd7MebPlG6rBOduw
         lwhooV2vrHgi3EGEfIzkUDQQt4eg/XF17zdTsr6fUFRezXRTCc605/8rcQm8Z7RbAfnQ
         SMkG3h56thV1iAo/u0qdHkYdky24wTlAKedJoeKIeiGpUyP9Av1TvNgqRxGXEQvqj4XG
         oVQSKhTmP0z9ZR0ECR4ZeVQYOtKWIcy/r+QDwKnEMJITjTkl6+aQgF4ixjj5Dv6T+r1n
         jp3A==
X-Forwarded-Encrypted: i=1; AL+hErGbHC4wAZQrK3DODi7y3IJQryCFoEeaCUadDEAvlmzvqMHLibaWJGPqxHSq05pTBpxqzE5fhHnxgmGfmbb5m3+e@vger.kernel.org
X-Gm-Message-State: AB4q+uFoiHkt1Ev6X/c0YLRAVZMeJ8o0B627KJTWbW/pJYJS4miH7jkj
	K4MLN6mzAMR337zTHwl6GbAJLV+350YgZazJn7Xmh1hRmxDE5+zuoJqQwigqLtJX4BM=
X-Gm-Gg: AZFdTZfv/wYh6PmNZlIdW/k8FwGyY3NaosAoYUOjcwuz0oxPoLZkpd7jmkHemTFpGAs
	szgTdqnY2of/slF0EkcRUpmtJ/Z3Z2F1oH/ZgzD+btFcoi5fNJzyzWW6BX3r7LYFmjFxjtZRySG
	woLV9HEZruYTCxNAvDMhzCkstjwmo5lRmbsehhXdzXcsWmjjtj90j9bRYp2xUv6r1Ov3YO2FMty
	gkxJvTDyYrH/IKp+3hVas704P/2RPbtG2i2NlDYuOxHOWLG7P6JWN7LRNsrEKuC4d/kuSNnca8F
	KstLCJWPMFyp8iwJqGyZK8YxE4yI5WJwX9+8cUcpPhH6mEldgQvk/wpSrQf0nN31vM9gA/YiXJ5
	SOwxlfnufWfk7kR43CTTR9Z2aBqKezOtaDd1M3Rk8IxYPz5e5UUVRoa8fEHWmaajQ4/w16KN2B2
	gPMRo9hTROKtYgij3r4pwrW/XqYepBXF+VTOm1tnlxH+b6IEeuV1LxWquW4RMPVyEn8CfbUIx0C
	Hnt6XAPJw2YfF+9LTZINyS2A8a+MLMKOGA2DNy7B4ky/9AicZPIf0BwNtNGYagNNfeO3Ja486nL
	Mc7BQiYv+iet4QLqam00a46mZ5W+iZu5dk4CyrzOcRzMzRRaiMrOR/Ae
X-Received: by 2002:a05:6000:240f:b0:4e9:94b2:7bf2 with SMTP id ffacd0b85a97d-4ea5d84795cmr134980f8f.35.1797359524819;
        Tue, 15 Dec 2026 10:32:04 -0800 (PST)
Received: from [192.168.1.183] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f25a5sm139938f8f.45.2026.12.15.10.32.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:32:04 -0800 (PST)
Message-ID: <eef5d48c-c7f8-4c3a-8982-10d8ec854e3d@linaro.org>
Date: Tue, 15 Dec 2026 18:32:03 +0000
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
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
To: Puranjay Mohan <puranjay12@gmail.com>
Cc: Leo Yan <leo.yan@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Kunal Pathak <kupathak@meta.com>, Andrii Nakryiko <andrii@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
 <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 15/12/2026 16:33, Puranjay Mohan wrote:
> On Tue, Dec 15, 2026 at 4:13 PM James Clark <james.clark@linaro.org> wrote:
>>
>>
>>
>> On 15/12/2026 16:02, Leo Yan wrote:
>>> On Mon, Dec 14, 2026 at 06:32:14AM -0800, Puranjay Mohan wrote:
>>>> BRBCR_ELx.FZP is set for every branch stack event, so the branch records
>>>> stop at the counter overflow, while the sampled IP and callchain are
>>>> taken when the interrupt is taken. Branches in between make the newest
>>>> branch record disagree with the callchain leaf.
>>>
>>>> The freeze keeps the overflow handler's branches out of the records,
>>>> which only matters when EL1/EL2 branches are recorded. With only EL0
>>>> recording enabled, neither the handler's branches nor the exception into
>>>> it and the return from it are recorded, since exception and exception
>>>> return records are only enabled together with kernel branches.
>>>>
>>>> Set FZP only when the merged BRBCR value, which is shared by all events
>>>> on the CPU, enables EL1/EL2 recording.
>>>
>>> I agree this improves user-only profiling. The kernel is a prohibited
>>> region for BRBE, and the PMUv3 driver already leaves PMCR_EL0.FZO clear,
>>> so counting can continue after overflow. Leaving FZP clear as well lets
>>> BRBE record branches up to IRQ entry from EL0, consistent with the
>>> sampled IP and the FP callchain.
>>>
>>
>> Aren't there use cases where you do want it to stop exactly when the
>> overflow happens though? I thought the whole point of FZP was that there
>> was less skid, unlike taking the IP from the interrupt handler.
> 
> Right, with FZP the branch records stop at the overflow, so the branch
> stack has less skid than the IP. But the IP and the callchain are still
> taken at the interrupt, so the sample describes two different points,
> which is what llvm-profgen rejects.
> 
>>
>> I'm not sure if we can remove this unconditionally. It also makes the
>> results inconsistent because sometimes its set if someone else is
>> running a kernel event, and sometimes not, but with no transparency
>> about which version you are getting.
>>
>> Should we not have some kind of opt in option, which then causes other
>> incompatible events to be rejected?
>>
> 
> That makes sense. Intel has something similar: it clears
> FREEZE_LBRS_ON_PMI in call-stack mode (to avoid LBR_TOS corruption
> rather than for consistency), and events with different LBR filters
> can't be scheduled together.
> 
> For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
> it together with kernel branches would fail at event init, since the
> handler's own branches would then be recorded. An event with the bit
> would not be scheduled together with branch events without it, the same
> way as differing LBR filters on Intel, and a group mixing the two
> would be rejected at open. Without the bit nothing changes. Does that
> sound right?
> 

I think that sounds ok. The only question then is deciding which way 
should be default. You could argue that FZP unset is a better default, 
because it fixes issues like you are having. But you could also say that 
it would be a breaking change to be default because existing users would 
expect it to be set.

>>>> With FZP clear, BRBE is no longer
>>>> already paused when the interrupt handler calls brbe_disable(), but the
>>>> ISB in the PMCR write that follows it still orders the pause before the
>>>> records are read, so only the comment needs updating.
>>>>
>>>> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
>>>> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
>>>> bogus traces with the freeze, and none without it.
>>>
>>> A side topic, could llvm-profgen also check the callers if the leaf
>>> doesn't match? This might help with kernel profiling, where FZP
>>> stays set.
> 
> I think walking the callers would recover the samples where the program
> made calls after the overflow, but not the ones where it returned from
> the function the branch stack ends in. Kunal can say more about the
> llvm-profgen side.
> 
>>>
>>>> Suggested-by: Kunal Pathak <kupathak@meta.com>
>>>> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
>>>
>>> Seems it is good to add a Fixed tag, as Sashiko suggested.
>>>
>>>> @@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
>>>>               }
>>>>       }
>>>>
>>>> +    /* Freeze only if the overflow handler's branches can be recorded */
>>>> +    if (brbcr & BRBCR_ELx_ExBRE)
>>>> +            brbcr |= BRBCR_ELx_FZP;
>>>
>>> Could we spell out why leave FZP clear for EL0-only recording?
>>>
>>>           /*
>>>            * Set FZP when recording kernel branches to keep the overflow
>>>            * handler's branches out of the buffer.
>>>            *
>>>            * For userspace only recording, leave FZP clear. The kernel is
>>>            * a prohibited region for BRBE, so recording stops on IRQ entry
>>>            * from EL0. This keeps the branch history consistent with the
>>>            * sampled IP.
>>
>> I think this doesn't get to the end conclusion:
>>
>> "... consistent with the sampled IP, which is taken later when the
>> interrupt is handled, not when the overflow happened".
>>
> 
> Will do in v2. The comment will tie FZP being clear to the new bit and
> include the point that the IP is taken later, when the interrupt is
> handled.

