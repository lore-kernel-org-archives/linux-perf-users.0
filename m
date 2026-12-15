Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335485;
	b=JAZ+SMKMXUlG5beJBZGeDFLa+ASEL3PTGfqk8w//OzzCCn3sZKRMoWQlnxtbaaTnw7pd
	 6KTjTo6RFPmWYUGhK2Vw+LaBPkJjKwL/kUPo1SUSY8RcMrrOtyJezvf5hPpzVvbJNFmA0
	 7GL//F/NCJK9dILKu2JUgWIggjPXth54X22TXx22KmDNqLMWX4ssVge7UKIzNvavscIKN
	 lKekR+mOMvoZ9MZuSlTRvTYJCJFhJL2Tpx184/VDBSpWSgO6qssSqkNa3/JxpNv/pOSH0
	 xqPy3gOpKBVk1He3uXaHNqhWRN/NASQDx4EXOHQlSnkPFEef+zx4HGu6NI5eHXsJa6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Hv0gvTqJw2YnGavubapaJO13Kdmm9cnZfQBjo5sIKNE=;
	b=hEKLLkozqrtJywB59y6qnCd51KDE1RiwV9znuupWrx5jDYw+FjtI/KB8FX9sA9y8p6HX
	 VM9prA91MSZunBnn+ryhFwJXU9gzeqtAiG0ahIvC04B1okPtDxPYdlrOWvTwO7FIYS7Q2
	 dN8h0K/r2Eco0In69UQbYq1ZRRgn95ceQyVLP/Ff0h6M+uiIlgWdu7hM8T4bDLI12QwRJ
	 a87MwLV+LfUXzD6D1eYms+X2sdFLRYkFoVLwn/N7j+04i+e6HyCi1+tyTc1ccHabJUSYl
	 WIbMWNsvVOpIiVRDhda3V7VghYEVaGbCUPqzNDIW+3Y1UmwFLQlj+13Ycb5L/qFJWOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XsgFhx7k;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B609C606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 11:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B609C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XsgFhx7k
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so543096f8f.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 03:51:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797335483; x=1797940283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hv0gvTqJw2YnGavubapaJO13Kdmm9cnZfQBjo5sIKNE=;
        b=XsgFhx7kfSHUmRt3ofMii5bczCLlgdy4NdfEckDGidKyoGXfKr05ncP0WAcS32YARA
         jr4SRE2Lk+255JnWaY5xTRfh+utUNhuCYaPxuT2RPdhMRxCDzA20bEOyL5C6X+nnhig/
         b9j3dNkduaLu/HDnGzLXZMVu1BbitJogX7DYHUXZuoRXDGxPAHWP4vqlXM0HUXE9XeeP
         my3KIv7OLs3mHW3mp+ZKu5kGnlK72bZsZDUQIekc75EvBWsmdtwuGAJ9joYicFDfGy6O
         7v3pZR3cqOTWAvAON/Ad57m7RbGkZE33MAxwA/Vn/egmEaabRB56NrWt9X7fXxk8Bhuv
         UcdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335483; x=1797940283;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hv0gvTqJw2YnGavubapaJO13Kdmm9cnZfQBjo5sIKNE=;
        b=ItS6Zl3Ft2oqyXXAqXQy+8aWXGLnq61TpbuW7VnWTWYGlubgc/sMYwdz4duxlk07Fg
         cDminx4qfQpt4KleKchz+dVIDLG5iGPSURCr6tx0geq+SvYskfBFGdIaTG4VULg+QJAy
         abo6xhY7yrN6casEwwkQuvG7ZYVm5AikRpXIpIV513GjPdTliuGqaY+rXVVFj6SYwTO1
         eP096GWRvRWUM7Qhs5s7Ut1m3TPrBASnyMApmw1HyFG/csB9s/Ol1tadxo6pny2qVH5H
         pW+U5xGgMlDur6ieUUtiIUXYTefAdec9cBfTiQyF96XvNT3UVASAN2Fij/uEm/K8u/yp
         huDw==
X-Gm-Message-State: AB4q+uFK/pyx3KA8gujFNvPzv1KedTZYp+LUO4JhkJpHQjv6chRxUGKQ
	IiW1Pxe5H2OU8p5GxuCCplMovcWWuUIUJ4s7oyhPIcmdm5fvg0i0o84JngLyry6Jh1/fOcQnx3B
	XQj+Z4DmSzg==
