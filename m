Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343419;
	b=5hcikJFoOd/eVUccWG2oLUDSwX+AjvWCqZII/Qph4Buo9k85dGT4bUmriZmYID0Y8ZKN
	 UoPDqU3E4EtNbz9LSWKzD/7zK2TxE1kvFxdkczSaX4CX4CDlwrIAPJsb/rOKo5Bu5+K7x
	 uY/0QXWu9+N3tIKsOkam70TE+DPuKESegR924i7aXqaydI7mHbgBnJ2aC+V745CotkL8L
	 3bNbUXapNAR8QsKlYdpMXdaVRGhOmZlJPYVdXhxOdpaQEKojkCYABYZYL1RNg3b0TF99M
	 jYB/JRyfk8MEIlaKRsj/ZjspHUad5qRA0oN3TpOCbAmKlFNVyRiBozGIuLkX0MhrI7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=lkMvaVq9Nj7nAL6Qd8irg8gra0lq4mkMo1ig0EU11LQ=;
	b=RTTav2DTMIo3H3GhjmM20l5Jy4sUjQlgbCIFX5XkDGA6orCxK/PjEnr2SGtFnKF/4GSb
	 deodSJ/LleQNneEUEF9QBb6Kyc+VOlwD9CMdxfKUNfg1ET5hFZyfk8dVwmCVd3JtmKLet
	 RmOkoyfYtdZIQ5nwTf+4L2WPerAYdlb6pv65fYFJ1aaPXxwH/pU6kUXh28Okmj60Yo5pv
	 3i4HJS8C/FKNYUzdZp20SC3XVq3dFsbfAOSrM0xzsZrJtTsRxtqaHIp4OAhkFgqZNvZty
	 RUMN+j/BqXgUO2p8D7ZgsL9LpdnakYVp0ZbXedvX8MNKlDXKmWTOLsmko0wht6HZiiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xanm8lDd;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351CD606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 351CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xanm8lDd
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so850134f8f.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797343417; x=1797948217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lkMvaVq9Nj7nAL6Qd8irg8gra0lq4mkMo1ig0EU11LQ=;
        b=xanm8lDdAisivcI02mf13LMq1GQWC2wzJcibG4gcUNZj/LuODkB/hDk7ePdmosRcOe
         243FtayPhcrxZQWZWVA/cXJpAH33QzgtNKl+vNsO+uLwjLisaffkwC8woxsbALp+Poaq
         t72bwF7QVHKLF76ip2yRzhka4j0Jp9D/jLB1GmRZTytMu1zx4zyIHHkGule5uGFr/53K
         zqi8WXsI0ijEbkDktoFHVui7qEbh/DJ+Luv7Uw6Q4ak6XxjF2WwHvVp4SpxuAFxiwFuo
         vDWY7T04afvnYf1bvuIaVDjKVQxwg/O4c/BfF+Sm1JUdokDhkQC3M2UHfnXPb0yVOfdG
         fVsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343417; x=1797948217;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lkMvaVq9Nj7nAL6Qd8irg8gra0lq4mkMo1ig0EU11LQ=;
        b=L0q1aq3Exe1IlOLS2V4bFCDLHV4XqFtG7fEmYHEhJjTpVAB29A6ttnOHD50aDyGNmR
         qobkbkDzscZniyqR74l9m35QSpidNR7wE6rDe2/ODMAYkvHLEeIHTnDymiywAvFGrt+L
         k/2o5tsoMAST/hljBMqSCTXsQvtwoOumUqAMUibLUhDQu0JDGyWg4pbxqkqAWWc3G6G1
         mm1zewv1zHYEuDlERi7tZgY5aA4QZNVfDHwc2evSv5qHcR2cm1Dae/RgFyMLrzvRlmg5
         gJrOWGpMk/vyWOMVIVw8EKlvjGAUDdET/e4xl/JCrZ0iDXV3On9e3d3pGbxzNFIm15/P
         Himw==
X-Gm-Message-State: AB4q+uE9uAtcn7iGRu0N9UHVBQtiJdAiwwaQwlE+0NAuKgn5GqzOC/tI
	dIrhkjAJcpd8snantU29DZV7GBpkx3VIpoK5v1wNWt34fDixHETAsoWP5pza9NrXsKjkrvnrmpi
	ex5J4Nv+/gg==
