Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892058;
	b=uuSektDODL5s3GbLJ4Ycaj9FLCRO8NEEX+O9i8Z2E/nys1oPNjpND8EKB5noI2KW7uGJ
	 /UGoh578jYOxsLi9Q5Ur83aLUxEOaWlJ2AZz012xpWTx8E3wRT1EXhf5nkl0LmLqnt8R2
	 xlnMmZmdoyEMw46kCBQEcoHdub+9wPzKWor51EA+FxUa+waN9bIGu/HG+eDgihM9piDGk
	 4QJArtYMBzJTr7k6v8kfrtMcVE2QMVNHEoUl9vw5n3lv8cy9KBZ5Lxt1Obt5ubClkl84V
	 4VfmaLr9d7omr6neb/azTDdnX45gn4ehHgI+ikudXLLPvztTpTA7CRJd175L4Omey0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892058;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WA562HXqtL7fYeunk9y+TYTY0E0COmyVyFmEp0NFKOk=;
	b=uO2zLU7NlBk+z7sfBsh/Zwbm/ipqdeQ+n5aVWobFkcvyFQFCs4yo2FcNB59jeM7Km56R
	 VBA24ZmDVS2cF16schUOJ5V9M4mXJkCbTVsdNdfQFO7nuDYUlkvILYKEaqEi1qZr581F5
	 8u5gCHOXr3Jt0kCmAbJOy20yM0fJuZDMZ3reswgv29aCxlZc1DQg4QrR8Ar5DlQqRpezu
	 JDV0WhQ4IGachVQAGaccEp3R00/knxogKorouhZjxfcCQPV3OZOPd7GYpSk63fTxTN7BU
	 TPg4mBoBMBAVcftbsNhHELcIMKwrQ6BSMyydvA7HgEvvBLqh1un/SWnodgc4i5/wLtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kji4hVgt;
	arc=none smtp.remote-ip=91.218.175.96
Received: from mta0.migadu.com (out-96.mta0.migadu.com [91.218.175.96])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC42D606A325
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC42D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kji4hVgt
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AeLPRw0hrsxWkK9ZI43udLCcaQyBxyWeoVkBNTSjFZ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796892055; v=1; x=1797496855;
 b=Kji4hVgtlNdE0FvcP0P92bmEyYqnLqic1IiCBXuPsMJYBxEjySwcQqlv7JEf6lwwBIAr6urS
 5/2OQAkcxT4Vh++HYBGaW4zjDlIncd2Itbvo5Ccigbnglp7kcKaqREaHio54cIefPGW4AUR0asj
 zrp5J18g6fyXdPRQe67bgM0c=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9f778e30476a7733;
	Thu, 10 Dec 2026 08:40:55 +0000
X-Mizu-Trace-ID: 9f778e30476a7733
X-Migadu-Flow: FLOW_OUT
Message-ID: <a0f387ca-60a6-4c96-bdb3-7ce8fe368565@linux.dev>
Date: Thu, 10 Dec 2026 00:40:46 -0800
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
Subject: Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver
 unbind/rebind
To: Yunhui Cui <cuiyunhui@bytedance.com>, anup@brainfault.org,
 will@kernel.org, mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com,
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <20261210055041.60488-1-cuiyunhui@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/9/26 9:50 PM, Yunhui Cui wrote:
> After unbinding the riscv-pmu-sbi driver and attempting to bind it again
> through sysfs, a subsequent perf_event_open() dereferences NULL in
> pmu_sbi_ctr_get_width().
>
> The built-in driver initializes a single PMU at boot and has no remove
> callback. Unbinding therefore leaves the original PMU registered.
> Rebinding fails with -EEXIST, and the probe failure path frees and clears
> the global pmu_ctr_list still used by the original PMU.
>
> CPU PMU drivers generally do not need manual binding or unbinding. Set
> suppress_bind_attrs to disable these sysfs interfaces.
>
> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> ---
>   drivers/perf/riscv_pmu_sbi.c | 1 +
>   1 file changed, 1 insertion(+)
>
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -1587,6 +1587,7 @@
>   	.probe		= pmu_sbi_device_probe,
>   	.driver		= {
>   		.name	= RISCV_PMU_SBI_PDEV_NAME,
> +		.suppress_bind_attrs = true,
>   	},
>   };
>   

Reviewed-by: Atish Patra <atish.patra@linux.dev>
