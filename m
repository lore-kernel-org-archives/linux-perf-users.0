Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334872;
	b=TLl85jUJ3MktjZjw9I3WD6ITvHoJct3TAGuhrOVZ5OKLZWwKnSeuprrbH53OnzWrAxJL
	 yh4vY/qb7zAy9NBxB31j2DPegABfWxM6BplOcoJ6xnjLDNtm15b9G8JoxPu0oyTEeUVTl
	 q5k/VFv/fQsZ1tacHVeAhI3/ff+t9in+JIx8sTKiTa2VkDVey3PzcM/TT/wI6JKs2asvZ
	 EF3FFLQiNaK22Nrle4VYPn7RVv9Ti8Dux65yyMLSHWDAtmt+gpV0ZbexYrH5pDvf6Kb4I
	 OBe9PggRpSG5U3lBsjjuBi769XPL/4tnU2wYpPFWmRPVSeJ2PKNKFLd3/1zyeTHZz8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bjONkYtqRakuo9DgMs4XDlM8VD43F+zxtG41wEDYj9M=;
	b=gm6/kR15O5D/9UyQGFEcq9J+diems9HQ/rYVN/AsFnmDniA2LszR8D869UHYZgYUdpTl
	 uy7RmjdZ6NIj3NyCfLZMBDZiwi9xMGGGJJs1IOMwq3F7h3WnUR1jovl57NzxQwg6niL/o
	 mMvwGstkPtOLCUMhoy2QK8x791j2mbn/6mW1U+Z6AHdBUjMoX/zjC4g15qz3uM0yC0U3p
	 5Cx/g+5dhh1V98T4GEPP8KZ6z2e4JWwjw5COKv2q6IecFYz7TkGBnHqZqZtmuKOS/CXiA
	 2swDEPWfznNI5YWTfg7J4LO5yCvYFhvWZXmXF0U7xl8vU33UeJVjjNX5zlf8kDNxOBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tribfzTT;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA6B606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 11:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tribfzTT
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc28257948so6497075e9.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 03:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797334870; x=1797939670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjONkYtqRakuo9DgMs4XDlM8VD43F+zxtG41wEDYj9M=;
        b=tribfzTTjmd45YcyeZnwwfqJbbZTGSFSiTFquZeko6EJfrhWCZNyBpv7hkyj3+lydn
         gIXYdEsHp4ZIxHtwK+DzlZ3p2gM/cPzCkcqgw1WgbiH3arB+pBm1tPnlmCgcWmUhuKkl
         o7WNqaMWTqtZdU2D+ZuhHNKk9W2xwX5xr5V1ku7P5Vrug4Z8jWOFvLGExsFAM4fbQSny
         Z2111ioVFR8rNARuPXKCdpAQ40yHxID4+KXTIAAVMpiFSQHemmK+zOjXPXsgQK8NQZPO
         8L7Ha8UyBP4mO7kXOUSB3xUVvfyqUDGk/Z1b2wgnKUU5pzl8dtX4HaKHy0nqsYN3V0vc
         XjMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334870; x=1797939670;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bjONkYtqRakuo9DgMs4XDlM8VD43F+zxtG41wEDYj9M=;
        b=Snt0EtdT8g4AjJ0r5t5PsLr/GD1T3COweBf+b1z0aOG1Rbyut6GQvz+xzgSYgXyptd
         K04l1AIdT5IeA6ensD5bY+e/Sk9HYGVlZ++MbxvUxh7nrXtiPCWVxRMsJttisoXFr2QZ
         aWBJc8T1YNyIr0URMmX59q3aH/YqSU6n8kPhgre9JZPoD54hGwKPiVzX4AZETAMccGc4
         yBCcU7TZU0yvpprH7FFd+ZY/sn5zGFZpkulSsfvJy2WQtBdYUc3i88ZyBJQifCzohDtE
         uV/vcyDOXKXCXj5o9nhQBnZ+bksVS+wk/4ejkHfjz3yJ7XVwTyHC4GuZxUCU2uCWibuD
         RlAQ==
X-Gm-Message-State: AB4q+uHHAa72miQgBbJQsetHVGnfQADE82gStLYQ/XmN4fNC7LqZ6ke0
	qq2hkZ0NPEHnM8Qg3KCGV3Kiytk9IQdhIJ2Xmyeq8UgsXAdwfb+0qDFcd+VozKhlhXtNrUBnJBo
	NnBfpK+9ung==
