Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334491;
	b=sweLTPV7FNzSdJ6Ig0ZCyL1Os+X2b/lPvfCgUiLJfLZvlCbipVkhX7mLK2de7bSsqgn1
	 ozFh35iBxeH7B5qFdEd+plGevn8f3xRZowqGU5oe0Gv4P0i850gIsPnQmA5Ia70Io3YDx
	 YPAdG+DeoRoBM+a7gGHbM3KIqq4yhlyeALHUw/0jCsEbwDF4I23tAbprNr5ieHpHM62bq
	 lLhtvF2eLZxRjg2QoCEEA29Ri871Bos6hDUToS6q3t+zqpyzhucAO1rD2r2cE48LPuXv/
	 nieE8zbltwCQtxtCoY9XimbJDKgmRS8RIYkG2yV/bcaxIFGG9B98KPDWBYfpyA1u7mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yf8Q5yHG0yfFbYmzlBhenc6FarC6Vh2Z3purXKOPNMI=;
	b=Bo9MbrKBW5Z3PhO1inKuzycH7CmIzb4UkIMI6geQstBCxA9izb8PyQ2OgFbL/Os5E+7B
	 uVpAR2eEGlWPG5ymaxYZJ9Mx4CLLfltmslZ1ZIbLcJr4HWHC/4o4+MIYlM/yZ7Ni7mpoJ
	 xF5VQJCiWpB0UpMnvGiJSX2MCrwkie+kcjkmyBHb4EakjtwN9a/nHV19fhgsh51ZPF87d
	 yWmXNNUG8cEJb020OiA1PY84tmNsHnG+GzApmxLXshUQUoa+1psxOyROiuyBvKbaYhnz6
	 Om5r7HRTvaULSa5hrAtpeay42CGHRvSJHS6etUjhxIl2f47mz2xzp1QP8okWD4OSHCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=y05UAMS4;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58B9606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 11:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=y05UAMS4
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so432338f8f.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 03:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797334489; x=1797939289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yf8Q5yHG0yfFbYmzlBhenc6FarC6Vh2Z3purXKOPNMI=;
        b=y05UAMS4Tdi4FCR3VOPtq+WLbgxILuoJztJA8WDFh8z0Z6DObqSxop4XpQ5RPHcMFv
         UsFeZwBL8tZx9XX6m1OF0IYVfJwG8Sojewj0bJtdpWYZqlmk9NdlEhBGv0W3Jqe5h5iK
         xnfaRSExfPojyX759hYm5YwaJ5LqCnt4nbcgSGbAMF1dLldhaO50qC3BsjQmpIBCqqcx
         2afPtRSA/sKqkmK8Ru/oG815RdrQwWrMz+Qv3vluoW4u+5z5E7C2Zn0OSnhAeA3UuPpB
         qDNGvrreyX8HC0jpDb90n/ilzlXIFbOcVL4+Lq89oAXuTNFwpBVvACGRDaGgEodikgmh
         G8wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334489; x=1797939289;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yf8Q5yHG0yfFbYmzlBhenc6FarC6Vh2Z3purXKOPNMI=;
        b=X0n3j4Q4iuQChQwKKMrefIGb20ZKIAiZjA/KeUJ7SURK9zGY5ZjLRvsUGOEOF1H+Gt
         T78y4A7cuXWgcO5fpslHUawL7Nkb7Be/TYqGUG7Wo0LbC8Yxa+6cIbbZcO9m8Tjz8lRz
         g8cE7rN039VM+HEXgP9bG0yzB41eargxK5nR8y3L5BEpHt4XXyF1r6Wy+u3MJfzl7Cg5
         bM1hjuY9bF7ixuXzv/YjEksBShM5W/6d6654w8s1QkFRHuHXkVWxvu1OHPw2ip6X8gT/
         EoVq+u6aJdbKUKFE7qHI714H9BUzjIOM20cdeNHH3RVyHDR3CeiK+HBa/oLynZ2SMFer
         Fm8A==
X-Gm-Message-State: AB4q+uGQQEYE/yqZwZ6d5jfc6VsfxsVe6ZwTo6INcBudIlgcFKS/RQ8U
	IOVos8nwczxEmUvF1mD44KtymkDVmQM5T5yP0XaXr2QvrprGGKAHzcMwhiXOHxS4KUDmKVSZS05
	vX2dY5vfzLg==
