Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035372;
	b=LV6QxsEj+AQqI8C9U9WbV75Mllo/wpoSomdFU/P8Tfas9iQgDgObh2DcoTF485fKISSN
	 jopCsUWzZB00iQ8WIaBJ5AYtNZmKK28zZrfuk1/kOnpdv483KS7dRGyo0OfGpLC7rjy2S
	 VR9dDrKwlO/4A+CmTjc9kvxTmaT4AmkY1RHaBxtxjpU5JJxWo5T+PgQT7uLnCvfAyJEc3
	 q8GbwC7Wigj2Bgb3gK8qUYuDZfO0LS5R6fojRbsKjVUAm9hI1/TNsH1VGuTcgY+T1CBOW
	 PDmIm5qgAml7NoqSQyx/DRqXcBk/UrMEXvMTOPBBCxge4+sFbkLhdVogC8sGkbPe/9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nri9SJQ4KYKqugozf0mDSD2zXcmyiYzCvEcOIXd2SyY=;
	b=iyMJY+17XB+93lsOtXkeDoh4kMXPdsPWOUGa6+s2HTZkbCIocbxYTwYiioFGWRKgvDYK
	 2JakpMCSveJ+NPwARbH9cbK1ZX4GYPaGbndWAtP8M2yRjdvhArg0RECrYJGggOokN8JEc
	 M6bNgC2PakMw4BAKi6Gyloxz+2A0Wrf+lZVl6xYlLQpzo32lJ7OofsEKt6rw8Xe1Hs1Iw
	 4Yu7eg5PTPru9b+gSxryTWoP7nMO8SirF0bRHSvbJsa5ZGufItTug8MwfBgLZ9XNUiR0m
	 PipISU7HpLx/SNn8uB7TZ/L/Z7XFwpS3+Y5FFHySKYg07IFk5XruPnEVVGBnI0wQlng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hgPfQICM;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9DB606A32E
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 10:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE9DB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hgPfQICM
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4720183f8f.1
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 02:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796035370; x=1796640170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nri9SJQ4KYKqugozf0mDSD2zXcmyiYzCvEcOIXd2SyY=;
        b=hgPfQICMR1ZPHfVMIeIJ6ZAb0FjRmeeQCgAUk19MgRzh+hj3opQhRgWcmQtdqxgXMo
         EjZdj4aTPBUf+km/tRy4+IOSAw8fsU5tOfXGAfSpnG2QahUaeKx8l9OmBjk6mV8L9SM8
         XZ+iKz/ylodq73xFFsd2He1CkzFDCJ8UheEBg+cFHI/NeBGU3sam4CmL7xkMYaBjhyjn
         wejifLOqn+mjZAMGsLu5qZ8ZJkkSPjhjGgdf1qd9UC0xA6ktv/vXdhmQc+Qz/YWD5JIK
         7xXelyyXqKo0EI5ADEAuw9x+aTgN7DxoQ8/IdtgwNwt9gDGL52N7n9fMq+pP0yj9U/oz
         tsfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035370; x=1796640170;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nri9SJQ4KYKqugozf0mDSD2zXcmyiYzCvEcOIXd2SyY=;
        b=QahmYsQDOtzb3kexZA8pIjlZEDV9xeRG4OxMAyn15oZZ/YMl6A6eezqoBgHArbRrlj
         aTDr7zNabbi/owyRqwXVRNb8GVP3w53XQj0u4bUnGF8sbcrIICs5vK6mi9DbFxj8tzUk
         sawZQNiwCkJThZBURZXREaYcBycv6qLcl8AWZI48IAeaxNXh8MkEMGE/XxnWKzMzciiv
         5VhRPPBJQQ0b7q/mP/9P1BjqnwlA7Ci5YoYQ1LY+N77iMy+euLyIuORSRmvk9Rcry88a
         FbK+mIMPPDQC12MUFeHh13gScskpKCBhMEA5fnRL3oKyL0EwsILkY8rkA2QAgn22n1cf
         Q6jw==
X-Forwarded-Encrypted: i=1; AL+hErHTRK4U8bZJ1hHtpwREsPyaYt2dOj4euPnv4aNfmL93CkjWWTuP/+buHmdde/iMrdU/u8N59FvSBpVa0lceYtu8@vger.kernel.org
X-Gm-Message-State: APuU4Z9bOtRixBUlUZEkGHoDib0o/Q6aoTNqSnbCBl3EREFQs2AffuQG
	htKTXqWkDHZfXjqATv/AJRY+UQ9W9LsQdtMhmPLd68iWx27IgOVJd5NkAet0n2U8j8s=
