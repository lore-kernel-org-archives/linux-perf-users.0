Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426383;
	b=lC06GmB698dV4h74Aievt1CcPixSMU59ObTr2pKUk2q1S1H3VkwSRoZU6+zVcWX4vK8W
	 Nnb1+sEPAxYaKbEdwptkDjue7mZBdJKV5YPlry6u/aJnnGdSqKq9mYNWDaT9CinQTt9Ow
	 6+M9uUZYZ8X6S6uvPiYHkDDlGD2NhN/M3TRZALTmkGaGnTRkOFvrG3X66glLa4bDKXJp9
	 RgVH3ap9FEMY1eu65yhgDCf8BtPPi24oFauj6QLQSK7ru30VZfceLIP/uV/UH0g9nVFRr
	 UnE4k9S/U7CPiBpN9aXRXl7fNVZ05n7Mz+ivh0ns4al4h7BoDpfzBQMvcjVP/iqLMxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426383;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WCwulDLcybD8TGDz6TlEDBKCCkFrGLFW7UMBqGSMhAs=;
	b=xEGdHLmaqbZ+Xsoc6HS0fKR52WRTWs93x6bzJU6JqABnv25lkquybCYu41eN9LZ6t1T+
	 Z31ZvvFcjwsc1A3PdZut3xOJ5RLs4R+Upeqhq+Sf/MHcwxgoIN5dNtHPZH894R63NV4JT
	 mX5KHUB1hoohGj2rgT9O+blAqMN7IHpsJROU7tx0oY7wXz4TMg3sd/29sICg+fcep1Ldf
	 JdmNC5d07aS9h1yrPIaBJ6iOz13HsfoFLee1YEH9V9mEztBjTyz1FyZlUqIlJDZaK5quJ
	 YhD9ffvAovmT7o7eBQuv0y76gFZGa6aowNKiP0P0cdk9YJfc0nPejeSmi7RZMzXT1Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMLqzvL3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD45C606A31D;
	Wed, 16 Dec 2026 13:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMLqzvL3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6CEF1F00936;
	Wed, 16 Dec 2026 13:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426383;
	bh=WCwulDLcybD8TGDz6TlEDBKCCkFrGLFW7UMBqGSMhAs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mMLqzvL3aiHXvtpdglyphALv5Nm6+FkAI9ekwRW9aqOMVx+f82VGPOmpvFGn0o9Dd
	 p4kPaBvL34l72TDwMIqAyZtmtz7vGFAymr0IsJQ+8Mx7aDh/czJCJWAe/3x4n6EqFn
	 hCCe2Hxy8/CnaIdYFDVEg7S47096FU4XpOfv9jRtRwhRgSPyO/yGhSu8YJaYNffJZA
	 5xM8na6pcZfUiQ/1UF88drldYagg3ZDleMIX2P70T5aMAa7U3hiJ4gQX5BJ/wZWCQE
	 +8aMSCUidCrYJSELfPLPLgM7HmczRj6WHaFV7xUHgTr6yobvqyis8en4EgDORpnqiR
	 16W9sfHetYn/A==
Date: Wed, 16 Dec 2026 13:06:16 +0000
From: Will Deacon <will@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: bwicaksono@nvidia.com, mark.rutland@arm.com,
	ilkka@os.amperecomputing.com, jonathan.cameron@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-tegra@vger.kernel.org
Subject: Re: [PATCH] perf: nvidia: Fix C2C OUT_STATUS register offset
Message-ID: <ayKMyEXokCsWObqI@willie-the-truck>
References: <MW4PR12MB67772B1F1F463C4FD5EA83EAA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
 <20261215022658.3011165-1-jiangtianfeng@linux.alibaba.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215022658.3011165-1-jiangtianfeng@linux.alibaba.com>

On Tue, Dec 15, 2026 at 10:26:58AM +0800, Jiangtian Feng wrote:
> C2C_IN_WR_REQ_CNTR is a 64-bit counter whose low and high halves are at
> 0x88c and 0x890. The current OUT_STATUS offset aliases the counter high
> half, so status reads return counter data instead of the output status.
> 
> Set C2C_OUT_STATUS to its actual 0x894 offset. Leave the IN_WR_REQ
> counter layout and 64-bit hi-lo-hi reads unchanged.
> 
> Qoder, an AI coding assistant, identified the register overlap and helped
> prepare and validate the fix. Besar Wicaksono confirmed the register layout
> and the original offset mistake.
> 
> Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")
> 
> Link: https://lore.kernel.org/MW4PR12MB67772B1F1F463C4FD5EA83EAA0502@MW4PR12MB6777.namprd12.prod.outlook.com/
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/perf/nvidia_t410_c2c_pmu.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/perf/nvidia_t410_c2c_pmu.c b/drivers/perf/nvidia_t410_c2c_pmu.c
> index 1fc2adeb7195..8130dac67154 100644
> --- a/drivers/perf/nvidia_t410_c2c_pmu.c
> +++ b/drivers/perf/nvidia_t410_c2c_pmu.c
> @@ -48,7 +48,7 @@
>  #define C2C_IN_RD_REQ_CNTR          0x87c
>  #define C2C_IN_WR_CUM_OUTS_CNTR     0x884
>  #define C2C_IN_WR_REQ_CNTR          0x88c
> -#define C2C_OUT_STATUS              0x890
> +#define C2C_OUT_STATUS              0x894
>  #define C2C_OUT_RD_CUM_OUTS_CNTR    0x898
>  #define C2C_OUT_RD_REQ_CNTR         0x8a0
>  #define C2C_OUT_WR_CUM_OUTS_CNTR    0x8a8

b4 can't deal with this being in reply to the series, so I'll apply it
manually.

Thanks.

Will
