Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889709;
	b=NI3GmOtQsveR1z1VdPjyvq18Nh2Ryx5biJUfW2cDZL83bqr15ivWJPDBPH2H2D9Dmc2M
	 70Srp4N3dIeVLWFUkZU0XMaz220OIoDhl4gmTlC7DHG11fJZiOL0vyoCgYKHjvbW7523B
	 G+oVZo3xCzoNYNRLSqviGwjk8z9h6KhENwlRcdAB/+jCWe04LAT3mRMWaEkuoZXU+5xXO
	 3r5wj/Tlr4C3ykd5MzRMl2W9NA5Aw620KbgTd95Xp+RGEO94UyeRjx6okPqDhpSGeCmDe
	 V8TYtNbKigD8pSZxNP4ZnPmn7Bbkosij8RB0uI7W6WlHXSZAFXxR6m6lS5xE7l34etA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gWsPSigmXV+71OrP0fklvuYQC5aDtTYCd2iBRCV2hCM=;
	b=w/xv0A+unkv5qAzMztcVLuKNiOL4FBqJ0aGaNLXJ7E/Lj4VlHEDGwhJLmVZCSBMHbNkq
	 0Jd6+aUNqbiHe5IbhtK3KQL0162KRgOqHigRv8wfrZsUvHJTNL1YoSrHUUBq0uwTN1dzh
	 CuiYe0EcBP7eSdLYax2wGyF8uxZiTueCTiLBcLdlIVnGufz2wv6iPobTE8mUcoFd6uPlk
	 trwrDnhEXpJaeSrLZY3h8wf1NV07cXFjP8LrNUPDQGl9m/iDxp5FA16ns1+PlwbJLvVrf
	 WcIex2ftkJ1j8lRsiNRcmh2lLpBzF9gybcpDvqB0wdhJXxnvBHvA0PeZHhh95/T17Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hG7BLfth;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E89606A31A;
	Thu, 10 Dec 2026 08:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hG7BLfth
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6oVao073560;
	Thu, 10 Dec 2026 08:01:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=gWsPSi
	gmXV+71OrP0fklvuYQC5aDtTYCd2iBRCV2hCM=; b=hG7BLfth4xHbsvUdIdHDiB
	qVTcHSSE8a22+lsC+s57GXxsZxahnIkuspu5td1dLt5bOJPBgx6xsslZEnP3vdPj
	dfN/JS7WKeu4vzkFobhzkkNQ3LqjtNfXRpIpewVl92400U8wXh2xfJpDx5YF9pXp
	owXNrjBcqGCbcjtJEgY1NACNrGAsJxgNqjSgfNjxxYMSr2VYvpfvfY+mVa0VAezt
	JF9q54I4tnwUf8moXh94fdCmO34OLz+tNUhcUI32V2/X2laWnDb97f9bOfXe2QDO
	dZExiEBirw7nVsgUnwr/cWOL2LhdRoC41K5TP0vPo6mJX+UdZZZyzkAC+2ZnTBEg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43g7gd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:01:14 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7AHsE3210523;
	Thu, 10 Dec 2026 08:01:13 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee288uck-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:01:13 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BA80KKe15139408
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 10 Dec 2026 08:00:20 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 466F05806C;
	Thu, 10 Dec 2026 08:01:13 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9475A58058;
	Thu, 10 Dec 2026 08:01:04 +0000 (GMT)
Received: from [9.39.29.1] (unknown [9.39.29.1])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 10 Dec 2026 08:01:04 +0000 (GMT)
Message-ID: <86ae7229-cf9f-4aa3-baca-4bf7b1f48be4@linux.ibm.com>
Date: Thu, 10 Dec 2026 13:31:01 +0530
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
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, acme@kernel.org,
        namhyung@kernel.org, will@kernel.org, bwicaksono@nvidia.com
Cc: john.garry@linux.dev, james.clark@linaro.org, mike.leach@arm.com,
        leo.yan@linux.dev, peterz@infradead.org, mingo@redhat.com,
        mark.rutland@arm.com, alexander.shishkin@linux.intel.com,
        jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com,
        sauravsc@amazon.com, linux-arm-kernel@lists.infradead.org,
        linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210032150.559129-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: Tanushree Shah <tshah@linux.ibm.com>
