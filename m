Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344374;
	b=RVgReQugjoYljubYS4lbg4pk0/ZElPEzl3qPb0HTSr0JfScWE7Ks4b2HjPgXazBOZCje
	 qQ3+Os2T0kAKbyKw08PWqC3541A23VEBh1OlQmTJgVWxwSNIcw0fixrzNgFM28ev/Z0dP
	 n+5IKmOW2KxOJnhYYf0NG7yqbswWTGa/CLUuzQJBXf0vDP7dZQgtH4xSI5LwF2FiFYvSs
	 4BZ7ux+pl/lXavfFlmqiDB0FnFHeluzmvm3TaBQvlpRca3LD4Lu3Ee689aUPgSxZGpvFf
	 YsSOEOe8xka7FoFyVUwiIKYSl93KOCwA68aPckhIeCY8eta3uSF80n/mhkovQ0vSKnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bYIALdZRtg4n/dHttvW+OAjwo7gz9vEHmaaIZARSJY8=;
	b=YOnAwpi3Nh6qnmMMzQjJXTgiSGOlbvESnY4drgcwXXbOJk/JeV8AyMN3QEXCGW932RQq
	 oWGGS10ccOX58ozrLnXVNFC2QKvfGYRyb+CUW7EeBwOWGeZ6QeRPW6fLO1n9ciB7jjjTZ
	 FtMw/uaJg4GTY8cBOsXMfIM1mEVFcJPfR2sm5VyxlZ95XCR5gz4Ncs+RH+yj1ZrCeHkAm
	 BQDmQQktTGpDN228QGi4n4o3ZyVsXUhkJE66vOSzbxbkiz/HAM8igfQNZveErOXRt9Rzr
	 E4IqPdq+I53PSdr0y7GulSoNFoygY2k2k2heoKzAMWdKnIF9Vqq4Jd0jn9HTKi4qIRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R0E3lrS1;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D199B606A326
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D199B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R0E3lrS1
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49412eb1474so514592f8f.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344372; x=1797949172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bYIALdZRtg4n/dHttvW+OAjwo7gz9vEHmaaIZARSJY8=;
        b=R0E3lrS1U3CtAYi7f8dicZMgDMmU9IuQ5Rhb71k+P6IkJoxgXppsixiZQia9Y45C9N
         UhvNBbyfWQe1Ss2jvMgmcIGIRgd5ZfQ0EotF0bF4ZyXMjT5Sg/aDNPljcYSP0VJlSqBY
         8sje0LTLxHtpEqxaQOoP4QFCA1BFERir/d76IfLEUu5HyIXcPyt4s8rarU2THFKBR9xV
         JultIZgSKEBux6FM5Lh68T0WFw33QTfcjVYXFwPyYXwUFFY9AP2JbxvmNr4qw+00/eat
         M0wAG7XiUcgOhkBlQvYBRj/ZyQUMhd5VWpdoF8P9S6OAYHBccLwdoGBQcZ9G8pH7WHvG
         Gquw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344372; x=1797949172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYIALdZRtg4n/dHttvW+OAjwo7gz9vEHmaaIZARSJY8=;
        b=wa33BVXvqndxLah7fhn+Awyj29pT+HshxFPHEqKSAuFbwN2MZc4HMwEYTE53oP0huM
         xBmM64lI1dJ+xcetzz8VRwSQTuy2L6X/KMTyHpoCbpe9S0CqZw+AkHy+WF5HvOzxii9p
         IyL8zVI9Umdu9KfC2/wUPt/jj4DGFlPR883hkfn0FL3d9YbLeEFP1RRmt+pVDF0FDfWV
         6XeAcM0Tz5De/GITB+zs/zu77akHie6IY1u9jpeIa0dHq6n05T2l0ExhXXHtgP3mthaP
         XRFHW/kXB+exiQBmkurf8rob975myA6nOBwqteLaeQIVqeDX1F+7EBmGNjEUxd0cgPxD
         YESg==
X-Gm-Message-State: AB4q+uGUtuHoFdyrfB0R44Etzi67f8PD1IU+TSOaAE1o/3KYExbwVrMV
	/fp3T43vtxrYi0Inor9rp2EaV+dKW/TIO5SlEax4PXqubQYzqQ0rAU8Rs551GBYSws0=
