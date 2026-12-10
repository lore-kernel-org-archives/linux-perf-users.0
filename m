Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880078;
	b=0+Y17IgiwMa/+idMzDYSFI0TFwDm9vG1N9OzXgFcAuOKfvqKxO0ZZ+Kl0RWzjtK10Pri
	 b0BeG0wPpfZkxit2bvvOLBXQDoxHNnYP/G5sJgZoxqonoDJhIxI6iOooDyHrSCC7b6oRG
	 HqIz2A0Opl4WSqjnlgEEpD7+IZf4P1gwSXrxVUAfXMy2S1QA0xXJhDjjjB2XkL+WpZ8hw
	 7dgYLPtpMCFc5MQdqoYMrOBu5RH+LeHYRARvIoEA20hMDocEFr7Af7wdAhNYRfSO0YjPg
	 h0iozmWU4BirYdx5UZNRfc/RriG+Ql+H2ZcPJJaeqT+a9VmnxaO3BgUcgwmglcqVVEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0FkGxXv4/s=;
	b=dfSJ3OsiIsrNWupplhdLmqNOTSGnYIndiMzpTv2CnUynXZL3lduN94qG2u/8CbsMtf7P
	 ODAddj8s/Pk5+D83pML6YFHOb/koCxNWJMSd5V4h7x9MSIih5GA+ninAnFCvUkHWTiQ3E
	 zy2aCZ8PAF+sNy4SyUTk4NZsf0Ym3j2IF4rBHEdj3bN+/25mp09AkHTn7ZpycwHZGchy+
	 LEG9hzJ5BjWQLs2m9RqNIlTyhvwnwMqMdhUudUstKvjteXuIKKK7r/G0wOxZgyDzGRclW
	 P5AjwInoWp2T2uyQdpGXs28qEUCc6gUscB/gf5dwP/gY3O1V9otr0ppsCGQFer0QlpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FCCgQizD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bUcL5i/S";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5296C606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 05:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5296C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FCCgQizD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bUcL5i/S
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NCLcI1063050
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 05:21:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0F
	kGxXv4/s=; b=FCCgQizD9zY7R5BUEgXQ6fk4XM8kaHduyR7vRS9bjGo7U7hsA9P
	BURI/JYoLXgBDnFOOUyWrtnnzReyGMQygl7hY+XnF16PNCBay787WnkbmQBw0CmH
	2TBBmRIYvpD+1mezJDtX7PpLCdHMvz9MO7SzeNoDsarRQBFXQZcv+fwm19P/eF3K
	lzNo4XzrP8msCrsfkyMzd45rV3++dzNS+YBAkGg+xSxPOx1kUVbNjcpVG0uqV2Qk
	tf383YWZ2gyCMsJIA4FV+XOShRAZEkrdkMyP/Rf0QgGN4I65FLbvkTK7HKG5OKb7
	gGzz+KTWTaRA0YySOZmt+aks2zJvdX+YJTQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqv7us-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 05:21:17 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso1336653b3a.3
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 21:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880076; x=1797484876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0FkGxXv4/s=;
        b=bUcL5i/Sa0sdG3mRuYQ8ENtRL3FG6Knn/B5e14XnGvuU1oL9vr9pmbMyr7JolXVW2g
         VyCD0MOzGeOSwxovY9Sg9EdSkdeEgiPFwTzUQTC5hJeRPssV+T32UF3zWJmWPEnP5tIM
         6hfUpUUihtq/DK1G3gOgbfy1+CesRE2XkOFKyiUysT4+jnYKPLv04wh+5/lA5GTNew9m
         xNCf01S/EtmjJfQA7fyKjoaK2/sStn2orZzcklioxtjcmcBlCooc9pnchwDBxscE7X1q
         JIf1ArD14TuC2/Bc59BfpUWdi2k0/wCNBSOzJgTJlyNVFz7PcU7c/E3pGshH4e+PmjBN
         yp3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880076; x=1797484876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LukJPJQRoaFBn/i7w1M+u/wz4UzLjb8Yt0FkGxXv4/s=;
        b=p6orXgYDxw6jmROtPf5dSUsdAublBmFXA9I/cMN/4420x+01MNz7AbxzEGMeqb0I7H
         rPCwTLJXfIzmpmZ+fqYStCl1o9ksmBpB2y11HkqN/chrhD4Jz6tQTEQL6XbE4F50h4Js
         +swb3Gq/4OY0G+jRezHfNEI2oFDgrYhEa7yz7661oAZhWPvRYzQr54DRIQokqJCSK5zh
         6Udm/XvyrU/yjzGUS7KlQ4tMvmhktTJ6aDWcGKlaY1r0BL1bJkt3fhdcXd+y/FOzCN9j
         ezhmdYT/vt1kP64dZ6JbVls6XPyNxuhgzBYfj1hlqTrw/DR5AN8zT8y+Z0Q7oCmqGJby
         ohzw==