X-Gm-Gg: AZFdTZfO8Mgwf7dcVk/ZiAds5WN3VYWh6QtIzl6RLTb5cKhGAi1bgeFzf31Afuny7nM
	NX/44Fe1nzynodh2JOw1fCpxqAicR9x/5sDsoZOOF6b0vHSAjUFUViimtrxYlIx2ehRvm5C67lw
	172rRgYqyWmVnWXtGreT/aZuKrLUkew22jTCWNol2xfSCIn/DeCGr+dm1ujBAkRdSy24Ud8KtXi
	twWgsrjVPx848YA/CVOfeUIbmr0Y87zktl4IqQR+lYLWqf+Bfh/MRiDxZzmcBAfiyLK8IA6mn2l
	Fm30PbCaGJ5wnQ/Zo94BkUegJAXh98iTUmtNXRC8qmemvMSJOquYg7XiEwq5hdtH2ntS5yX7nqO
	iFVKpNbOZ32y02ACellXZPocMtDInlbgNW471bRJQhrZQRh6Hb1tLs9r+y/2pQSy7pf0Vvkk373
	3ohrXdjuwiNJP0xItfGUixerWmzpDolp7j8CvVpkS0uyer0czyn0lib1gFpDweY5McP8NlQMgq6
	WrJ3rYa/bD3tzlBRUKU3jHNFH5EXoJ0U5CRNqHzP/0Sw4ZRPT4x+UXHCxR0pDVmiVw7utXv5XFr
	OOf0QPW/c1dOy4uNaoTowIgNJ9OgeOrktA==
X-Received: by 2002:a05:6000:4210:b0:48c:58d5:30fb with SMTP id ffacd0b85a97d-4e557100464mr15195207f8f.5.1797335483131;
        Tue, 15 Dec 2026 03:51:23 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f5a29sm3329791f8f.31.2026.12.15.03.51.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:51:22 -0800 (PST)
Message-ID: <dc798c6b-782d-465e-8305-464799608b48@linaro.org>
Date: Tue, 15 Dec 2026 11:51:21 +0000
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
Subject: Re: [PATCH v3 20/36] perf cs-etm: Don't special case per-thread mode
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-20-ded477841da5@linaro.org>
 <sashiko-outbox-268863@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268863@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf cs-etm: cs_etm__get_data_block() skips TID seeding for
>    other CPUs
> --
> 
> commit 73d06ad848371b6f5f040efbf239514d09b6a46d
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Don't special case per-thread mode
> 
> This commit removes the CS_ETM_PER_THREAD_TRACEID redirection so per-thread
> decoding uses per-trace-ID queues instead of aggregating all trace IDs onto
> trace ID 0. It updates cs_etm__get_data_block() to refresh thread contexts
> from etmq->buffer->tid by iterating etmq->traceid_list.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index 9c0dcf29bcdad..debc23bf8b28a 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
> 
> [ ... ]
> 
>> @@ -2198,17 +2185,27 @@ static int cs_etm__get_data_block(struct cs_etm_queue *etmq)
>>   	cs_etm__flush_all_stack(etmq);
>>   
>>   	/*
>> -	 * Per-thread mode still uses a queue for each CPU, but that CPU can run
>> -	 * different threads. When the TID from the AUX record on a CPU changes,
>> -	 * re-initialize the thread using the AUX record/buffer fragment TID so
>> -	 * we can start decoding even if the context ID packet was cropped or
>> -	 * they're disabled.
>> +	 * When the TID on the trace buffer changes in per-thread mode, use it
>> +	 * to re-initialise the thread on the context associated with that CPU.
>> +	 * This allows us to decode accurately even if the context ID packet was
>> +	 * cropped or they're disabled.
>>   	 */
>>   	if (etm->per_thread_decoding) {
>> -		struct cs_etm_traceid_queue *tidq = cs_etm__etmq_get_traceid_queue(etmq,
>> -							CS_ETM_PER_THREAD_TRACEID);
>> +		struct int_node *inode;
>> +
>> +		intlist__for_each_entry(inode, etmq->traceid_list) {
>> +			struct cs_etm_traceid_queue *tidq;
>> +			u64 *cpu_metadata = inode->priv;
>> +
>> +			if (cpu_metadata[CS_ETM_CPU] != etmq->queue_nr)
>> +				continue;
>> +
>> +			tidq = cs_etm__etmq_get_traceid_queue(etmq, inode->i);
>> +			if (!tidq)
>> +				return -ENOMEM;
>> +			if (thread__tid(tidq->decode_thread) == etmq->buffer->tid)
>> +				continue;
>>   
>> -		if (thread__tid(tidq->decode_thread) != etmq->buffer->tid) {
>>   			thread__zput(tidq->frontend_thread);
>>   			thread__zput(tidq->decode_thread);
>>   			tidq->frontend_thread = machine__findnew_thread(
> 
> [Severity: Medium]
> Does the cpu_metadata[CS_ETM_CPU] != etmq->queue_nr filter skip updating
> decode_thread and frontend_thread for other CPUs' trace IDs present in this
> queue's buffer?
> 
> For pre-v6.4 per-thread files, cs_etm__get_queue() maps AUX events with

Edge case, will ignore.

> cpu == -1 onto queue 0, and shared CoreSight sinks such as TMC-ETR can also
> flush multi-CPU trace frames into a single queue's AUX buffer.
> 
> Any skipped trace ID stays pinned to queue->tid from the first buffer
> queued instead of etmq->buffer->tid.  Without context ID packets, decoding
> then reads the wrong process maps and attributes samples to the wrong thread.
> 
> Removing the CS_ETM_CPU check seeds every trace ID in etmq->traceid_list on
> this queue, matching the commit message.
> 

Seeding every trace ID would also cause loads of potentially unused 
contexts to be allocated by cs_etm__etmq_get_traceid_queue(). The 
CPU/queue comparison avoids that.


