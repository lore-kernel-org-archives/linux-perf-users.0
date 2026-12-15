Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344366;
	b=Zxmj2De1XPr1VeXdy0cK68epoQxHlpAJ+iAD6aQGIXE+InRkdYdzoa0sqbP8ml0C3sKD
	 hyc82ytFWt91KlBE13xiHak3H812p3AvLfZ9hp+xdH+7KKhzX5J+06P04rpkiD+s1PJgo
	 0NDwj3msK8xKjDYWXzu+wRh1DW9Tvag40q2SOT7Fr9cI+5zzdjUjQ35pCFNWV1qXOUfLT
	 g7tr4OznM8tB2HC+5UGzmY/Vo6rRsWSrUsXpGmwwYdN47AOPntfQv04rIBZgN2/bUtAem
	 rQBaRKxAlaBs9ifAdVCVfQAhzA1C25HT6j+jZrwxO9INMEnSBTUXhrbIBTKLJH/skBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LkuK7yKdm6pmfLbbZpOnghu/pn2oX+psfI2qgmjv7+8=;
	b=xOdyb9TdhGegyuu55reYJiveB7p3HskKQ/nme5H9ybWY3+z2fu6vSuN4IbiKl4E18qJS
	 4wSl/S0lrV7h1C0XoVvJ5sKer3V2HgOFnBjXzC0Ze/h42cmsbJCJj7SjH2KvsouU48JNK
	 nHB14fKkhgcK2yDnyJm7HKeCrrS68XLjSJESDWTobAfhOqv2fS7K7MQw1hpMlH+I1wKdN
	 fH7uCG/nhx2bgKK3fTsmI7Bqh262LwwCmPxoeAMrBfxNxUCzqBmcXkfmU+drZRjjGVLM4
	 wtorzrLmLpO9ZWrz2klHfVyiHZdxqdyp5/2vmyezdQUBElBIJsxTuzhPgdxy4BNckIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pPlVPXZp;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86258606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86258606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pPlVPXZp
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so574959f8f.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344365; x=1797949165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LkuK7yKdm6pmfLbbZpOnghu/pn2oX+psfI2qgmjv7+8=;
        b=pPlVPXZp9zwiA3angSRT1twJZcqG8fCzi1FuEzSdoYPUBzuTiBzMiVC7KcCG/7QOWr
         kssBB/Tpodv4Gf3DxEpHS0hlp3dSFTHUoy6m+DrrNAOWkUHwjtVmgVb9t2qwS4gsBtXl
         kjrIUzY7GBUXcYiGAY2Zz8sAxpmNCakmwi0hMYxbeH7J1ytgmiKzGHil60CXY5qV9/cJ
         BzlZ7zqx/0Ls8jvAeoNLMV9Wlax7mgB2QchIxjdtGUHERqY6CHlUZUHYAieAjFW+knCf
         ylC+CkkRvgF5JNR1RVn1ntyqKa8mUtsQQthDtehtfM7eqAAfSh+d51Bo1PqnQpfJKw34
         3PjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344365; x=1797949165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LkuK7yKdm6pmfLbbZpOnghu/pn2oX+psfI2qgmjv7+8=;
        b=kEwSn4MyIhYd/WslQqBkZgI7Uw/R0PIkIM53oDydM8SvqzaDomt4qh4yS6pu3Ir9xb
         oIlPPm88FpPcR9kaz3EdoC92Hc4TgweWg/ICDlrXNsFRZXTbozbJHjeoDMqOSwckHyCk
         EkXP41KvE60FAso9MwxR7xCpuBajT769JZhYWztUVvJc/uzvYj1kL5YOKwcl13nQJGlV
         XdL8+dnZ9r6jcAFwDNhE/bly1pNHzqU3FLPcrwrelWNr/cBjRruYf8SR4kMgtz+2enx4
         BUV9fGEVJUwYA3PK88Ut1wY4i4+4V/9dQE8vBLRrcoXu+4LkngEYDQZf83p4UDJ54hck
         eWXQ==
X-Gm-Message-State: AB4q+uEaJB+ss1PXjNcFseH+3vtIU53EXFJqIyaZZxEfYDZSNA+1xNoc
	EE2Uaa9KpkORR8FXM8td5XfsTm5JbmdefICvXf3xCLVc0VDU4HDKj+Yf+s6LOH7QuhtTHNbvVMV
	RVUbJC1TUmg==
