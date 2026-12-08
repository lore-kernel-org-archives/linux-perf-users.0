Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.0.186.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708924;
	b=RgyCYRCLyDSoiO97WQVIqRiM8XEOlCwnqgpgXlCcH2TPK9POhdZZiB0B9EG4cdm+rHT9
	 CCC/ifvGDpSQeVSx0JcrguUhKhR11XyHMvR2+ZXc2hSxFuOLVgyHo1eCBTZmmAqeoeM50
	 ie4lw10Pp+KBsNXm+kUG2iosIT7N2D3qoUVRHqEo614WdYG8ZHYD+uiNYiDkjqomMzkuq
	 tIpp2KRF7yHJVSQDGGcj1dB+D7+Mn7w2YDAyEgsJZ+fKls9gr9LPipGCSyio3DQUqNw44
	 dvZZ/1Trf8oaBRxIZHYilEc6xOTCenBjK3fjreCMnCNny7CRmyoJEjOHDbOCA/0lhXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708924;
	h=DMARC-Filter:DKIM-Signature:X-Thread-Info:x-xsSpam:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ohMmi907JYugWjOy157q6ya0ZYbDspq2f/+TL0c8zpA=;
	b=gZCpWMv8QoiwcUiS/h0iqdHr40q07ieNphRRC8QAdWHRVXMTZ3LkMr34U6Rri6CPpM3I
	 VsGPu0n4DqeFtpQ3cALemcxwxi6KDSTv0woOGBH3ww+9xYCvvCd1X8yZbkN+STKT8MhSu
	 C+r4aoB7ETG3RNnXCk1i6q4oljf6HtflM7HPyE0hgD2jrsw22KwOlshbcjfx4ird/aggy
	 DtOENcAHKyYJCf9vMKyTNwYSzdsDg7gXk2evlx/OY1SAqpkOHOW1Sdne540M02rJj3xvh
	 o6z1S2fTFm86OyW6ekGD1rkn+yhKCI4ea4oWMTCgbS7gqXQmW+QNyyd80zwUQXm5m0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nalramli.com;
	spf=pass smtp.mailfrom=email-od.com;
	dkim=pass header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=HuusFVEB;
	arc=none smtp.remote-ip=142.0.186.134
Received: from s1-ba86.socketlabs.email-od.com (s1-ba86.socketlabs.email-od.com [142.0.186.134])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B63606A32F
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 05:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B63606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nalramli.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email-od.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=HuusFVEB
DKIM-Signature: v=1; a=rsa-sha256; d=email-od.com;i=@email-od.com;s=dkim;
	c=relaxed/relaxed; q=dns/txt; t=1796708924; x=1799300924;
	h=content-transfer-encoding:content-type:in-reply-to:content-language:references:cc:to:subject:from:mime-version:date:message-id:x-thread-info:subject:to:from:cc:reply-to;
	bh=ohMmi907JYugWjOy157q6ya0ZYbDspq2f/+TL0c8zpA=;
	b=HuusFVEBV7vfvCLTXz3H/vZtEIpAcVkXo8Jfpp/NipCYzO4/Vm0DDuLv/5fchITpskqIz5o2GU06UwAo5ros07LzVLVFJ+NAw7oBHbBDrHutdjJAUl2BapL24t49ATe2uHR5P9xiRCQXs0ckLG5MsUTV8Ra72Aq46vb41CKoxyM=
X-Thread-Info: NDUwNC4xMi42MWIwNDAwMDBiZTkwM2UubGludXgtcGVyZi11c2Vycz12Z2VyLmtlcm5lbC5vcmc=
x-xsSpam: eyJTY29yZSI6MCwiRGV0YWlscyI6bnVsbH0=
Received: from [192.168.0.216] (unknown [67.149.241.172])
	by nalramli.com (Postfix) with ESMTPSA id 9D9932CE0477;
	Tue,  8 Dec 2026 00:48:35 -0500 (EST)
Message-ID: <5c8bc905-601a-4deb-9d75-cd67b58a7b98@nalramli.com>
Date: Tue, 8 Dec 2026 00:48:35 -0500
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
From: "Nabil S. Alramli" <dev@nalramli.com>
Subject: Re: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN /
 POSIX_FADV_UNPIN
To: "David Hildenbrand (Arm)" <david@kernel.org>, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 kees@kernel.org, akpm@linux-foundation.org, acme@kernel.org,
 namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, james.clark@linaro.org, shuah@kernel.org,
 oleg@redhat.com, elver@google.com, brauner@kernel.org, tglx@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261207025825.1253994-1-dev@nalramli.com>
 <2feb1e8b-792c-4696-9321-b4b1ec9ebf0a@kernel.org>
Content-Language: en-US
In-Reply-To: <2feb1e8b-792c-4696-9321-b4b1ec9ebf0a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 04:23, David Hildenbrand (Arm) wrote:

>> This is a request for comment on a patch that adds two new advices for
>> fadvise to allow a userspace application to pin certain pages in the cache.
> Isn't this something that cache_ext would solve?
>
> https://lpc.events/event/19/contributions/2165/

Hi David,

Thank you for your feedback. I was not aware of cache_ext, so I reviewed
the paper and I am reading up on it more.

The cache_ext paper mentions fadvise hints not working as expected as a
motivation for their approach. By Utilizing the new fadvise hints in the
patch, we eliminate the frustration of the older hints not working.

The cache_ext API is bpf, so in order to set the policy the applications
would have to run a bpf program, directly manage folios, maintain their
state information, and make eviction decisions. That is not needed with
this patch. Since userspace programs natively interact with file offsets
and sizes, rather than folios, the kernel patch approach might be more
intuitive for the simple use case of keeping pages pinned in the cache.

Furthermore, cache_ext is more of a callback model, where the kernel
notifies bpf of events such as pages being added or needing to be
evicted. On the other hand, this patch allows the application to inform
the kernel proactively of pages to load and unload. This would remove
the need to execute the bpf eviction logic under memory pressure, the
kernel can make the decisions immediately.

In your opinion, could there be room for cache_ext and this patch to co-
exist? For simple use cases, an application can use the fadvise hints
directly, and for more complex scenarios they can go with the bpf route?

