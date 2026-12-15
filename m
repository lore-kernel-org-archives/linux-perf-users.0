Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334920;
	b=LHYPoRtvYyZb437kvdTzF09A8YRqLVOBz+e05a3DeipWESy2hmV6yAU0cxwJ00/mOMXz
	 IMUe4vkO8uLV0QvW9km04f8nEnkBkB0FxCRpi2CaQ5+/rzwxWvHutH1oNETf+HHIzJX/L
	 gsdsap0tnefFcmLy+hHrP2PVT7d9FqmlDrOIm/y+OgQzyOyjZEJxE/NCg7oWq5Cog+BNM
	 yVnL7T769BKmnUJTAoZOlpKk7Sj6DGGJFP5Rz37cRJrWhuANm070i1qYNzyd0Fs28MHPh
	 fafv/nRNqJme04Uaaht1bJ4QsmfQRu3DOvI68fYXPbHumVtOFejWY1JNzhBhb8QSW3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zn2QkwsuNeS6YI80LtoF+wIjKIyoUZ20Vy+USzrVWFA=;
	b=WNX9bdjStzNde+3ziEmlaZX3qZ3dQFVosetXrY+vwaGQ1pz8vf9QOMq1cUWY6ugmTZN6
	 Tt5xBtazhh24sOI9J+1avdNMGO2scQ5xi40DS/Vm2qFlvfmpynB/BVCmAFCuJwZTah76j
	 gopLgQjUWI2gpxK5RNQgBjigah8xFRFwfBpbxdL1/eAzc9p71YLOC+IWoeEf3Mg4justj
	 49plNALrUUVV9Sz2pdck4ESLo7ERLAeelgbjs0K1ZrX5bwTURMoHCzqk+mDatCHJITQ/x
	 Pr8VYorlLDiQ2XSIpVymv1j1WTWuzYeGb99y0YHNIFrsVRfQlGOoMU9kqbgulTaT1EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yOQRSKj5;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DE2606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 11:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1DE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yOQRSKj5
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so739503f8f.0
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 03:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797334918; x=1797939718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zn2QkwsuNeS6YI80LtoF+wIjKIyoUZ20Vy+USzrVWFA=;
        b=yOQRSKj58toOeqjXdE8zfAurpBdCcS5hTzEo3W9exBXjC/hc/+IN1ZnnsEracylm4d
         O3wgFXJjdHFNHcNMCKQR8Yo6MNaJpEPoF6JGKvDI0MgqwwZH+bSDZDBQsPpL300tWLbo
         FvRsUk1a00Sy0PMAZQnsOBlsWezLaNz7Zj5eIPY/+91ZAVHPTlbSfA6BDr1vlrHrGuyB
         m/9vD1DzAZWnkFLk4DN1uhBXyqSA1E4vXrHmAH9eNrkJgDloEFWQ8jnq9rdL2yJVPwoH
         eJdZKc06XdU/3HkM2e9FthpRolSNM5dXGAPmnNLd9+9cBiJYpuLmo5XBctpUTjlAy3DL
         CYaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334918; x=1797939718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zn2QkwsuNeS6YI80LtoF+wIjKIyoUZ20Vy+USzrVWFA=;
        b=DKtowNSIRdhbPEL38lPpz1G5jU9I1Q/fsmv0yraKY+2rFsqtIlYykXsTxL653J/7Bx
         gDNwo8RkpBC2RJhdzkORr58uQSvxvqWHib35iXTPDFFaUVpTOdClT7/Zzf3fqmFI7fJb
         wH4Nk7ZWHMYegRJYvDQvSmXGHhE0/fLkJF5c5oNq+9/JsLvNI3gJRkwkqOTva5PJjqo3
         KQgzTEFzGOcUi7f7EYG64OxiMQ4RWNMa2hPpLBiyCv+lBAc8Cgq6I0ZOHFfQkZO+3hGC
         IKfKypwqxDkvVBCrjDws9TKL/12MJGoqAwpMgpSEwEkqNcuTTWqVeq1PHgVZtcNfQ4M8
         V0Xg==
X-Gm-Message-State: AB4q+uGqyck3sRWltTI22Kpe2l/SMNrDjPq2iwH1yIR62rPBzTf+6ti7
	sxdj0JHhLedVECsFBcsS8qE4J+CNVgrrAY8tycL+Ymkb4qMV5qlCxnVT4BzG77oSTXY=
