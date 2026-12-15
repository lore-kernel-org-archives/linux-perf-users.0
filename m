Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335011;
	b=NhCpUwT+t5VJ2ybe7E14qF7EVEjK7zc7imOlnYpXPn5bgkHj4smdT5cX9tog//FkjQjE
	 wDfHmMUu1niBx9tiuh+kvsxheyqePP0rntqMdAruYBnnC+4bJhNtq7W+QVDhz1S59TRun
	 ri8gG0hlQzsSidmKOsWzraDYKFiE+ExfxY75ATBKlzOnSyFSqLIxupYKo/mE+vJ24VGO7
	 DNHKF/newShDN6FOFixjNV5wdvvfhFZttwtU1kmbN2NnHXzuYDAjg8vf6cKKRhxFXlfoA
	 3REitIHDmjvv1zTAKQsuu+84j9pDCqK7G7B2kBXBtt6+5UqyNt0LMuGKwEwBKFZXmtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FHPK1QV6db9hIFe+8WnirTlw602hFY7nw2XrzzvL8Vs=;
	b=zxmDcjyrtN56nQPmBzk4zyVrPXmXAA8UXU7Xu8rlXNrcGgszQWA8SABX3utP72zhWQYd
	 YMWkdupfbbmXd8lf7zEc18owM4iupWGsZ7BipEKj30+YsKdSDF6Y4TuwszrwzSrVS3bUQ
	 Pz/aQDELuvYHSdZeGJybCBZ+c5O4NY718lkP5HGSJ31W3XNQEDS7WoSDcsLQ4sMUazVS7
	 tbsnqLcwyq2LqlQ/U12a15ABlCx+aolbjlLzvjJ/ibC+0aNtfgCreRyFCUuwzwEqY741y
	 E74E0MZrp59gRnJgnntce5Pyz1lH6jilWjsv2FCugCiVM67R88MmN0mdN7j9IRYts3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vFGFoBiD;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66990606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 11:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66990606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vFGFoBiD
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd84544573so4577175e9.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 03:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797335010; x=1797939810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FHPK1QV6db9hIFe+8WnirTlw602hFY7nw2XrzzvL8Vs=;
        b=vFGFoBiDkXHgMg6svtOAW4Zlc1Tmwc4gjSyiQNYZfFTRyQ+keX4SXi4/EHeHRfnMfN
         RAgB+X3a7yoIVB4v9fJfVRoQNGiW6L6QtCPsiew20P0/RDchmO8NwZ/A6HGQneHqnRPe
         TjssjvOmDx/KW0/qINWb3HIlG7ou4HBszXbHD3m8QzjJ96+fX3lRMMOKAIU3cir8V5D/
         NjistPPcw5X2rJyORhEWoRyzEFJDlL2WQZfN6rg4z1WflnMZU9NLLCOXZCEoWHzM6ouO
         JZ42xM/NycfNDuAxegEIti/xJ9RXNt2geN+hE2ZS5O5VWc6bHWNJrjAWZI9fe+R6UDJk
         e2JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335010; x=1797939810;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FHPK1QV6db9hIFe+8WnirTlw602hFY7nw2XrzzvL8Vs=;
        b=D1LTVGzENbldKSxSo5yK+jaKhqFGu0AEj5DNHuKJ2tqi1ILkT1VISwu6RL+wMi7cQx
         Uz/v05n+1nDvkJAmd1nv6oLL5hP7byT6N1PBRQgmuGKwNVAveXw3MqKDs6g0OPoEmgvJ
         /RmFcoJ0Hd4vyA6/tlhSmUIBSVrmBzhf3NjKKxVGnIFFCzY3doZMhv3aRZRzfbkcxo+Q
         uYwgIjeuhvgfnYEcYx7qg2eWUC6CQCZhkMgGb6WWav5u/KSr4utC0s44mhd+TM0gIB7G
         ODaNpm3x49zDMV1mjb1yXwXmsw0/wg7lXemtarL040v5MIbwIof6bATwVjSrNSuRj/GL
         Sd9A==
X-Gm-Message-State: AB4q+uE//RMqRcy9DvZRvYwp67izLUWWUu/jyadxpq8zPzq1qMa8OC8J
	olmb08Wnq2d+C0rdKAXtkLg1LPC5naz/kWQqdzOeKCKcF4UGLYsaJ4WNKJVJuroUY0ut6cHy4Zu
	d0gTKd8RS6Q==