X-Forwarded-Encrypted: i=1; AL+hErFBufBSDqbCJxwwiZk931F+8rmlc5ZxnBf/reRPMOJAtyb2TPBKxuWCg//PgYcmA9Nj47QZVjHMmiHQcW6426Wq@vger.kernel.org
X-Gm-Message-State: AB4q+uGHUN/H2cDur9NsBbBsT4Hl3QDSoRgD4Ut8QF4XKsa4BCEGGrtg
	JKUlfQC0PO9OpaQwKk2MbDB8CiIcPegAnesspEsHomGe6G+J7inUDI5U9a7r5hGCETSAYU0IhaU
	Dyh7EDPw3I5G06PJvtCYg8EKZUPOLnlzlxNCoYVZMGM7jp4daHJdYOHXNKfHzBWwkOSp7t4ba
X-Gm-Gg: AZFdTZe+sLHvqe03fjngirw6Ck9W1Er6K5oaFsryOXOJhdLyNT+mDGhYE7hx6OzI7+t
	lp6G+kN0mIuFfI98Y9hAIrW2jtVdcD6YTHL9aKyzEroceJXUOv8/W8CGxHwFA/YXmJUwuktMzPb
	tH6uDdd0SOKSuvCtQJvbGyixQ3gM4GywL90kU968Xi+Lt6trK6zwJ77yvoBLzop4XGJwx2GPJYv
	rw8EUm0eG0T1dvtcYAOWKaVM5oHfA8apgH4AZzAESkoPfGTraC1CkLMmTdK+SGm0hrO9sEF2qix
	vvddg8/KCT3nuRjcI7EBY3zHI2vzAVf85jtrsh4dgS+sjLv9QdJ7dNTOooSFz+Jl8gl25wJXrnP
	MAisRig0LERnauEcgEUjyKW8j2LLuL04wvmNU348pmslxtDb9A7DVgSw4ORT0Sxt1cOVdaKiNrG
	SDLPIPUG7fvez+QxL9mGzNOQe0C18WCBk3rvELUZjmyLZxZnl+OaZlIjEkjyY=
X-Received: by 2002:a17:903:3bc8:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f42c58c837mr51485595ad.37.1796880076144;
        Wed, 09 Dec 2026 21:21:16 -0800 (PST)
X-Received: by 2002:a17:903:3bc8:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f42c58c837mr51485225ad.37.1796880075664;
        Wed, 09 Dec 2026 21:21:15 -0800 (PST)
Received: from hu-sawahn-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de24fsm30229985ad.51.2026.12.09.21.21.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:21:15 -0800 (PST)
From: Sawan H N <sawan.n@oss.qualcomm.com>
To: will@kernel.org, mark.rutland@arm.com, anshuman.khandual@arm.com,
        robh@kernel.org
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
        linux-kernel@vger.kernel.org, ganapatrao.kulkarni@oss.qualcomm.com,
        trilok.soni@oss.qualcomm.com, ashok.raj@oss.qualcomm.com,
        jonathan.cameron@oss.qualcomm.com,
        Sawan H N <sawan.n@oss.qualcomm.com>, stable@vger.kernel.org,
        Leo Yan <leo.yan@arm.com>
