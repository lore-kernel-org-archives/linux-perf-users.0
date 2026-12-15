Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335204;
	b=OewfnJFsbCPqAtA67YpaFzdhXsocTgtFg1zo32NSPiOSDtGvCLvN41xZ8FK0/3FCe4fk
	 18jX2wItmFwSPZc0e+4ba21qsS3V4Qqe7K0DRT/AnkYcnerh55hObcFaGXJlp6iT+05vw
	 clKE+6OIGD/nhUQk528v95XxIAiJ5rU9UScCH/FmXN3+BlHhZ290tScJKmm08b/1ne/lP
	 x86IBVgudlkf0aG8b30K9r/QNwJSQgkt3LP6UXYr/9C68CLAmWJ/oPh1kimmQTJJoVHiq
	 kww1XrP1XDlNmQT0Yg5xvIwo1LON20p/3miZOZ+pyaqTYVdq3+Aslzp2YUz9+WRl5Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BV966LwHb77TRvGNWxWrp7UxGpGtdADu/KkEQjLQnb4=;
	b=I/pDr3rJWb7N1WDeE16X6Byl7wsQNnxkXjjUmrQHbzbVxwg+XJpiyoDhFb0bxuV5Bj//
	 cyrxpQ9t7oImBiA9Ze9+0PRQVZw7bpXjUAhUCnc1PVnjoMWVRRPiQz4nxf3WEezVadYu2
	 UaNGplDwdrwsO3Ba5wnvfM5h2eEVBqQYUzC/gPDy9Xna13Pt6GkxwgUmw2Mpk2cBh+pbU
	 2ZZt2Ov9gIkAbeCibZ90Ji+KJApWV7IfNtRwGx/322PNLGFHmkV3qefQtZ6p4bnsQS/rl
	 PMGTLmDPjgokMjr6kArs7EVGEUDZ2uzXSfMlbSMX/1R3EC0jodnLB5joJu8oSKeHi4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rEjqZ56T;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C3F606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 11:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rEjqZ56T
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so4039565e9.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 03:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797335203; x=1797940003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BV966LwHb77TRvGNWxWrp7UxGpGtdADu/KkEQjLQnb4=;
        b=rEjqZ56Tx05vy40dKr+fr6N3t6+L/fsJcBFChSt5NB1seB05TdDVCksbgqavzLxV//
         VIGxGHYPg02nS2JcNYiqocO8sU+3mQna29OKSqMQTzqO7pDUfHo3CUKPB+sZmbUQ4sAa
         nLUMEjo2D5JAL8Ok1DMvVObbaV/bQFIPXQTFgICc0I5c4A5mxH2aKrZ7lQPCdmS8/YVm
         TPQrPni3eGlCbKSKzrm1sdJ1HW+Qrplkm4qAnOLKQSdvyNvh/X6eUBfzlubPuDALzLTe
         /6rKYgdScB2lmqXVfxsJCd60X1VnFnVzS1GZtbl+1Q9sJoL3foB0TyMpMIuJxa3TSDwE
         recg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335203; x=1797940003;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BV966LwHb77TRvGNWxWrp7UxGpGtdADu/KkEQjLQnb4=;
        b=NcUUsXDdNjD3QsgY8JwQY6WSkNW/uR3d3M/bQzGCC0YBf+Ebbnv3AReytRhTl0N4rp
         2hByZxOI1eno2hVzkyRKcuOP1fa7/GMIW2ZgAUfyQiqm4wC95wfE5zj3oWHyiG3ottmH
         PFTWJlJxYdE0gHnGxXbP04sS9QZoVNKKNRLKo/Z/m0b69/tI5PaJYWpXQbEY4lFhCAUp
         Eha6CC1WPdKmlPS4aRz288YSud75fJx0GcvTmKXpz8Lfn9nK/hmckU/OevnzIN6vXT/X
         rTlFNVQMiWdHWElSVErRP2V/UTGpzIidYH2w2agD52CEwhwLiIBmvrqCSWuEIjOkR2ff
         pfAA==
X-Gm-Message-State: AB4q+uFMJqhvdTYbuaN0ykjfGrAPrpUyz1fYwzg6T8X0f/WbukQc822p
	2SXPXdNgQivcTcbWwKOf97McJLIHh3XYDXO3kPmTU13IdLE+L06PSshzSejRClFb5eHsLGeRCzf
	NEJ6ld3tAzQ==
X-Gm-Gg: AZFdTZcRG0BuVnQwrjEB9Zurp3Ze8KGERiNvpxyZ25aScUdNsaoqSPtnOLFch5xGoK8
	5dwOHlq3xZtimOl1Xcm8Aa2s0Xi1FA2MDFgVsRFcxprzmPcOIg7aKC5CV6EjKQy6QV0FVtn+oZV
	8drSIZfKmrGzAnO7SqqaDx7IDhRv4xL35PqJ10kLj2gADc2XVSIUtoTmXZp696n0DgEXJkNfjPy
	Outv96XNtqbyKhVxTiVo1KLEqlfAWxOXSBxb60PAuKKKyS4i3dFTAb+TWmvUrYWek4LNH9fb2EJ
	vvrEK/WhcSjBngGmCHW+sW2BNAAzDX0MDtW+vKlKzWFgoQMgNOoRXkcImEMseMcl5jhXiyX+tI8
	4UlJkKT9BF7gM5rUQztNbi+7ujB3Qgmeb6E9ZUfH32Jy1pmZE+GXGGwZrG642sFverY1zEYhngD
	KWpCTFxqlV+OUVokp8pYi/hPCNqIELUUMmJykpyI5ojaIqSSTUu0TQWs52UPiEgk+Tm6Sw9GPgV
	yrlzyO20AiFksoxiniA1bvgxBsW+8Vv/8th+PmeISj8WrtS61CJHQmBGLr/z1XPBeskZFC9Ik2e
	dzA72i4//1iMwAndYIQsOn+EjlUk+XbHdg==
