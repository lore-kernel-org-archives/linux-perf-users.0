Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107189;
	b=2rVcz2JwtjuKKZ94PXb9Mux9m0jHtmu4K3g3hjYSPO90KMyA7hLeRcLbEPlrmG1neB1/
	 g5vd6hQdQDSfEzFvEgI97reXXS5lEHpN68/Qo4q+VcessJSLO9R42RbHrA2Y0mp4bArd3
	 Wg5qHwimseOSebnjVFFDjzo7c+MP49O3NHK8s3T8fi6Lou0RChDvw0NyEtQ5pYuZJgJxZ
	 1qv4YfHU52khT9bByjZTwpcQWRW2Wxta6ZwYRjXugBalidHi0k6zOb1AfsfNnZSMSMCI8
	 CNCrIzp0AVvvP9x4jvxNumb0DwrPxQ0BsS+I0dAQ4Ovx9hSwb2stIUUs8/uvGl23dZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bQMXWsB3DWzn4I61ZsVoCCil7T84VsHtu5R6UIR7T/0=;
	b=OmwUG/Lo+S5N2giqYgg1w0IiAzzUzmOkQZnjfMWMQppEb4BBkkSNQHTbAanzwqudbXGX
	 8XU8L3gd0nbFlytSg+jJffaUmUHTwElFkoWwyY8HmG6CzoCS6IMS4syOgWE+VMb3dQCu0
	 nvbiJDDIqr7AV7X8qKjYCVsAMdkqbgyhOb30eo/1Dj0dXKv9h7ZXrEXT/nCciG+hjulY3
	 HYL3zxKIUIdsiRALzFf0XC1LhhsAvJrPb9m0Gfn8ko1FpAezZvcPM8NuKpvE13IWaJkFh
	 K4KbsT84nAe6wFWeTDV5oX3ZYaugcNXs9Ul9b3QDxitJFwvoBqU1We2QfzDnN8DdFSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="r5w8Okx/";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B92606A334
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B92606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r5w8Okx/
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso20262805e9.1
        for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 02:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798107187; x=1798711987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQMXWsB3DWzn4I61ZsVoCCil7T84VsHtu5R6UIR7T/0=;
        b=r5w8Okx/tSmUl9rh1O/fAAJlkbqQPSKFIhnTpDBC5FeEiJfsfCNq3mNzouSHO2R7wo
         1lgVcU+o3l6Geg9kMWV1YL/UsVYWd25THhv6b6CjBvKdYPCKyEiEnKvAUtOnoqZGOOrM
         zF7pvhxmDgaoL2tFL4FqofwS86LKsjyKGcWSCNOW43VR2tXFJd2d0Hq6bdFzzV4Z6rQc
         Yznd+Qzy3qyMzJq1Bz7/rdqIz/mc/qR+K/s/Dz2vbAiU6ZVjrfCrmE9lHvXQ3SxFMfz9
         X64ka5zNGSdAzuVpVPdtlkjNt/y0PBEDiPE+5i3zEMCP1sbp+MXm2WkBp66Gwd/yjKrT
         bpUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107187; x=1798711987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQMXWsB3DWzn4I61ZsVoCCil7T84VsHtu5R6UIR7T/0=;
        b=kY825Z4NHXnGmXXEd6KsC/PSqenXiw4AJJcCkCf3+X59jhtPiP2noEoSl+KWvaNloi
         BC4Z20ZeKF9pXc79McgRE4Obs5cISfmz9e7S6h85AJQeqsmX/+TL1ABtKa7/aGUJ5ZYD
         y13fxpePASgarWfmhwzTbU3sHUsAp1f8zBRZJDql4aYWa/pnGXR4TzJ6Vh8UPifCbdbb
         JZ9f2x+oshnbnm5oZzT93z1I1/5CwODxIAYBQblaTpgowz+VjXOacMdqB8WLa5xf9oDa
         CdECHWJRdvPaLrW7G7FU7kcQ5l5JD0n3jS7+K7soD9N6SO0KY00BdHy6uYl6QNYRONz3
         w0cA==
X-Forwarded-Encrypted: i=1; AL+hErHZROw63uqdZv+KL2a9ULDbyYtXbrf/xq+GVPLVFfFo/25jeOkNURSGl6MQ1EZwsRRWnUuQRBMGoRVEW49IMQm+@vger.kernel.org
X-Gm-Message-State: AB4q+uEwxrqlSijE4YyfV0bIOXqsa5djObUN9F6V5nPQwNM9ad3qGG2n
	qMmo1NrOOhR86EqkddVuvGtDvH2WGrordb1KkHeXinwhm7rkcCBXIdg+lIzEuDg1v1I=
