Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537161;
	b=kAr2HqoPHCIK/GyorI6PZXUkDY3VJGPrtqZCxGHb/wD8in1zOQAiFtsW26lLvEZrShvK
	 7fQ/7LR8CGct+WwPpKaqFTvAmn/SAeHgTU+5TgEgSb6ujWrAJepHr0vFXWNUghOIhLfLX
	 vIQEHzbyP2/REecgcpC/ms8RjEJszjij/SH16mmAmTYBbR0JYD8x+bDY0mp5h93AKHu60
	 p0O+zm6z4O6EozQaVRce7wxcp0aQ1j7OTCpxpqhxk2LxcWuyoD9GT76pAq3cEzj0vsCei
	 joZFsuAyMT0REEpby6ntuTtoYxTD/I9Xk2VCr+IKN8+6kC7dneZaERzGKyQe3wV1AYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q6iSMYrlIYcn4g4yqXZQztIRTleCwHd81F/oWHPsMNU=;
	b=hM/qtjUjE/oeNY+3EngiACKYUWJnfRTdgmzqovPIc2wJzb2bfJHfyn7AJsBtlmiDYTUu
	 VGgxMSXvoCiAg6sI8dAahIWY0TsdX+mtKQ/Ux4XwxdNa8EXkNEkD4Zdfy0fofMtM+NlfY
	 KRJkjtYpLJ6pFkLbkg05Qigu2fk3IQHZeFg98R9XYozzU7PVBqEr+Ye31RnuIUsY8zvXw
	 AdW/pdktLIMxoyA+flecRFUezX9ewL2YogOXX9l71UKEIH94/bPRz9F99KOMDFt0Aiy5C
	 z0FiFBZEwwmCI5jAVeGZ/54PEagPcW+iHNyBoizGhsxJ2CWYcWzgq9NudxsW7+J4vBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cYK0G6Wl;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA9C606A330
	for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 09:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA9C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cYK0G6Wl
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso3916632f8f.3
        for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 01:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798537160; x=1799141960; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6iSMYrlIYcn4g4yqXZQztIRTleCwHd81F/oWHPsMNU=;
        b=cYK0G6WlVMG5/Vl/9iNW+tnhtnXLr7ZwJ0xTb1ZbmNNEXpr9DwZ1Bbs/PCGAxuue1a
         yj+OKiIFxIiP9NiZOjtPgpWXkjCFD7e5KdThgt0hq9JyQviqNUeI3K1W3/X/EuQmtncE
         9YYaP1ZRU11yjmOtjaLY+1Q9vMFU3/Adha+6/8DqM6MzE02/hoxRPJ8SNE/2WiLbJ42R
         KCtuUZmZRgH6WG+TcRy7pYap3ZgCluRFLqD76Ly53KkdPmtXmKBsHkyyns75nilcLpjI
         iaf8DaSneTL4TXI2+1AHp9W+MSS4wxYiro7a8Xssz6NDZjqSh+8RZDA2veokFF4cW9un
         Ycmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537160; x=1799141960;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q6iSMYrlIYcn4g4yqXZQztIRTleCwHd81F/oWHPsMNU=;
        b=1X8sBC5SgJYuQVf/H8YHW5ZHDBiCrOarq+2My/bKvaHvIsBDqQvDbfAD6YFS2wRo7v
         cwYwNxiqMAQvFSGUEDj1ym4bsJ7svBsHMtRNyU562QvTDc2U90WFJ646XN43J/tIM6VC
         iT1apZCOK5KAKeBpvI7p84VnwvhpTV6sUERdinrnbUHk/SP1tziJjhpvjMbrQWYzj1qs
         xCyHcS1OVI53BtKkcOmVBwdkkFgOGITl6zPRVkY1VkgOoRK5S9BBXG3M/QSgGx+fNNjU
         rD5uu4In0T4PhJ5oFcvvfp7YpiD/2hvZEFShxgc1Vi5thciuooxmQzlranVGmeS2XTXr
         SOqA==
X-Forwarded-Encrypted: i=1; AL+hErF+j5uW8GFg8ps9E+BDIJ3HR0KlehJdhg3K8Kz4FtAV5Fmx9f5IuiUA0vIb6bEcIGeQEjgrKvXmG5eESYuzNBZz@vger.kernel.org
X-Gm-Message-State: AB4q+uGkMk/lJVYInljHrGG4iKWRt5SVCJLUcC5pcOoT6LfhqxkwQbKm
	uqLLRdOEOs3/4FfdR3QYNhCGv8dW/KFPcpPFIGQPrw5s1iCveilVpSswHnG1VZGvhYc=
