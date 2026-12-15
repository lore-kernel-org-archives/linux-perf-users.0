Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344235;
	b=cjrmyFeEkMsOO+thklyVby93AVoxJ3a8OqnUFGxhSBw0qxmZgFR/BAdkABDdfisKm+jR
	 NKEcmvXKRgRUEtegbkeE3igYZGPdUEBqcYTLBTNaUh0Dk+tJSdov3NBIPqDFdMvYANH8F
	 h0MrBNRlZnO5iQKC7d0M92bRtfGXIid5EmU6T09ff3Cf9pzh8bMbXXL86KEKtafnwydVP
	 oumQi1EjpNKD/Kl/+AGkYp95CffKja7kjLUtZeK/bwGTsPfZJaQhAyulrGxQSqdu5HacZ
	 xbqf8QWiYpOrB8rTj4/QhNBK4Ferft7oaZnZaG58FR988XBr1Valx5JMW+FV2oqxVHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=14zRzJr37igAi+n6EOxuOffHsCv7msGhyduyPQ52C90=;
	b=GiohsSAZ/InxRonQbCBR1QLKSoL8/n2ruSr+ixuen4sy+PtM0chTiSMT8yxM5dANkLUU
	 Vqy4zLF5QM/0RwntQRI8kd4ioXBo87VmZkOaiB0SQATLIH4jTA0pHun07I0TN5X1vfwFK
	 +0flp+QCNAp2dqdhURwFCPrU62j2FLnV/reXk5OucgTUvRDKyCCC3bPNras3AFqVN0JRW
	 MFKFJUJtaSivGqYnPJ307gZWEq1rKrqn7pAojhfsYipcW4RoTxWOvLCVIKCeVs4xox+yF
	 IVzK1fTtK+o2kQcpN4ScUkTq3eFTKqu1Elafz9bgCZhCgbapP6150N/gfGr2W7lZxqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wifhvmzQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DD0606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 14:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wifhvmzQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491971ac844so640823f8f.2
        for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 06:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797344233; x=1797949033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14zRzJr37igAi+n6EOxuOffHsCv7msGhyduyPQ52C90=;
        b=wifhvmzQ3TEoHl3z3HN3ZtWdN/zj5xbxk4XiULJfK7vOI4GC809K5xBic5ppGSn9Pc
         2NrsDavR0zbeEmgX2Rj7kfQTNFN/5ip/YZextpyDjbESlFBfYlpxhJk+KErUGd7uWO29
         Y/7zfSwtRmgJa9Xv24/KpXe5QePh3riOOSvakO6Z233hRYIPxyQLxAsKK/NI+RPlccrr
         4GnG5WaqP3Q8yaorznTeqwaau4aDZf4qKeJXi26/9fsijzhFnGREnNyoZeicpbmZspg8
         jCP+vBwna/SR5V1vMHuetmwY4td8NfAKVHhYzcEe2FJV4b1DSJ4thJKzzoOdvHjDcDYZ
         VzmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344233; x=1797949033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=14zRzJr37igAi+n6EOxuOffHsCv7msGhyduyPQ52C90=;
        b=ZzwHOfnDfElCLG7au7TBR+9NH0WK6rTOWsaIcgP9I7DX9YHp0PFC+6jw0KaGiL57Yr
         CC2jerk6xuSaAbuvEZqVjZX5iPZKE9gQ9xpuA4+K252bU003d7ZnjRjaTCjpAWETkznU
         ERnk4lT60iv+4DEq+9ROnyUgAxzEWYTlHLD0+A70XSxHT0Ee+kSTs0Kvwdq+ALySdGNR
         5zMj1hO4u69uNeHUWiotrwsfGWNq3pJ6fA4tkWEHwJEbtqvvQLRrLWfL6EAhPiwXtVt3
         Kx0JkUthdxyICtiIjT2v+S2vmqdC0Vu81nhuHYImlm+L0qYaKpLqhQ3cO0XB1xfK7Hzv
         4uAQ==
X-Gm-Message-State: AB4q+uGUgSKo+jteB00r3tHFWGBXyxvL/ilTfEedkXkrzd/u4/sfWryV
	ysFRvl5KENIPYLE8eHqd2daCygaKcFvlaxjJhBMTBJD+HL7zksolF9dfIGhS/FhvWLI=
