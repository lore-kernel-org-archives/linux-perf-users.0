Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344351;
	b=ADjmRAkOuqxB5Ydk5Ms8kGSrATrBhDhs+VcDRuzDQnew3MnxkrR8/VqvzOT6UCLcOGTS
	 VM3d9koEokurAMZUYMTxFTSjojDC+qqPaHnfagZRkD/m8wNiKlghQzOijXfaYyvAEu8Ht
	 5Nbo6AeBLOIPF8PdjJEay5840cAHexnPJUBMF9XRSzGcQ0pPdmZZF6zQReI3s27YNdxEi
	 yPmLaG7IA1upUH0tNrTi3RS3ZwnCzUSpdTO+40WteuwxAksRuPlPI68y0WwY3LuzUJPtF
	 w5wfRBhhLJj4DT+uy6G2lSdN6VCH24shfOmWTWYW17nEh/+OXcOLzntnVtfH4HOI3IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=O8j9i6zPI9xXWkW9f6753qjmJ7EXz3ebaI36XugMNn4=;
	b=3kVDSJ4epMbHDd1eerSCIVeZjqWfdxNuj2WGYvGmxChA1DYCByladH6zJux2gsc/9ymU
	 MNc991hMcQT3lsNSJ/W2J45Vs1CEpZNSQQlQaODO31+wur2ArpTKrcyI6X3f0SAdudNkI
	 liMtYTu4KDbDTGOx3YrolnKDvfZJu5J8ELEmoT7rHigW3SiYToR6edCMAmPWk7QNj82rI
	 97PCLYVaUvCI7biLB8/1rOAQ4zf8E8JqqTRfC/3obbYjeI6YXVH1Cl4jHlakgH6lCiK40
	 xp7D0p8P78Z3zelocpEFMhMfk3iQh1zHn6Z33BZpchprHVS851CsOcopdLONTH2/rKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ClnJSY47;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C79606A33C
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C79606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ClnJSY47
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so8681505e9.1
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344350; x=1797949150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8j9i6zPI9xXWkW9f6753qjmJ7EXz3ebaI36XugMNn4=;
        b=ClnJSY47lwiOhWdY2b6qoMpI823v4FQc6IzYLBn0a1z2sPOKh/vab92uPeVNJ5ifjl
         WahuhCqyUR3TGPonv0tBR5BSQyyS3k1tbGiPs/l59eglS0FWJpWoDOCmrpdIwXZ/5Pwm
         ++KHor5eI2WXXirzHLKezcJGfKdxtQbSSQHwPxlrtsQ4Gr9PyTfft7MSTW73pN0FubnF
         sW0Q2qeHzSG2B3vn2v5q7CmpEbR7LbnVFU7xaC29v+w3r2TkjB/zQxmh6QCzahWyj8IA
         2D1TH0033QmPSACoRj0aUy0C5fOoTO+6M+T3eZyovXmUBjtQOB7+/h6P2qFaRcM4Qpqw
         ttoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344350; x=1797949150;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8j9i6zPI9xXWkW9f6753qjmJ7EXz3ebaI36XugMNn4=;
        b=b1P81IFBOHM5Gym5qA6c8CtyjlPy0Er8VVdIHtg4Ur/MNb0/Q6qYZn/8ziy6IZQ/qw
         gMIzrneHDCpxTcDu1QOy4zJ93BDo92rTD2ll3xPkuHscP5zwLi/27Za+JdBINFU1YoGB
         pLeKbxxYEneFy6IGBLY+SCdETyDLvd3bkVMdOiYA1TGETlXHCaPaO8cq5XH4w6bNJgNF
         W+38bTeGPIRNAvuAS1iBZQfG+n3Df8PCNddPf4HFbeXySce2bd5yC18zVgf2UTq3/ntv
         EwmrZOjkjbHR/fvG42YfwYQVm2yrg0NOlLzE+l1BIzIeC/r/V4NXA0x9/7kShRZIWZ6q
         N/pQ==
X-Gm-Message-State: AB4q+uFWqZW9FiGaA3q4+RA6VuBb4PQoAZoGyCdkK6rTFuotJ1lA+ZnJ
	eFG+EhBMIPbxy3CrwYJj+xb1KrcCQdCelYgMsIhL5Pg8lAE63Nj0RjOPKidM+xoPSDU=
