Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713617;
	b=LnX2f+4cAEWXAkdVVY2ugpII6Gv4eBv5j5j60J6LzaQ+Ln5VMz+vNcUfn57UN+6F55uJ
	 TnrLzPR4Y9qVY9T2G8Si0E+JM+Pi3h9EUxWdMwi+tx21i+iJ2DcfFzZXQ0424qn1zGDkr
	 MUR6HHLIS9JEcG845W6tWAaMuNu2p54eqYnbGQA899vxVFyBuVB5l7RZsNOLPrdJWzYSs
	 yk/xS/khg4I6UQhFmpRVs5IHxDskIOG1t7GALABRs95dO4bjEUeq+B4zXAw4FdD1ndTjK
	 LHZsGk0owV7B6wzP79+DciNfLMP3/KygFm1RWJOECe0MWQB9MofPTmjYYMlUw8vPNjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713617;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=;
	b=JLgmfvPP3GIGFqncH+5shMLcFjNZ1vcDaODGpmrk3NH1kJWFjm0scIIe+VkAWN5lUBcX
	 y03XfPPYwnWLQltea0yH+OOsoIjqD+Ld6EXTcLJxjTpAPLKTKdg//WHF7I5Bh8bXzF9xz
	 X7+de8MNlHlizp2B7M+Lrd2QJ7wrGwKi4tyPd7NJfxvmhEOT1kNh384KPoYUwVLIWN48X
	 njpi69tBXxOTZSs18kWmwoB5Q5uPINDVMMBRzGQhwUxqzK/WxVEvu74etwh2cneKYyCRM
	 KxQ8Uplb9dUAMtcqGY1KaddAQflWkccBfvgjIwpOebAxLKrC6iOCZMlWTKXswnFZ6qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h2SGvWdL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9NPRyiD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED67A606A333
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 07:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED67A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h2SGvWdL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G9NPRyiD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86D15Y1299513
	for <linux-perf-users@vger.kernel.org>; Tue, 8 Dec 2026 07:06:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=; b=h2SGvWdLc2IgUzxQ
	Ziyv1yAf/RxUZjzxnWBch+cdIsUSmjl0hcZZB9RO2qSdwZBQsqSdRYV0erKen8I8
	hS+ao+Pt1ApPsZeej5DG7MiRuIp2NNLui8fWN73tMd40IM0MrTZXdVoUk5uzcT7k
	3PTtqa3D4/QoHtYV5nwA+vNrAXX6pxWIgGrva+6Vpien/eZaH+3jHfJCBcMoJpga
	orbsS8yuGcRctghcbHL+/Cq5SC41PyN5V8u0xSR6FTxxxbJUUi6+0ERBH9ZHHcg8
	cLR4j+Y8BvUiHbRnT7KOQfXTk2GfVCyVU5sl9b80wIbSXagl4kKfAaIvY9NsHsym
	3V4tRw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewck5w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-perf-users@vger.kernel.org>; Tue, 08 Dec 2026 07:06:55 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20fbb4420so7443435ad.1
        for <linux-perf-users@vger.kernel.org>; Mon, 07 Dec 2026 23:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796713614; x=1797318414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=;
        b=G9NPRyiDM4sMPdi5El0zs2+3TtrJCEdgP6/wxC27S6XUrubo2lIFpYVgNWwcyPnAvS
         Q+pwz7yecb7bN1SKBaeSyGfcfOLvTAOyTK6EmG5W5bR4tCjr3bMOQIfDJKDz4efXICBP
         6Ausgxt8D9CaGWlZSbgKCDfqPviZFnWnigW/tRSjqjrh/EkciRyEfcvWlr8My7dIYRJz
         DEz6b8mQRo7hSreJt6FIyt907Hu/xgIrXpu1y/H/x4mtn2AOdPSoYPwB97aXRBcwHX3n
         C12ThTyNJKIlASe3mr6GkblslyJv+kgZ7ZZiy1JpORnmqbBIrDpnO63Hb03Ljrp54Px6
         zOzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713614; x=1797318414;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3qS5kTKwoHziAu20WKSz6S75KbOtlrG0UuzdBUh2KIM=;
        b=DazVxZYd9zHInc5ak8rrRw73nV/o8FOmYpdPFaiegXGxjBus5h9L3brLm7ttIZpAnu
         Dv47CMzQeR8KXEYopQYJqyDEQsJHjfhgUx5+8ePUZeX5RQUiWyVYVIUrkmTIOoBHXztu
         oA1O4l3zImQD4ZwwFaLvC8AnNpQJTi0cU8ihAbvY5GD6da1ei2mC/3PAYRf8TsqBEWYK
         rOfe1PA1K5537paWD2ydM7r6zxBckw98G5j6YGYFtncAFKkpwRTV41fxU52xrhNtJ2Qg
         gSuw4nvOz1GpaCkcxtCteMbHwH58RCb4i/b3tlZ+pnmj6+5pnVV8enNg4Y+WejlFUswS
         4Vcg==