X-Gm-Gg: AZFdTZdDbmYcV4c73W0OOTxQJBcVjZbJyrtun9XwClp54cDrc47hnH40vFU9gnEbo3D
	NXddVst4DJr7wEPJEB3VlXUa9E15dy0YzDT37tYQI9IcS94iu3pvqBP9N0Osr51auj45RO2n+rk
	pG7QgMqzjJztp4zgBzESYxe1ctS0EUm/98NBJj6yEpbgncY5HcLvGlyNC5BZsc/syzkwN51eCv6
	UB0GhxWWzQWQF9xglXGPQp0A1xaTi1haLyu6M3zn95/2qCoy+DbuEHxgyiMjamfbW1TOg0U2HHU
	3rEPFJK4MjgEX1miW1jag3JGrKvroPXqZ7xPSnoaXXvJrB5CmvwvaBZom8yGO4ueo4CSpbHFL2e
	zzUDFIXGwPGAFWA7vI6vbaSJblDl8Gd7Fdf13b2RK+TaUoUDzp9Ep3Wbt/+0t59/1gXktAs70l8
	HU6/J9OiSe/bTXwnpC6Z47LtCUkzxIN0eIl2kJb6/dTlBoma4qnLwACBDu8Nac3GNvLGr60zKcU
	H4BjD3BR/vOYvNUAYprVY7pXS+TlWawHcJApke6W5uYapM+m5xZPCOGxHb3K2DzWYg4Q4gxJ0aw
	NKIzPcEcaNWZr/bgSPxKpXSRrxQaE3RbavQm2SWBGo8KqehyBVCz4OuDfUSCwZws7kOH0pxgv4d
	k
X-Received: by 2002:a5d:59c4:0:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4effbcca405mr36209036f8f.43.1798537159877;
        Tue, 29 Dec 2026 01:39:19 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm31010089f8f.14.2026.12.29.01.39.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:39:19 -0800 (PST)
Message-ID: <f010d46f-7ae1-471e-881c-defd89609f81@linaro.org>
Date: Tue, 29 Dec 2026 09:39:18 +0000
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
Subject: Re: [PATCH v2] perf build: Allow NO_LIBZSTD=1 with shared libelf
To: Dmitrii Chervov <fary.ru@gmail.com>
Cc: acme@kernel.org, adrian.hunter@intel.com,
 alexander.shishkin@linux.intel.com, irogers@google.com, jolsa@kernel.org,
 leo.yan@arm.com, linux-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, mark.rutland@arm.com, mingo@redhat.com,
 namhyung@kernel.org, peterz@infradead.org
References: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
 <20261225013548.2599790-1-fary.ru@gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261225013548.2599790-1-fary.ru@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 25/12/2026 01:35, Dmitrii Chervov wrote:
> When libelf.so depends on libzstd, disabling
> perf.data compression causes the build to fail:
> 
>    $ make -C tools/perf NO_LIBZSTD=1
>    Error: libzstd is required by libelf, please do not set NO_LIBZSTD
> 
> I discover this issue while investigating an
> unrelated problem and testing different perf
> build configurations.
> 
> With shared libelf, the dynamic linker loads
> libzstd as a dependency, so NO_LIBZSTD=1 is not
> an obstacle for the perf build.
> 
> Keep the check for static build, where the linker
> needs libzstd to resolve references.
> 
> Fixes: 44b44ffd5dce ("perf build: Minor improvement for linking libzstd")
> Signed-off-by: Dmitrii Chervov <fary.ru@gmail.com>
> ---
> Changes in v2:
> - Improve kernel message with more precise details
> - Explain how i find the bug, and the patch goal is to
>    fix a technicality
> - Change the identification of a static build to
>    make it more elegant and align it implementation
>    with the file style
> - Link to v1: https://lore.kernel.org/all/20261222150821.2074925-1-fary.ru@gmail.com/
>   tools/perf/Makefile.config | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index 78423b0dcc73..71bc44465c3c 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config
> @@ -563,7 +563,9 @@ ifndef NO_LIBELF
>   
>     ifeq ($(feature-libelf-zstd), 1)
>       ifdef NO_LIBZSTD
> -      $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
> +      ifeq ($(findstring -static,${LDFLAGS}),-static)
> +        $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
> +      endif
>       endif
>     endif
>   
> 
> base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165

Reviewed-by: James Clark <james.clark@linaro.org>

