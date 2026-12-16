Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420370;
	b=fvSStxbUWibGYV7Oux/CVBiy4UwKxzuEUQuqQgwUFgVrOFlk9k+LuUYlbuFv7VWKQx0Q
	 WSxqc15FZv4Hg/99ETrz3cua5Dtj+2sMk+wGbZu4YW6vx+lK0CfVn26hRCctd9G3s2lBn
	 yaLlS7FuO3GyvywGHC5JdpljqJAidr0HLupexaxFiIe3yOKVEQ0sBHglVQcgHYUf6urnM
	 Li6kNCqd3cbstw/JxE7FDgBPOHqivQEv1/0iXvtfJkehWrxravv0O3XaQXlm3imptNiG9
	 qsStqr+ErcdP9hF5bcSCrTOyqiNCTpzKzdYGszWA98RkwUfs3XPQWy+SmaCYjKFEESQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RguhhcqAJG951oZ0tO8dVhNkETpFsgvTXE9on6Cpzhc=;
	b=OtDwU8GjEUXCSMuRGDHPlfamZdGDTKoX1hmexPQInXl3oiGw5sfrqPDtu6VQkVQ6iyFO
	 3glHZXfw2+af5mr/WaDj85zfxinTV4DapXe2CP0A3Hq4SfsWvlZ/+ut47nnMQo8EVFY0c
	 6R/rL56Wq1Y0pkcArZ6h6yUWEdqLdW0k/QU8YdHEOlpEZQa5bNQ+XgD9WvLyGWjt0zo5v
	 a8fueIuaHaZO58DZNN1gx+prl+ETs4ZOE/+VttKhQ8PjmEvABStV4izixqVEKMVIxkdC5
	 BwwXbPfrvA5C6ceEx1ooC7vTkKjdXi7ubTjG5Uf9HrxibaSCHWqvowtkZBUTBOXifzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j6dlE0fy;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7F9606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 11:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=j6dlE0fy
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so12984905e9.3
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 03:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797420369; x=1798025169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RguhhcqAJG951oZ0tO8dVhNkETpFsgvTXE9on6Cpzhc=;
        b=j6dlE0fyjLm0AFEH4y6HJOJq4oFXk3korlHuB0GXXPraWFpk9kT9LbYL7S2MdLhR8V
         EJUvcm6kuyQyUSmHbsuwEogGjuylDnXIK0pb8N1+J3njISN4ujUPoVHA+Bri99vvNLHH
         XqQmVnhRMRgYH+GdfDr2mpi1RTszRCq0jGzIfyHakup0OvWTaQw5T6NM6Dz6AfKB9IzE
         Q9aJc4xUI99IF1dK5n2a7UAPCAVklVOfbrVHovnxG5QO8c6oAvitlMpvFzEPMTY4sVwq
         cRbjMSI1hohn5UCnYSnX6ePZHCpFHQsaImhwnqoSh9wzt2MU698Y9oiiZBwU1fVLuu//
         Hs9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420369; x=1798025169;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RguhhcqAJG951oZ0tO8dVhNkETpFsgvTXE9on6Cpzhc=;
        b=ZmaAP9UNjes//IBdJFmY6rB3ttYJBYY146yaezsC193HBqMWWKIeqgJLaZdN/j978V
         A7XmOGp1cZTlzhkV/pjR+d4W742qVw+gBCXIWUo8TW0PDgOynIn97IyjymDO2z9jfp6Y
         eaf9j2iGxyKsNdeCYa4NPTa96FPy0lIGk/EV8hBkPGl5l8Jr5mxi+ocddv/mlb4VMnm3
         o0WOsKt423hjmNd5DMF1eLggwKM5MY0b218moZ8c5zbxZQ1On7XM7Sh5dgFnDAE1Q8eg
         n2RpizM9H1XJwL5AYtQ0+x1Zttc2isURxyun71xLUuS0yT5S5WlQ/1id4YhwEMXieK6e
         Q2AA==
X-Forwarded-Encrypted: i=1; AL+hErFpTjI768QzYfiPEgjHo5jA5SKxZDFErmIl0kpHGJqzWTLifruat88GA2U1UViGegji4XDbgnV1l+bKyc6dSDuz@vger.kernel.org
X-Gm-Message-State: AB4q+uFdefKTKCcDQsaf0RbCubjsrVcSsQ1Oo4Gr+u9yaSInYE2q+/9/
	ivX+g066+yHgBKTy1chlevsdOQt3DrDn260vSEA/kRhV1e+buOC6hOjKETq25ZLZwXU=
X-Gm-Gg: AZFdTZffbDwUtfaM5c7wYmyAKM3WIAkuzkvtdUH9YH/iLo3YadIFzWrku/ajR1IOt9B
	WVNh/JS+2FvfZn0mWdf3i8Ajv34xYyePRX9ukRfPqhw5gJoOaf8M1RpT0BGuyM8iRuX5l8xvuPr
	HuM5X9UBbF3uZ5GQcPbiRTMYXJRpBNyS/rXYRMPNKqzBA7eLftRW7mcmMcl2IQR6k+op4k6WA1V
	Wx2OKyqqT9FpiHeLBDQbt4J/Q06AcOU7H96JNRPNntWP6GdIgTLCuOWZJpwuBGG+QLyJdHTo6eO
	t19IkxjJmMSqP9fIffmvyFPwFxhJ+4W78NRz4hdX3rKKChKOfPK/JEahc99uvfloZPRjXCrHHrG
	yY6dmgOTJlTPlifPPZ1+Mqc5gte1k/NYaV89M0Y9N0QpTfZIUIlZn+pcOAZ+3BDH+8A9gqUaY6o
	lYbUCaDSzaMKlmbyZc0o9zBcSSaL5fG/Nn2qPVolM0/rJ2iU+xAhrNhjSrK60zbUnci/0mzb0HE
	avIXmVYjEw3TvDpzZN40q38SrtiMP96Bvey6+tVTWVbSD9MTkanu7nFgF8XIF9hXmDSw2SvlyT4
	g/uNCbd5FyCUUAR19mWaq0r2sf6NoAklqsXS0bkxvTiq+zQSkbEeo7Y=