X-Gm-Gg: AZFdTZcCYBpfPe/cYIrrXRKq/d8bb06ZZn9PM/8GZ4LVNMvZjB+KXnQm//InxCfbHE0
	5F8XECPeelkmqazQ2lUxwkwBhQTNMppRc2utmhptSNRYldv/+ycGBDpEexVubmX6qBlVMB5sylY
	KSQLEyQwbBpKMsLqNxI16bEXfWNeGLItnxJsjmlItOXpdw0Y7g/quCD68l7fr9HvV3JjAogWhl9
	v3gGN2/h2CtvR24nps5eOdNh8Tses7sXPOM9VdH4rCNrOtdBOkIf/zgjpHv6o4Rf3i1ea2P8ziK
	0meDyar/SD/udysJPl2ehqoLJwEZDlIRMsjK+F29459+1RC/hL/vqt8lH1VofYdEkq7a+TIB/ha
	D/qPjgO1xxzghYcrmqi4s7v8ZQyNbcCUTLnfsyD9xZWZ60hyT5mjvsEw442Kz0O+qlloiuzPlYG
	eTsgQUOWpw/LLT4C/96FtGvraKisOhFirfI3k+vUE/ihDmEpHDFBBP+nVZQaig/Nkl/W7u821Nl
	fBEMk4qSryhHZKXTioKPDvLVRDsAXPHw5KzRQg5BbVbctbQMnvmP8P6cxDSucuVBQIjUBGRfqV2
	rEtOb80zZG3wNFPl+h7Uv1Pec4ry3UTRPA==
X-Received: by 2002:a05:600c:c172:b0:4bc:29f5:f2d3 with SMTP id 5b1f17b1804b1-4bd8c1d5bd7mr31079605e9.11.1797334869938;
        Tue, 15 Dec 2026 03:41:09 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm3209157f8f.2.2026.12.15.03.41.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:41:09 -0800 (PST)
Message-ID: <7e660f64-b76c-42f4-9465-7ac45801d15d@linaro.org>
Date: Tue, 15 Dec 2026 11:41:08 +0000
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
Subject: Re: [PATCH v3 07/36] perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP on
 arm64
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-7-ded477841da5@linaro.org>
 <sashiko-outbox-268838@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268838@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:16, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] perf test: unconditional arm64 arch timestamps in jitdump
>    workload
> - [Low] perf test: get_timestamp() duplicates arm64 rdtsc() helper
> --
> 
> commit 5954a3e7da09d5c357c6a9a865ce6092d7b80cd2
> Author: James Clark <james.clark@linaro.org>
> 
> perf jit: Support JITDUMP_USE_ARCH_TIMESTAMP on arm64
> 
> This commit adds arm64 CNTVCT_EL0 timestamp support to the JVMTI agent
> and the jitdump test workload.
> 
>> diff --git a/tools/perf/tests/workloads/jitdump.c b/tools/perf/tests/workloads/jitdump.c
>> index 01cbbbd564e8d..8422b66ee600e 100644
>> --- a/tools/perf/tests/workloads/jitdump.c
>> +++ b/tools/perf/tests/workloads/jitdump.c
>> @@ -34,6 +34,11 @@ static inline uint64_t get_timestamp(void)
>>   	asm volatile("rdtsc" : "=a"(low), "=d"(high));
>>   
>>   	return low | ((uint64_t)high) << 32;
>> +#elif defined(__aarch64__)
>> +	uint64_t val;
>> +
>> +	asm volatile("mrs %0, cntvct_el0" : "=r" (val));
>> +	return val;
>>   #else
>>   	struct timespec ts;
>>   	int ret;
> 
> [Severity: Low]
> Could get_timestamp() reuse rdtsc() from util/tsc.h instead of
> duplicating the inline assembly?
> 
> Unlike libperf-jvmti.so, jitdump.c is linked into the perf binary, where
> tools/perf/arch/arm64/util/tsc.c already implements rdtsc() with the
> same cntvct_el0 read (alongside x86 and a weak fallback in util/tsc.c).
> 

Doesn't improve anything and wouldn't be consistent with the existing code.

>> @@ -55,7 +60,7 @@ static FILE *open_jitdump(void)
>>   		.pid = getpid(),
>>   		.timestamp = get_timestamp(),
>>   		.flags =
>> -#if defined(__x86_64__) || defined(__i386__)
>> +#if defined(__x86_64__) || defined(__i386__) || defined(__aarch64__)
>>   			JITDUMP_FLAGS_ARCH_TIMESTAMP,
>>   #else
>>   			0,
> 
> [Severity: Medium]
> Should the jitdump test workload gate arm64 arch timestamps on
> getenv("JITDUMP_USE_ARCH_TIMESTAMP") instead of enabling them
> unconditionally?
> 
> With JITDUMP_FLAGS_ARCH_TIMESTAMP always set, perf inject --jit fails in
> jit_open() when PERF_RECORD_TIME_CONV is absent, such as on systems with
> arch-timer errata workarounds where arch_perf_update_userpage() leaves
> cap_user_time_zero unset.
> 

Unnecessary edge case handling for a test workload.

> Even when PERF_RECORD_TIME_CONV is present, arch_perf_update_userpage()
> exports sched_clock conversion parameters, so recording with perf record
> -k 1 (CLOCK_MONOTONIC) puts injected MMAP2 records in a different clock
> domain from the samples whenever the two clocks diverge.
> 
> This unconditional change also contradicts the commit message, which
> states CNTVCT_EL0 is used when JITDUMP_USE_ARCH_TIMESTAMP is set and
> does not mention changing the jitdump workload.
> 

The commit message is talking about the agent, not the test workload.