Subject: [PATCH v2] perf/arm_brbe: fix shift-out-of-bounds in brbinf_get_cycles()
Date: Thu, 10 Dec 2026 10:51:04 +0530
Message-Id: <20261210052104.4141021-1-sawan.n@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1a36cd cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=b4QbMQgcCY26UlbiE5AA:9
 a=OpyuDcXvxspvyRM73sMx:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX6v8+VonIkFEU
 w9gbY0jYc1/4063P1Gv8Ot3fKsCNsM3TP0PuiIQNaMUXKWPWVl572iHFfgPLc1q3sOTUX9aPekJ
 LzloBLMz3rKFN9SGOTP680mwq7SVmkA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfXxP3FimuiNcvV
 6ApaqqvHh8MMa2pikV2aNNCJ5n4ruG2M+mYCAATEH4OhXoMWCZIsz+gVNd9XwEJQsCefCwi2wh4
 RaS5ekjONwV7HLxmFf4wMHYkj4+L1vWQktMwTusZCJBcErv1d4mZc1qWhOaxFxYC5VxBKoelBK+
 +m+nCXIeVesZ6i07fRUlIoDwV1tGGRxHTaDCyyFBT0zwL6AfBilBIXrQeHdqmm3Elk/m0bjF0hi
 ekIhdlhbjFCDMbgW7x6ekQ+2K/xzNu/ixaNyCgwEbcGpraPrK4o8Mc8DLO61OrnEuJr22fAUcWr
 Bs/lu8CnTBcmPtXzZN88nPB2UP6VL5l3RsMfxXmxtE6W2hbxTBpBpr3XeGecjmvDeNkchC+2/ny
 pKbPOws2E+VPPFZQJGS1n61kr7Ayp6RWVoDRoZZBhp7n0mBHN56qJ6MKCU7OwdxeBcmHkvaVuuT
 QK6/nA4AqOsKyPpMvoA==
X-Proofpoint-ORIG-GUID: XbXSzY-OkHKDzpuFtC5xAUC1rFQcgz11
X-Proofpoint-GUID: XbXSzY-OkHKDzpuFtC5xAUC1rFQcgz11
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021

brbinf_get_cycles() computes (mant | 0x100) << (exp - 1) in a u32, but
CC_EXP is a 6-bit field, so the shift can reach 62. Shifting by 32 or
more is undefined: UBSAN reports it during "perf record -j any", and
in practice the shift count wraps, so exp == 33 yields a tiny cycle
count instead of a saturated one.

    UBSAN: shift-out-of-bounds in drivers/perf/arm_brbe.c:200:26
    shift exponent 62 is too large for 32-bit type 'unsigned int'

Since (mant | 0x100) is 9 bits, the result exceeds U16_MAX when
exp > 8. Return U16_MAX for that case before shifting, which bounds
the shift to 7 on the remaining path. The min() clamp is then
redundant and is dropped. Decoding for exp < 9 is unchanged.

Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
Cc: stable@vger.kernel.org # 6.17+
Signed-off-by: Sawan H N <sawan.n@oss.qualcomm.com>
Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com>
Reviewed-by: Leo Yan <leo.yan@arm.com>
---
 drivers/perf/arm_brbe.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
index 073d14584741..2ee0d8e0c532 100644
--- a/drivers/perf/arm_brbe.c
+++ b/drivers/perf/arm_brbe.c
@@ -187,9 +187,16 @@ static u16 brbinf_get_cycles(u64 brbinf)
 	if (!exp)
 		return mant;
 
+	/*
+	 * Bit layout: [ 1 : M (8 bits) : (exp - 1) zero bits ].
+	 * It takes exp + 8 bits, so exp > 8 exceeds U16_MAX.
+	 */
+	if (exp > 8)
+		return U16_MAX;
+
 	cycles = (mant | 0x100) << (exp - 1);
 
-	return min(cycles, U16_MAX);
+	return cycles;
 }
 
 static int brbinf_get_type(u64 brbinf)
-- 
2.34.1