X-Gm-Gg: AZFdTZdqBiMpGCRNtGyz20vNhJJa5+rtoNgTlOXqpXs5tUqJNMXQa0aDMvrE/y7me/4
	FobEJf/I5AoSCumCKCTFeyhE2/d7xMFLmAbHY1H43jhJ/2fr9kFSqKQSIzNNt8jHZ3fMS0iMFCW
	WsqtovhnnsXPt/W4b2S2MgCFJfl+qQmngc9zuuYpe+0cCP6PWlpq4uxC1yB0y9gm29xEARwuSU7
	smiB1blRsrPZu7GuxnMzJC1YN/IPcOyyjodYnvRJqseE3FBZJK/4CrtKRnA/0VzrulDGHko/ZiE
	wuvT++o76dAUNv/wXozap0UDsatVjeKbUySDKqCG5zZ0WVOMkbZB8tM6/2AKrUBxhchLTpmEG+f
	JHCkfaB9KHDSS1PJPQLJKGx3oJD68QERQRFgtIYEwtAg36KmqMHeBHLWK0X1jOnpGZ2+W12sexW
	arllHLIyUH4ltgg0UHObZRVHXOfD4fY6ET3I07FQu4N4ha1G0MyeoxF6e0Xh4DqxKzZkOJ2/lFp
	57X9FO5bPeMvY/jvNRtoXYnkVaQ/C3AvNzSa7/BOaqvnFezVUQXGtm+gfmY3fSsbmvMr8o8TA0u
	oNslSH0H3wj3J5ynizYhtSuqrUNqaxW9LOMEFqycrBp8rweRYyV6lPc=
X-Received: by 2002:a05:6000:430b:b0:4e4:c9e4:a45d with SMTP id ffacd0b85a97d-4e92496ebe4mr3750105f8f.30.1797344364921;
        Tue, 15 Dec 2026 06:19:24 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm3614639f8f.11.2026.12.15.06.19.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:19:24 -0800 (PST)
Message-ID: <e0e6ac7e-9e11-4ae9-8d33-16643907d35b@linaro.org>
Date: Tue, 15 Dec 2026 14:19:23 +0000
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
Subject: Re: [PATCH v3 04/36] perf cs-etm: Disassemble from the same kcore
 that Perf decoded with
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-4-ded477841da5@linaro.org>
 <sashiko-outbox-268845@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268845@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:21, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf: get_dso_file_path() trusts raw dso_name without checking
>    kernel DSO
> --
> 
> commit e2192759585613f9956c78404706695c0cf91f4d
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Disassemble from the same kcore that Perf decoded with
> 
> This commit updates arm-cs-trace-disasm.py to reuse the kernel DSO path that
> Perf loaded for decoding, such as a recorded kcore, and drops the redundant
> -k option from the disassembly test and usage text.
> 
>> diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
>> index c74f42837eb8d..edc375b97c98c 100755
>> --- a/tools/perf/python/arm-cs-trace-disasm.py
>> +++ b/tools/perf/python/arm-cs-trace-disasm.py
> 
> [ ... ]
> 
>> @@ -105,6 +106,10 @@ def get_dso_file_path(dso_name: str, dso_build_id: str, vmlinux: Optional[str])
>>               or dso_name.endswith("/vmlinux") or dso_name.endswith("/kcore")):
>>           if vmlinux:
>>               return vmlinux
>> +        # Use the same file that Perf loaded for decoding, e.g. the recorded
>> +        # kcore. The name is only a path once Perf has loaded a file for it.
>> +        if os.path.isfile(dso_name) and os.access(dso_name, os.R_OK):
>> +            return dso_name
> 
> [Severity: Low]
> Can this bypass the build-id cache for a userspace binary whose path ends in
> /kcore or /vmlinux?
> 
> TraceDisasm.process_event() passes sample.dso_long_name as dso_name and
> discards sample.dso, so get_dso_file_path() cannot distinguish kernel DSOs.
> For userspace DSOs, dso__new_id() sets dso->long_name to the mmap path, so a
> modified binary is disassembled from disk instead of the build-id cache.
> 
> When dso__load_kernel_sym() falls back to kallsyms and sets dso->long_name to
> [kernel.kallsyms], a readable regular file with that name in the current
> working directory would also take precedence over the build-id cache and
> find_vmlinux().
> 
> Keeping sample.dso alongside sample.dso_long_name and only trusting dso_name
> ahead of the build-id cache when sample.dso identifies a kernel DSO and
> dso_name != sample.dso would avoid both cases.
> 

Will fix.

