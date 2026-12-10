Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897440;
	b=0pZ6+MQXvceOPDv3zmezl5vTGeA6SaiGQBaJYmISVBJiH9J+nQbSmWATXOrZmXUvz6Rs
	 z6MpGIuWIzsmkbMrvkjBqvZvWVtvOx8ciM536efwg/4VPGOr/G8PoAQyawcQ/k+e1v7HR
	 dnnJfrOqu+zIvUbJIhgIrkuG++pL5a9FJp3LA0TYgpHCWEZlCn0gIXcRrCefaAVMABEP2
	 M31kZZD3J1jZT/zCzl7Q81HhOKYhD6nWBTzZqQHsZh1TiZc5Cfn+0xyeb/92Rv+9nU9dH
	 hPZtgfz4Ws59CFvtA8PuipNOYv6coOpXNfs2zQiQD4ROfz01OetAOG9MdOfoZcIMIMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jnzloVRpHE6MZFivNso1HhtsO+8qqh8IPvCoPTFH3xM=;
	b=ZKM6nVSq+aLoeWqwlcl7/KclBueCgiQIQu43RccX1lGuWOHVVleS0EdQhLxN8WaQIFpA
	 D8EEHXSAX5u/sxp4yFHGRRSUM20dHh0EyZuNLt/zkkxW57RSgYJLKAilPFv8WYIw7w60l
	 70cHJgGTn7ExZMIkSFkgVe3hoO82AvrTKzhD4V0STYuYcTkRVZtKxsXXHLqMkn+t7UMOG
	 ZZRXT2ra0BMTDTppYsbadj83A2rs5KkHch+A2/tDwA7V1O7pdIplSFzv6wDMB9L75sNiQ
	 MMYa+y0koc0HScICid92UD+v2sWP8UIVDveE1UJ6fwbXCQmtJ7S3D3IA9mAz5Kk/hew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B410dQKo;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3169606A696
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 10:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3169606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B410dQKo
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso3749205e9.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 02:10:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796897438; x=1797502238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jnzloVRpHE6MZFivNso1HhtsO+8qqh8IPvCoPTFH3xM=;
        b=B410dQKokpJNiCbkuTe1DW4meT2ZSqlI+TOT49wTGYgdhXZbRFTLuVZD2bgK1d0qvi
         hFOu6ehlJ0hIjCD6phkDHsNkheQNBZJqgDuKls43gMf+MkQoNODCZgKJavSLzYtIS3nC
         4YaZ1kw8GLaHubfJXfrKI0wPjQq4PeJfUWlMLzs4cwGuoQavJGI2+2t5Hh0ZTQyijana
         leF/ypRQOo5yktz3O/F6wwm6mQZErh8uxaEDDfnxIHKGXBj/Wymryb22XySzl/6ZY4UT
         cIOylwGaeTI5vLJMqrrGs9wb/ADyWphgDie+RWB67FjFJPgZqHSUwY3HFtPom7txe0Rm
         qfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897438; x=1797502238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jnzloVRpHE6MZFivNso1HhtsO+8qqh8IPvCoPTFH3xM=;
        b=dDLjaLLUu5w/JVYRnMEmjhdwxm07BR+5ZM+iEetiZJxcKkBkeHFypYl59Zd3uj8s+Y
         /jHDAWuWZEoOUhIrogXu8kvV1uyBLNkd5Buy9oKACcPAq+/N7By0eDTi4C7Xcqpq4ker
         nWroNQA6D8cA8Z8u/FZNVzUVY8iHdfgBh4eKl4RRTJNi+KzO34r+rj0PEDXNrNJBV1p3
         wRaZwreNFgAYJr4xeBcuy+TGFlqYFg3VwYDJJQiwMg+0vLKKRLRxR68ux71gRpyMxQWa
         KSNv1dZMtOkIiLimo7SoJhTqF4NUyMUjhV+zRIISFHDFkgaggDYX5qPPw4TUszgEw71n
         zBTw==
X-Forwarded-Encrypted: i=1; AL+hErG0sRVQ3pdiAxnZZNlGXgPV0SKNRNALfHOPuYlEynBr2BBIM2ZFkJqL56fPzqIzfv0JqpjtBufjyLgOnBICDhyg@vger.kernel.org
X-Gm-Message-State: APuU4Z//Fe/KVG2ur4VFuna6+9xoFxJDYdBTGuZ0FEObjB2d/uFTXrHr
	abM4KgBZbTw22owyUUkqjwhI8z2g4ztm7b0E7y9HqPFwVEQ/ZaePLRRJEbi+GlJPHQc=