X-Gm-Gg: AZFdTZdxPdzo0u3NAz3f1NlgRB1A0FQ6wdN88D5ovtffVpnHoBtGbcCGZkJNM9Trteg
	orF5j5/xynGiv1q+fmxoas2ex6SDUZ8xdeGuS9NnJjz0/F4xazIIcqfCivGFN7L8YnhDnhDUegO
	Fc9/IeW/THMgOeDjgoAcniTzGLZKLwZvlAuDsop+fIwzVZFzxwB8Mn73NSizO4dRh4DFVW9tVai
	dBQJBaw0QkFz0Odwzkolb2lMbZwQ6LoeWF1gbQhSAQ8ReUezUmZC+F+tQRvkxDzsnQgMfW5j1j1
	ejfDRhf+++kIHfRlsnWUGeIhuyKBnUqSh5IJMg2Cm8UfGLkeDob5Eiz5I82x7wM82Qtkkh0FPbd
	/Kz+XyEcdwaOcFfkHM0qULS3GQga/O4qoE3q95LCSfmvyJE59YDfJn+nVKewyyLTkKe9Q3a4rox
	PDbWwfz48nXzHJf66e9E1ITKnfoY8ajmX44I4NGApLVhoNTbTd9+/eZ5R1BSgcL4F3RFwEEGR//
	1MNvyB6aCH0pequD2lknfEoTO1sECPRDBiWPFKkmwjNmGz2iECfPksYcShWDST4OXpQnS4O42X7
	LgN3685AJrhs+CCQWKpJCIzm68Yldvmawcd0GlCICcVzYkJm0rqxho8=
X-Received: by 2002:a05:600c:1d22:b0:4bd:ccd3:7281 with SMTP id 5b1f17b1804b1-4bdcf8d9ddfmr147998855e9.28.1798107186805;
        Thu, 24 Dec 2026 02:13:06 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm393190005e9.15.2026.12.24.02.13.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:13:06 -0800 (PST)
Message-ID: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
Date: Thu, 24 Dec 2026 10:13:04 +0000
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
Subject: Re: [PATCH] perf build: Allow NO_LIBZSTD=1 with shared libelf
To: Dmitrii Chervov <fary.ru@gmail.com>
Cc: peterz@infradead.org, mingo@redhat.com, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, leo.yan@arm.com, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, acme@kernel.org, namhyung@kernel.org
References: <20261222150821.2074925-1-fary.ru@gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261222150821.2074925-1-fary.ru@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 22/12/2026 15:08, Dmitrii Chervov wrote:
> When libelf.so depends on libzstd, disabling trace
> compression in perf record causes the build to fail:

"perf.data compression" is probably clearer. "trace" implies CPU trace 
or ftrace which isn't compressed apart from just being in the file.

> 
>    $ make -C tools/perf NO_LIBZSTD=1
>    Error: libzstd is required by libelf, please do not set NO_LIBZSTD
> 
> With shared libelf, the dynamic linker loads
> libzstd as a dependency, so NO_LIBZSTD=1 is not
> an obstacle for the perf build
> 

What's your use case for this? Isn't this only an issue on a system that 
has a working libzstd, but then why not just build with it? It would 
help to put it in the commit message, even if it's just to fix a 
technicality.

> Keep the check for static build, where the linker
> needs libzstd to resolve references
> 
> Fixes: 44b44ffd5dce ("perf build: Minor improvement for linking libzstd")
> Signed-off-by: Dmitrii Chervov <fary.ru@gmail.com>
> ---
> My greeting to you upstream maintainers! This is my third kernel patch,
> and i am grateful for the reviews!
> 
>   tools/perf/Makefile.config | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index 78423b0dcc73..7eaee02f0f9c 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config
> @@ -563,7 +563,9 @@ ifndef NO_LIBELF
>   
>     ifeq ($(feature-libelf-zstd), 1)
>       ifdef NO_LIBZSTD
> -      $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
> +      ifneq ($(filter -static -static-pie --static --static-pie,$(LDFLAGS)),)
> +        $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
> +      endif
>       endif
>     endif
>   
> 
> base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165