X-Gm-Gg: AZFdTZd66fDF/cePTVtkU9lzfQ/FePvXJ+8R/vJQaCxs7PL5l2Njjx3CTJV2ADVzX0g
	dUT+RMybZ3/2jKO0+PCUWLTkayq4EJEo/e6B4PdID2bSlLathXte1coVmHB9E2ITMRSF0XVYJSi
	L4DpZEQvPWFGikJ9ibfa6N3f/70wuj/6DTJcl+cxsQijIj7Qns+zDg0pgcXzn2gtMD547bRe9fc
	jnKrvY1ehFITcTXE2q4/wGdWkjJouvwrvPODvQKbHW6RwKrTiEEJ8V93JgEDcV10UJLjo5ikY+w
	RwM5ZD0z9twwyxMHsDskXN9nWUu4lhTYJkSOOEAryEXOT73ECpwyLfknqaho47WXNt6JZF51RFE
	JZ8CkCSQ8mpZupzO60OjnZJ8JejoE5DSzCFetksqRSi+MOg9fnfoBcfyVGYexaB5Z6d7wWEuNGE
	y7RGcsSAGBiTC/E1eVSHd4c02soaDGTOWUvwyUDrxTqVs8TfkixQhjfbgC8GA332v1ek8lyf8Nv
	UJxLwqcPiBqClxC3nIcoe7v59BGLzAgbqAViAiIRLjeYLFgg88jzc/FaNTdCKpRYJGo0sIIviPX
	7TLH51hHr+VGlMT/azEQZxReGpu8k5DPlw==
X-Received: by 2002:a05:6000:4606:b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4e9055f31e2mr4331699f8f.17.1797343417511;
        Tue, 15 Dec 2026 06:03:37 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95802edbbsm4151166f8f.0.2026.12.15.06.03.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:03:37 -0800 (PST)
Message-ID: <e9b7565b-35d1-4f2e-8ad6-590be3a7a9ed@linaro.org>
Date: Tue, 15 Dec 2026 14:03:36 +0000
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
From: James Clark <james.clark@linaro.org>
Subject: Re: [PATCH v3 29/36] perf cs-etm: Use OpenCSD's re-ordered timestamps
 option
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-29-ded477841da5@linaro.org>
 <sashiko-outbox-268905@kernel.org>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-268905@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:41, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] perf cs-etm: missing decoder reset and CONT guard after fatal
