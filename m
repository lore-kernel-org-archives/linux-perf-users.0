Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417220;
	b=VgGHivGLx9XKyfRTSnf1Jw28Ptp+57faB7e+7+CssdRzZyq3dazCW4pvrCb5JuNHNLR2
	 TKwFJvi8PWAGhxqoEufae6wS5JTkf8W/GaJKyvlYi51CWh4FWYwGFce87vB93Xbtk/HpO
	 vzoL0Qd+CHUQ52vIKG5fONh42wlx8vTfpe1mFNABL+GUb8rK63FJuFtj0s7q3TVX0AjLO
	 FTIcs6IQuRzUh+T1VM6Ql1BydTvYep7PFFbDIxgD3gRd9bmZZ+liXF3pFtuVdUqQtX6jP
	 ImENr/QUf4OTPYWP00aiV8YfAmKskNatTAKreh5JcXSRxxNTACSnJ4K11yLUuV0hZsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xK6+h76d+fTiPOd40MGftR/Fl2hc+lOz4q61OLPia/I=;
	b=3097Zp1uNC9TMIvY5XKfYUwsx22U37lt4qogGp9E+o6nYZxfFM7wvJQJ92YckVtLcrea
	 p1gRL9G3EiHqYKU5yWXOmOJkfWmNgk6Ery4hCFKXrjeExlZkT2d8xHtOtKxnp+pwodBIF
	 ZRmEDGgdEHJfCYg6c6iAHUOWrTzmdN2sTLGrdOlgMo9qbgkkChJohEXnpQTmoBqBeZUCV
	 T74HgaElDfuBdFRgI5onycynKD3S5Q8EqOpkmpqMDApeb/qSlDKt/wyXrJlWtkpdpVwUf
	 fmaudDJymVzOyMjZV+wxfpxcn7yajOqXCgcv9pmCKAgi9RaT0+iUT9rsuOGlJwQ1YIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qIrUHVCh;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FAD606A32F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 10:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0FAD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qIrUHVCh
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1175338f8f.2
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 02:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797417218; x=1798022018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xK6+h76d+fTiPOd40MGftR/Fl2hc+lOz4q61OLPia/I=;
        b=qIrUHVChR1igztgOzhZJcW4pEE3O+Ka5i50tf6yFRh8UYQ7jxnU3uz9q+0lX9B3nWS
         mhpYGy93hQL+91gqt7Rr/x/2WqCFv/SQ8+PwSs0lnlHQxnLJoSFB6QhiyM6gPYfsguRU
         cWYIfUXOUZ/DMe6vyD2Lfko89x/bI7mcNbeV/PDmnY04hA8UXMKVWEqPqxMRgZ2O1Gbr
         JPg4okyhhew1BAW1ynHQiDWlQ87yBcDHc314E2SWi5YdYfOGONQwjueM4yBH6NLNRjCA
         NnOOp8IQ4kyWAr4AcOOVekCdhDyPT3o6se8XrFqprRdrrCYIvyhZ4rVtLAi1tPAOjDU7
         huAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417218; x=1798022018;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xK6+h76d+fTiPOd40MGftR/Fl2hc+lOz4q61OLPia/I=;
        b=zaueuxIKhlMZ4IH9kPrSe5+GiHLyE+yB4VRxkoZd/GYKajtaC35aF9CoAr/cnTH2kM
         sMBGRnnFzDkJb4dgP50/UJ915a++ic9nM54VjiM46SC24177Lsjc+pWVA+FXRrKll9t7
         CTDMEyjtVQd4yVPCLmwVFNHQao6l4NKl8U1nusO1qWhfpj+pE3Vpzwdk1KgHbDirx5Zx
         i/QJQRWEt8zlGhUxCPNukwW0ETdzgNrCYFwG1UmcluQlVavrix0mf/mK1v6RZMMI/TiU
         aN8DbSTNWfIZL7Yx+l81Yz9yBN6ypuJpXbEh+JLrieTvzy5GVvBRIUaAn22QFMolR4cg
         RdOg==
X-Forwarded-Encrypted: i=1; AL+hErEGqZdyBcShv+waHVid0nnXQmawUMjkk5LTmaM++CvTSYos5bKCDDnkAyTOs/0lXNKPUnyTXFyENF55BaLF2JYV@vger.kernel.org
X-Gm-Message-State: AB4q+uE0VomK07rN3aPjUEflBXn5QAYjN5bbex1dYfCfWNpI4hxgJ1cq
	P5xKlWtu8Weo7g1T4CG1cjVvw8jyl79aGt99ZWK/AljQ8ciVpSFHIstRUKotpbUS9Ms=