X-Forwarded-Encrypted: i=1; AL+hErG2ga2gR17qE4PVXK6+lkK87EpavcCJIx/K9+ukaHmrh/GC9KowOaA5EtTY/qufK2qA0XOEAab6qEpIBo4nutnh@vger.kernel.org
X-Gm-Message-State: AB4q+uGsJ8uQgTbBHKiBPsmL4tsDY4LV6jMP5RBbLo2SLAm7d51HhtSv
	YrvraJFCa0BuKdMH3l6BZTtyTHDNDTq4QP5H+eaIe2nQ8A125B0rWnMT4ybb3cN+9pJmrRLPH89
	hvPXlC/zpc+1G9ro962C4J94XIuSlbnFrnTJ/wvbu+gs+GwYi3skptYuLRxjgO/vNqWyWfCV2
X-Gm-Gg: AZFdTZe7OWoOlNNQ2FDWTWIBMzqVV6rBGbPd5GKnc4Bgiqab0xuPuR3XNxRqjg1Q+vN
	UwJE8v+GIFVAc0MT6Nu7M1DM6qHF0QVSUKWavNA2z91q4ppNn+TWEqAZ7ZiE4IibfnxxgyT9v6r
	0nsBx1vIXDsXCiDcXVC0T9BQt7NBXyfqbupQ7+uj+PTa4F3IgYrv36gNSCe4L8lPUeQ9yZe4tJt
	706IjW3ZQUY6xPWbZ87G2LLPcqA2WG8LitsgQu1JoEOLZdacn7YHlj+ryUOY2JJguOUWVvM8+4u
	/jpWSnTkWTCtMDeBYSa1EFp1ZhS3oUhuDW7noBhwa25uBxAeTs7E4xLUemoHSQxkVhjfCTqKShj
	rZv26SWTgccncCn/mlCSfVy65B25Y+Q1yxIa2oCaSIGwzuIlHsHx1YGDGCItK2Fm3HCqbL9u+I3
	1/jzw32z9ggBC9qvqQDE+VMoAxDhwiJbRwUQfY4P2aJ/p5yt/KBk3e1YJprA==
X-Received: by 2002:a17:902:db0e:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f3fe162cc5mr13710715ad.14.1796713614462;
        Mon, 07 Dec 2026 23:06:54 -0800 (PST)
X-Received: by 2002:a17:902:db0e:b0:2e9:95b9:4bcb with SMTP id d9443c01a7336-2f3fe162cc5mr13710455ad.14.1796713613902;
        Mon, 07 Dec 2026 23:06:53 -0800 (PST)
Received: from [10.149.105.41] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da99sm62170015ad.11.2026.12.07.23.06.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:06:53 -0800 (PST)
Message-ID: <060a4cb4-c766-4f79-80de-01135185f80d@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:36:48 +0530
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
Subject: Re: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in
 brbinf_get_cycles()