X-Gm-Gg: AZFdTZfnlJLUQx+kEeuHkUWTsA1DZz9Xk9dbHkG7FZJUkolAtMXBv4Ejre16+lwVUkd
	lml8E3Vx390awgfXYVL041d64zaQkVP+NZNILHV6BXtR7v7eMnWvzE3OtRnJieADL9PUU1ICfYe
	Rl3OjJiKhVthE0qvb8VPDitQbVQ0MnUytatpu/Z9tsfwXFIpv31wx2mkVitFlPeh51gy8ANKXC9
	xoLyhdmxijxzjes8mL8ZgKLBTy4cGFlTGdTh07POnGNWvyACImlGEtweLG7tq9urAowI+63NGDN
	NnuEoExh2gCs+8TcTITduuamvzC4D3k+Q9rBsuN74/7ZjRRrVQlcWLM95dbZ4mj0V5eIcGXQH5Z
	5XbwtRImKAZUSYKuvGExMUyd2FoAmi+2hkOI6kMxhgvgV24u0/Jkw0JcGNU4VEBOqbzsL1oyH2h
	XkoHsM2TcY8GZIjO3ZhWPoiSmB169Q5zYCt377klrjXaoIcpcyxPFPmG8IxtuxT0FIAzXoGwwXe
	O4+B67gtOx0eFJHj0ea0k6/1FFiHen2fKG4HptckkelmvlSxB3X/qnbS7V/vmWtK7wQuz8vSWaE
	XG3JDg78Da+Iy2a0ruE/td/E6zBKfSoYcg==
X-Received: by 2002:a05:6000:22c4:b0:4ab:f0ca:853e with SMTP id ffacd0b85a97d-4e923632fa3mr3654116f8f.10.1797344371527;
        Tue, 15 Dec 2026 06:19:31 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59aasm4029788f8f.30.2026.12.15.06.19.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:19:31 -0800 (PST)
Message-ID: <28c42cc3-574f-4227-a1e5-dde903b34fab@linaro.org>
Date: Tue, 15 Dec 2026 14:19:30 +0000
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
Subject: Re: [PATCH v3 03/36] perf cs-etm: Fix kcore argument in disassembly
 script
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-3-ded477841da5@linaro.org>
 <sashiko-outbox-268816@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268816@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:09, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf cs-etm: TraceDisasm.run() fails to block
>    PERF_SYMBOL_VMLINUX for kcore
> --
> 
> commit 39684f243770ed4a3ee6dfa0b63001dbe147bd36
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Fix kcore argument in disassembly script
> 
> This commit stops TraceDisasm.run() from passing -k/--vmlinux to
> perf.session() when the path points to a kcore file, so perf decodes
> using the recording's kcore_dir instead.
> 
>> diff --git a/tools/perf/python/arm-cs-trace-disasm.py b/tools/perf/python/arm-cs-trace-disasm.py
>> index 7cf0af5d27805..c74f42837eb8d 100755
>> --- a/tools/perf/python/arm-cs-trace-disasm.py
>> +++ b/tools/perf/python/arm-cs-trace-disasm.py
>> @@ -381,7 +381,10 @@ class TraceDisasm:
>>                   "sample": self.process_event,
>>                   "itrace": self.options.itrace,
>>               }
>> -            if self.options.vmlinux:
>> +            # Perf can't load kcore as a vmlinux, and it already decodes
>> +            # --kcore recordings with the recorded kcore, so only objdump
>> +            # needs it.
>> +            if self.options.vmlinux and path.basename(self.options.vmlinux) != "kcore":
>>                   session_kwargs["vmlinux"] = self.options.vmlinux
>>               try:
>>                   self.session = perf.session(perf.data(input_file), **session_kwargs)
> 
> [Severity: Low]
> Does omitting the "vmlinux" keyword argument still let pyrf_session__new()
> pick up PERF_SYMBOL_VMLINUX from the environment?
> 
> When invoked via perf script -k perf.data/kcore_dir/kcore, cmd_script()
> exports the path into PERF_SYMBOL_VMLINUX before executing the script,
> and pyrf_session__new() falls back to it when vmlinux is omitted:
> 
> tools/perf/util/python.c:pyrf_session__new() {
> 	...
> 	if (!vmlinux_str)
> 		vmlinux_str = getenv("PERF_SYMBOL_VMLINUX");
> 	if (vmlinux_str && vmlinux_str[0]) {
> 		psession->vmlinux_name = strdup(vmlinux_str);
> 	...
> }
> 
> That still sets symbol_conf.vmlinux_name to kcore, which prevents
> __perf_session__new() from loading the recording's kcore_dir and fails
> kernel trace decoding.  Passing session_kwargs["vmlinux"] = "" for kcore
> would skip the getenv() fallback while leaving psession->vmlinux_name
> NULL.
> 

Will fix.