In-Reply-To: <20261210032150.559129-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMSBTYWx0ZWRfX3ee0CWLtcjqK
 /SP5RWNFQUoesGwPMOhLpElhEsJJ9Q9N+HxAI0fscCIWfI1HQzTfGD3NvECidOgnj+EQahK3x7o
 a/wuWA98RLEH2Zo94+K0FmTpmEV1i8kQ/yFt7BkdDKn6TbYVbLg8V1f9Et5rgWzvGVpqn8c1jxX
 3gi8xP8pqs/BbiHXpRRJz8LYDbuVk+QX4SzP3TBqdzaN5+yJeUaVYLkEG595ZPPGjqP7ripinU/
 pX+a4MP+jr3LNPCA31jKbK/QuR9VuOzL54Sn279s317LiCFm3E4V3ALoR0G/3wgluwnbot4E61M
 42/1wKpyAvLEjy3dlvyDPasU3Z/9kZrotUwEc+YL4AmPCUnKImjWzltukk9LdE3nhRgI0S4iuw0
 1FMMcLoPKWtXAD2wqHtCpzU1JTmyVMM2bY9BtCTZFqWR5GRnX/xzRC/yXc/W/rVTEICkwcdEG2t
 N92yObFZl9qjnHp9Vdg==
X-Proofpoint-GUID: BIaNirw9_iVuhp6IBy-nR9fxBioNpeWm
X-Proofpoint-ORIG-GUID: rEvoqdvmAcaC-2YbEXmzPI-2r8hmOTq-
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1a5c4b cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=SRrdq9N9AAAA:8
 a=F8McjyK3XuopqYCbH4sA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMSBTYWx0ZWRfXxymmvb4EZ3SJ
 c3PFXUXr63MrxgYbStjX0AFrJUvQYB0NxuoFL+2YZZmB5bDKLFDEthsJxN/nkEbe1cXWJucqn0C
 1UM9KpbGPjBX9SGQp6sIWjWNg79SdGY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100031

Hi Jiangtian,

The change looks correct to me. MEM_ACCESS_RD_PERCYC counts only 
outstanding loads, while MEM_ACCESS also includes stores, so 
MEM_ACCESS_RD is the matching denominator.

It would be nice if you could share the load_average_latency results 
before and after the fix, if you have them. They would be a helpful 
addition to the commit message.

Thanks,
Tanushree Shah


On 12/10/26 8:51 AM, Jiangtian Feng wrote:
> The load_average_latency metric divides the number of outstanding loads per
> cycle by MEM_ACCESS, which includes both reads and writes. Since the numerator
> tracks only loads, stores incorrectly reduce the computed load latency.
>
> Use MEM_ACCESS_RD as the denominator so the metric divides outstanding loads
> by the number of load accesses. For example, 100 outstanding-load cycles from
> 80 loads and 20 stores currently produces 1.0 instead of 1.25 cycles.
>
> Qoder, an AI coding assistant, identified the metric inconsistency during
> review and helped develop and validate this fix.
>
> Fixes: 86ff690f45cc ("perf vendor events arm64: Add Tegra410 Olympus PMU events")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>   tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json b/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json
> index 59474ccb7417..af71ec6f90da 100644
> --- a/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json
> +++ b/tools/perf/pmu-events/arch/arm64/nvidia/t410/metrics.json
> @@ -630,7 +630,7 @@
>       },
>       {
>           "MetricName": "load_average_latency",
> -        "MetricExpr": "MEM_ACCESS_RD_PERCYC / MEM_ACCESS",
> +        "MetricExpr": "MEM_ACCESS_RD_PERCYC / MEM_ACCESS_RD",
>           "BriefDescription": "This metric measures the average latency of Load operations in CPU cycles.",
>           "ScaleUnit": "1CPU cycles",
>           "MetricGroup": "Average_Latency"
>
> base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