X-Gm-Gg: AZFdTZfqRDNYsxNeuaaD47qEPfrJFeoRWWEt2cg3pvHHhGBLX94DK8gaSG94UQ4MjTj
	D0zkA5xqvaZbg3k3kzOruI3IyvM5eqvgcZzdXUdQXQzQZiwaPRR8Y1AxO9hXG+oZGgSxDM8AjfD
	pwnbni/VPtrUqL3mp1oBU1WEPDGwrbTwL7TGOguUvLNXKxt564V1vc2KHrQjKFRjd6SBUtEe6HY
	wg702x2l9iY9XPalZCqoipuOJxdhW0eHx09T98xDc7GzF6t2Czt+J/+MJRMftJLVQmM6IbcEGUj
	B3XKL7NAgce15ORWTI/TcIoiNI8Nm1m1O0A70Lw1BANGZqFDmtEOizXOedmjBGpTnbxgipnhTWn
	jpqPyCa1JYFGpnLQUKTfqn2QJfBlmyQHx44o7tUKPPe15vcSWsvU6nLfErkJZ5TFSVJ57jr62u8
	a/IRksIm8lE3dWIIHLdyYZKbaqGhVzu6lhxDfEfM8ovZYx1pD+lZqHpIGEYRwywqpq7Qh0h/Mkx
	De014zNXPzNBsZK0U9NC3iVeQamJbhkHSbY10h/ppf80Jh00s3ch25ZbZ7PD3715aGBl5ZpQ4Nr
	B7LHq+d6sEKJZ2gE1jxuTs+pwZ/Yduy2GgNBC/JGmwIHbaTZhXNsdtE=
X-Received: by 2002:a05:6000:2f85:b0:492:b221:ac38 with SMTP id ffacd0b85a97d-4ea7f0a8421mr4061560f8f.26.1797417218100;
        Wed, 16 Dec 2026 02:33:38 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm4563307f8f.41.2026.12.16.02.33.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:33:37 -0800 (PST)
Message-ID: <10ed8317-98b2-49d9-990c-df7d0a67769f@linaro.org>
Date: Wed, 16 Dec 2026 10:33:36 +0000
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
Content-Language: en-US
In-Reply-To: <77da8cfa-a121-4486-8675-78aa95be013c@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 16/12/2026 10:18, James Clark wrote:
> 
> 
> On 15/12/2026 23:03, Namhyung Kim wrote:
>> On Mon, Dec 14, 2026 at 03:01:33PM +0000, James Clark wrote:
>>> The new version has the ETM4_OPFLG_PKTDEC_CONTEXT_TS option which
>>> re-orders timestamps to come before context packets. This is needed in
>>> Perf because the context must be processed after the Perf events for
>>> that process.
>>>
>>> There is also the new API to clear the program image cache which we will
>>> use in a later commit.
>>
>> It seems opencsd 1.9.0 was released this month.  Isn't it a too tight
>> requirement?  Many users may lose the support with this change.  Are you
>> really ok with that?
>>
>> Thanks,
>> Namhyung
>>
> 
> I think no distro is compiling with OpenCSD, people are only making 
> their own builds of Perf, so they should be able to pull and build the 
> new version pretty easily. If it was in distros, I agree we'd have to 
> wait for the OpenCSD package to be updated there first. Unless there is 
> one distro or Perf release that I'm not aware of doing it?
> 
> We did discuss a fallback for old versions, but after the refactor it 
> would basically be broken. The only way to fix it would be to have both 
> refactored and old versions of the decoder in Perf at the same time.
> 
> It might be an annoyance but this is a one off big change, and it's 
> worth the temporary pain IMO.
> 

Sorry Debian does link with it. We might have to add a fallback.

>>>
>>> Signed-off-by: James Clark <james.clark@linaro.org>
>>> ---
>>>   tools/build/feature/test-libopencsd.c | 4 ++--
>>>   tools/perf/Makefile.config            | 2 +-
>>>   2 files changed, 3 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/tools/build/feature/test-libopencsd.c b/tools/build/ 
>>> feature/test-libopencsd.c
>>> index 4cfcef9da3e4..cf4f086960f3 100644
>>> --- a/tools/build/feature/test-libopencsd.c
>>> +++ b/tools/build/feature/test-libopencsd.c
>>> @@ -4,9 +4,9 @@
>>>   /*
>>>    * Check OpenCSD library version is sufficient to provide required 
>>> features
>>>    */
>>> -#define OCSD_MIN_VER ((1 << 16) | (2 << 8) | (1))
>>> +#define OCSD_MIN_VER ((1 << 16) | (9 << 8) | (0))
>>>   #if !defined(OCSD_VER_NUM) || (OCSD_VER_NUM < OCSD_MIN_VER)
>>> -#error "OpenCSD >= 1.2.1 is required"
>>> +#error "OpenCSD >= 1.9.0 is required"
>>>   #endif
>>>   int main(void)
>>> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
>>> index 576afb8ebfb6..45f6d54197b5 100644
>>> --- a/tools/perf/Makefile.config
>>> +++ b/tools/perf/Makefile.config
>>> @@ -534,7 +534,7 @@ ifdef CORESIGHT
>>>         endif
>>>       endif
>>>     else
>>> -    $(error Error: No libopencsd library found or the version is not 
>>> up-to-date. Please install recent libopencsd to build with CORESIGHT=1)
>>> +    $(error Error: No libopencsd library found or the version is not 
>>> up-to-date. Please install libopencsd >= 1.9.0 to build with 
>>> CORESIGHT=1)
>>>     endif
>>>   endif
>>>
>>> -- 
>>> 2.43.0
>>>
> 

