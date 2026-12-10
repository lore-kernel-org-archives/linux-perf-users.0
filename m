Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876152;
	b=hiS+iGiCK56tAkISUDnNsJXXB6zLsX2QprPG2khZd101b0zQxgkM1f41BCY7B/xV+tw9
	 fCsdZzmtDf12BW+skDvBkpAKTDb5Ag67EhW6TYKiGC3n8AIitUKReFRM1i/wyxqh8SQC5
	 nnbmGrBoaIQJjaRVor1XslHfmuL2ppAUTULdEIoTECSqb4k15xA9Kek4F0oaJyzPxE0BZ
	 BCJrlsHpwVHU5GuOQo4qPZanFRU9ihgtIHVmAvkALZ7dsc6HOpnTxic+WU9hMmIBLNTxu
	 gd7lyyXF/XP7srAxYVJL6k5u4oN3BC4zB2PuPbgKTaXH37kQRPs3KFVRYWoCkEytYzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=;
	b=Cmws1ZWKEQAb1wyPQOgVv3nBZe1M00OLzDmWg48g8kK41OusM6UM5eoNSTOyHCkpkvWx
	 FTxPSrhDRM+hh/DDN2vwnIMaedXKYbSbmIjgMtaTl+3INBi2zkVmOAz6e3KOYaN+M/dvB
	 K/RZU94xPTzPYDpuRMLz76+W4r5hDSujCc4bo5ERUyrzp3rp+kPjpTieevUk5S3sIovqq
	 LlvpaC28RwdRn1u2O6uQkXs1Qtv5ygxHGMyM0ZtAo9sgHlmtwYzDjOUAX7iShAbsJrnUe
	 R42gPpB7phKNERfQwztjr+3gHX1HeUzIeTgLqWmIHkSxD3BNuaLh5oAi2hKXDz9aDaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLIMqnTd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVt1du4O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D662606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 04:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D662606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLIMqnTd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HVt1du4O
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9N1l4F2749070
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 04:15:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=; b=YLIMqnTdQL6P6Xhg
	Ik4qmXAh/+1O68EleSpwhLFl3jkQ5T7ExXK5uQxuVcREFbA1e2HgHFJhtcQ1A28/
	BDXDdMFGp/x6Y20NPn0d3iDsVlnqgVvufb27SOE8b+1HFUquMJ0Fb/sDN+tPpaIB
	JFy57YHa7X7+xp0X2YYj5yYNoMdAy2FZTkVQxfdckK5h2LZvX39Zujgm9JFzuxcQ
	bLA/XP3bq5x/mAH+giR2lQMxWB/8oHV89qKmvPpYKAtdcDJdhVFFX60MbcGgiiHU
	0ZIqAp/HPKFCLFiyRlQ8bCTDXw6ii2gEgmE6BWgCQCd6swx94qCfC56EpzdMx+on
	uWvxiA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3baeqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 04:15:51 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0e9e61bc9so238833b3a.1
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 20:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796876150; x=1797480950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=;
        b=HVt1du4OvfjzVt2etkY+N6NGx7R+7AXNadUmgi2oVxavBoSYFk4CxlQ87esVRP9eNP
         a03CAwfBu5mVOtx+DlwdACJqaV0XnE4ngxACxYBH4kGSdQWTlFDpcGUiROxc6h2wiJy4
         L+KOljiiax0VkfJQDzGeY9bPT+BYaIFZ8730b9fuyIch79rjK9Z84uMzeDEb23R9TLJa
         yES6xjxjmS8I7WV5QNbsNz8Q12Rg86PSNpSkStzAcV6hsjXROx2u0HpKO7sThuFKT+g7
         6ApKFVRJ1eZJt1X9ccIyPg7wkpRSSSGW41BG/3blEHduWfO756/VLS2siDeKwhOL8O5G
         V5ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876150; x=1797480950;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKSag86BKBIn5el5MMYzDVhRhQ8kYzfWqWUtN3GI2G0=;
        b=GLLgxce1IUvLzB65Z+Hfcq/YBJ6qlnDow8MlcXKLC7muTp9QEZeW0in3uTqdmPWufL
         E+6TmZKdLOjuDsEJ4IXElaj/bPfZnCUbcZfK4MjZ0QnioOJNp9fVL2vw7Mm9UNaP3W4o
         IkAbXjs7iOgdf0ny2LlX9ljVv4wkY7r4/9uX4zhsfxDg3/WguHiaz393iuvswNepaznl
         VxdOtRbdi3wyZtoxJtZ6ORC62NguVac3zGnXo9yieWugH5NryoWYfCcrh9EPrOh92QoF
         83Ihg2rOcOi13kI2TVfBUntWVSLyqogzWHGnZ8SxTGkoRp6xHFS+ql45fyZh01jFb2iw
         BEbQ==
X-Forwarded-Encrypted: i=1; AL+hErGnxiF7/QGIOo2GT21nGgtwsHvRdEr3vdnG5tTcQsvK9Vl5qeZEiY5jDJVc6supzjjnYfv/BwIkTrwPvRcxxVIW@vger.kernel.org
X-Gm-Message-State: AB4q+uHwrAwQ0XW0wkMTJgohnJYcTDMnsIgckKJRJNXK60iaY9bnc6JJ
	fqDTLCq20hyiMRSY1FZ7q0SQcJ2/G1cTXiKkCgAUvBELVNmbs0YNJWvUdw+xvaVaOftryMYkPv8
	QtQd84UW+GxSLQDji6QOsBm/ehziatFebZTW4tjIo/cnE14AzMDUQ37yScNV7amH2RQ6DHI7m