X-Received: by 2002:a05:600c:8b11:b0:4bc:d9d:530b with SMTP id 5b1f17b1804b1-4bd936b2593mr39756865e9.23.1797420368667;
        Wed, 16 Dec 2026 03:26:08 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm4995740f8f.33.2026.12.16.03.26.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:26:08 -0800 (PST)
Message-ID: <1abe0e70-e690-4d63-862c-dfeccaa4d009@linaro.org>
Date: Wed, 16 Dec 2026 11:26:07 +0000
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
Subject: Re: [PATCH v3 28/36] perf cs-etm: Require OpenCSD 1.9.0
From: James Clark <james.clark@linaro.org>
To: Namhyung Kim <namhyung@kernel.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Amir Ayupov <aaupov@fb.com>, Suyash Mahar <smahar@meta.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 coresight@lists.linaro.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-28-ded477841da5@linaro.org>
 <ayHHX0tHyEpvAlb7@google.com>
 <77da8cfa-a121-4486-8675-78aa95be013c@linaro.org>
 <10ed8317-98b2-49d9-990c-df7d0a67769f@linaro.org>
Content-Language: en-US
In-Reply-To: <10ed8317-98b2-49d9-990c-df7d0a67769f@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 16/12/2026 10:33, James Clark wrote:
> 
> 
> On 16/12/2026 10:18, James Clark wrote:
>>
>>
>> On 15/12/2026 23:03, Namhyung Kim wrote:
>>> On Mon, Dec 14, 2026 at 03:01:33PM +0000, James Clark wrote:
>>>> The new version has the ETM4_OPFLG_PKTDEC_CONTEXT_TS option which
>>>> re-orders timestamps to come before context packets. This is needed in
>>>> Perf because the context must be processed after the Perf events for
>>>> that process.
>>>>
>>>> There is also the new API to clear the program image cache which we 
>>>> will
>>>> use in a later commit.
>>>
>>> It seems opencsd 1.9.0 was released this month.  Isn't it a too tight
>>> requirement?  Many users may lose the support with this change.  Are you
>>> really ok with that?
>>>
>>> Thanks,
>>> Namhyung
>>>
>>
>> I think no distro is compiling with OpenCSD, people are only making 
>> their own builds of Perf, so they should be able to pull and build the 
>> new version pretty easily. If it was in distros, I agree we'd have to 
>> wait for the OpenCSD package to be updated there first. Unless there 
>> is one distro or Perf release that I'm not aware of doing it?
>>
>> We did discuss a fallback for old versions, but after the refactor it 
>> would basically be broken. The only way to fix it would be to have 
>> both refactored and old versions of the decoder in Perf at the same time.
>>
>> It might be an annoyance but this is a one off big change, and it's 
>> worth the temporary pain IMO.
>>
> 
> Sorry Debian does link with it. We might have to add a fallback.
> 

So the fallback is not as bad as I thought. With the old version of 
OpenCSD, it only mis-decodes the first few ranges before a timestamp, 
and after that it corrects. That's the same as the old behavior that 
we're fixing so it's no worse. I'll remove the version bump, put some 
#ifdefs around the new features and add a warning that a newer OpenCSD 
will give better results.

Thanks for bringing this up.

>>>>
>>>> Signed-off-by: James Clark <james.clark@linaro.org>
>>>> ---
>>>>   tools/build/feature/test-libopencsd.c | 4 ++--
>>>>   tools/perf/Makefile.config            | 2 +-
>>>>   2 files changed, 3 insertions(+), 3 deletions(-)
>>>>
>>>> diff --git a/tools/build/feature/test-libopencsd.c b/tools/build/ 
>>>> feature/test-libopencsd.c
>>>> index 4cfcef9da3e4..cf4f086960f3 100644
>>>> --- a/tools/build/feature/test-libopencsd.c
>>>> +++ b/tools/build/feature/test-libopencsd.c
>>>> @@ -4,9 +4,9 @@
>>>>   /*
>>>>    * Check OpenCSD library version is sufficient to provide required 
>>>> features
>>>>    */
>>>> -#define OCSD_MIN_VER ((1 << 16) | (2 << 8) | (1))
>>>> +#define OCSD_MIN_VER ((1 << 16) | (9 << 8) | (0))
>>>>   #if !defined(OCSD_VER_NUM) || (OCSD_VER_NUM < OCSD_MIN_VER)
>>>> -#error "OpenCSD >= 1.2.1 is required"
>>>> +#error "OpenCSD >= 1.9.0 is required"
>>>>   #endif
>>>>   int main(void)
>>>> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
>>>> index 576afb8ebfb6..45f6d54197b5 100644
>>>> --- a/tools/perf/Makefile.config
>>>> +++ b/tools/perf/Makefile.config
>>>> @@ -534,7 +534,7 @@ ifdef CORESIGHT
>>>>         endif
>>>>       endif
>>>>     else
>>>> -    $(error Error: No libopencsd library found or the version is 
>>>> not up-to-date. Please install recent libopencsd to build with 
>>>> CORESIGHT=1)
>>>> +    $(error Error: No libopencsd library found or the version is 
>>>> not up-to-date. Please install libopencsd >= 1.9.0 to build with 
>>>> CORESIGHT=1)
>>>>     endif
>>>>   endif
>>>>
>>>> -- 
>>>> 2.43.0
>>>>
>>
> 