X-Gm-Gg: AZFdTZcg0NaGMwx9MkFtM8BtjNGOj2TWLrcvn4SJjBK+YUMCDYvWTmVwS+pY2h8QYBp
	3MBCx/EVjMMrMuEEUMJK/u7ey8ava+SK5GhXVzBSxunP39DMfRXPjdwK7R/ZBZHWV3EeE8lBo7a
	EgdjOtiC/dYkAoqSGaVZwUrKvWl25tW6CVUh3DGn6YFGlmmSbUMLnDsD28H72YoAUD6pRMZKxLw
	zTBQSeTxDNYF3rbttEzcL6fBWFoLX4OChbHoX8g02bkISH5gM5tUQ/68anB640ARUGU/SX1goi1
	3ipD/AprZAQgsk6xITt81oXRYeItzDB/mq4dy6844dwtKMQn9C660VM8MU+egVXNxEMCuy2SSeR
	IlLLlJp8lUY5qFtyCORzstLoHYBGpIGkIiaptATSjNWfWoluFy8apjhXJJxpJ+k7ifY1tzyJM0S
	SBFhhkIfv+0SefnvCl4yPoVDleTUvaIBdRbw9jIh/G6ZGi9Jui+im4W6x38YW9ABigS1lW4pXk3
	fjAzG0v+cssG464c7hd6uHGojGHk/LVizCxt9RsGqqrRXomj9/pJn7GncI+42QgJ7pIlritfYdK
	howv/kJ6BHXQFjobMeY=
X-Received: by 2002:a5d:5d0d:0:b0:4a7:7bec:e16d with SMTP id ffacd0b85a97d-4e559c4f574mr16461608f8f.20.1797344232988;
        Tue, 15 Dec 2026 06:17:12 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f29524asm4129826f8f.48.2026.12.15.06.17.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:17:12 -0800 (PST)
Message-ID: <8f7300b3-97cc-4ee3-82fd-f278253e9eaf@linaro.org>
Date: Tue, 15 Dec 2026 14:17:11 +0000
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
Subject: Re: [PATCH v3 33/36] perf test cs-etm: Test trace is ordered with
 context switch records
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-33-ded477841da5@linaro.org>
 <sashiko-outbox-268886@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <sashiko-outbox-268886@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 14/12/2026 15:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf test cs-etm: context_switch_thread.sh fails when HW lacks
>    timestamps
> --
> 
> commit 7adc88cc1a3b432b9d554c18a16e916fa1b1a522
> Author: James Clark <james.clark@linaro.org>
> 
> perf test cs-etm: Test trace is ordered with context switch records
> 
> This commit enables CoreSight timestamps in the context switch attribution
> test and verifies that decoded branch samples appear in timestamp order
> alongside context switch events.
> 
>> diff --git a/tools/perf/tests/shell/coresight/context_switch_thread.sh b/tools/perf/tests/shell/coresight/context_switch_thread.sh
>> index 2b9c44b86c591..59ea1ed1c315f 100755
>> --- a/tools/perf/tests/shell/coresight/context_switch_thread.sh
>> +++ b/tools/perf/tests/shell/coresight/context_switch_thread.sh
>> @@ -55,7 +55,7 @@ mkfifo "$cf" "$af"
>>   # Pin to one CPU so the two threads alternate running but record into the same
>>   # trace buffer. Start disabled and use the control FIFO to only record the
>>   # workload and not startup.
>> -perf record -o "$tmpdir/data" -e cs_etm/timestamp=0/u -C 0 -D -1 --control fifo:"$cf","$af" -- \
>> +perf record -o "$tmpdir/data" -e cs_etm//u -C 0 -D -1 --control fifo:"$cf","$af" -- \
>>   	taskset --cpu-list 0 perf test --record-ctl fifo:"$cf","$af" \
>>   	-w context_switch_loop > /dev/null 2>&1
> 
> [Severity: Low]
> Can enabling timestamps here cause context_switch_thread.sh to fail on
> CoreSight hardware that lacks timestamp or counter support?
>

Doesn't exist in practice.

> With -C 0 and no explicit timestamp option, cs_etm_recording_options()
> enables periodic timestamps.  On ETMv4/ETE hardware where TRCIDR0.TSSIZE
> is 0, cs_etm_validate_timestamp() rejects the event with -EINVAL, and
> when TRCIDR5.NUMCNTR is 0, etm4_config_timestamp_event() returns -EINVAL.
> 
> Since the script only checks for the cs_etm PMU, runs under bash -e, and
> redirects perf record output to /dev/null, perf record failing causes a
> silent exit 1 instead of skipping with exit 2 or falling back to
> timestamp=0 for the attribution checks.
> 


