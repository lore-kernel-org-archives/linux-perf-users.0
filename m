Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892287;
	b=rX1+oILKJRV7j8eZ/d2fckCv1ifyu3Aw7AEirIwHofAfIX1eGGDpNla5Ri3nVbpzpyP6
	 6mrsfAhKldN1Zr7TrUxAaIBJvCfumYGi14D6QivpBFhJSmyIWoa2CjUPDMeqiEQ1KheML
	 cncM7CVj2SLSy+loIwpxNA/M71RyVR9X9eSaquKYmnUIKWdPb1LcsPtnxsEwFsS3Kqld9
	 YY2wuPtI2LzH8x+KjJ+BfuI9/VvFlELY/sKNvwL7MFiuNjxUJy47BdtaIKqnIZT4T9VRf
	 ZK043EWt1K+wZDE0krx7/OfvpdvU1MnlEvGjpybCaza/5fiKbFKOd33rlRApr6rHK7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892287;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:Content-Type:User-Agent:
	 Content-Language:To:Cc:References:X-Lms-Return-Path:In-Reply-To:
	 X-Original-From:Mime-Version:Received:Subject:Date:
	 Content-Transfer-Encoding;
	bh=e4r93+gFuBqb+sNuAKm2WV535bE3EMmS8lHHGvv2btA=;
	b=3s311cPkHwxzHUVslP6X6gkuSnf9wATTdl3HzxyKYlH7lZi9Z6Iz12oGL7NeF7tztEhU
	 3TsaAKKGJ9UphD8aCZii6ajLWxYyPw48QJPzMLJQpdPEGupkZalkHmSQLLpshL31dcmJN
	 hESMemj1zDzAYYEBv4DD7U9JlYfGgnJDb9FZVA0FcKN9JMVEQgBEvpgOdFESlVCS0u/V0
	 qnjpnjn2PwlIqsFjmJ/55Ip6OW5OmVzMb1HcKCZ2hm+KHcI3hufc5aDBYuHBdttZJVp/f
	 ul5/wgLVnWy2Q/WpoayI/zcOz3dEpmg+4X1+bNKkTJGLsJmdNwhI10nD/p4CPYQdoYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=GxD+luCA;
	arc=none smtp.remote-ip=209.127.231.48
Received: from va-2-48.ptr.blmpb.com (va-2-48.ptr.blmpb.com [209.127.231.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336E3606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 08:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=GxD+luCA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796892275; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=e4r93+gFuBqb+sNuAKm2WV535bE3EMmS8lHHGvv2btA=;
 b=GxD+luCA04LAadPBmUkrf0eUiQbeehGfTQisHO8mD8kdsEUmihxjyV27U9p7DBt8QOB8LI
 xpiUgIEQXVk6XJyAuatMiKOPPWuI0mcFIqLtUrvHK/HKZz6rmis3+Ac9dATb0Ac/JDY078
 vZAkV0IRERDFubTLW1nZHCHQYGvBnUQSvGk5VaFw9n6qkyHoxF7iPf6vV2WFHuMRJT6bFR
 OqJ196nvHUDG1nNFo93NCOAjOKoSJCxJvXftyb+27PIENjTzJgd7aAfERp8Dr+EBVadrEo
 N/XoCpK42NhBfoFhz0oCfYE94zgYu/g9DLfeDpIKvoS3y1CGIlo7eBIYUZ/w8w==
From: "Yicong Yang" <yang.yicong@picoheart.com>
Message-Id: <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com>
Content-Type: text/plain; charset=UTF-8
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "Yunhui Cui" <cuiyunhui@bytedance.com>
Cc: <atish.patra@linux.dev>, <anup@brainfault.org>, <will@kernel.org>, 
	<mark.rutland@arm.com>, <pjw@kernel.org>, <palmer@dabbelt.com>, 
	<aou@eecs.berkeley.edu>, <alex@ghiti.fr>, <thecharlesjenkins@gmail.com>, 
	<linux-riscv@lists.infradead.org>, 
	<linux-arm-kernel@lists.infradead.org>, 
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>, <yang.yicong@picoheart.com>
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
X-Lms-Return-Path: <lba+26b1a6671+51d829+vger.kernel.org+yang.yicong@picoheart.com>
In-Reply-To: <20261210055041.60488-1-cuiyunhui@bytedance.com>
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Received: from [172.16.155.39] ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Thu, 10 Dec 2026 16:44:32 +0800
Subject: Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Date: Thu, 10 Dec 2026 16:44:28 +0800
Content-Transfer-Encoding: 7bit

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

reason for not fixing the legacy driver as well? the
issue also exists there.

thanks.
