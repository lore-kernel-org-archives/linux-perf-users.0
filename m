Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344932;
	b=Acs4BDXTO6XpUSVOhGkx5x0aiHAdoe71JNJxdcsf3+XK5AoLZc2hNHKahHtzs7vXmUDL
	 ECHtNSU+TSB947T/vqPGNLWqzKIXLmAo8k3GGl+YnZpL3ALkvYrUven+wVf01HKKQ0nsz
	 PD7lzlL7C7UmAkqeGUBzihkG4E1Q/0FurMCv4Rt359XVJq0jdWHAh5Rd17/DKiuXICbaE
	 WkzZXV3dRHCs7o/eCKiEP6qePRGQgDs5Kw4AHno3NTxrsdbszuEQwOeoZvlNxKJ57S2cf
	 ecEWkmekUwoliVMUMJA9egomf1sNrbNSEmCv3YkUxmHKtdou+zjyHVkp5ZlK9VT9M8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iHMS1NNXX4GVjBJ+w1qvyIUDGOSA9kXqcR41cauL1QI=;
	b=HFqykLeHp3qQ+hdi4XYzjYwvewkND9Yp+cGnZ+QNUOKmy4m+BjGVMr5q2sSfFgAzXnGd
	 x+pFMmudHOEVnBlmQB/Eovlp8fsnXUck9WJzBPyegYIaBT49o3hCUspgcpEN5z2pDBLlk
	 /GwuRTwXj1Hq+xuQtjCtpHWTo5HbjHDLJUn04MHZgnINBu2l1aW6BIofxsNCuXXCU3ZWv
	 wkmNFXL6x3eDpWG61LTYPCA+1ID8H/1kNcSwNkevJjAz5N9EtQMNvy+Sty9J/k2gW3A9+
	 dxHY6Geeb1CAE/C1cMBJXO2wqTi+ZNhDYeXCsTNT4CMzlvBn7t/WgLny1NatSnBZmLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zog9gOH5;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC2A606A322
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC2A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zog9gOH5
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so547676f8f.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344930; x=1797949730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHMS1NNXX4GVjBJ+w1qvyIUDGOSA9kXqcR41cauL1QI=;
        b=Zog9gOH54Ks3fTIjc69FXh4Ex6grZP8/wYMG1e/LwSgHB82cut4AV7ISFNjgc3BXK4
         DG/mgWi3THnH//rZvAP67cGJIB15+9qR8EjEqHBefat1aUTungyav3wkLdfQF8gqODjM
         i+JhvwqtZUgorbVn5IttrLG58F6iRDoWQN0M1da6NchpauaWP1trwGYWYa5MUG5Aggv8
         sCPUIK6Onb1WWbwcak0bBQhQVoSal5c2Ywy1A1wfWOHzBLpBoxDv58dFh6ztsQGyMvgu
         5p20Rhskc3yJrKQ5ymDCURxKYKaNOILR4OgCtL5UR9ZZ9SFYEMW/PW2EDZraB/pbRsPV
         30Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344930; x=1797949730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iHMS1NNXX4GVjBJ+w1qvyIUDGOSA9kXqcR41cauL1QI=;
        b=bJLQBKOnFBjrnBPnM2pwpI55zu5yIWxqzyLmR2qonJZfcVgCptAaS+PUKK4ioh7OQu
         vAgX2nNpMjPLe2EMPKtgYXb+vMu8c+nSp5YjioAigTjLZ5OACBxi+Rl6ObrstqUPbapz
         B6leummwUHl37Q8GexZbT5dwFxMVE+kzX6oqeRBP1eYZ/4US6xFfn5Mf3iU+H+9ausv5
         oo4aNjp0IrlhZIs6wXGw75BX0x6lpwzfRPued0YOLlgMrBvxJg9EJeTEiSQkH9FTnjJh
         +S8WqvLRKM2nn9wbsQjsdSF5Yu123nz0dUDDxqc+M0nYEIp6XNUPyT+3Pj6uebJmBAWa
         OtYw==
