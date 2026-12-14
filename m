Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233698;
	b=ERrqR6KGAozg3Vo3fOOae8os1xqT4Z9sN/k/Z2CDenFgR8Z0mxQHujLXshlwE9O4lyyV
	 h2BqslWOpcjNHvTBS1r1w+tGMxTfY1dvJe+YrmiStSumzu7f2Sol3zqsm0xEKveMCtcXN
	 Y/59HtJ5g8dPMuw7/YYZwG5f5qyaeHUeb4HtLDWsE34ItoIzNzkyZv1r/XLDUtFrMq5kZ
	 a6cCTYCMUeY0xP7PkANw9+1YjU3sksu9fbdfCvacm0v6Ik8DFltqe2wWdGf8gUYiw7jqx
	 T+u4EOSsS/+kfLHbOUmEv0b5IUwBtouFaF5lDs/FSJkpmskrpNKP/N6HMs89qnC13GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233698;
	h=DMARC-Filter:DKIM-Signature:References:Received:X-Original-From:
	 X-Lms-Return-Path:To:Cc:Content-Transfer-Encoding:Subject:
	 Content-Type:Mime-Version:Content-Language:User-Agent:In-Reply-To:
	 From:Date:Message-Id;
	bh=Vb8Tub2BTrVOfyF8Li4qLBn5REzIOSpsvSc7Bah0cdU=;
	b=t3s43ufCUPr2p0f83gFo8Ln126ybtZ8ASkWVAzkIDGZUXs+xJ2B04eY/6BUMCwNpshHN
	 pRlr8UyucQM3SjKvMweB9D5yfuvSTzIyXvKCaK596uqkIFeb8ecFv7NF4k6DTBHEqjK15
	 mNPicPt4Qqz/87EWc+dhr45J8AtVZnh7sL6J6VNkLZNUIyjhXXshp9VBI+jOj78ZnAhF1
	 7QDbrJgsSiG0rq+z023eAyJT5LUjBeWatIxrvMrKIZ4blG1FtJj2MMK3bMmDvt+mkVhQ2
	 ErZQ3pVhGQt+CqnaSeWkCgPUekmdAb2a51hMBVlzplc5DO2HLDTNHpiUj1gwftKOdfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=w5ZPZKyQ;
	arc=none smtp.remote-ip=209.127.231.29
Received: from va-2-29.ptr.blmpb.com (va-2-29.ptr.blmpb.com [209.127.231.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E9B606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 07:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E9B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=w5ZPZKyQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1797233686; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Vb8Tub2BTrVOfyF8Li4qLBn5REzIOSpsvSc7Bah0cdU=;
 b=w5ZPZKyQSIKeEjkcn6IiTcatYoDn+9L6DbVhBwmRdyzpYmDQRknj0uPhKuwRF380E+6Mmi
 idXLczvf1eGKERH1Z9XcQJxgAakk+5pxrVJHu/wkxgsfyDAONfm93GKBz3wrUWwYgPfi0E
 4mgDUcFRhylDYBxDdP9Ao85sEtklrtaRZzFNBtz6dn/75fdWZoOEv/lsZKDNbb8MNQ56J+
 lM2DEHA/iuO/7jRNASbb6wkCF+GgqkzH4LtDK3/B98JBQcQDNIKndrWIRVJGy0VVo61sbc
 Fnz+BpUkJaFInGCD3F+R1ca2fh/BWroKKMuJk90GgO4sYEmPtw4vGHqD0wMPjA==
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
Received: from [172.16.155.39] ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Mon, 14 Dec 2026 15:34:42 +0800
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
X-Lms-Return-Path: <lba+26b1f9c14+1a110d+vger.kernel.org+yang.yicong@picoheart.com>
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, <atish.patra@linux.dev>, 
	<anup@brainfault.org>, <will@kernel.org>, <mark.rutland@arm.com>, 
	<pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<alex@ghiti.fr>, <thecharlesjenkins@gmail.com>, 
	<linux-riscv@lists.infradead.org>, 
	<linux-arm-kernel@lists.infradead.org>, 
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
Cc: <yang.yicong@picoheart.com>
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Language: en-US
User-Agent: Mozilla Thunderbird
In-Reply-To: <20261210055041.60488-1-cuiyunhui@bytedance.com>
From: "Yicong Yang" <yang.yicong@picoheart.com>
Date: Mon, 14 Dec 2026 15:34:40 +0800
Message-Id: <bd7b1b20-b4e6-4ec8-971f-707ce374298c@picoheart.com>

On 2026/12/10 13:50, Yunhui Cui wrote:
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

Acked-by: Yicong Yang <yang.yicong@picoheart.com>

> ---
>  drivers/perf/riscv_pmu_sbi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -1587,6 +1587,7 @@
>  	.probe		= pmu_sbi_device_probe,
>  	.driver		= {
>  		.name	= RISCV_PMU_SBI_PDEV_NAME,
> +		.suppress_bind_attrs = true,
>  	},
>  };
>  
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
