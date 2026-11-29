Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982573;
	b=WfaSsnpehIA4GPQ3Mf64FtHz8AU4WDJW6pmXF2tAcHNmZrJZG457VF6hADpw1ycxZYYo
	 ea7pjntfbIhnDZpnwAssbLdptnU9/MRCWCUjwqIxBiF4/9d4u7lUdjTL8Su8X/tELTKl2
	 iQTW4FHo6Eza3iFkd3AcIk0h10YGutFxgH6x45X4uOM56lSvO1/UBvyySB52+Pl0yLXTe
	 5jPRPk2vNA4qKqyOZskot9WfSULsT3PCOcSPwuILoq1LnsHWHmqmjVyOW5GuT51cPu++N
	 718ZdzXEL8JAPl5nsbF8hMozc1XfCQ7NubeS6aYWJ+pIufWQa3FQKvA4LaAYTitgSLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=;
	b=J+sODZzHaq2tSH8sHdWNMRqzG6M1D5cqmRD+SRkzpoYiKLRgjYU0X/6G52pC1KBYGiEY
	 ou3ra6v4wWJoYqwbMsrMGPzlJxmRITvzutAV/1aXegUq7eTWxI5NWgJW32zjlmCIX8xJS
	 baS/nJuZGc3Lr9vLd8esK0/u5x9pO9b6qN30TC+fde1vHZ8iIPfb7Ten169TTwxWGw+KC
	 SNmogm/+s1vgCCEbTs6kOYlUf0FfEVBZcU89NMx6vqBR5Yc+O1lb3FYSoe1yuJgangZ2C
	 0ljKyePI0WxdV5jP2VqJLVVPu9BsYCi7bayCeaWGKYhQv0MW3RWM3Ypcp/83kWRPe5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4xvoe1g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HCqVBkea;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4083606A327
	for <linux-perf-users@vger.kernel.org>; Sun, 29 Nov 2026 20:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4083606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4xvoe1g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HCqVBkea
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALIdE333558
	for <linux-perf-users@vger.kernel.org>; Sun, 29 Nov 2026 20:02:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKi
	H9MMmmDw=; b=W4xvoe1gigdlwj16m2g1DbXfuvrRBnYpDwv2n4iUtTYkH4yuZGU
	xYDZzZP4B0lkCxqVpkQnKW3VXx623t1Ha9thC4bZbbCJnEBVmhSeEky8mfjHU2S3
	BOffzJKGdkYF8olOGT1EnHPkE5+ui+vsjpkA8tEkHekdFFIfaYX3SMhv3KOELPOY
	6E599/jsEhvuaK/XIBiT7rCh5ORy7sZYsNVTZxfwXvJZIKcUvjG2dtac/g+uB+Qh
	YnghvkOUJDX8d1okyORVXfI9CgA9khGcSlybmkUF5YTNz4VD+fHbjNrt+M1JqE9v
	Pk5XQ+ZfKZmfd07EUoqov+ajwMMdW7Dkntg==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnekxtm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-perf-users@vger.kernel.org>; Sun, 29 Nov 2026 20:02:51 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67be4f2f42eso14710922d50.0
        for <linux-perf-users@vger.kernel.org>; Sun, 29 Nov 2026 12:02:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795982570; x=1796587370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=;
        b=HCqVBkeaBtAgL4g5qBISRXlEmjYzZkUo2nFnXFo7b0DUuIqhoc7vGdKwlMCVlcpKYg
         /MYI+eK7OYaxcZgYqm95Y7EXhDA5M6iFUjdLd7+7DsB3Cch/vkc+Ui9KwSbrhmY0Mus9
         PVwtRRglFgfS0Kgg+YhKOw6vSOphQnBMMUYo1JnLHkn6HxWaDQb6gQ5DghHoblcwgNV4
         SHHRaK9ZWknbw0pp4kqILk5X0gOybiRgfitejGFRc2mAw0k8D0gY/VEn0vT1J55qpIPR
         GdyR2umu28NIvcIfjJ95iOB7JqeLuibFANLfoCxpDZVEuJnAAoGCg2GYUnl77oHzSZpn
         TR7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982570; x=1796587370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecfhAzwDgvi7Mldfgtfc90cpm9hNairKqKiH9MMmmDw=;
        b=y7kWd99evjM0pYIa5CwzGHiWsEGYr+bdtxi+0vUiMc0n4wFll4Rj3/pMyLIYntGr8k
         UgrcT01JnFtfsYXoXy4KH7MGQWhAzgZRcqk1Gt52SIrQxVJOlnc8yT7DAZSUxCS1Yod3
         OWtPlCKJe2S9fnojjth081AkLOlCs4rbrEcKTn+iTI1Xfd60re8m/M6ra981z764m2TX
         92XV8zU813tWKV0KqPFiXa/zOhhS59LTRCU9yY7/IbA491vBmYaCZcjQ0nnDqt2uiRz8
         0ATKI+hl/xKG3atVkuemhX1gU8jAHNVPGH47Mf3c5Ea6X3Xs2yOQ10Tp4RlPloWxObsq
         8+Dw==
X-Forwarded-Encrypted: i=1; AL+hErH7ukzfvM01LcTA4d0bVJywNGaens+J+t/vzUPXR8/60/ltAXZwMC/9FmhX9RcxTqcOT4hlLe3bRo0Va/MYTC8m@vger.kernel.org
X-Gm-Message-State: APuU4Z+DhziKGXneBa3DrqyendCWjCfvJkPjfe4hG+9A94CYb/lUh45C
	1lEdbWn/KL8ANfZJATifHAqQgpJ1+eOwlZNMZI6ijT5OzziUM29GiH2PT1gIydjarjvCJoPm1xu
	sdBLXBGQR5q1SEsxGPJFO4g+7Hh1NrsIw+o4fOmAnVswQ0jjp+/VqFbEpJVef1jZL2CC9mdK7