X-Gm-Message-State: AB4q+uEBrLzNXo+stehHKC0djK13RsiMYffn4oBf/kccyHv3TkAGwTZv
	O4d3RuTdZnzLqJI/IYGFBNpYv8cbfHuGNEuTHc8sGcSf68fyJO40EWGxFSlwfLmH23MqGZOUMn9
	mdqp/UfDhvw==
X-Gm-Gg: AZFdTZc11Zfm7+fU/lCFZPRHtVdaN/hXyj1IBQeI5MgmOEw4KN3zo6OvblBYHO7n30f
	MjBIDSIiwd2kc6aLawKyCBSLVueE6zgQZQoj3aoyTUSpVbefWT6ArP33uoLdILKK71ulChRpt3S
	FNzlc0nLWf3S1/IuTJI60MwMTwA+jV8J//ys4hrjg8irZApULf7Z3eFBGQsfpg86/Id0HcSdlj8
	gaY021tcvHTSRRb8C9E6nQ+A7T3v/OEHBIy+CrINLmHY/MlW8YwsDpp8JVPr62e+tdDeiBD7MXm
	ZcUk3Xz85JEebAFx89NDr7HXds7hQUOlIEwI0nCCjhKXRo3DbjUyMSAyT411XF61vfqztq4z8kf
	XSAMi7Wr0NsB22FW64x5mWb5bFc9uqZX0hHbNuZBGxxxqh2oY62cbpniXyl0oNMLyvC1fNWKcyv
	UurA6iIqe/S3iyQaWvjChj74/F8uon2fNOmbEK4L+aKGK7k6dcJa6XuekV3wwPxHfJyiE4crOAy
	K70ykCm0cLhJRftD3lqWVYYtGPztHX2+NPszSiXJNuvs1aohMgawMdLxHLbjy9icMZ34heluXy0
	6dGEcyankA4B44zGQn45IhEu+h7O/P2F8w==
X-Received: by 2002:a05:6000:2003:b0:4d3:292:215e with SMTP id ffacd0b85a97d-4e557c7fbcamr17087203f8f.13.1797344930100;
        Tue, 15 Dec 2026 06:28:50 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm3912842f8f.6.2026.12.15.06.28.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:28:49 -0800 (PST)
Message-ID: <49fe9cd3-9b02-486d-bf7e-937cc0019b0f@linaro.org>
Date: Tue, 15 Dec 2026 14:28:48 +0000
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
Subject: Re: [PATCH v3 30/36] perf cs-etm: Invalidate OpenCSD's cache on MMAPs
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-30-ded477841da5@linaro.org>
 <sashiko-outbox-268894@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268894@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:36, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] perf cs-etm: missing cache invalidation for kernel
