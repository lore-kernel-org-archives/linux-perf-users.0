Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344287;
	b=ZWWGHoVzpgo7lVE2Rm+5wn3eccDxJIxp+Omhx/01DJ911blzb6zOmWjF4ENlabTGIHCF
	 Vw2A1VsuCypu/siTYkexyFlBoeW7DJd3x84YofimgbB3mvl9dgDVMJPzoNj4ndWX8SZEh
	 WLQ4fk8mmB6zog4HdtUlL0uaQSMf/wUgz+bqcVniDzAb2xY5h7jgkuqYx3Gc81er4V195
	 za56Q99K5RcTAJ4Kj2+VbLdRY97UrvfYly1/Us+sqySlwuxizCmeWb+y3ayd6CYZlcnvT
	 UrJXWra0xmMFlKF0LvwiHfPxds6Vi+0tf4m4JMoQtkZYMkCCR4q61BTVRFX2MZeOS8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sCU0ri6r6s0CWZvRYXm72LR/1B5fepBxdAn9My02Zq4=;
	b=YUulpRxOBHvMhpUcVvjxEjTIM1YhRXKlqaeLeiwFfiaQlhBtEu8vxsoAfXZXAMNOSz20
	 ZwHXx8+ZED3RQOeEJIy+qf2ZlddyfN73H1bn04peQiXvPQhXJ8CH6d+NDvlXDLkFNDEhq
	 9hqvJgh88OO/Hhk6D3fsJ/YIrdh350nNPs+UNZ4J0FmlAOcTomoP42fSWlT3flRU1kPCY
	 7IRAG/G+MyFcKIaL2h4zXGRc278nAlBleqyAALjIoD2csU5VvBEGpf0l+xGKYGGcyllWx
	 xs8XWCrlAUztsrNWhhInQfzSX2a1dcV9lSbNDSif7VL9GHYQ5ltWcu3pzLzaSciSz/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WweqHtec;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E11606A324
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E11606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WweqHtec
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc28257948so8223485e9.3
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344285; x=1797949085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sCU0ri6r6s0CWZvRYXm72LR/1B5fepBxdAn9My02Zq4=;
        b=WweqHtecUFhwdGdr6cIlqT+XReENOlvEFe/dxg4POokIMlA28sb4HdYgdQY4rCr73w
         Dw0qgVeevWXG8VyLplR1mGwDUat2lYM5TWN/S2979ja1JMy3bno7tdLbN2aho8j1IeYb
         Igius/nvNdnle4YgVDMK1V1I31Ac1w1QYM+ugj1XiHGNfHQfVFB3tzxJPYSWRkNQnIWw
         UAIr2EwIuXYWz5QFVmC2gsh9B+aeKEGxDuKb12t28UTmEdAuNeJkvSc+5laekvbroYEm
         abIj6S8kOyezxSPJhlbzjHTVoid86SvNbRrdlKXiNh0OfuH2doocWAYZP6yJAk+une7g
         zaFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344285; x=1797949085;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sCU0ri6r6s0CWZvRYXm72LR/1B5fepBxdAn9My02Zq4=;
        b=iP0l5Bfjss+8Rzz/xUZufXW8VD9cAtwiHjbgmqfyXTYV8I6SbWjj4SMfbpDRo0gwbt
         eiDYHCVf9mFWJ1cGhW+aliANGaEZBFHtbEp0wRBilEB0PvsodcpmWegDKLEl/xU9ny3j
         e/3ehmDXue9zaedK74y52NkODcAKKDrgKBfLCMAWFTI6SfxiJmajM9XQP2x7/LB3JPSY
         WwFS/C0TZLVpOCfJPDN03wgmcym4ee9jcohKT7Mf07kV3Bomr4A4HECE4cLwGYMlGZZ7
         NaMlo/WmHRW5HCgAItpQVGqr3vKHRnxOM7+lyyLKytTG2WO3WUDc8jG660gXEHpyaT3H
         ateA==
X-Gm-Message-State: AB4q+uFsil2KrY7oJovTCdwGxAkYqF0PK6QzfvNImvH495y40YvRoIoB
	TdPg1ZLyexba6kmRi9aPwnuwVROX0KPQtQQXmZ27cQDmJKVyTD/3khiQmQ7Jzi+6rbw=
