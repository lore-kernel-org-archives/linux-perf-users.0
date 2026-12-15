Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343920;
	b=gENPXrROJhKozOOiIGP0uUvJC4ZnWlGrxORtsNh+cAgzCFgKl8kUEdsEiRfLg0F3L8Sc
	 iXZTplIhyvAX46kUAkbXSfVVbUd8l66dS74vvVIuE41MzkZQS8/cqDvyEV4E41Q4Hb0nM
	 NT889P8xfQDmCGzlCRWhtS7NzncVPXrgbsRBwkmjsnSXBJOgKawmuvjtjjWfcxYRuFpH4
	 Jic3+Vi1x+cNvIa6sgj3jq2fZnKZ6shgi+6C5dcaiyGiy7/j4rhzmS10jyo3RsbcQVrYK
	 +tx6KER1VKlr2vmapML+HEbsegebPgl7tn1aAz7G5oWASi9S4CJxO7lHc448LXgQhpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LsA1jEnYRTE2Qx+ocTO1NzogQ/mmgSQPQoBPGpks9Ek=;
	b=0cjhMHwj2iVv2AvCWAmGPLFN77284tZCNYvJ6VTX9j8sHrKWWuF/gSJCiXknUn7MlRlR
	 YpG0V64HMAG3SYC0dpIsBsYxxhjfGzHaUQPTHi3sx7TbjQfNzJdAHvi0DsdPXgknDYBsQ
	 rs+iUZfSjbnUs4a9lUhYWzu+VjG6MGa84pUVzV9KKp5RW6xamusZpR9xT74+Sr0EDlA5O
	 cPCylqIwVFVx0gTSgVMS2V4THVCqfczK9zCHYDSZTNSK5cpcwW043BTRe2U/7JqVeBdnB
	 JqxmJE1gFiQnlEVIgmXyZG90KNlPyPAK1s6HAwpB8tz4itzhMJMZWinDd2t5yp4a5FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pGVWimWJ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F60606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pGVWimWJ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso7600715e9.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797343918; x=1797948718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LsA1jEnYRTE2Qx+ocTO1NzogQ/mmgSQPQoBPGpks9Ek=;
        b=pGVWimWJvTo+tyMtcyGpNqYLBvC06uaEtyk4R9yZXqhHegh1mDmKRRJQ4GZI2nhGi/
         sJ8QD80JuDNMUVly3Ff69bPsdZwRnXjFin20bLMka5mmisCB5z66tQJ8GJmqb9MBc3tW
         M0MGGg6tFG362v94BXCYkoO+jqQZD51SGjxGzh5/FLe66PdA/RJW7AjfAvP3knnCtk30
         wkNO3VN4EhmeFGMTXRVnjqGHfHzSRiIMz14OXA/zcSHG7y14fdpW7EXDP7lM/NXYR89E
         Mf/M8FaLwHnAnKcJ2jFBjQQvsGbJsweqGXRAVnjGJIS0M47MFUavlLANhdfh0/uQV/QB
         xMJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343918; x=1797948718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LsA1jEnYRTE2Qx+ocTO1NzogQ/mmgSQPQoBPGpks9Ek=;
        b=MfAS6+Ti0A6gjfSEUbO6/MxE8QH4se7BjCm+ZjGwcx7kLiumw8wNHN3x/KBVr4Ji4v
         lITLNvrvy8O2cbiO8/ORXvji2jgRJs5Z49QTqw8PgfmMQtES0BzFFEao+ATtjr94rKmF
         gm4gJNeiZ8NtCkD4kQlcHNSO6LdZeYDRCvlcbHfkJMXrtGMdPxDJuDjOzrqdcbHBjf4E
         +rXFuxJEjmPuRorLy7lc54FP+V7gYG2Vr2NUec2cOK75iLdMj95VlP13b/aD06RqRDcW
         BR1A9HZjHnbbTkONhnKPLH2ucE73VmljlrfXYPoW8eq24bAuVPt1G+AdgsjH2nwOz94b
         VHwA==
X-Gm-Message-State: AB4q+uEqibNhdxGeOK4K2fGWZKa94BofJVnpA7ewU5rREx82DBLd/8Gv
	5+swjWk+9ZeMbjcSWaq0+GwF31MIlt3FAWyZetAoyFJJ9YnGjIZ5BZL6pF/JLMCWqyQ=
