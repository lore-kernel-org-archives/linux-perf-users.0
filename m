Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602020;
	b=B3xf979nzQpX/8IxFaokXQ05OqfTCt2Uo84R1jYRaY3OggJz3RL254YhCGzupSi2GiGK
	 RVLqgFdA/9bHZn4KaZE2b4vfmOQcbc3x8VMOpjbH4vjpUSi80jV13P5tHtLdK4+cHby6X
	 NFNxM61g6AFjRPqA1V4p+xFeUN8aCc4I7ttwFV3/aAEkvAm9ICHBDKKlkaPGHT7bMnZin
	 ee6hQ4kuC0fqncN488cWybA5IajmoFlra+EtlZZlswztLkv7YyQiw4/Wc76nREQC89VBq
	 c07HBzXTSuJgNJoGE7G5hLPq0oc/YokN+mR4ELooxkqJv20A0V5xcpQU7yJa58mk5Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YmeIExV5RCvDSjUZEON9jLBPfLTXlmzHE52AjXBZaGM=;
	b=REoA2jofPktl7hWbil3K9buahtjFEZ1I3qL/PAANnv5v8peL14zPWOZdnSbO2ddbi9YT
	 Dr4F+Z7aEiurut0vBLP4axWpaNvHrBGu2XAOPFr5oCLE21LksSfVuSM77E59tvhRYk4xX
	 x3pyto2B85hL2zYRCNLe2UpRl4bvY+WkBhhv1ZjHtolEZx6tKuEwzpVdotCiFLi06rdad
	 7pm4dYIVH7jNosazvwdFgFYv5lcloyczSbFtOlgq1xwu9vNaN8MafYq73ezm8ExWfgpfy
	 hg2iviRJnzmGb7XCV8nVFvP8N9jHvRy0NEjxsfr+YlDTI56h4sLIdsuJB2S/2tZ0rKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qh6lWN+U;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4432D606A32E
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 13:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4432D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qh6lWN+U
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so16342225e9.2
        for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 05:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797602018; x=1798206818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YmeIExV5RCvDSjUZEON9jLBPfLTXlmzHE52AjXBZaGM=;
        b=Qh6lWN+UH6a1401I5yx4XERZJxur4OiuKZmbDxwygdbNEqyOmlnMBYf7kaGcOVrGUk
         vVOG3siEtGr1jGpRU1siYWCp+bWFJrDhT08AQmlHgSpOW0vAheMLrBQr7JaRjYtreJsO
         F7nULS3uB+Aki6xtm8lsTdvrhYZGvvu8eXdJnTBmA8uLNq1TqVqoTTzGDfIX2aUFQZ+r
         6TtVSmWs8YxsU8L6ggZdl/GMprVAlICHsdM2ucAKz1YnaFwR/X+HYvKavAe0vyAIGu0a
         JEDC6ujjVIWsIaGeKPtfoXW8JO75M+JRny4oMGqpK3NlFUvxCuNDDVDUKPBI5w+kmkBs
         oq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602018; x=1798206818;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YmeIExV5RCvDSjUZEON9jLBPfLTXlmzHE52AjXBZaGM=;
        b=vbAls/bohCTkPiycWairHr0vBAiDKZsGMLiBhbJEkf/a7sXUZ35SR2ZOnnLf0HhY/v
         4Df2uuWIDSgX6JrjgvMCEp/lMGUSmCY6D8iPR6OLghyGOrrjnmGzGcGDYyjtXsZp0VZc
         rrWIcEwqXpMhKnRLBahijPdkZX8mJTa0HBOz5XSYodZnkvuiyDdM43d6soWEhXgGfIgP
         Z3hRSij47Uo93rxkd8YHr8TPC1LabAcOaGLSpFva5EK46EsCNIH1DvHCBORVQKwBiMmX
         WGnRyLDPYP9V+54gWGGUXJ+PWJ7pIf/NTTsq1l4VKCZII2jt2ZgchYfLON9sazrU2rEM
         U68A==
X-Forwarded-Encrypted: i=1; AL+hErFeQU6pIKUi4VHEmbPO8dml+sUcc4keXkROywOFrU9JSYnf1jEvOSG6sGu4Vj6yuqHe/Xx3oIPIUIM8d0BgpF76@vger.kernel.org
X-Gm-Message-State: AB4q+uFaD+Oow922M6+OZ/+ENjPuseC9gkzq4SDUmP1xPFs8QJXCLijJ
	TOA4bK6+PKDlSPHoNLcwryBbt+ZAcz+a4qDI8WTV9IGckEn/FwyJtHbF/r0WkdBnUCh2yR0ukZN
	+ZM+euxzong==
