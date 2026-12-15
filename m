Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351182;
	b=xekDGtRZiq/7rrH26RnAuId18wXOOOjbQq55x8/an3dsoJWGxLnxIgkhztUMXgj1AK1R
	 PRpTQBBmP6aUqDJt2yEh/JpvonbIIDekcLAUp4vvqAW410+ZMaHUUBnF7PHZMUodrF91g
	 XuIUtLEvlr/JWVGeFhaDqGkzTG9hZOrMG6ju9CzuTTHYcV/4QANCMOhTWol6cnkuxYl4n
	 +LYQKokG3S41GqgCh9DoN1CzZP8LGxOnmGMNdC29Mi/ELlNDh/SAhR1bcAtQJOFM1Zwfz
	 g/NbjPGJdaVVHNLDU1FBnrUnWHPWRon6wbAq72AFNcLLwCnibgW60jw/RKGHmurNHHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gbe3/y6c8LFFHnZrQWXdQEuYXPrSq0FpIysmBoK4vy4=;
	b=hp+Z6LpopwmWTc+onTHNmgIoOvN2rNRRn0S++5DBGAfytpeGF5atr54fWBzqoBwARLex
	 GETjkFrr4X+XusBvP5F9H+olsvBAm0Rj9T2Rp05qDGsbKWraMVYE5YjZUN8syyphm7Qou
	 VNeerTiaHdurqe3WdSg9KAc0q0gy1Is+gf7k49m+nH3VUeJQtJo+a8wRPad/KNGixqh4A
	 rk4W30wNo46JI6ngYHDXUeU+YbPe3qWUzHD0q/X3pjUxpeBWGJh+CAbxflvjscLhXuJ1N
	 YuVScMoCPidq6hWg3iDbOts3tEWEo0DgO9BmBZPUPVsR/AQtrYNEAgKKPBpJAxKWuzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l3nkDN09;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8276B606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 16:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8276B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l3nkDN09
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso8793925e9.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 08:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797351180; x=1797955980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gbe3/y6c8LFFHnZrQWXdQEuYXPrSq0FpIysmBoK4vy4=;
        b=l3nkDN09ZJqMLseXMF9YGSu3a7bgabC5+45VZC8wSaLOfnNDF/jWumvG56565wBWKK
         mLHe0yKvjnn5W+0YTojG8ezLBxTFQSjY1qvxET6UdaiHkGMOxp+kbyJ9kxIfy8vnNDUd
         qO/He/5r+3duTCpj2JTaOLAZkquCwJBzlTrZVraVE97/G50a+OdU44TbvO3ps6ifRh/7
         qR+DhI3peZnasibRNbnafEGe9UZB/pp0x7bXK0ybeQZVH8+22A+Q3W1CF3b28bgE9fWk
         blqBq4HSE3bPOHdqO42lGjjhIr4q9C/bLqkfbvLJ+UHf2h+cHjHIoMjSCLZRw35A4kZi
         241g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351180; x=1797955980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbe3/y6c8LFFHnZrQWXdQEuYXPrSq0FpIysmBoK4vy4=;
        b=Y+YqFT9foyvMoVER/Ufb+hJlJVGfUL9Toron4/pb1Lq5zM0YyGjKt56Dn5j2E8j/7f
         8DJuGZW2zGe3sHhsIXsIjBgEm+ifnKJLSC25gwIe66Uc3ZqrlVbhP+2WNaJ28DqJR+Ry
         4hWrXZ2EIblVlJwEPd5wRycGZC/etaLH0zO8wHwT//R55wkJ+uFJi/O+o7z3BxOn4iv3
         dqr1Ew0hF8pE+8LSFvTompUqBagWgRpSu2ESKLEReONtRvXLcVwRHe5pgvI+fi7zqAYS
         oB6GOumjt33Du7fTmn03iqUS7fS6SnA+TdoeB55YpDQszEH6Xo6bSg7mHHvpEgMEbEw7
         0Esg==
X-Forwarded-Encrypted: i=1; AL+hErFRetkPXJUX6TBUBhfqEWgCysRslTUxsniVZ6Xez6+MeJmUvlOimS/CS+jZbl7fNXi0Dynz19EUprAlS9fgWFGh@vger.kernel.org
X-Gm-Message-State: AB4q+uHVJU+pgw0yHkM0fK80lBCjqMwcV66Ls+TBD00//O3yC2a5Gl8N
	27JFq4L1vo/Y3KnhkQCRZoNL+ZUW6cHTnI4oVPfmopd2J3bOmSVy0PiSkTIkKANvo4k=
