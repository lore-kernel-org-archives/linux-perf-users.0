Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896835;
	b=wsj4WoT/Ke/uMivmxv5KBMt/fKbMwfDxZrqbmyQbgdgzg77DruQdrZVwr3cV2fxDNzXf
	 B7+U3qjUSzh/lbPNxRzPWEbu6x2uiPsqRcZKDk+ROmw70FRSgoNybY2PhPQXsE/hkeuzT
	 tMeI+hcJAnGx4ewWfiNi0cA0THX07uYPHbPRN6Fdu+/CeC4+c5IdhcvhBOVx9A/Gj9UX6
	 hw3O0TAspKbM57UrrgOg4+wqfZtvIdB9wNqGgUDmYIKemlGP740gMMUTxUpJSRS3thBNq
	 KKIfXezME9jHNneOnlE4qePYOs5bULq/NGSJHX5i1OQqF5iJGSrfvBEQSbtmrxIXpgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xDFWLWSAhPzlL4kheCXCpxG1iEltQx3cwsC+RCRXK8A=;
	b=icQkD1INlA9Qgtwuf5SRwCMvW7hvfW0QjkZkrrb4m8E12ljTi+KMayG/00MOG6Pvc9L+
	 hGTcB6aHPfFSyFiqMjpjIs4ojHRUNZz25UdZkN8oOs/gqqjexfTN5NYXUn72n1+hcG1Uc
	 XErb0Kbm0lb8HB8H1ylpvkhq9cx45hQMRjlt92wh4PZzA7iDoTsf9rpPM9Znz5/QQg0Ke
	 k9gcQMs/yR9T3Vvqo/hGof8+hEGvTtC6p2nUBEPPnONpEvPvNS/DniiBbf9KSTcNNM+R5
	 nPSk2SPRjx6mUyXKMgQiybTKQwqj/lgxbyKihuIvlXUBEAlXrPiotsO0ISmjtCBNBwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CQ6lg+nO;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB843606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 10:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB843606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CQ6lg+nO
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55abbe80d3so129266166b.3
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 02:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796896833; x=1797501633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDFWLWSAhPzlL4kheCXCpxG1iEltQx3cwsC+RCRXK8A=;
        b=CQ6lg+nO9t1eW6eIVqQSK2aipJxi36e0HK3r0+d1UtfQFk1TEVjeDlWjdsT/BSGs2H
         kLWXjg5LRuka60G4J/0zVtCDa/Q641POLx8tYpuF86qudiXSNxHn/3DLlVz8q1KvmDxk
         PJ5vb3NmmmiXVOYFT1JysonoxDsuq5fisR3Ysg5eg4MvpvGpdx7gxFvMluQuQ9ncejnO
         cZZUGzEjUjYmG2oMwSB+RSwTzV1ZdsminE07iCRAJb12+fBoqBNRy7wF07C7TkYCFlbf
         XxilaOhQ3VEkQTzAoI6xAyPqSjDmPT9ppNmxZTrmklbgll94tMv6x7C/lmWEhEsbKlsH
         zyog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896833; x=1797501633;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDFWLWSAhPzlL4kheCXCpxG1iEltQx3cwsC+RCRXK8A=;
        b=nROVsa2BFRWEdQjikBtITo2Am8oE2PD3epKtL2sSWAvaLiVTIEXsez67lJhhzYMh0X
         foCPwTolOVXO8BTOO7Q69uc9S1yZUsZKa4lFotMJx4XeXUT3eDrc/AYqWL8/tR0SQNgk
         iYF0uNtiGf4yQnRF2fKsVgk91ABMQcKnDcs/0JIPyJJrHLeCDoxcMnafYyq03elmQo2L
         AAvJl28T9Ww4vZ+7Mj+RJg7CENsMECTlSvyCxCxuxzqPWdnynkBVrictNO8BgKhXnC2E
         lTQuRk8EVn6zZUmb92nFl26bLqX8zKTzVJYmrZ1ciccn1aoGWZAhEnuLUJC6c2Xndthb
         IDlQ==
X-Forwarded-Encrypted: i=1; AL+hErEg+F3mN79dDCQ/5XJDSaJwhzXAEhsLes7YU+4ZSPYWLkYSRGtBK8cFnyORqUujRV8kNAYjUSrMTUJGuAFVoRu2@vger.kernel.org
X-Gm-Message-State: AB4q+uHDWt3sQeZYzk9Cv6+qJBgn7bmaOTVMhWH9Rvy11M/D9sWZHAgT
	IQT9sOhv2Uno8UQOfxfDhyylqYqtPjCkCOryKynhE2MA0nGBnl4t8us1KzxDhyAXYwI=