X-Gm-Gg: AZFdTZcE3HSdZORk4WZYn54742ND/lSO4nAXCYGx5CuD3Cjijm/eAma0QPKJss0xv1V
	RLMM7f2KFy9/pm7pdrSLoBbP3y+5lAAJC1i7lVXxQEhaV0Pp0Go14ZNeYbGy21GMtFbTXRvq6Vk
	rjapY6BqSC2PENj09OylvIBdKBbBU+CIfgL1FHh1CTwnCwlN8qrZFW8C4P8yQzgLy24kZigaMoD
	Fy4PaCuupIz/6ElpV7zthWyqksehtk3/VGB/GgIe0TkWw9YzGAm8rpOo4ngV4glYwjFbQuEKZO0
	38AYGNWshf2HyfSjPxcAHRcR/rECCnhzXLEcfU2HpECOo7npb2f3o7CZ9mLMbqza4bteDpQ6iip
	l4jiNFx+qKR+J3fE7EKwuQwLNmNhsLYknNK5dseoaZU7hZZHlzgKAvBaQu8RUSN51CCvrEfmIVU
	PbUN1Ze+gLaZMmJZ2P5cP22aXgnlaLoXkuePQjF50RfRb1bb0P8BiZETEoWnzsyqx9sNHQtjsFN
	BRU9NEtzUwLGdvyIPLsAyXvkrCqQVfwRR133v2lkQ49Q5Gsz/8+PzgcaW/8pWgCYhK6TL0ZlFsp
	GL6zM4EGPj6gDzIAUTMHs29nwe+UZtU0vA==
X-Received: by 2002:a05:6000:188b:b0:4af:e519:ccd7 with SMTP id ffacd0b85a97d-4afe519cf33mr56103819f8f.3.1796035370279;
        Mon, 30 Nov 2026 02:42:50 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm65837916f8f.20.2026.11.30.02.42.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:42:49 -0800 (PST)
Message-ID: <da259d87-6b50-4598-9c7b-8f2aa978d8a1@linaro.org>
Date: Mon, 30 Nov 2026 10:42:48 +0000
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
Subject: Re: [PATCH v2 1/2] perf: arm_spe: Validate the inverse event filter
 against PMSNEVFR_EL1
To: Ping Li <leeonion.muyu@gmail.com>, Leo Yan <leo.yan@arm.com>
Cc: robh@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 will@kernel.org, mark.rutland@arm.com
References: <20261130061331.90095-1-leeonion.muyu@gmail.com>
 <20261130061331.90095-2-leeonion.muyu@gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261130061331.90095-2-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 30/11/2026 06:13, Ping Li wrote:
> config3 is validated against the mask probed from PMSEVFR_EL1, even
> though it is written verbatim to PMSNEVFR_EL1. Implementations are
> expected to use the same bit positions for the two registers, but the
> borrowed mask also lets an invalid config pass the early check when
> FEAT_INV_FILT_EVT is absent, deferring the error to the later
> PMSFCR_EL1.FnE feature check.
> 
> Probe the supported filter bits of PMSNEVFR_EL1 separately and
> validate config3 against its own mask. Keep a full mask when the
> feature is not implemented so that any attempt to use the inverse
> event filter is rejected at the earliest opportunity.
> 
> Fixes: 8d9190f00a975 ("perf: arm_spe: Add support for SPEv1.2 inverted event filtering")

I don't think this actually fixes anything or is required. The ARM 
states that the availability of filters are based on the existence of 
the same events and features for both inverted and non inverted filters. 
The pseudo code also uses a single mask variable to define both filters.

Unless you can show some specific exception?

> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
> ---
>   drivers/perf/arm_spe_pmu.c | 10 +++++++++-
>   1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
> index 707778c67dab..0b1a088bb7c7 100644
> --- a/drivers/perf/arm_spe_pmu.c
> +++ b/drivers/perf/arm_spe_pmu.c
> @@ -92,6 +92,7 @@ struct arm_spe_pmu {
>   	u64					features;
>   
>   	u64					pmsevfr_res0;
> +	u64					pmsnevfr_res0;
>   	u16					max_record_sz;
>   	u16					align;
>   	struct perf_output_handle __percpu	*handle;
> @@ -818,7 +819,7 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
>   	if (arm_spe_event_to_pmsevfr(event) & spe_pmu->pmsevfr_res0)
>   		return -EOPNOTSUPP;
>   
> -	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsevfr_res0)
> +	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
>   		return -EOPNOTSUPP;
>   
>   	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
> @@ -1228,6 +1229,13 @@ static void __arm_spe_pmu_dev_probe(void *info)
>   	write_sysreg_s(U64_MAX, SYS_PMSEVFR_EL1);
>   	spe_pmu->pmsevfr_res0 = ~read_sysreg_s(SYS_PMSEVFR_EL1);
>   
> +	if (spe_pmu->features & SPE_PMU_FEAT_INV_FILT_EVT) {
> +		write_sysreg_s(U64_MAX, SYS_PMSNEVFR_EL1);
> +		spe_pmu->pmsnevfr_res0 = ~read_sysreg_s(SYS_PMSNEVFR_EL1);
> +	} else {
> +		spe_pmu->pmsnevfr_res0 = U64_MAX;
> +	}
> +
>   	dev_info(dev,
>   		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
>   		 spe_pmu->pmsver - 1, cpumask_pr_args(&spe_pmu->supported_cpus),

