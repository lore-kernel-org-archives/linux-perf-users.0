Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644565;
	b=N5pqwMdq2mW9aRzV76NMclvJ48gleiqjSJbO0VIZSZjvrhvOC/2U9UBUo4CmqOmMYumz
	 mmfqkevfS7mXkf03pRW2OXtfMgCEz2aqwt6brjaKBAO+NvZqaBqZ0Cj4nsI3dnH2ZkCf4
	 Rdzjf+u215ZoA283vaAZyLpCIprxSqCdeudJ49Xbp/CMgcGq5NRbB5U/RRTo9l5LpbfRt
	 qigmIAIRu5G/Z5lxZQ+4iVvTxfKjNmbm2g0dVVDS2neAmazN9/pIfm4TqRBQOcMGwjkgg
	 DDBMe5xaGREQXMLOH7M9a4P+5VPpjbI2v4la9DScOw1e+x7aMuYluSKWP+LK1yO974A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644565;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=o6qqhL2L6VML6BgNeVjmR6a6znz2um7UaUooZpcWNdE=;
	b=eWY77+QfnXgjP1mWU9SrgsZf/YrzKG/FDX/F8MJSTxOwGnw7uHNuEJZM+Jzd7vsJg39B
	 jHEWmsk2RejnsqagB/Fg9B4L+HOxEoSKl0FiRElI5q9Hc46LTfRAcTIhuJCcRhYK4Ymw/
	 /JnvNnZu2pMW8XAUdfrHX5zLwfON06ocmZXeDRsbjH+RJYR2QVeYwrZS/WoHIlTsLcR4g
	 DTiFdePXLLqRNmCo1v2wY7ugYMf28WVAoOdY2ItjY7boWcOWZJUgwEYnMempIZ8en6WYp
	 /30rQZxFrP6YOiaIbHokCzRMfOiYxF0tesUP6AeXjuWF6cGKQWAZNOJlGOUjlfKkFtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=c5SmaDLd;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB17606A31F;
	Wed, 30 Dec 2026 15:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FB17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=c5SmaDLd
Received: from [192.168.0.21] (ip-095-090-243-043.vkd79.pools.vodafone-ip.de [95.90.243.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 6BCF64C2C90B58;
	Wed, 30 Dec 2026 16:28:21 +0100 (CET)
Message-ID: <97852c11-d8d6-4c57-a195-93ef0d308230@molgen.mpg.de>
Date: Wed, 30 Dec 2026 16:28:16 +0100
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
Subject: Re: [PATCH 4/4] perf: Build SIMD register output only if a PMU driver
 supports it
To: bot+bpf-ci@kernel.org
Cc: peterz@infradead.org, mingo@redhat.com, dapeng1.mi@linux.intel.com,
 tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
 hpa@zytor.com, acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, james.clark@linaro.org,
 linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org,
 daniel@iogearbox.net, martin.lau@kernel.org, eddyz87@gmail.com,
 yonghong.song@linux.dev, mason@kernel.org, ihor.solodrai@linux.dev
References: <20261230141802.549628-1-pmenzel@molgen.mpg.de>
 <af008378fa066c7fa293a53695bb5740176d18d85c402a873c2836a202a0cb3a@mail.kernel.org>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <af008378fa066c7fa293a53695bb5740176d18d85c402a873c2836a202a0cb3a@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798644502; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=o6qqhL2L6VML6BgNeVjmR6a6znz2um7UaUooZpcWNdE=; 
	b=c5SmaDLdi7tXHR3pue/UUfm7spenlXk95sCWGgvkuROOkvjed7Iu8rlPuzos4+J5qqvx2/e//qYR
	Zeo0UKJidsdwpeNC6HHgYiyKyIWE35N3PN649LTAbvagBy16YRgqpwE1AwX1HC0ua9Es3pjCq0uI79
	GCweBzQJuI3BaPnN/pNlCZkNQbwjL3XwwM6l7Q2orixmLMhUsXcz/5CObWAFBejMkToKY6kAzfmsg2
	tBz0TsQLzFvFgrUwFatDA16u003IO0ONqqF0YW76KBH2WMk1pAuAgn+6HASPE9jhxfUDQm9zMuOQ2D
	Hi+8JS59gXUzu3ZogX82t+qWsCZMwytg==

Dear bot,


Am 30.12.26 um 16:13 schrieb bot+bpf-ci@kernel.org:
>> perf: Build SIMD register output only if a PMU driver supports it
> 
> TL;DR: Not a bug, but the weak perf_simd_reg_value() default in
> kernel/events/core.c may now be unneeded; dropping it or guarding both
> definitions could turn a silent all-zero SIMD register output into a link
> error.

[…]

Thank you, good point. Nothing calls perf_simd_reg_value() without 
HAVE_PERF_SIMD_REGS, so I will guard the x86 version and drop the weak 
default in v2. This saves another 224 bytes in the i386 configuration 
without CPU_SUP_INTEL.


Kind regards,

Paul
