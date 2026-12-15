Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344265;
	b=uboeuNokVx42V6tw914eII+5bCVxHHbsYyg7ZQhRrEIUDWCdpsq7JGgr8yEYbXyInw2P
	 uVYXPKpEqP4/WnmdzrSqyus+eDCxdk4x9QpuOr+EhipCsX0lcudHCSkShiC1Lqa9nEw5v
	 QKRF8xzjCHd/bkJPKDGTQVgCQjt6wjmhMPyVEJVneWRvFraVgGAX3IcCBLaJxesOvkmmA
	 P6y+8tNL6SqSClcbdtRMHKA9gukF8VbRjkuyzZXRxxMdkZGAjsWgPtytQqxoviMtgOetd
	 zKxxMX6MX1r8Uv+O2Bzqz/H6TzopKr9agTZjVekD00aI6Iv3bPYZgdoN89uMv162J7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qGfS+yTIguMRAtVpRo2+HEiZs4vIl/floht/lXV+Pbo=;
	b=F+YZdMmSt2CA43pdLLIn2EKpq/peYrg2Ez3tGPlQ91o5YKmU0F9uHDRmiNVZ/X8TlpV0
	 PujcwozgN5DCy4iPnxwW4FPBlPjHanQYyfLpz2Yd3DeFi9pXWrv2tHFZhiQkGZKSIbioZ
	 Udrzn7ntCdrKQoZ+y9JPvD5WXDNEytizz6TvY8r+JavyJ2YI+j1LKq1BLAT//ekSI9EFg
	 zO1yR/1uqWxr0SDI5JLopRSLIVuOABJt3hF+7/ChX/YfoxhktWmzR0+M9SVx5Kg4Euu/z
	 Y/RM3IJxQijlY+Eho/yr06Qotrved80yB7kdmvqmQd+e++Y2OvEX+zKFP770HOsOU4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqkFFex+;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE29C606A321
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE29C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqkFFex+
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso7661285e9.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344263; x=1797949063; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qGfS+yTIguMRAtVpRo2+HEiZs4vIl/floht/lXV+Pbo=;
        b=lqkFFex+CQYaw0+0VUB+KqVxQwllyW9H3HsAvz6AoDSr6KxCNMwVb3cJlLSMLvIUI5
         rcLDPRd0IVezw7eRJhrfYMWc9li7rlyONFCQMFHU0gIEF1pSxYH9Oa6ni8jrjyyAHOIK
         fumoa3lBu5urpiy6WTwSR1xwwHV/4Bwrv4ScxIYYhfHnsK0sVXsqJXYdyxbWT/fBZVXR
         pxpxg3Vb2h/COtpagBMXIagZPmZfJ1Zirt/WJ1+SN5VddZbhp9+BWJAsJ2Jc/AeqCtEX
         5aBn90XYg52YDRWmpiNTxLv52MbNbIJXlkWm9DCxvbFm+KxK529/j1LTymxiZ5+c4VxY
         7xcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344263; x=1797949063;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qGfS+yTIguMRAtVpRo2+HEiZs4vIl/floht/lXV+Pbo=;
        b=jVybNxiF7mKiyACg8tXudbBSoaOecqHShLMqoM2+DrIjahkH4lqxxBRkhfZnjGJdXo
         ii44HRYPnG5eR8tMPaFTgLCX5dvKCiQJX62TnlptfiCQn4epfjNp6XvHLK0EK9Bk6LOp
         kSpw4qq86vjWyHL1JLMlB25lb5kYiLE6TN70yxge7jm3ZVBHQXmUDLTm1TVZcPCIZeea
         dXTwRq088RibPpyoARDfUyOF0UZi1QPoOjlsHBESDKKxubH3OwIgUmtXwpf77JLz1dKD
         YAgOSL//9DN11X4Yf1zh9ngOYzZ7AWaWSiVw9miTa4DCS2ULyeZ85PS5/h8oX6HqNNOb
         u9xg==
X-Gm-Message-State: AB4q+uFpJhCzoh/wAPThQfFJFnjf/6/bEB92WSse0ySZKXQtoZsLLT3v
	LHQWFdIvQKS+4Rxs1Y3Xbh3Yo8ItPSh+DERZVUnxxCGJKbu9TydwkfqoyNDMNlfWtTezIhNopXt
	Nhj/1WiAn9Q==
X-Gm-Gg: AZFdTZc2hvpgy/M7QQmwEeeo28XiVn3KHqirHQM2tY1tHrK/lvOVnSgN+D84MJzDdd4
	tgAQqLBkSmrd334fVHkxrxGedJIXMCBqUbiq+CaELjy8hIFjDgMia+jrK5S1hVXGBXumQqB5Zty
	CJN6XpBIqQS9dBdApPxVqiTzz8Jn+XjxFxZTrRBc0iHr3HYOs0vgkCP/URcJcNZi6dzCAOAPtZR
	INeiAliL6ffjeRlDvIDXzQvQLbkwJMQ2kHXrxO8jJQ1ARJHvUe3icdnAxKdd/x951IMs1v3uVKR
	4mVq3vQC/f8svOIh8A6fnpoZazy3bELQCDAOyewDHaynV5+sryFp5le5nmrIVPFeljXtBnjnzT4
	g2enubUWIS6FAJxfOz/tgmDx+70ErVpHSetcn546bbKKqmjct2dxNT2mZ5OAvMGaGXB4onCzLxH
	K5ErPSu0cmYLnBSp8vOTW6e+tQRjxJLp/MShsZWCKvUw19yYjRfNMj8fb7QBugV28T4hszEEDJL
	dJxvz/kQHzeHNmZqOPUWGstzR+xNtB8bs5ca729eaiscxifxEU9LWUNZAI8cns4Ok1rarGhzRdo
	ueFdd69TrSUZ1eEt9HjrY9uKuPasU5BPJA==