X-Gm-Gg: AZFdTZeHuPdLB58T657SV7bmpvcdUhTFmFc/8yk41vMoUoa9Ws+w7+0/PY/jvDByu9g
	tJEghl2up+jo7mL2/7v0BtET58cJH4xsMEIq6R+k3kvv8Ly+zM7uDBV+QkgF51cy5X55RkbMsmr
	U2Gr4xkdbsvzMi/Em9sX8QuHrR7p6PMNN7ZuuZKpPvkwvnMeO1rU9zmjrJQVOQy7wn6Xex6xRmi
	OEQv/sQ2/Zm1yZsLHDVe6Sd4O/tAs4w1VO/p99gPbwNWsoE9GaNgREbdulMS5zELw+sbL28MbPD
	+MVP1PyGcSM+yh957Mdbgfmg7Qa59/2WJcIPKvGcz99SFzUOn2p/j465q7lJthIPelExMBuUrpw
	gx/G8TcG54ud41RUknYhTM6VwgZ74wcbqb8huWlpnolZuFYR3qNjtbBMRJ0mkrOeVlOCHBCKCwK
	KuWlSF/k9FmuQmw4cvFPlxiX7ly0UzOFoE4nhn+v/m9fg3XRwNDgBfGFAUSMrjo3QtTH75FeF7Y
	2Zer1+U7BXNeHPSvyOeAzailEB6nlpnvd5Whsg0TOCvBtDGYmxqnxaEfjJPsOYvKt6k6FmTOnbh
	7c0zGgnduURzRwkI6zEXmFKrz/F/07D5CLyf3A5SLd4O90m33UltyiE=
X-Received: by 2002:a05:600c:474a:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bd9df4b05fmr96205005e9.3.1797602018559;
        Fri, 18 Dec 2026 05:53:38 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm204713105e9.6.2026.12.18.05.53.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:53:38 -0800 (PST)
Message-ID: <0d194756-8d9c-4e1c-9f3c-34c505431ec5@linaro.org>
Date: Fri, 18 Dec 2026 13:53:37 +0000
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
To: Leo Yan <leo.yan@arm.com>
Cc: Puranjay Mohan <puranjay12@gmail.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Kunal Pathak <kupathak@meta.com>, Andrii Nakryiko <andrii@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
 <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
 <20261215184917.GJ7232@e132581.arm.com>
 <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>
 <20261218104648.GM7232@e132581.arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261218104648.GM7232@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 18/12/2026 10:46, Leo Yan wrote:
> On Wed, Dec 16, 2026 at 10:26:38AM +0000, James Clark wrote:
> 
> [...]
> 
>>>> For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
>>>> it together with kernel branches would fail at event init, since the
>>>> handler's own branches would then be recorded. An event with the bit
>>>> would not be scheduled together with branch events without it, the same
>>>> way as differing LBR filters on Intel, and a group mixing the two
>>>> would be rejected at open. Without the bit nothing changes. Does that
>>>> sound right?
>>>
>>> My take is this patch effectively reduces the rejected samples for user
>>
>> Only for this specific use case though.
>>
>>> only recording. When both user and kernel branches are recorded on the
>>> same CPU, this patch keeps FZP set as it is today. Would it be a
>>> reasonable trade-off to avoid adding a new ABI?
>>>
>>> Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPUs
>>> that support it, potentially reducing the mismatch cases.
>>>
>>
>> It's hard to tell. I'm 50/50 whether it makes sense to make this change or
>> add a new flag.
> 
> The PMU driver leaves PMCR_EL0.FZO clear, so counting can continue

Yep clearing FZP makes BRBE consistent with the PMU counters, so I'm 
also leaning towards V1 of the patch now.

> after overflow. When BRBE records only userspace branches on a CPU,
> the kernel is a prohibited region for BRBE. With both FZO and FZP
> clear, user-only counting and branch recording can continue up to
> IRQ entry from EL0, consistent with the sampled IP and FP callchain.
> 
> I'd also consider whether llvm-profgen could safely recover rejected
> samples by checking callers. We'd need similar support for kernel
> profiling anyway, and it might help us avoid adding a new ABI.
> 
> I lean to this patch, but I'll leave the call to the maintainers.
> 
> Thanks,
> Leo