X-Gm-Gg: AZFdTZc839eY6+vZn+uw5wtVhtLnl+x2tCjjGuIpD+dcUe3aUVAMs6QiRYg5WCuUtD0
	uRWjfPHaaGQfv3D5rlD31R+p2rgN7mnhrcV286vU8gyyt50LE+4LOuLz2TAFtzzU1xnMR4k8MC1
	b0lKfiKPPMNheLJaU+3Wle0TjmZQbmf1sNikbSI6jEzSoCCYPNYP/yxwa0qwZv4hxep2gDuQe7U
	7iza6/jiZnVvAPypINqvs63JZWyhl9lTgGrhiLSIRxKss3NV5OGAnSyCatX+sZGURUVmAZ2ccOa
	1Zn5VNIck3670/JbRKm6V8oXGrVGdBBE9s+mKuokxS76aaKMjICl0ibpx31af51qjNWpMf/1077
	BXmcBKsfkzJjcfVS+0ncCEz89idG/zWNFvn99N8v0voostB2IlP5cXMuRp4/mHIeebyp96J1M+3
	2VaNhLH6AAabeiNuip7H8CwUJainT3O6MUKVtGGlwwx0/l1bstztJ6CHy46EPasgfMWquzN+j3I
	SegqzBLjwijqtk9x6cDvSucdVYJrvigLSg+KipUh4SGvHTpdRarx3Y2Y27MXggQCiuuzbK6VK87
	BZ/zekdUqKPcIBJZf4IRJ/JqpEnqFITjpg==
X-Received: by 2002:a05:6000:481a:b0:4e9:2177:955a with SMTP id ffacd0b85a97d-4e9217796b7mr3967052f8f.11.1797334918185;
        Tue, 15 Dec 2026 03:41:58 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e97176e7b5sm2159639f8f.20.2026.12.15.03.41.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:41:57 -0800 (PST)
Message-ID: <42061847-813c-47de-bccb-b79c5de086e1@linaro.org>
Date: Tue, 15 Dec 2026 11:41:57 +0000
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
Subject: Re: [PATCH v3 09/36] perf cs-etm: arm-spe: Use arch timestamp in HW
 tracers
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-9-ded477841da5@linaro.org>
 <sashiko-outbox-268839@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268839@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:17, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf: forced JITDUMP_USE_ARCH_TIMESTAMP breaks 32-bit compat ARM
>    jvmti
> --
> 
> commit 55e187ac9f2f3e27e8a3a3e7cb9e08173fbdcf7f
> Author: James Clark <james.clark@linaro.org>
> 
> perf cs-etm: arm-spe: Use arch timestamp in HW tracers
> 
> This commit sets JITDUMP_USE_ARCH_TIMESTAMP=1 during CoreSight ETM (on
> arm64) and Arm SPE recording initialization so that JIT dump records use
> architectural timestamps matching the hardware trace.
> 
>> diff --git a/tools/perf/arch/arm/util/cs-etm.c b/tools/perf/arch/arm/util/cs-etm.c
>> index 84a5d7392a5fa..d061173e581c3 100644
>> --- a/tools/perf/arch/arm/util/cs-etm.c
>> +++ b/tools/perf/arch/arm/util/cs-etm.c
>> @@ -909,6 +909,14 @@ struct auxtrace_record *cs_etm_record_init(int *err)
>>   		goto out;
>>   	}
>>   
>> +#if defined(__aarch64__)
>> +	/* The JVMTI agent only supports arch timestamps on arm64 */
>> +	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
>> +		*err = -errno;
>> +		return NULL;
>> +	}
>> +#endif
>> +
>>   	ptr = zalloc(sizeof(struct cs_etm_recording));
>>   	if (!ptr) {
>>   		*err = -ENOMEM;
>> diff --git a/tools/perf/arch/arm64/util/arm-spe.c b/tools/perf/arch/arm64/util/arm-spe.c
>> index 8d6a2bde28922..186e0d3c7f7bc 100644
>> --- a/tools/perf/arch/arm64/util/arm-spe.c
>> +++ b/tools/perf/arch/arm64/util/arm-spe.c
> 
> [ ... ]
> 
>> @@ -521,6 +522,11 @@ struct auxtrace_record *arm_spe_recording_init(int *err,
>>   		return NULL;
>>   	}
>>   
>> +	if (setenv("JITDUMP_USE_ARCH_TIMESTAMP", "1", 1)) {
>> +		*err = -errno;
>> +		return NULL;
>> +	}
>> +
>>   	sper = zalloc(sizeof(struct arm_spe_recording));
>>   	if (!sper) {
>>   		*err = -ENOMEM;
> 
> [Severity: Low]
> Can unconditionally forcing JITDUMP_USE_ARCH_TIMESTAMP=1 in
> cs_etm_record_init() and arm_spe_recording_init() break 32-bit compat
> Arm workloads using libperf-jvmti.so?

Extremely unlikely to be used.

> 
> When a 64-bit arm64 perf binary records a 32-bit compat Arm child, the
> child inherits JITDUMP_USE_ARCH_TIMESTAMP=1 and overwrite=1 prevents
> overriding it to 0.  In tools/perf/jvmti/jvmti_agent.c,
> get_arch_timestamp() only handles __aarch64__ and returns 0 on __arm__.
> 
> jvmti_open() warns when perf_get_timestamp() returns 0, but still sets
> JITDUMP_FLAGS_ARCH_TIMESTAMP and writes zero timestamps for every JIT
> record.
> 
> When perf inject -j later passes 0 to tsc_to_perf_time() on arm64
> (where cap_user_time_short is set), (0 - tc->time_cycles) & tc->time_mask
> wraps around and silently injects bogus future PERF_RECORD_MMAP2
> timestamps.
> 