X-Gm-Gg: AZFdTZd0UwsR4cmWtkJsIf7wjQUPtLNEDkJPUml5pOk7lW8UGENeskCmyy0GJMtvcuX
	WSvbRQ5pR8VGOytHfWFfYujPsXr+AX9d6ZqEYcHKKsoOZe5LqedKLpqbL0c3WhNdKOqW2ydoYFN
	clLFf74j4xS4EeT6PhovB4UATPC4ykdsVrm2/E/Cg7XPs2il5eDjE2RvK4pW+HAGf7W9emX+vtY
	RcCiAs2RyctGxNvkXjVgdThDiTSQja0gfW35BKz9V6AkIi//ms6hidrCx6cmJ8r81Xx9sIKBfft
	EPvw7wClEXaOFLa1ynQkHA9GC8lt6FTMmSySvz6qDFH9BRaAVnTIyo8TtYUZfKxhevxknSUOMuT
	/6nNEGfTi2l14WIIpIJrpzvxHP+QRrj0sAJ0SJMUCC8hejQ6sJbf4bUKcu/mWy4YVoc8ttF8AM2
	VeColR1ryqy6VgZfwZcRDpYzBf3Y1HlD9a/Aa01064ub4j1Wf9kZnt6NNGZTIUe7sUd6Sj8OAFu
	DN4FbLgJT99sZKoDUwSemn+YapxRlj6MkunDcxN5r3XLQm0nc6w2M+4pVfxLvnNIOihOMfQFDY4
	5g1c3EZhdYi/bbbagtkWFLDAFvb6/GgM4w==
X-Received: by 2002:a05:600c:a04:b0:4bc:3a6a:9578 with SMTP id 5b1f17b1804b1-4bd8c507b4emr41844395e9.33.1797344285504;
        Tue, 15 Dec 2026 06:18:05 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm83854235e9.11.2026.12.15.06.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:18:05 -0800 (PST)
Message-ID: <beb1fbd4-959a-49d2-bf5c-940da1f90089@linaro.org>
Date: Tue, 15 Dec 2026 14:18:04 +0000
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
Subject: Re: [PATCH v3 35/36] perf test cs-etm: Add an HHVM JIT call stack
 test
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-35-ded477841da5@linaro.org>
 <sashiko-outbox-268903@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268903@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf test: hhvm-jit.sh missing libelf and libopencsd feature
>    skip checks
> --
> 
> commit f4c9e44ff1ca814d8cae8072e5af0dca27059c9b
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Add an HHVM JIT call stack test
> 
> This commit adds a CoreSight shell test that records a Hack workload
> under HHVM with jitdump enabled, injects the JIT symbols, and checks
> that the decoded call stack matches the expected execution order.
> 
>> diff --git a/tools/perf/tests/shell/coresight/hhvm-jit.sh b/tools/perf/tests/shell/coresight/hhvm-jit.sh
>> new file mode 100755
>> index 0000000000000..a16453c8c618e
>> --- /dev/null
>> +++ b/tools/perf/tests/shell/coresight/hhvm-jit.sh
>> @@ -0,0 +1,99 @@
>> +#!/bin/bash
>> +# CoreSight HHVM JIT call stacks
>> +# SPDX-License-Identifier: GPL-2.0
>> +
>> +set -e
>> +set -o pipefail
>> +
>> +perf list pmu | grep cs_etm > /dev/null || exit 2
>> +# Require TRBE so that the trace always has virtual timestamps.
>> +if ! ls /sys/bus/coresight/devices/trbe* > /dev/null 2>&1; then
>> +	echo "No TRBE sinks, skipping"
>> +	exit 2
>> +fi
>> +command -v hhvm > /dev/null || { echo "SKIP: missing hhvm"; exit 2; }
> 
> [Severity: Medium]
> Should the prerequisite checks also verify that perf was built with
> libopencsd and libelf support?
> 
> CORESIGHT=1 (libopencsd) is opt-in and off in default perf builds, while
> perf list pmu still reports cs_etm from sysfs.  On a default build, trace
> decoding fails in cs_etm__process_auxtrace_info_full() under set -e
> instead of skipping, leaving tmpdir behind.
> 
> Similarly, perf built with NO_LIBELF=1 omits jitdump support, causing
> perf inject --jit to fail instead of skipping.  Adding perf check
> feature -q libopencsd and perf check feature -q libelf guards (exiting
> with 2) before creating tmpdir would handle both configurations.
> 


Not consistent with the other tests.