>    OpenCSD error
> - [Medium] perf cs-etm: premature thread stack flush on final queue
>    buffer
> --
> 
> commit 42e50c9f6e77f2ea73bb9b01a9ee7a4c29279315
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: Use OpenCSD's re-ordered timestamps option
> 
> This commit enables OpenCSD's ETM4_OPFLG_PKTDEC_CONTEXT_TS option to
> attach upcoming timestamps to context packets, reworks the decode loop
> to send OCSD_OP_EOT before resetting at the end of a block, and drops
> the trace ID from the auxtrace heap.
> 
>> diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
>> index 512e7ae1490ce..35a607b4cff35 100644
>> --- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
>> +++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
> 
> [ ... ]
> 
>> @@ -639,43 +653,61 @@ cs_etm_decoder__new(int decoders, struct cs_etm_decoder_params *d_params,
>>   	return NULL;
>>   }
>>   
>> +/*
>> + * Decode until a packet is returned. If @reset is set, flush packets when data
>> + * is used up then reset the decoder. The packet decoded is returned in @tidc,
>> + * which is NULL when there was no data left.
>> + */
>>   int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
>>   				       u64 indx, const u8 *buf,
>> -				       size_t len, size_t *consumed,
>> +				       size_t len, bool reset, size_t *consumed,
>>   				       struct cs_etm_traceid_ctxt **tidc)
>>   {
>>   	int ret = 0;
>>   	ocsd_datapath_resp_t cur = OCSD_RESP_CONT;
>>   	ocsd_datapath_resp_t prev_return = decoder->prev_return;
>> +	ocsd_datapath_op_t op = OCSD_OP_DATA;
>>   	size_t processed = 0;
>>   	u32 count;
>>   
>>   	decoder->traceid_ctxt = NULL;
>>   
>> -	/* Drain buffered output even if the last input byte was consumed. */
>> -	while (processed < len || OCSD_DATA_RESP_IS_WAIT(prev_return)) {
>> +	while (1) {
>>   		if (OCSD_DATA_RESP_IS_WAIT(prev_return)) {
>> -			cur = ocsd_dt_process_data(decoder->dcd_tree,
>> -						   OCSD_OP_FLUSH,
>> -						   0,
>> -						   0,
>> -						   NULL,
>> -						   NULL);
>> -		} else if (OCSD_DATA_RESP_IS_CONT(prev_return)) {
>> -			cur = ocsd_dt_process_data(decoder->dcd_tree,
>> -						   OCSD_OP_DATA,
>> -						   indx + processed,
>> -						   len - processed,
>> -						   &buf[processed],
>> -						   &count);
>> -			processed += count;
>> +			/*
>> +			 * From OpenCSD programmers guide: "After a WAIT, the
>> +			 * input side must respond with flush operations, until
>> +			 * a CONT is seen again".
>> +			 */
>> +			op = OCSD_OP_FLUSH;
>> +		} else if (processed < len) {
>> +			/* Must be CONT and we have more data, so feed more. */
>> +			op = OCSD_OP_DATA;
>> +		} else if (reset && !decoder->eot_sent) {
>> +			/*
>> +			 * Data used up, send end of trace if we're planning to
>> +			 * reset. This triggers a full flush, even of streams
>> +			 * with ongoing timestamp searches.
>> +			 */
>> +			op = OCSD_OP_EOT;
>> +			decoder->eot_sent = true;
>>   		} else {
>> -			ret = -EINVAL;
>> +			/* Data used up and EOT has completed */
>> +			if (reset && cs_etm_decoder__reset(decoder))
>> +				ret = -EINVAL;
>>   			break;
>>   		}
>>   
>> +		count = 0;
>> +		cur = ocsd_dt_process_data(decoder->dcd_tree, op,
>> +					   indx + processed,
>> +					   len - processed,
>> +					   &buf[processed],
>> +					   &count);
>> +		processed += count;
>> +
>>   		/* Return to the input code if processing was paused. */
>> -		if (OCSD_DATA_RESP_IS_WAIT(cur))
>> +		if (OCSD_DATA_RESP_IS_WAIT(cur) || OCSD_DATA_RESP_IS_FATAL(cur))
>>   			break;
>>   
>>   		prev_return = cur;
>> @@ -683,6 +715,7 @@ int cs_etm_decoder__process_data_block(struct cs_etm_decoder *decoder,
>>   
>>   	decoder->prev_return = cur;
>>   	*consumed = processed;
>> +	/* Pass last decoded context back to frontend */
>>   	if (tidc)
>>   		*tidc = decoder->traceid_ctxt;
>>   	if (OCSD_DATA_RESP_IS_FATAL(cur))
> 
> [Severity: Medium]
> Can a fatal OpenCSD response leave decoder un-reset for subsequent
> buffers?
> 
> When ocsd_dt_process_data() returns a fatal status, this loop breaks
> before calling cs_etm_decoder__reset(), saving the fatal status in
> decoder->prev_return and leaving decoder->eot_sent true if it failed
> during OCSD_OP_EOT.
> 
> Because cs_etm__dump_event() no longer resets after its loop,
> dump_queued_data() keeps reusing the same decoder.  Without the
> OCSD_DATA_RESP_IS_CONT(prev_return) guard, later calls feed OCSD_OP_DATA
> into a fatal decode tree, breaking dumps of all remaining buffers.
> 
> Resetting the decoder on fatal error when reset is set would keep
> subsequent buffers working.
> 

Edge case that's only for dump mode. When decoding, fatal errors are 
handled.

>> diff --git a/tools/perf/util/cs-etm.c b/tools/perf/util/cs-etm.c
>> index 4010daf103437..a77a48c22396d 100644
>> --- a/tools/perf/util/cs-etm.c
>> +++ b/tools/perf/util/cs-etm.c
> 
> [ ... ]
> 
>> @@ -2484,6 +2443,13 @@ static int cs_etm__decode_data_block(struct cs_etm_queue *etmq,
>>   	etmq->buf_used += processed;
>>   	etmq->buf_len -= processed;
>>   
>> +	/*
>> +	 * No packet means the buffer is finished and the decoder was reset.
>> +	 * This causes a global trace discontinuity. Flush all thread stacks.
>> +	 */
>> +	if (reset && !*tidc)
>> +		cs_etm__flush_all_stack(etmq);
>> +
>>   out:
>>   	return ret;
>>   }
> 
> [Severity: Medium]
> Does calling cs_etm__flush_all_stack() here prematurely wipe active
> thread stacks on other queues?
> 
> Previously this ran in cs_etm__get_data_block() only when a next buffer
> existed, so a queue's final buffer never flushed.  Now finishing any
> queue's final buffer calls thread_stack__flush() across every thread
> and CPU slot.
> 

Flushing clearing other queues is a pre-existing issue which can be 
fixed later. And we'll soon not use reset by default, so this new issue 
where the last buffer flushes will go away.

> When one CPU queue finishes before others, this wipes active callchains
> and last-branch stacks on queues still mid-decode.  During
> cs_etm__flush_events(), it also clears stacks before
> cs_etm__flush_queues() synthesizes final samples via cs_etm__end_block().
> 