X-Gm-Gg: AZFdTZdJeElqGACQBb/oegssp+cqknEWg9jHg/ffz3f+cGw8bs9II7KPFDRvT+Kg20D
	UKRHh+1iFm5AAS/pViUqRLLIrXpD+lqO4S0IH8qNopYUlRDTe8R3CDFhekv0gXdJmsIne32qDX9
	9n9AyHxUPOdMb6qPH0VJ58rsbW2575ile7jXPL0SkHzDOXTdMzJE7V0ePiDfXzxjhE4vkISxqxG
	Wlzncu01qaMBeXBCdJTJTO8JnbcOagjsox7alXvk1wJFz0h11sSqISFhTliccqyJUfKIorALlT0
	tb0ELKolPuLbRXlPFhBzLPCSHhFlW27nEAK50j+B1OXxZyk1z3zWceEYt+dEFew2UCaR4lfMrME
	mGnysngSiOn3HX8EL0YJJaPcJHhQFK31PVKHVxtg7iOWDLn2ZCPPgTXVBdQbGhfMccdWhYkh0dA
	Qi03UPPrPp0Du5OFnnaOLDjmVZ9qh7ykI0qHOlPqdQvx5YVRfQcbrgr1CiLso=
X-Received: by 2002:a17:90a:d10:b0:3b5:c67f:1aaf with SMTP id 98e67ed59e1d1-3b877307c5amr2739334a91.13.1796876150401;
        Wed, 09 Dec 2026 20:15:50 -0800 (PST)
X-Received: by 2002:a17:90a:d10:b0:3b5:c67f:1aaf with SMTP id 98e67ed59e1d1-3b877307c5amr2739322a91.13.1796876149946;
        Wed, 09 Dec 2026 20:15:49 -0800 (PST)
Received: from [10.149.35.245] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0543f16sm1288014a91.9.2026.12.09.20.15.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 20:15:49 -0800 (PST)
Message-ID: <49ec4719-4f6a-46b2-b773-76a6cfa5a5a4@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 09:45:44 +0530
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
To: Leo Yan <leo.yan@arm.com>
Cc: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
        ganapatrao.kulkarni@oss.qualcomm.com, trilok.soni@oss.qualcomm.com,
        ashok.raj@oss.qualcomm.com, jonathan.cameron@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
 <20261209100326.GA8500@e132581.arm.com>
Content-Language: en-US
From: Sawan H N <sawan.n@oss.qualcomm.com>
In-Reply-To: <20261209100326.GA8500@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfX+M0nulieYOZG
 rV4KzMHnWhJAnQmWTtxHLEaYLeITYFfFQuRwOYFCbpNO+2pjWgpmExOZb9f1gk0XJBPOSGv3v1h
 P5O9M5tY6pQH8U321HxaQoNhJ6tbsyc=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a2777 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=7CQSdrXTAAAA:8 a=Q8kNWXnoHPTqEvdzy20A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: 60csvOmBduC_iQds1K4imb7r1jLzxEpA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNiBTYWx0ZWRfX8MyS/+mlYoJD
 vHm69bZDN31PvOKbKdHtQurCb171PgnFsl1qTZiFOnBSYL1fruwm+wCf68I8dnm8Gy2ZPcSkfVu
 m6XudbzFZbY0muL3hAFZZsrvKDG2kSCF0ZVmMzyVymTUyjXBExS8NvouQIBz73tquhMXIxFw3zw
 s4Qby/L1YUHSnread8yYgqjQjT9Y4eR4hM4t3jqKM302hpfG1XBZkpNyDs+Hma1+GjKpJtK35qW
 AaD7zqEzb2n03KWexmjUOvcfta9XBGhilYvUF5pD4mkg5eRN8HfQjDAxbRGaWstFJWl4xRj8SV0
 kbs0IakNqN/yhnfgD+XtmAJO+p0Xi0HLUfALgxkjIvHs9EL0EEuRupJnLfVzgkXiJRTZzO5CliX
 jk7vGe1b92fxveJ+NuoJvuyf92kUEzrKqT/OoNgs844XCsyrkJpeF61ejCdhV9zXyoLOZNilhNj
 wLbiZTk4RhYSkNno64g==
X-Proofpoint-ORIG-GUID: 60csvOmBduC_iQds1K4imb7r1jLzxEpA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100016


On 09-12-2026 15:33, Leo Yan wrote:
> On Mon, Nov 30, 2026 at 01:32:17AM +0530, Sawan H N wrote:
>
>> @@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
>>   	if (!exp)
>>   		return mant;
>>   
>> +	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
>> +	if (exp >= 9)
>> +		return U16_MAX;
>> +
> I'd use exp > 8 here because 8 is the largest exponent for which
> the decoded count fits in u16.
>
>      /*
>       * Bit layout: [ 1 : M (8 bits) : (exp - 1) zero bits ].
>       * It takes exp + 8 bits, so exp > 8 exceeds U16_MAX.
>       */
>      if (exp > 8)
>          return U16_MAX;
>
> Otherwise, LGTM:
>
> Reviewed-by: Leo Yan <leo.yan@arm.com>
  It seems more appropriate to use exp > 8 here. I'll make the changes 
accordingly.

Thanks for the review.

Regards,
Sawan H N
