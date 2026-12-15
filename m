Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344319;
	b=PavhpW3XFbY+mARj8JJZzxCEDh2tXQZWvoquTrmfE/0NPFQUly4nkKhGJoRspvgX0OoH
	 jrvJa0lrTKdvODgJx9AZDjuqIK95MncugtEQFmof5RV/XBnsNS6BVjFXCiPCMD//7rlNY
	 AB1nEAZDsbZ5Cdnh2Jjq1gV0wfbshGSDDG6B6Ch5uLy/JWhx9uar0GPHTrMLA6/bljRr+
	 xcQF4/0x2YPNw2QnV4fVT/i+x55hZsQ3L91/pB/UZ9Lr5Fvdk7yGN7wK8SuvQPTuCuKWV
	 Mk5UA4S3SbO6icRvkanCHbi++J8X6EAoZapWXXf5EzCefoK8zkbqPl8vEs+c/XpZ6nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KZzWXQ6BOd8YWqPyV57nwfuGYJ72L+NOsKAePIFgoAA=;
	b=Q6Y9n5iGuoxLmoAmAHEB1pQmVnMURY2Vo1yeL2hhDr+69LlUDulCBuAscXt8kwUP7jh2
	 ml86GaAW+56nZnLBmjKrqTZE3h9m0268CMsKo2CkgQe0hZZXZir3FGWgQrOCkLWFQFIf8
	 p0qA+bbEbIcPg+f3UNv6wpbZ7Jb+pY/wwg/p0Ro2jWcvIGzlUP/XYWPIAnO1ZWLzv1OIN
	 gTngUE6V0sCrLrY5cflIqJr4NDbc9ruTdUWsxlCjGCITOUH/2X31An51Dj/AodkUeoRCS
	 6xQkuBMLuKqq4McNYnoCg7nQwnvmm7zjHJ0gQlbuOSI6O1oOusWx2xFbEXmNdwAp1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=azxJu6PY;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76634606A336
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76634606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=azxJu6PY
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492f0a1b685so716570f8f.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344318; x=1797949118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZzWXQ6BOd8YWqPyV57nwfuGYJ72L+NOsKAePIFgoAA=;
        b=azxJu6PYw++DNi/w/3LQPkm5R69HBqaEd5j6PQjej3I7p2yz+fMXsbocvFB1nSg6+x
         8A6ghA7SRNC93YXOSZVd9HCPjrtTFDDdVKTJ8YLrugS0gddyNsOWdKGPYm5toa/4mKH5
         P5VCGteCxd56Ut+OgFPE2YqaL4B6ZzC3zmdOLfwAlIcoy3On9kwsIJGjwcpp8wOHX5rl
         H7DgZ25hpMXTHhPbMiKyof4HQCyWxk1GhkPdz5moPNAEHFLxiX6Mi+SPny2utWjEvvGm
         paY4W+AFO0y3VNCl03PVxbOaZhZyW6gYFhsC1pfE7VMY8SRR2H/LDaZYfCBPOkMVGitv
         kolA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344318; x=1797949118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZzWXQ6BOd8YWqPyV57nwfuGYJ72L+NOsKAePIFgoAA=;
        b=IhN+fRTOxKjrXtnCcvmr+pnDVUwru0j7og7r5MFlMI3lCxE5M12g3wLfCYZ3BNSjeS
         b3Vumw/SbHwxZqGeas3VV/N0UIJ7MrO1Y6kanaF8mATfKHAi2n1E++PovxNSOJ59wND3
         ZPqU5CNJMJLnU5iOx1KTQepi2tvB1WXnJKEAn7uc9g1gItG1PeJHqSJwpXa2o9GkxqZ6
         UDPt5IemjTCf0lGQpZ2SYz6Aph4WpLkNXpUXCKkxZqp+qTT0ym+m2jqeitYK1H0BG3r4
         DuGF9zG8JKQFE8yGEjYblH8yhYPk1VDsijr5uaS3J8PCE+dwGpYdQiC3iI7LHsAPX4H3
         nB8Q==
X-Gm-Message-State: AB4q+uFtS2oK6cMSt73VulAADfgjYYnCI/5VAJ7JmU2UOHnM5Kfv/NCR
	qGwhjBepPygRon72lOLPyRra+1RuegQNOx6MGYSaL2C56lybqUNvjEGff8ziBlq+OFtLA4GDpRL
	ZUsj9F3nBZg==
