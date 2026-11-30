Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055850;
	b=lYaAWJcgCpMj0i5SHinxK2aWtTMkGAy/ohKb767mdYHF6hJXnl8HHGF1SHC0aXVj+gAF
	 ALTadcQBSxevKJyUBEBnADefMoMZKPK0XvAfd/qvuRJnVpv9ZANt7lZWh/h6zCLTeMEPK
	 yAGa9ti5KEhRuffjnVbybSctPVBu5eXGDwjbZ7h3MAYlPk70hP6YbTG1Q40QPaY0/Z3N9
	 FmoX83SnMegMb90e2+Oxq2VX0n3lx66zBi6udBtsTmDWWhb5CJdbTKViAkRH391UigZtL
	 tollgifWHa8RtO127seQe31tfZgYpGO6gtIagdO85/rVYbUfV8dGIubpAhA6A/K72XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=k2BIlwG9FLueBZYJggCLoGtQcW5Npq7lIrqZW/5khfM=;
	b=yqyJdTOGg8NwmunJdzTX9qgJnKzdKD7p1vZM+8l/DCtWjZjoxS4WghnPi2DRSYNklHrP
	 MFp73kM6ggq6OCRb4dn829Qq5pbF+uIFLlTjT2RavJ2uTHvAxAhb+uOk6sTCPX2T/r+v6
	 yknjey7Un5CS+aEoEHRAXA7omC+hC5ikkUM81trG44u+xhawx1zpcTYiZX/nk3Stk8IxK
	 8HrsshqO4Ewf/9PYAvmuRhBe5RczXpAmD6XPCbg1WOzNXfhRlLFbvEIwMjln0ggOsW/Df
	 cQKn2jdXRbk0Iiiv9ARZw9DhuzFpVNbqY1beIKMmPhnY6IME40iFXHy/3uqvTBjhAVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iLr1OQJT;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1672606A320
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 16:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1672606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iLr1OQJT
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-49412eb1474so7162057f8f.3
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 08:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796055848; x=1796660648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2BIlwG9FLueBZYJggCLoGtQcW5Npq7lIrqZW/5khfM=;
        b=iLr1OQJT1xHapNWOXanqaGkWxwaDFqscngA9HvefMse26hNEmwohGmSjMgApFIXUyQ
         0R239njLArCNWs78Mw2DnreA6kiHkoTSJnwDaL6st7N4a+s+iwmWkNgW0WfXTZlkyKYf
         gA2+/+8n0s6MpW8658xDPqOQZqjO5kiaaveOcxMiuwc2yBjA9PW08HOQyjA3sivo++uU
         6/sGKz5JfgK+QZCzx3J9kSILb4BRIC6pqOFsngqyndTtiv8sKjg/5THzFSxjxLJd3DGx
         0gMbLl0siT/E75Ai90rsAcMcHVEPTdfxPVnE0lH3EFZfPAWJnqIPpKtW2230oeyLAvV1
         fdwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055848; x=1796660648;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2BIlwG9FLueBZYJggCLoGtQcW5Npq7lIrqZW/5khfM=;
        b=gzXohmk4YMrhR4qmdYJGjt4qtrpWX083wuucjDjh8LNTGrEbvd9KT98ynyQwGiNLPk
         fch8Z9yUa7kkvvbNZihDwfT3gLUyMeU1S/vyJcaut4aUrz1FPrAOLEdGWSnKOSUX2GLh
         DonJ7u8MJwKivBWkPhy8cCLDj7Nnv1ll99NnyxPWNxs+Vv+xK1HTekynhWMp05mYfRXY
         /TRKbTqZTFgCZTE4ty2eXKJByc5SgxMQBtHA4G1KSZsXbGmBL4N5itphV9MfKxFalES4
         uEmtoj4Ga4iHa3CjgywyY7tHapmnm6zs6+DwfeAa64RcmcjxqVD6/cmwzsRr5Hk/PDjr
         SIxg==
X-Forwarded-Encrypted: i=1; AL+hErHnc2bAi7CF3Z9OMO8kPBV6ne9Tbg7YMbxCRZUu/GGjfs9IzNUwEfbpxn3F69g/JqH09VgL7FzqCNzMgpIssueO@vger.kernel.org
X-Gm-Message-State: APuU4Z9elEFkHw2c1z7fJPt2pYvpVzHKo6uaAjFde6ENUqh/KcG9qx8N
	aZxfaE/vDo3fOs/s9scxklFAmZaa3phID/Unck+qFPwq3Z3T91SHRJLBhm/qrTmW9+8=
X-Gm-Gg: AZFdTZeLuldedz5LLYDH+6kVShGcxPnyY3LVzwY4e6IK1/PYJk4jbWaOSw53DTCP4Zw
	JrmpwUH/Ii1Th3ITIpciSUKWblow77Hi0tBnyuX22s/9dglDWFO9hwMTFhYaScctbe4kyaWypD3
	DI3Iw5+maHzc3XYFr8c9Fqftu54MKknIQ44H77aBUcIlXDyb0xqbT6+NVkqItnAHUuO2+o3eebx
	vfD+gzuNXOZjcdyP6sW3/9HyaicafKwpaiglmKXZoGgDQOcxtLhXoUkMYJe+iBJmOVydRz+1M5q
	drvCLs0I4pZN1FAugLish6NBRQrmdOO9yqyt1CkFtWJk/mbK7+kUOCR9vvi4n/Rb2SGDvPdma0w
	Dliv92injdcfDfrTjoXrw0qb5YQ3dm0xvEkwJVTr/Ii+CJC1fy89yaBpIx5gM07/du7J5Hps0qc
	v3HIMnM5i3Xnt1H6XRFn5iBcSkujbemnQGGtw6QT45ru9q5WtV37JJrgugZ6d50DPWjJ268jW1G
	JlPzvoZvAQBi03qKEpS/woKGgqxEykP3ADkZhg2W73Z+Rjdel/z+37cwwyVHew10gAUsYpiYvPM
	tPjOApIdY34wkKX0z/4yXqVmLftJlepswQ==