X-Received: by 2002:a05:600c:4f15:b0:4bd:9195:981b with SMTP id 5b1f17b1804b1-4bd91959e6fmr4038595e9.33.1797344263090;
        Tue, 15 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b65sm3988429f8f.12.2026.12.15.06.17.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <7ee90291-006b-49a3-aec7-0156676ad0b9@linaro.org>
Date: Tue, 15 Dec 2026 14:17:42 +0000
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
Subject: Re: [PATCH v3 34/36] perf test cs-etm: Test decoding of kernel
 modules
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-34-ded477841da5@linaro.org>
 <sashiko-outbox-268899@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268899@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:38, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] perf test: kernel_module.sh fails without libopencsd instead
>    of skipping
> - [Low] perf test: kernel_module.sh perf probe gate causes spurious
>    skips
> - [Low] perf test: kernel_module.sh [ -r /proc/kcore ] misses
>    CAP_SYS_RAWIO/lockdown
> --
> 
> commit ae39aa3eef554c872310c6706c9b09161e45ba1d
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Test decoding of kernel modules
> 
> This commit adds a shell test that records a kernel CoreSight ETM trace
> with --kcore and verifies that etm4_enable and etm4_disable symbols are
> decoded.
> 
>> diff --git a/tools/perf/tests/shell/coresight/kernel_module.sh b/tools/perf/tests/shell/coresight/kernel_module.sh
>> new file mode 100755
>> index 0000000000000..e1de96a06e7ae
>> --- /dev/null
>> +++ b/tools/perf/tests/shell/coresight/kernel_module.sh
>> @@ -0,0 +1,59 @@
>> +#!/bin/bash -e
>> +# CoreSight kernel module decode (exclusive)
>> +
>> +# SPDX-License-Identifier: GPL-2.0
>> +
>> +# If CoreSight is not available, skip the test
>> +perf list pmu | grep -q cs_etm || exit 2
> 
> [Severity: Medium]
> Should this also skip when perf is built without libopencsd?
> 
> OpenCSD decoding is opt-in via CORESIGHT=1, while cs_etm recording is
> built unconditionally on arm64.  Without libopencsd, perf record succeeds
> but perf script hits the stub cs_etm__process_auxtrace_info_full() and
> exits non-zero under bash -e, failing silently instead of skipping.
> 
> Checking "perf check feature -q libopencsd || exit 2" (as in
> tools/perf/tests/shell/lib/coresight_exception.sh) would skip cleanly.
> 
> [ ... ]
> 
>> +if [ ! -r /proc/kcore ]; then
>> +	echo "[Skip] /proc/kcore is not available"
>> +	exit 2
>> +fi
> 
> [Severity: Low]
> Can [ ! -r /proc/kcore ] pass even when /proc/kcore cannot be opened?
> 
> The -r check only tests DAC permissions, which pass for uid 0 without
> calling open().  open_kcore() enforces CAP_SYS_RAWIO and LOCKDOWN_KCORE
> at open() time, so perf record --kcore will fail instead of skipping in
> a container without CAP_SYS_RAWIO or under kernel lockdown.
> 
> Opening /proc/kcore directly (matching record__kcore_readable()) would
> skip cleanly when open() is denied.
> 
>> +
>> +if ! perf probe --dry-run --module coresight_etm4x \
>> +	--add etm4_enable > /dev/null 2>&1 &&
>> +   ! perf probe --dry-run --add etm4_enable > /dev/null 2>&1; then
>> +	echo "[Skip] Kernel debug symbols for Coresight aren't available"
>> +	exit 2
>> +fi
> 
> [Severity: Low]
> Does gating on perf probe --dry-run --add cause spurious skips when
> symbols are already available in /proc/kallsyms?
> 
> Even with --dry-run, perf_add_probe_events() calls
> apply_perf_probe_events() -> open_trace_file(), which opens
> <tracefs>/kprobe_events and fails if CONFIG_KPROBE_EVENTS is disabled or
> tracefs is not mounted.
> 
> Without -f, get_new_event_name() also fails with -EEXIST if
> probe:etm4_enable already exists.
> 
> When coresight_etm4x is a module with stripped or absent .ko files,
> dso__load() skips dso__load_kernel_sym() for kernel modules, so
> perf probe --module cannot fall back to /proc/kallsyms even though
> perf record --kcore and perf script can decode those symbols.
> 
> Checking /proc/kallsyms or perf kallsyms directly would avoid these
> spurious skips.
> 

More edge cases to ignore.