X-Gm-Gg: AZFdTZebin+Jc/f80FeyP2jRf3M4u4DtFbfP+EC+MWnV0UQDPh09dNwi4ZKDYaAOgo2
	WfM0GAQt0igkK5ILYzlzOMz36DGHHRvPhwHeCQv/IlYIz8Csrg4Z6TCCPgkRAianTubLoIplNJ7
	NOSl7Ma1SFll7s/wekQH3p27bc7OmGsTLXW6Kj39uy1S+IBWTMkBwlNsF6LQ+zEwzxIEv00HGIK
	MdGijE/LUV3BSQYUwQtWbJNqyXFLp3Fp57Wq51MCtRYvHBV4/MTEvty1lKA+kNDhNKmOD6zIN60
	1JFDMi24p7yifxc3LmSMaHpeE5TnIG7YOBuEQQ3kKoDUEyV8TB4xa1OUOdZ1lMu+evBpSwJAeh7
	lKWWu08d8jh4sYUagI6jbfrOBNZNtvKcd4Ie2V4mNaZ5xxHlN5Y5W6YQvyCQbXeKz9q2vxyd9Jq
	cZWZ5RAEpv75aOJLBlJmdkjYOHIL9YEvPJp7J4PGN07nLAvwQ7/8ZjSAqEKogZribVZ2bVga0oO
	boxXFGyIiHjlk0adKEuzPGAtODhdBEHIYn0+FTwqqZhFdVjPKm8QGrxK7MBz3QLQrRlH4MBmK51
	0+HWkd4Sfxx8nuZOtKrfGmRrAKtGG4mEup0=
X-Received: by 2002:a05:600c:3b04:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bc368957ffmr174930735e9.24.1797343917932;
        Tue, 15 Dec 2026 06:11:57 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm394628035e9.1.2026.12.15.06.11.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:11:57 -0800 (PST)
Message-ID: <61ac52f7-dec7-4920-bfe4-28fe7df81af1@linaro.org>
Date: Tue, 15 Dec 2026 14:11:56 +0000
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
Subject: Re: [PATCH v3 31/36] perf test cs-etm: Remove exclusive tag from
 per-thread-multi test
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-31-ded477841da5@linaro.org>
 <sashiko-outbox-268889@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268889@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:35, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf test: per-thread-multi.sh trbe* check allows shared-sink
>    fallback
> --
> 
> commit 45f811219ea824fb1631ecc2401d528bb7027f77
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Remove exclusive tag from per-thread-multi test
> 
> This commit removes the exclusive tag from the CoreSight per-thread-multi
> shell test so it can run concurrently with other tests, and runs sleep 1 as
> the perf record workload instead of sleeping outside perf.
> 
>> diff --git a/tools/perf/tests/shell/coresight/per-thread-multi.sh b/tools/perf/tests/shell/coresight/per-thread-multi.sh
>> index bace76cb6a510..0040c59fa0a62 100755
>> --- a/tools/perf/tests/shell/coresight/per-thread-multi.sh
>> +++ b/tools/perf/tests/shell/coresight/per-thread-multi.sh
>> @@ -1,5 +1,5 @@
>>   #!/bin/bash -e
>> -# CoreSight per-thread multiple threads (exclusive)
>> +# CoreSight per-thread multiple threads
>>   
>>   # SPDX-License-Identifier: GPL-2.0
> 
> [Severity: Low]
> Can removing the exclusive tag expose shared-sink contention when only some
> CPUs have TRBE?
> 

Doesn't exist in practice.

> The test only checks ls /sys/bus/coresight/devices/trbe*, which passes if
> any single CPU has TRBE.  If CPU 0 lacks TRBE (for example, disabled in
> arm_trbe_probe_cpu() due to an erratum), etm_setup_aux() falls back to a
> shared TMC ETR/ETF in coresight_find_default_sink() and latches it.
> 
> Running concurrently with other non-exclusive CoreSight tests can then fail
> with -EBUSY in tmc_enable_etr_sink_perf(), and multiple --per-thread events
> within this test can collide on the shared ETR in tmc_update_etr_buffer()
> and hit WARN_ON(drvdata->perf_buf != etr_buf) or drop trace.
> 
> Checking that every ETM CPU has a corresponding trbe<cpu> device would avoid
> falling back to a shared sink.
> 