X-Gm-Gg: AZFdTZfLQIc84+p4yBSGBM6u8pfNHczAMhbscYmR2J8EnEG1+tMnVPtGrEyxKcFn/Os
	PB5ublEV+ihilE5LiUUC/WHisAiPGXFJQUKGbGY6eB8fKwIACTOdBHe+KrNHHqxceTjGf99i/KU
	pF/z/NM7jksy+xc8XoB6k1vciiP0G/Vs+NW4iBMxUTab11JRuL15t1qItCnmwQVSrjKVhq4VqUe
	GMRJiu+ZbDwrHUQ5aGfPfp9uyQdUsi/2yRjZ6XJTMH0fECw2uAA2FyNO1eMVd629MJXit8mMAsK
	SCSBYFsaStNt7mVpOktTqNpSeKimifQp0WWaPXmN6cfgl1ocY4uW9W7BPdBCDfeoqmRnoHwHccS
	vlUzGrtZ5xF+71SVXJRGX/Y93r0raFVe1DDOXTn/CjnB3JyAy2B+iYDw4RQDqzDNCD1Kxdds0nK
	vV9tGe3IibxaE7kuawaZBxrWA/EbCwjKLbn7nPpeOU6Pk32hp0cwjqyKTeFf7EYYS/ooePVR7m/
	A5pNUKC18SDYN7oCYyqR+8FlqvX3z/QNSweXgRLceOBLHAXzQw3Rl90/8e5Irx7pZRLMRKdqCOa
	xKm0S84jqdTJO/2AoeJ9K9Y3YTROWJE/yw==
X-Received: by 2002:a05:600c:3f08:b0:4bd:83a7:2fec with SMTP id 5b1f17b1804b1-4bd8c4ec3bemr38904425e9.25.1797344317839;
        Tue, 15 Dec 2026 06:18:37 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm56700585e9.11.2026.12.15.06.18.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:18:37 -0800 (PST)
Message-ID: <b7fb3273-b33f-41cf-a1d5-0b924fa5d3bf@linaro.org>
Date: Tue, 15 Dec 2026 14:18:36 +0000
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
Subject: Re: [PATCH v3 36/36] perf test cs-etm: Test decoding with a CPU
 filter
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-36-ded477841da5@linaro.org>
 <sashiko-outbox-268892@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268892@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:35, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] perf test: cpu_filter.sh hardcodes CPUs 0 and 1 without topology
>    check
> - [Low] perf test: cpu_filter.sh missing libopencsd feature skip check
> --
> 
> commit 885a27d045ab13e413208695ea61e6b90bf183b3
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Test decoding with a CPU filter
> 
> This commit adds a CoreSight shell test that records cs_etm trace on CPU 0
> and verifies that perf script with -C 1 produces no samples while -C 0
> produces samples only on CPU 0.
> 
>> diff --git a/tools/perf/tests/shell/coresight/cpu_filter.sh b/tools/perf/tests/shell/coresight/cpu_filter.sh
>> new file mode 100755
>> index 0000000000000..2758b917acb5f
>> --- /dev/null
>> +++ b/tools/perf/tests/shell/coresight/cpu_filter.sh
>> @@ -0,0 +1,48 @@
>> +#!/bin/bash -e
>> +# CoreSight CPU filter (exclusive)
>> +
>> +# SPDX-License-Identifier: GPL-2.0
>> +
>> +# If CoreSight is not available, skip the test
>> +perf list pmu | grep -q cs_etm || exit 2
> 
> [Severity: Low]
> Should this also check that perf was built with libopencsd support?
> 
> In a default perf build without CORESIGHT=1, perf list pmu and perf record
> succeed on CoreSight hardware, but perf script fails in the
> cs_etm__process_auxtrace_info_full() stub and aborts the test under bash -e
> instead of skipping.
> 
> Adding "perf check feature -q libopencsd || exit 2" (as in
> tools/perf/tests/shell/lib/coresight_exception.sh) would skip when OpenCSD
> decoding is unavailable.
> 
> [ ... ]
> 

Not consistent with the other tests.

>> +echo "Recording..."
>> +taskset --cpu-list 0 perf record -o "$tmpdir/data" -C 0 -e cs_etm//u -- \
>> +	true > /dev/null 2>&1
>> +
>> +# Only CPU 0 has trace, so -C 1 filters out every buffer
>> +echo "Decoding CPU 1..."
>> +perf script -i "$tmpdir/data" -C 1 -F cpu > "$tmpdir/cpu1"
> 
> [Severity: Low]
> Can hardcoding CPUs 0 and 1 cause false failures on single-CPU or sparse
> topologies?
> 

Doesn't exist in practice.

> On a single-CPU system, perf_session__cpu_bitmap() rejects -C 1 because
> nr_cpus_avail is 1, so perf script fails and aborts the test under bash -e
> instead of skipping with exit 2.  Pinning and recording on CPU 0 also fails
> if CPU 0 is offline, excluded from the current cpuset, or has no ETM.
> 
> Enumerating available CoreSight CPUs (for example via
> /sys/bus/event_source/devices/cs_etm/cpu*, as in test_arm_coresight.sh) and
> skipping if fewer than two are available would avoid this.
> 