X-Gm-Gg: AZFdTZdje8ZQywGMa4tyS+bxkkSm/898ypivAOP8tXESZ1RapQrsze/DnzrQpxwuF6S
	zV3yQQGwtky+5Rhp9+qHBiLAB3atxjQeS8n8YjFNz62PG26FNbVV5picUDwncfdAyzThRRx9Y18
	K08pubWRg68r8xQ69jwrkR9SNQ8B6p+t+gMz6DkU1/thROA2RUaMrZsFOjCNiG+0DMUOjn09pPV
	6wa0IuAQYvY6AzDXUUZcYXZxp/joO0iHxSi8IQvby0qdIvOyOrj/qWtJM5+vFRCjjfMjw0Zo2ly
	EvvSjU4K5iGD1eEMqnSJIkHncU+H8uEcHLrqdwCwG3QoQ/qsarfQw1J7guPSAGNqvLXIPWbbu1R
	07pbG+4Y7m7/9wQy1mKlISfoXyc+Rm/VGCpKdvUuMRTVrTSB3JUr7K5HaBXQmyiEaDhL6HRqp0R
	pYub8SdQ5rd+lxp+hCiv+vcmabB2fXjmW7uwsaRL1/ALBbowTkyZdWaTKSYk2Ra5HdOziKblaJX
	kj6cHZNKXQgQLwOeS+P3w6KAS8vTmWUuz2FC4iW4fPDDz75+uL4oOKtzi86UVefEdBifKnjfou9
	lqNUrwLV8UFM2FQGe11Trxv3SMQBSX2yfg==
X-Received: by 2002:a05:600c:8b09:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bc151a32d1mr52029925e9.7.1796897438360;
        Thu, 10 Dec 2026 02:10:38 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9bccsm41013485e9.4.2026.12.10.02.10.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:10:37 -0800 (PST)
Message-ID: <ed8a2ade-dfb7-4b45-8d0a-129b3815b63d@linaro.org>
Date: Thu, 10 Dec 2026 10:10:36 +0000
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
Subject: Re: [PATCH] perf arm-spe: Honor --time ranges when synthesizing
 samples
To: Jan Bernloehr <jbernloehr@nvidia.com>
Cc: Leo Yan <leo.yan@linux.dev>, Will Deacon <will@kernel.org>,
 Mike Leach <mike.leach@arm.com>, John Garry <john.garry@linux.dev>,
 Namhyung Kim <namhyung@kernel.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Matt Ochs <mochs@nvidia.com>, linux-perf-users@vger.kernel.org
References: <640ec2fc-12a8-4ea2-9332-4c8285204db1@linaro.org>
 <20261207154706.15694-1-jbernloehr@nvidia.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261207154706.15694-1-jbernloehr@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 07/12/2026 15:47, Jan Bernloehr wrote:
> On 01/12/2026 11:56, James Clark wrote:
>> A zero timestamp could be V2 erratum 2813408, but "days old" would be
>> something new wouldn't it? It says that timestamps could only be "zero
>> or off by one tick in some cases".
>>
>> I think we should dig into what the root cause is before coming up with
>> anything. Can you share a perf.data file that has the issue? Maybe one
>> file with the 0 timestamp and one with the days old timestamp.
> 
> Hi James,
> 
> Agreed. The big files from before weren't kept, so I recorded short
> sessions on GB200 (Neoverse V2, 36 CPUs per job), each:
> 
>    perf record -e arm_spe_0/branch_filter=1,event_filter=0x2,jitter=1,period=1048576/u \
>      -m ,4M --sample-cpu -- <1 s busy loop pinned to each CPU>
> 
> About one in five per-CPU traces starts with a record whose timestamp
> is left over from the last SPE use of that CPU:
> 
> - Back to back sessions, about 1 s apart: 34 of 180 per-CPU traces.
>    The stale timestamp is either exactly the last timestamp of the
>    previous session on that CPU (10 cases) or 0.1-1 ms after it (24).
> 
> - First session on a node: 3 of 36 traces on one node carry an
>    8.4 day old timestamp, 6 of 36 on another a 10 hour old one. Both
>    times fall inside an earlier SPE profiling job on the same node; on
>    the second node, at the end of that job's 20 s recording window.
> 
> - Zero: in an earlier run on a node up 2.4 days, 6 of 36 traces start
>    with TS 0. I found no SPE profiling on that node since boot in our
>    job records, but I can't rule out other use. So 0 may just be the
>    value after reset.
> 
> The records themselves are new: the PID in the context packet belongs
> to a process that only exists in the new session, and the PC and raw
> bytes match nothing from the previous session. Sometimes two or three
> consecutive records carry the same stale value, even across a context
> switch; after that the timestamps are fine.

Hi Jan,

Thanks for the details, I'm checking internally in Arm if there is some 
workaround we can do in the driver to clear the old timestamps. It also 
sounds like we should ignore the first N number of samples (or their 
timestamps) in Perf on V2, but I also need to find out what the highest 
value N can be.