>    code-modifying events
> - [Medium] perf cs-etm: redundant cache invalidations in
>    cs_etm__process_event()
> - [Low] perf cs-etm: cs_etm__process_event() gates MMAP cache flush on
>    has_virtual_ts
> - [Low] perf cs-etm: cs_etm__process_event() flushes cache on MMAP_DATA
>    events
> --
> 
> commit d864f02c4f22dca364dff0faea458f245a50aee2
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Invalidate OpenCSD's cache on MMAPs
> 
> This commit adds cs_etm_decoder__invalidate_cache() and calls it across all
> active queues in cs_etm__process_event() on PERF_RECORD_MMAP and
> PERF_RECORD_MMAP2 events when virtual timestamps are enabled.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index a77a48c22396d..3d5d8b1aacc24 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
>> @@ -2682,6 +2682,25 @@ static int cs_etm__process_switch(struct cs_etm_auxtrace *etm,
>>   	return cs_etm__associate_tid(etm, sample->pid, sample->tid);
>>   }
>>   
>> +static int cs_etm__invalidate_cache(struct cs_etm_auxtrace *etm)
>> +{
>> +	unsigned int i;
>> +	int ret;
>> +
>> +	for (i = 0; i < etm->queues.nr_queues; i++) {
>> +		struct cs_etm_queue *etmq = etm->queues.queue_array[i].priv;
>> +
>> +		if (!etmq || !etmq->decoder)
>> +			continue;
>> +
>> +		ret = cs_etm_decoder__invalidate_cache(etmq->decoder);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>>   static int cs_etm__process_event(struct perf_session *session,
>>   				 union perf_event *event,
>>   				 struct perf_sample *sample,
>> @@ -2723,8 +2742,21 @@ static int cs_etm__process_event(struct perf_session *session,
>>   		break;
>>   	}
>>   
>> -	if (sample->time && sample->time != (u64)-1)
>> -		return cs_etm__pop_heap(etm, sample->time);
>> +	if (sample->time && sample->time != (u64)-1) {
>> +		ret = cs_etm__pop_heap(etm, sample->time);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +
>> +	/*
>> +	 * Invalidate _after_ popping and decoding. Perf only updates the map
>> +	 * after returning from this function, so that way decoding doesn't pull
>> +	 * the old map back into the cache again.
>> +	 */
>> +	if (etm->has_virtual_ts &&
>> +	    (event->header.type == PERF_RECORD_MMAP ||
>> +	     event->header.type == PERF_RECORD_MMAP2))
>> +		return cs_etm__invalidate_cache(etm);
> 
> [Severity: Medium]
> Should this also invalidate OpenCSD's cache on PERF_RECORD_TEXT_POKE,
> PERF_RECORD_KSYMBOL, and PERF_RECORD_BPF_EVENT?
> 
> machine__process_text_poke() overwrites kernel instructions in place via
> dso__data_write_cache_addr(), and PERF_RECORD_KSYMBOL /
> PERF_RECORD_BPF_EVENT add or replace executable BPF JIT and trampoline maps
> without emitting MMAP/MMAP2 records or a context switch.  Without
> invalidating on those events, OpenCSD can continue decoding stale cached
> kernel instructions.
> 

Will fix.

> [Severity: Low]
> Is gating cache invalidation on etm->has_virtual_ts safe when AUX buffers
> are ordered by etmq->buffer->time?
> 
> When etm->has_virtual_ts is false, cs_etm__pop_heap() still orders buffers
> against MMAP timestamps via etmq->buffer->time.  If an address-reusing MMAP
> lands between two buffers without a context switch, cs_etm_decoder__reset()
> only sends OCSD_OP_RESET, so OpenCSD can serve stale cached instructions for
> the next buffer if OCSD_OP_RESET does not flush its memory-access cache.

OpenCSD clears its caches on context switches automatically, which is 
the best that can be done without proper timestamps.

> 
> [Severity: Medium]
> Does this trigger redundant O(MMAPs * CPUs) cache invalidations during
> startup synthesis and MMAP bursts?
> 
> Synthesized startup MMAP/MMAP2 records arrive after
> cs_etm__process_auxtrace_info() allocates all CPU decoders, with
> sample->time == 0.  Because cs_etm__invalidate_cache() sits outside the
> sample->time guard, every synthesized MMAP loops over all nr_queues decoders
> to invalidate empty caches.
> 
> In addition, cs_etm__invalidate_cache() does not track whether a queue has
> decoded since the last flush, and cs_etm__end_queue() leaves etmq->decoder
> non-NULL, so back-to-back MMAPs and post-EOF MMAPs keep invalidating clean
> or finished decoders.  Moving invalidation inside the sample->time block and
> tracking a per-queue dirty flag cleared on flush and in cs_etm__end_queue()
> would avoid this regression.
> 
> [Severity: Low]
> Can this skip non-executable mappings marked with
> PERF_RECORD_MISC_MMAP_DATA?
> 
> When tracing with attr.mmap_data enabled (for example --call-graph dwarf),
> frequent data mappings carry PERF_RECORD_MISC_MMAP_DATA while executable and
> jitdump mappings do not.  Filtering out PERF_RECORD_MISC_MMAP_DATA avoids
> flushing every queue's instruction cache and forcing unnecessary
> __cs_etm__mem_access() refills on data maps.
> 

The rest are premature optimisations.