X-Received: by 2002:a05:600c:3f0b:b0:4bd:8aea:160d with SMTP id 5b1f17b1804b1-4bd8aea1633mr38847955e9.4.1797335202744;
        Tue, 15 Dec 2026 03:46:42 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc6cd9sm3198984f8f.36.2026.12.15.03.46.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:46:42 -0800 (PST)
Message-ID: <36733b9a-f015-4eb9-98d1-fdac834e3f51@linaro.org>
Date: Tue, 15 Dec 2026 11:46:41 +0000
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
Subject: Re: [PATCH v3 19/36] perf cs-etm: Decode in order of Perf samples
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-19-ded477841da5@linaro.org>
 <sashiko-outbox-268893@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268893@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:35, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] perf cs-etm: per-thread.sh tail -n 3 fails on 4-line
>    non-virtual-ts output
> - [Low] perf cs-etm: per-packet heap and OpenCSD round-trips in timeless
>    decode
> --
> 
> commit 247828a0cd116b8705824d4405e67577a3d32474
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Decode in order of Perf samples
> 
> This commit replaces the separate per-thread and timeless CoreSight decode
> paths with a single heap-ordered decode path driven by Perf sample
> timestamps, and updates the per-thread CoreSight shell test to match.
> 
>> diff --git a/tools/perf/tests/shell/coresight/per-thread.sh b/tools/perf/tests/shell/coresight/per-thread.sh
>> index 8a1ab9d8f1e7d..bc17b6046c4c6 100755
>> --- a/tools/perf/tests/shell/coresight/per-thread.sh
>> +++ b/tools/perf/tests/shell/coresight/per-thread.sh
> 
> [ ... ]
> 
>> +else
>> +	# No virtual timestamps means decoding is in order of AUX records, which
>> +	# are not guaranteed to be in order of COMM records. The last 'true'
>> +	# will be correct because tracing is always stopped after the last
>> +	# process was started.
>> +	tail -n 3 "$tmpdir/script" > "$tmpdir/procs"
>> +	check_line 1 '(true|taskset) \[000\]'
>> +	check_line 2 '(true|taskset) \[001\]'
>> +	check_line 3 'true \[002\]'
>>   fi
> 
> [Severity: Low]
> Can tail -n 3 drop the [000] line here when CPU 2 produces both taskset and
> true entries?
> 
> Without virtual timestamps, cs_etm__pop_heap() decodes any AUX buffer whose
> buffer->time precedes PERF_RECORD_COMM for true while comm is still taskset.
> If taskset flushes an AUX buffer on CPU 2 before that COMM record and true
> flushes another afterward, uniq emits both taskset [002] and true [002].
> 
> Slicing with tail -n 3 then drops the [000] line and causes check_line 1 to
> fail on valid output.
> 

Haven't seen this happen. Probably impossible in practice and I'd rather 
keep the test simple.

>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index b6cd263be7cc0..9c0dcf29bcdad 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
> 
> [ ... ]
> 
>> @@ -2936,7 +2756,7 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
>>   		}
>>   
>>   		/*
>> -		 * Packets associated with this timestamp are already in
>> +		 * Packets associated with this timestamp, if any, are already in
>>   		 * the etmq's traceID queue, so process them.
>>   		 */
>>   		ret = cs_etm__process_traceid_queue(etmq, tidq);
>> @@ -2944,53 +2764,25 @@ static int cs_etm__process_timestamped_queues(struct cs_etm_auxtrace *etm)
>>   			goto out;
>>   
>>   		/*
>> -		 * Packets for this timestamp have been processed, time to
>> -		 * move on to the next timestamp, fetching a new auxtrace_buffer
>> -		 * if need be.
>> -		 */
>> -refetch:
>> -		ret = cs_etm__get_data_block(etmq);
>> -		if (ret < 0)
>> -			goto out;
>> -
>> -		/*
>> -		 * No more auxtrace_buffers to process in this etmq, simply
>> -		 * move on to another entry in the auxtrace_heap.
>> +		 * Add the next timestamp or decoded packets to the min heap.
>> +		 * Packets will be processed and synthesized during the next call
>> +		 * to cs_etm__process_traceid_queue() for this queue/traceID.
>>   		 */
>> -		if (!ret)
>> -			continue;
>> -
>> -		ret = cs_etm__decode_data_block(etmq);
>> +		ret = cs_etm__add_to_heap(etmq);
>>   		if (ret)
>>   			goto out;
> 
> [Severity: Low]
> Does routing timeless decode through cs_etm__pop_heap() and
> cs_etm__add_to_heap() regress decoding throughput for large timeless traces?

Possibly, but optimisation will be done later, and there's no evidence 
that batching was making it any faster anyway.

> 
> When has_timestamps is false, cs_etm_decoder__buffer_packet() returns
> OCSD_RESP_WAIT after every packet instead of batching, and
> cs_etm__etmq_get_sort_timestamp() returns etmq->buffer->time.
> 
> Because that timestamp is constant across the entire AUX buffer, every
> decoded packet now incurs an OpenCSD wait/flush round-trip and an
> auxtrace_heap__pop() plus auxtrace_heap__add() cycle even though the sort
> key cannot change until cs_etm__get_data_block() moves to the next buffer.
> 
> Draining the current buffer before re-inserting into etm->heap when
> has_timestamps is false would avoid these per-packet round-trips.
> 