X-Gm-Gg: AZFdTZfOOWcdzsLkxWuV9C2njspH6NdhUZmyeXfG3XqxSJy5DZSR52Kja1B7xc+jidQ
	9gzoj2Uv22YHRxJQ2+NFv6AnghvQ0cU3e09r9T28V782bwzvDOn1T5tXj8CVxESF+jkYcAPKK54
	QQFE+NkmnH853MuEMjq2XzGq+LXeokZNSJ8w6LoZnpW5aIq4uNH4FlB5tKofbyStf50rx8Oo8so
	bzL2WgScG+yOYp5du4eYiWfBw0/xOou3AcMYj6ndyb3kPYP4Mbgbin0fR5F65XO+VBAOcer0Xwe
	guPvMpfzggXc8e4NHVmyCKzWdSLzdBQiMjR067wrJqDcCAsuo4AXOfStblytCT5/2XOzvhR6kYh
	IXL5TpIIJloi085fsFvRGnJRS+f8PUIvn9SAtI2skwAJlmyLqvjshnDWUfftlnXMkx26ufYzUpu
	dgo4Qb6zqv29TARNgudgZsvqCggW+9uKfKDPSDyAq5iiQNBF00n0wlB7MOU/E=
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr12790940d50.125.1795982570267;
        Sun, 29 Nov 2026 12:02:50 -0800 (PST)
X-Received: by 2002:a05:690e:1388:b0:67c:1cf8:84fc with SMTP id 956f58d0204a3-67df44f731dmr12790907d50.125.1795982569689;
        Sun, 29 Nov 2026 12:02:49 -0800 (PST)
Received: from hu-sawahn-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38c903sm2362443185a.19.2026.11.29.12.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 12:02:48 -0800 (PST)
From: Sawan H N <sawan.n@oss.qualcomm.com>
To: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, ashok.raj@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com,
        Sawan H N <sawan.n@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()
Date: Mon, 30 Nov 2026 01:32:17 +0530
Message-Id: <20261129200217.3193798-1-sawan.n@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: djH-wzPPp7PGB-0u6DG3SvunMu9NNPUQ
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0c84eb cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=b4QbMQgcCY26UlbiE5AA:9 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA3OSBTYWx0ZWRfX6BVO7Zpr6AU2
 m2rpQXB4Cdckh40TVbZXPFM4npKznhzhmw2HPYagcppfO0nGbObafZwHJ+CAjop8704mJVvD2jZ
 Qm6afT1EGmgQQq722BvFXJQVc3QBkEj0McDeSTl/uHz4x/JLSlselOjzBrp77siVvGVjk8c6ucs
 m3qO8oY+hrsPfaI9hCgIg+AQN/oh03P7nD1waWipB/x7/leVxS2eFcrn0R5CHQY96ynXXQKghzF
 OnvTGYR5Pby70Gc/7Oay8AHE5JvjsbjsKCx0d1AgyPj8iLRj4a0W/7aNvnc5n8RQo629fLhxkOF
 D5HfUoxh70AIcoofM6a9k9ITYoZdbm8rznz8Is2/yNPk4Knq51EcWjzsgcPzEybjSXxNHeP6m+6
 TM3AJBZMZQz7sT0qMq0OeNizm8IWzUWStMHD13JIHVkU5VKXnRrEdL9xeDWiNvmlCqSwuckVcD7
 wnsyBBLtysQXwlLb5kg==
X-Proofpoint-GUID: djH-wzPPp7PGB-0u6DG3SvunMu9NNPUQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA3OSBTYWx0ZWRfX/9Hh9/kq3wON
 i3fAbkf9b9l9GcYomXC7+GFgfzvNr5Zysvxppd/zJjfF3OWzLKWTMmCfDa61kuw034Dbmts5+Dp
 ys3W6XkHpGmGEHJvBIuog1J/Z96PJa0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290079

brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
more is undefined: UBSAN reports it during "perf record -j any", and
in practice the shift count wraps, so exp == 33 yields a tiny cycle
count instead of a saturated one.

    UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
    shift exponent 62 is too large for 32-bit type 'unsigned int'

Since (mant | 0x100) is 9 bits, the result exceeds U16_MAX once
exp >= 9. Return U16_MAX for that case before shifting, which bounds
the shift to 7 on the remaining path. The min() clamp is then
redundant and is dropped. Decoding for exp < 9 is unchanged.

Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
Cc: stable@vger.kernel.org # 6.17+
Signed-off-by: Sawan H N <sawan.n@oss.qualcomm.com>
Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com>
---
 drivers/perf/arm_brbe.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
index 073d14584741..ee096d8eb2e5 100644
--- a/drivers/perf/arm_brbe.c
+++ b/drivers/perf/arm_brbe.c
@@ -187,9 +187,13 @@ static u16 brbinf_get_cycles(u64 brbinf)
 	if (!exp)
 		return mant;
 
+	/* (mant | 0x100) << (exp - 1) exceeds U16_MAX from exp == 9 */
+	if (exp >= 9)
+		return U16_MAX;
+
 	cycles = (mant | 0x100) << (exp - 1);
 
-	return min(cycles, U16_MAX);
+	return cycles;
 }
 
 static int brbinf_get_type(u64 brbinf)
-- 
2.34.1