To: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, ashok.raj@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com, stable@vger.kernel.org
References: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
Content-Language: en-US
From: Sawan H N <sawan.n@oss.qualcomm.com>
In-Reply-To: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX7YBxQKP+/as2
 Dzwi5+3kV0qwIrtEsgUh9m22JmpxFJ0z9Lh3eKJrMoRS2rfUT3UOf0OgnvP9kQCq6fOXjaHBLs+
 BbuSRB/gO2LGIbwdi+Br639gHGkgpB4LHwUKstuXVnqwcd/XDI6YACtBnzPGWf0RrZJqflpuYVJ
 NWEVh6A+ijXX5dp5xMnwtNm09OhUItKfAjRxNtUe8yZiJLvHc9wAk1mDrI8JgT20oOxZZwupbTP
 UMHQzhafYDxQ6lbcQbwYLL6+ckmyfa3o+GS2Xeb5DbXG/zAmdTrTeM61PZ5UpLHvWYVfjYH5mLn
 dxLYX7yLNNV8JRpOPsYcReU34nHfCGisx3Unyz5MndvtXvQQ2jyFYyzMp1f+jCcGrw5c1ipPnbH
 oNoCsQF9i4k4PsI8HXP4TxMuXnywLoKJr6pjSmnQCeyyWP+dvXK4hjcTw7zm5zcWnLEzKzwslU+
 NtLq7v15g9PulT6fBLg==
X-Proofpoint-ORIG-GUID: sXhd1DQF0A8zjFtr3IhZAkzLnUke9Tew
X-Proofpoint-GUID: sXhd1DQF0A8zjFtr3IhZAkzLnUke9Tew
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b17ac8f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=v8M19bUfHcMb3K1ErM4A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXx9B95JwRLciZ
 zJxMf/SKy147rYmvV/fJCp/GHkjfAmcW2C52ipeXAfEvUniEZ6tn2IeSBKSyivvFaECvJaFZLu9
 iuGZJmRF7YQ+4+YQ+rfeAYaRmxLqKlY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080025

Hi Will , Mark

On 30-11-2026 01:32, Sawan H N wrote:
> brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
> CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
> more is undefined: UBSAN reports it during "perf record -j any", and
> in practice the shift count wraps, so exp == 33 yields a tiny cycle
> count instead of a saturated one.
>
>      UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
>      shift exponent 62 is too large for 32-bit type 'unsigned int'
>
> Since (mant | 0x100) is 9 bits, the result exceeds U16_MAX once
> exp >= 9. Return U16_MAX for that case before shifting, which bounds
> the shift to 7 on the remaining path. The min() clamp is then
> redundant and is dropped. Decoding for exp < 9 is unchanged.
>
> Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
> Cc: stable@vger.kernel.org # 6.17+
> Signed-off-by: Sawan H N <sawan.n@oss.qualcomm.com>
> Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com>
> ---
>   drivers/perf/arm_brbe.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
> index 073d14584741..ee096d8eb2e5 100644
> --- a/drivers/perf/arm_brbe.c
> +++ b/drivers/perf/arm_brbe.c
> @@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
>   	if (!exp)
>   		return mant;
>   
> +	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
> +	if (exp >= 9)
> +		return U16_MAX;
> +
>   	cycles = (mant | 0x100) << (exp - 1);
>   
> -	return min(cycles, U16_MAX);
> +	return cycles;
>   }
>   
>   static int brbinf_get_type(u64 brbinf)

Any comments on this patch ?

This patch is reviewed by sashiko [1]

[1] [PATCH] perf/arm_brbe: fix shift-out-of-bounds in 
brbinf_get_cycles() - Sawan H N 
<https://lore.kernel.org/linux-perf-users/20261129200217.3193798-1-sawan.n@oss.qualcomm.com/>

Thanks,

Sawan H N