X-Received: by 2002:a05:6000:470c:b0:4a7:593a:f421 with SMTP id ffacd0b85a97d-4abb73b557amr63192196f8f.47.1796055848201;
        Mon, 30 Nov 2026 08:24:08 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a68048esm68733787f8f.29.2026.11.30.08.24.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 08:24:07 -0800 (PST)
Message-ID: <328bd3ef-4fc7-43f8-9a6a-8c68b9055bc8@linaro.org>
Date: Mon, 30 Nov 2026 16:24:06 +0000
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
Subject: Re: [PATCH 2/3] perf: arm_spe: Factor HW discard mode out of
 arm_spe_perf_aux_output_begin()
To: Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Leo Yan <leo.yan@arm.com>,
 Suzuki Poulose <Suzuki.Poulose@arm.com>, Al Grant <Al.Grant@arm.com>,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260805-james-spe-software-discard-v1-0-0ff0e44c4c92@linaro.org>
 <20260805-james-spe-software-discard-v1-2-0ff0e44c4c92@linaro.org>
 <asNfh-qywjOPxajj@willie-the-truck>
 <9c5e1aa7-4e0f-4576-b322-b4594cdea5b0@linaro.org>
 <awnPBIbrS6rvrq9S@willie-the-truck>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <awnPBIbrS6rvrq9S@willie-the-truck>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 27/11/2026 18:42, Will Deacon wrote:
> On Mon, Oct 05, 2026 at 10:31:48AM +0100, James Clark wrote:
>>
>>
>> On 05/10/2026 09:27, Will Deacon wrote:
>>> On Wed, Aug 05, 2026 at 04:01:52PM +0100, James Clark wrote:
>>>> Discard mode doesn't call perf_aux_output_begin() or emit aux records,
>>>> and enabling it never fails. We'll add a second discard mode in the
>>>> next commit so it will be cleaner if there is a separate begin function
>>>> just for discard mode.
>>>>
>>>> No functional changes intended.
>>>
>>> [...]
>>>
>>>> +static void arm_spe_pmu_begin_discard(struct perf_output_handle *handle,
>>>> +				      struct perf_event *event)
>>>> +{
>>>> +	u64 limit;
>>>> +
>>>> +	limit = FIELD_PREP(PMBLIMITR_EL1_FM, PMBLIMITR_EL1_FM_DISCARD);
>>>> +	limit |= PMBLIMITR_EL1_E;
>>>> +
>>>> +	write_sysreg_s(limit, SYS_PMBLIMITR_EL1);
>>>> +}
>>>> +
>>>>    static int arm_spe_perf_aux_output_begin(struct perf_output_handle *handle,
>>>>    					 struct perf_event *event)
>>>>    {
>>>>    	u64 base, limit;
>>>>    	struct arm_spe_pmu_buf *buf;
>>>
>>> Is it worth checking that we have a discard event in begin_discard() and
>>> similarly that we don't have a discard event in output_begin()? It looks
>>> like quite an error-prone interface for the caller, otherwise.
>>>
>>
>> Makes sense, I can add that.
>>
>>>> @@ -775,6 +785,12 @@ static irqreturn_t arm_spe_pmu_irq_handler(int irq, void *dev)
>>>>    		arm_spe_pmu_disable_and_drain_local();
>>>>    		break;
>>>>    	case SPE_PMU_BUF_FAULT_ACT_OK:
>>>> +		if (arm_spe_discard_mode(event)) {
>>>> +			arm_spe_pmu_begin_discard(handle, event);
>>>> +			isb();
>>>> +			break;
>>>> +		}
>>>
>>> This looks like new behaviour?
>>>
>>> Will
>>
>> I just extracted the discard part of arm_spe_perf_aux_output_begin() into
>> here and arm_spe_pmu_begin_discard(). The PMBLIMITR_EL1 write and isb()
>> should be the same.
>>
>> Do you mean that now it does arm_spe_pmu_begin_discard() unconditionally
>> before checking PERF_AUX_FLAG_TRUNCATED? Truncated would never be set in HW
>> discard mode, so it should be equivalent. And the IRQ would never fire
>> anyway so we don't get here until SW discard is added, and even if it did,
>> handle->event is NULL so the handler would exit on the first line anyway.
> 
> I'm just highlighing that this goes beyond what I would normally expect
> when a commit messages says "No functional changes intended." since
> you're adding unconditional register writes to the interrupt handler that
> weren't there before. If it "should be equivalent" because the truncation
> flag isn't set, then put this inside the existing conditional. In fact,
> that would make the whole thing more readable anyway.
> 
> Will

Yeah that's a bit cleaner, I sent a V2. They share the same isb() now as 
well.

I did have to initialise handle->aux_flags manually which 
perf_aux_output_begin() normally does, otherwise that condition can read 
a stale value. But it's next to the manual initialisation of 
handle->event, so I think it's ok.