X-Gm-Gg: AZFdTZeY93clv7meTUjqX2mSS96j+5yQmd7eqeTrONVFfTZ/8Y8z4dpWi5v9HyLrr18
	DnEsPrz84gRVAtlnAp8zhbYPoj6vVUSSiahkr0wkwXQ4xHkkS/Ke2rt6TuNVSK6M28ugvEjdjsc
	uiZQEkZQQmH2DupZ8joqrcOnsV6FVm9fzbw6CvlEuXNQ0bdYQ8pIyI7kwu14kcgdFHOTx347Xa8
	FgtujUA7x1gkU39ad2WnZaePjJuccsSJNrL6mA6yLE8CWkBTlIiVFw2Lk/brfFPNNiXRDnmI60G
	Czd8R4zQGIP5NJR5ZUDKLQKhpv9ZakzWTt2ebb5ShtjjUo3lHhYZ+SojpMrhUO9IKiDz6anOuJX
	8tR1gHLJFmmoj17Y//enwQyItU5MPgOB3YZfR/bMHvQPgsmnggWM2PXum3lMpvcoJo3IRsC1t09
	9KELcILDGBOfh4hRkEfaghV0ZAO6rVhb+p288MKhSaTgYQ+vjZ/jqPiRk+9T8xCCMCWoyeJH9KB
	wPOV58Jlg4CzLtrWPHlQm0/2WC192v9/ku/k1lA+ZYpn231BJT6J5pKnpVrQ5z00VUaiWsIh9E+
	DJoiA2DWFJy5ee3RGWuIOKYkuBq6uNjzNQ==
X-Received: by 2002:a05:600c:3e0f:b0:4bd:8846:fc42 with SMTP id 5b1f17b1804b1-4bd8c4ec53emr35254895e9.20.1797335009752;
        Tue, 15 Dec 2026 03:43:29 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc7070sm3254380f8f.42.2026.12.15.03.43.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:43:29 -0800 (PST)
Message-ID: <9118f139-715e-4a96-b797-2ad3216054c8@linaro.org>
Date: Tue, 15 Dec 2026 11:43:28 +0000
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
Subject: Re: [PATCH v3 17/36] perf cs-etm: Use time from Perf samples
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-17-ded477841da5@linaro.org>
 <sashiko-outbox-268862@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268862@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:25, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf cs-etm: cs_etm__synth_events() unconditionally sets
>    PERF_SAMPLE_TIME
> --
> 
> commit f9a68ac805c2ba22aabe976158ee183f299479fd
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Use time from Perf samples
> 
> This commit uses the timestamp from AUX records for synthesized samples
> when virtual trace timestamps are unavailable, replacing
> latest_kernel_timestamp.  It also replaces timeless_decoding with
> has_timestamps and initializes both timestamp flags together while
> respecting --itrace=Z.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index 374375b7c55a1..80fcdda324a5b 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
> 
> [ ... ]
> 
>> @@ -1905,10 +1925,7 @@ static int cs_etm__synth_events(struct cs_etm_auxtrace *etm,
>>   	attr.sample_type = evsel->core.attr.sample_type & PERF_SAMPLE_MASK;
>>   	attr.sample_type |= PERF_SAMPLE_IP | PERF_SAMPLE_TID |
>>   			    PERF_SAMPLE_PERIOD;
>> -	if (etm->timeless_decoding)
>> -		attr.sample_type &= ~(u64)PERF_SAMPLE_TIME;
>> -	else
>> -		attr.sample_type |= PERF_SAMPLE_TIME;
>> +	attr.sample_type |= PERF_SAMPLE_TIME;
>>   
>>   	attr.exclude_user = evsel->core.attr.exclude_user;
>>   	attr.exclude_kernel = evsel->core.attr.exclude_kernel;
> 
> [Severity: Low]
> Should PERF_SAMPLE_TIME only be forced when etm->has_virtual_ts is set?
> 
> For older per-thread perf.data files recorded without -T (before commit
> "perf cs-etm: Always enable Perf event timestamps") and without virtual
> trace timestamps, cs_etm__resolve_sample_time() maps the missing AUX
> time to 0 and perf script prints 0.000000 instead of omitting the time.

Edge case with no harmful effects anyway.

> 
> Since attr.sample_type already copies evsel->core.attr.sample_type &
> PERF_SAMPLE_MASK, setting PERF_SAMPLE_TIME only when etm->has_virtual_ts
> is true would keep timestamps whenever either source is present.
> 
> At this commit (before commit "perf cs-etm: Decode in order of Perf
> samples"), cs_etm__flush_events() also still walks !etm->has_timestamps
> queues sequentially via cs_etm__process_timeless_queues(), so enabling
> PERF_SAMPLE_TIME here emits non-monotonic timestamps across CPU queues.
> 