X-Gm-Gg: AZFdTZcUY8otaQ0/hf1GwX2JLYdsC1xD33ZNWbUkPjXnOEwKuAOyxmrHkw5hza5G2LC
	tvC4CwlI9Jv6eoqr467eoq6U8M3lta8Z01Zlr5VAt/7sNFGns/O/edttiFVyNAYpvqeic5CwSDL
	bS5Gr8VQOjWiVNAMFTkdNg1nYDUWVDOT4lrtLLkHwzkA7wIpLxwM31kBtUv+0IWvCztVj0b1+Z9
	nKuFM3ZinDWBa/8kuvfW2U6uJcGPM1mmNge3QvxdR2SYccNuw2+uq2b4Cg83/WDNucaXkmAf2Xj
	bhKVTd1fXtrFS093RTyAcC3kaIATLCPXhbr6W6eta7CpJbACRhpcYZRuJpYiIkJJDPqpdaIbY5g
	8dmabHeVw0bdGtC99KaSwYrkBDW0JFGhmamyuiz1hIFuY8sjrcCYGib+8UCI4q7Ginyq/UUH7+W
	fea4KjyQ5DvbA/0vjWknFVRPaWRWADNVOBReGNouIVBgx/S7resUJGHQM1Sk3RZEm7Rsk+F7Woz
	dLSsFMfca+MChzuHlXzTDiN3uTtpAQmOL5RvPiGf66Cv0Jzn9Q2oTXWVZka3nAoJG5s8BoApowa
	h9zPbjag/T1Lj4s1/FmQoy0blfpRAlI5xQ==
X-Received: by 2002:a05:6000:1848:b0:4e8:45d6:a605 with SMTP id ffacd0b85a97d-4e92496eec8mr2765146f8f.23.1797334488841;
        Tue, 15 Dec 2026 03:34:48 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5815sm2992921f8f.24.2026.12.15.03.34.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:34:48 -0800 (PST)
Message-ID: <14e44283-4bb6-413b-af74-579c0dba0245@linaro.org>
Date: Tue, 15 Dec 2026 11:34:47 +0000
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
Subject: Re: [PATCH v3 06/36] perf cs-etm: Don't read past the end of the map
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-6-ded477841da5@linaro.org>
 <sashiko-outbox-268823@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268823@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:13, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf cs-etm: map__end() subtraction in __cs_etm__mem_access()
>    can underflow
> --
> 
> commit 3b20b70652eaec83a09f4b816dc38c0995bda4b4
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Don't read past the end of the map
> 
> This commit clamps the read size in __cs_etm__mem_access() to the end of the
> matched map so OpenCSD does not cache unmapped file data past the map
> boundary.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index 0bc54c281ad4f..0cc525e88b06f 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
>> @@ -1215,6 +1215,12 @@ static u32 __cs_etm__mem_access(struct cs_etm_queue *etmq,
>>   
>>   	map__load(al.map);
>>   
>> +	/*
>> +	 * Clamp to the map size to avoid putting unmapped ELF file data from
>> +	 * the .so into OpenCSD's cache as map data.
>> +	 */
>> +	size = min_t(u64, size, map__end(al.map) - address);
> 
> [Severity: Medium]
> Can map__end(al.map) - address underflow here if map__load() shrinks al.map?
> 
> On the first kernel lookup, thread__find_map() matches the initial unloaded
> vmlinux_map.  When map__load(al.map) runs, kernel symbol loading (such as


No because kernel maps are already loaded at this point, so the 
thread__find_map() is a nop and the map__load() gives the correct result 
the first time.

> remap_kernel_cb() or dso__load_kcore()) shrinks al.map in place to .text or
> the _stext segment and splits other sections into separate maps.
> 
> Because al.map is not re-resolved after map__load(), an address past the new
> map__end(al.map) makes the u64 subtraction underflow and bypasses the clamp,
> while an address equal to map__end(al.map) clamps size to 0 and hits the
> len <= 0 error path after dso__data_read_offset().
> 
> Re-resolving al.map after map__load() when address falls outside its bounds
> would avoid both cases.
> 


Having to call map__load() twice every time seems like an API issue 
anyway, and not a usage issue here.