X-Gm-Gg: AZFdTZc8+NcAB8gaANwuVn8fMST1y8gAUNttwlKAg57o8JsZwm37v4CcJC+87NYCs6h
	yA6C0yKcIHTesbGhlhQYKzjs59kYOzNL4e32b0Mu/FBbwIegZxPWgtJKPM46Z7G1WQeZbWKxs0M
	FWXy/H0SQEuMgqGyqPsc3u5H6/lbq1A4dihmIDLMVcB1WUkuQHv88ikwBT77Dqg2/n2WJ7uOVl+
	BPewd5ANymdeTU4KGFRel02a1PaHNgDfTwkAi8e5Cc+1v2nnX7Gyr0fjD3HD0VV+1tvHf9fIi/b
	B6xODq1MN4w48C6/PKF4M5v3XZ2Rp5q9P+Lr3ZUUM22AS73VlGrQc9Z5TbeEA8WwRRTwB54q54P
	DUUapXRbGqvjjQZTbtG7DwdqHHd+Re3yMAEw/T1NBnMcd4SGPYq2LeFTkRrhH2JaugBMasq2vTZ
	r1OZe1Il8oZTLtYm87v/pdjtvbv2xyuS7FR1dcsqgaRN3txpx2eRmPh0N1ilubNVT6V4jcVg5m1
	RxaBPtNTh8A7cm0UBuQLYjq3xj7+jWWahHuMo/GjteYfjO0+sfhUui89XOwOCd8o5ypVU3gnhFe
	rLQlD2eiRtA64ODmA3Pkb8WUPTezi49I+w==
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr190452435e9.34.1797344349832;
        Tue, 15 Dec 2026 06:19:09 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc69e9sm3935723f8f.35.2026.12.15.06.19.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:19:09 -0800 (PST)
Message-ID: <f4b8ced5-42af-4e9e-ad68-0acb4da36a57@linaro.org>
Date: Tue, 15 Dec 2026 14:19:08 +0000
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
Subject: Re: [PATCH v3 23/36] perf cs-etm: Fold packet state into the trace ID
 queue
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-23-ded477841da5@linaro.org>
 <sashiko-outbox-268866@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268866@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:26, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf cs-etm: unrelated cs_etm__pop_heap() change omitted from
>    commit message
> --
> 
> commit 120fb963a89a5a094d7e5113db33a18df461a957
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Fold packet state into the trace ID queue
> 
> This commit removes struct cs_etm_packet_queue and moves its
> packet_count and cs_timestamp fields into struct cs_etm_traceid_queue,
> updating the decoder and frontend helpers accordingly.
> 
>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index 02daade57840a..c4794c525a1e9 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
> 
> [ ... ]
> 
>> @@ -2693,6 +2645,7 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
>>   	struct auxtrace_queue *queue;
>>   	struct cs_etm_queue *etmq;
>>   	struct cs_etm_traceid_queue *tidq;
>> +	u64 queue_time;
>>   
>>   	while (1) {
>>   		if (!etm->heap.heap_cnt)
>> @@ -2706,15 +2659,11 @@ static int cs_etm__pop_heap(struct cs_etm_auxtrace *etm, u64 timestamp)
>>   		etmq = queue->priv;
>>   
>>   		/* Don't go further than the trace timestamp or collection time */
>> -		if (etm->has_virtual_ts) {
>> -			if (etm->heap.heap_array[0].ordinal >= timestamp)
>> -				break;
>> -		} else {
>> -			/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
>> -			if (timestamp != MAX_TIMESTAMP &&
>> -			    etmq->buffer->time >= timestamp)
>> -				break;
>> -		}
>> +		queue_time = etm->has_virtual_ts ? etm->heap.heap_array[0].ordinal :
>> +						   etmq->buffer->time;
>> +		/* MAX_TIMESTAMP implies no time on AUX samples, don't use it */
>> +		if (timestamp != MAX_TIMESTAMP && queue_time >= timestamp)
>> +			break;
> 
> [Severity: Low]
> Is this cs_etm__pop_heap() change meant to be part of this commit?
> 
> It does not touch packet_queue or cs_etm_traceid_queue, and the commit
> message does not mention it.  When etm->has_virtual_ts is true,
> cs_etm__flush_events() passing MAX_TIMESTAMP now skips the break check
> instead of comparing heap_array[0].ordinal against timestamp.
> 
> The moved comment about MAX_TIMESTAMP implying no time on AUX samples
> also does not match the has_virtual_ts path, where queue_time comes from
> heap_array[0].ordinal.  Should this hunk be split into a separate commit
> or described in the commit message?
> 

Will fix.