X-Gm-Gg: AZFdTZcAda4LFbUVLvnNVLP2dKKmDliuNX3mJafoIo4U7QWvuEjGF5/k4qnyMfGtx+J
	0/TVZgGPnO97/OzRXfaW/V+JSZSL7P6IPc2xsStEWi3GRI2St9c5qkKAfy0EYXMooz3rz4JRkMa
	/peD+l3KYmtOrXu0LIExFPOYRVMZ/BSx+NLMvLgnrXjkuMKhnjGXS6cZTu6RrXUGWChb/gaEXw2
	dZTDjlkD5aCLDXghlpxFSqVAztW4sJMcCVHgM0tEXyilGGWiHhvsclk6XFUnAAICPv9+IvESmm7
	E9MEPZRENKlopZtC1LV77jKxG6YdaSBkGR/wHRO5iW3sc1tUL3TvREl/cbMqmNRhWQit/dqNoxV
	itHt5REMM6hqt4fXJqW9hiP2mn5Jjt/i6U3YG4pB6eaHYSBSCYowCBNY4AdXZw1TUSB6I5qJPGr
	qJZYSjan4BsOxVv7DWgTKIJF2d6fRySe03055MF7/x08xzZOa+Q0go7a8IJu1EWWrEz4O1hASYn
	TqswZMDzR5de6/rPU6FsMNDtf0UUp36dX3LtDAoQjgx01kprlc4fWatnNfuCeSlIv/6LD7hteg1
	SvGBNkXFxZci1GPmKRRb9IpYK/ez0wTfx9g=
X-Received: by 2002:a05:600c:83c3:b0:4bd:811d:582a with SMTP id 5b1f17b1804b1-4bd811d5c36mr134279655e9.25.1797351179593;
        Tue, 15 Dec 2026 08:12:59 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9f09adc8esm1720830f8f.21.2026.12.15.08.12.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:12:59 -0800 (PST)
Message-ID: <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
Date: Tue, 15 Dec 2026 16:12:58 +0000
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
To: Leo Yan <leo.yan@arm.com>, Puranjay Mohan <puranjay@kernel.org>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Rob Herring <robh@kernel.org>, Anshuman Khandual
 <anshuman.khandual@arm.com>, Kunal Pathak <kupathak@meta.com>,
 Andrii Nakryiko <andrii@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261215160228.GI7232@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 15/12/2026 16:02, Leo Yan wrote:
> On Mon, Dec 14, 2026 at 06:32:14AM -0800, Puranjay Mohan wrote:
>> BRBCR_ELx.FZP is set for every branch stack event, so the branch records
>> stop at the counter overflow, while the sampled IP and callchain are
>> taken when the interrupt is taken. Branches in between make the newest
>> branch record disagree with the callchain leaf.
> 
>> The freeze keeps the overflow handler's branches out of the records,
>> which only matters when EL1/EL2 branches are recorded. With only EL0
>> recording enabled, neither the handler's branches nor the exception into
>> it and the return from it are recorded, since exception and exception
>> return records are only enabled together with kernel branches.
>>
>> Set FZP only when the merged BRBCR value, which is shared by all events
>> on the CPU, enables EL1/EL2 recording.
> 
> I agree this improves user-only profiling. The kernel is a prohibited
> region for BRBE, and the PMUv3 driver already leaves PMCR_EL0.FZO clear,
> so counting can continue after overflow. Leaving FZP clear as well lets
> BRBE record branches up to IRQ entry from EL0, consistent with the
> sampled IP and the FP callchain.
> 

Aren't there use cases where you do want it to stop exactly when the 
overflow happens though? I thought the whole point of FZP was that there 
was less skid, unlike taking the IP from the interrupt handler.

I'm not sure if we can remove this unconditionally. It also makes the 
results inconsistent because sometimes its set if someone else is 
running a kernel event, and sometimes not, but with no transparency 
about which version you are getting.

Should we not have some kind of opt in option, which then causes other 
incompatible events to be rejected?

>> With FZP clear, BRBE is no longer
>> already paused when the interrupt handler calls brbe_disable(), but the
>> ISB in the PMCR write that follows it still orders the pause before the
>> records are read, so only the comment needs updating.
>>
>> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
>> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
>> bogus traces with the freeze, and none without it.
> 
> A side topic, could llvm-profgen also check the callers if the leaf
> doesn't match? This might help with kernel profiling, where FZP
> stays set.
> 
>> Suggested-by: Kunal Pathak <kupathak@meta.com>
>> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
> 
> Seems it is good to add a Fixed tag, as Sashiko suggested.
> 
>> @@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
>>   		}
>>   	}
>>   
>> +	/* Freeze only if the overflow handler's branches can be recorded */
>> +	if (brbcr & BRBCR_ELx_ExBRE)
>> +		brbcr |= BRBCR_ELx_FZP;
> 
> Could we spell out why leave FZP clear for EL0-only recording?
> 
>          /*
>           * Set FZP when recording kernel branches to keep the overflow
>           * handler's branches out of the buffer.
>           *
>           * For userspace only recording, leave FZP clear. The kernel is
>           * a prohibited region for BRBE, so recording stops on IRQ entry
>           * from EL0. This keeps the branch history consistent with the
>           * sampled IP.

I think this doesn't get to the end conclusion:

"... consistent with the sampled IP, which is taken later when the 
interrupt is handled, not when the overflow happened".

>           */
> 
> Thanks,
> Leo