X-Gm-Gg: AZFdTZcg5fY6iqstjQHS/LtvJvafRMlAUNW4dy4ouZhFFSaVgPeRn8N9M/PnV4kL9Lj
	n1ltaV+h7YFqmFVj2KUwfyoXHGld41hJ/AjJIP0maIDcR6hPSS4KjqX/s4il2UrH6ZRiQRhuCwQ
	SOGsaGmxuibgWP0G5/3dp8hMm8NoKQ6mkBoAM6pxJgwq3d6stHZsXXFalcCZM2EQXiWmE4VfGD5
	0FOA3ZoS5FV+H9kUDf+r071l0p78gTtwaAYkslvL6XpxvITVRRifj7Ds4MPq2tJH2aE7Q8lIbvG
	/kBMAPjWJIPW31BodeUBOhHcS2EzE/pG2PCEegLo+JYAmQ5guvGm/RY/UlZtIEyZZcqxvwko4zr
	JEPGfE875Kiib1yauK52Cp/q2rOPnhnrkVBsSp3CveL+X/6hniegIYUEedGycZAK4VGW2f7HBT9
	nXH8khWWgKg9yNJgmtQCkzeyEZEif8JknDBgmLPc7LIcpYQpVG07SM0IGrohzC+4mS/rddcpNLx
	FkQcKC80yTL0v0icZjKfK126eJcuLYOsoORTdg5A/7ewf3x1h04DRByp0d5IjCIl/5KkQ3uowsz
	ldAk3DyZEXIq7lm0BFuwAGnlEAWY8xjRIX5iObHaw/0qEJNQenWYQzY=
X-Received: by 2002:a17:907:3da3:b0:c55:901b:3c00 with SMTP id a640c23a62f3a-c55965e158cmr426586366b.36.1796896833036;
        Thu, 10 Dec 2026 02:00:33 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798321bsm173614866b.2.2026.12.10.02.00.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:00:32 -0800 (PST)
Message-ID: <82f4ebb0-5d75-499d-b251-219a6f04e980@linaro.org>
Date: Thu, 10 Dec 2026 10:00:30 +0000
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
Subject: Re: [PATCH] perf vendor events arm64: Fix Tegra410 load average
 latency
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, tshah@linux.ibm.com,
 Besar Wicaksono <bwicaksono@nvidia.com>
Cc: acme@kernel.org, namhyung@kernel.org, will@kernel.org,
 john.garry@linux.dev, mike.leach@arm.com, leo.yan@linux.dev,
 peterz@infradead.org, mingo@redhat.com, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, sauravsc@amazon.com,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <86ae7229-cf9f-4aa3-baca-4bf7b1f48be4@linux.ibm.com>
 <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10/12/2026 09:39, Jiangtian Feng wrote:
> On Thu, 10 Dec 2026 13:31:01 +0530, Tanushree Shah wrote:
>> The change looks correct to me. MEM_ACCESS_RD_PERCYC counts only
>> outstanding loads, while MEM_ACCESS also includes stores, so
>> MEM_ACCESS_RD is the matching denominator.
>>
>> It would be nice if you could share the load_average_latency results
>> before and after the fix, if you have them. They would be a helpful
>> addition to the commit message.
> 
> Thanks for the review. I ran a before/after comparison on real Vera A1Z
> hardware (NVIDIA MGX VERA CX, dual-socket, 352 logical CPUs), using a small
> load generator that produces pure-load and pure-store memory traffic.
> 
> Measurement conditions:
>    Kernel: 6.6.102-cbp.git.7dad66dcf.an23.aarch64
>    perf:   6.6.102-cbp.git.7dad66dcf (with the Tegra410 vendor events)
>    Events: mem_access_rd, mem_access_wr, mem_access_rd_percyc
>    Load:   64 MiB buffer, load-only or store-only loops
>    Runs:   10s and 60s; both durations agree, so this is not sampling noise
> 
> Average load latency in CPU cycles, computed with both formulas:
> 
>    Workload    old (RD_PERCYC/(RD+WR))   fixed (RD_PERCYC/RD)
>    pure load   2.7204 / 2.6743           2.7412 / 2.6923   (10s / 60s)
>    pure store  2.5791 / 2.5482           2.7600 / 2.7246
> 
> The old formula under-reports load latency by about 6.5% on store-dominated
> traffic, while the two are essentially identical on read-only traffic. This
> matches the intent of the change, so the fix is doing what it claims on Vera.
> 
> If it helps, feel free to include this comparison in the commit message.
> 
> Tested-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Reviewed-by: James Clark <james.clark@linaro.org>

