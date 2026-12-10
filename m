Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916503;
	b=vhiPKq0QkBzvVSJQKjBTeGozXXQHNcoY26DkJFKGmsSritMx715JIZdg2Qm3OIfxCZ6P
	 5uKEM+obaqJCscNtRcKdjp27XxuM4lcFa/R01l94S0La5We2WEYBXG8w4NeBSfZFeh7DQ
	 0D1xAX6nDsBKA6fSQEwXjtcB8J7B3oOJOmwjRGKYSdH8SEUTdee/2+BnH1mMVn5lwg+er
	 8gafgN4438gmtsyuqU7R8asGBQLO+oBs9fgbADRsTHFQAxiep7LdyX37hrzUoqUi0bWRP
	 QcH9ll6SBbKhUpJsDJkozkg41nCkPe355fUHIjZEy8mzVaHF1MHWRNaJVKTAxetbsJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
	b=0MdtbKYWwuMYAbKaRKpaR9r/nWVIkUQgy11fdHlJm5Dg6VbbMPfa3yDiPYDJcVS+3h9s
	 UEiNASGtaYRrvKpAVOl7MkLvrywMe1Y+NSdxhsekReddRsQ6C1lSZnusYqTJ5Wq4zADN/
	 hI4KI+TT1uJERaD6Oz4MN3oirKHZjucjWd0q5gXQuJrHQEqt/t2y4YxGmrW9gqJ4dbBFx
	 2yhQGrcSvH4IMXtzOfjvhOWZ3x88efA3J6L4EbiDzJDYHxwAp7l1TfEsSG43mPP+YN/6r
	 NBuxCfABimOe3yiQq1NQSTglItlC4IED3MF1ogs9dXe+lR2GbDtcobM8xDp/NAIh8AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fpxgv0Bq;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B90606A32E
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B90606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fpxgv0Bq
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f037bc348dso19228925ad.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916502; x=1797521302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
        b=Fpxgv0Bqtj5MMxTskxsbE/F422ImlrcIUxvoDdTZK2RVh0+pF/nb8Ygkyl/PKUemuG
         Tth9ZFEq1tZ07H0SKKADX1IH5rhS+47oIDitXRZcwacrUkM/cMRMCyt1PIvZPc5GsnIH
         pSwgXg+VbgaS3FsGDIfXkOFshvx1LVyoaKavlQCgD0++V6hsN2f3w4Qa3iZkC1Ij2s86
         L0X8dWbQMsVORRPzraRcWPgZpTrSideUWyjxu2t85z9nBzTbUpt8xzpV1fYfcXdiBuWx
         RTTDcOPc2aQ5CaKtWuzGIaQ0DMmkOpV1MEyiEDbq4JJIsPShjkcBaUyxVRp1BAgosHQ1
         v+1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916502; x=1797521302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ERz+7d39QrWBXSIHaDb+h/HkiaxDRemKHbEpai5Bmg8=;
        b=S049j75PGGQ7EsYM8p6N2uQyHOaEXff2LQUMgsm67bty8YKBqUzUlpBkE/iN7qU3eY
         Gf3UDJ/pRXrw2dJUS3SMJAInsax7UuvQxoCVMsFmLqR0qv8QTgSiqcrsev6L0E1m9QQz
         DmHXVYmt/CrMy2h4IZAdLshUN8vUyvDgihYFoPyX8+HHquYGh8EP6pXwN4Hr/lxcBiGg
         xX7gvzNPPCva4jyLXoRFicTNeHj8WK8O7R1BPXj2+QJ/hvLc2l8utNjOgda5LYfGwoZ0
         o8RIB6EMu4OLyd4nfM6kl0fs4d2WAzUvinnp/OewgqZXHMDR3zj+7VThvKY8J25tu/A+
         dr8w==
X-Forwarded-Encrypted: i=1; AL+hErHLvH+1ZSeulRjlsFtxnmF6TEH4uoapfiUDsxOFbAnAK6gsnHeL0dxDZ/MEcs4cF67QnMzM3OFPwFhp4TXRwLNB@vger.kernel.org
X-Gm-Message-State: AB4q+uEwZr0STnQrHkgd+61WcA4887dS4Yang8NUI+9dzWijWS5dFaFX
	GW97bL3UIz/Sow5Kvd0e37kIZdWurkbhQ9Op4qpxn2ny7uK4+gBGZEvH
X-Gm-Gg: AZFdTZf5mP+1SgmP0Hul4x+2LEYRGG+7ujJVG8/vp0W/sNnbXZqHxvPFglarrSJXc0B
	PUYHJ3WUnuXZMG+tEIMZKSQzJgqM3MV2Mv2pYPGpgGzYLCnKl+yO0hCTJS+dEidFo2E10pDR7kV
	abobfCaBKfUphDaOX1KKmuWLJ9gUcB2RArNQ+fzOgRof+CgJHWis351MH+fFt8IU3wLix1QtQIO
	7f3Wn1o8ApwF1IpQvfx2KtfqYdycLI/4VRnmylpq6fLbIaoU8/90o+BRISJYQDQ1L+sKgS/gu+L
	yWu9uGpykI1y9l/cMeu0jLeEqbycB5bXZ4jej99ZuG53UK24qfR4hJ+Yfu5jSWdAAvoxaAIJVXe
	Ibtyh1sRWfiPiQ43wIxAWag8EEJMbCC+p56JovXZjyNlJVa83jTeX5IqzzEji9RVnUBUS8OKO09
	JUIBGlt5BOYP+ZqvM6hNVQNp6j2Mc0Yx6km1eI+dKWOzN9+/R3YpMEVWlRtLlV6GccPZy4omP7Y
	svwTgBnr4F54Rujjiq0AZTM+ADtc85TwYewaYPAIiFXumW9Ty/Ze0hL02cOfdDQVZ+Q//Zs3tiB
	C1iGJG81PnOVY7oleBPa8Hg=
X-Received: by 2002:a17:903:124f:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f42c42f497mr74539105ad.11.1796916502253;
        Thu, 10 Dec 2026 07:28:22 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:21 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v4 6/9] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Thu, 10 Dec 2026 23:27:28 +0800
Message-ID: <20261210152731.95070-7-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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

Add PMUv3 device table entries and simple PMU init helpers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e078301f..b19dccb1a9198 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -1559,6 +1559,9 @@ PMUV3_INIT_SIMPLE(armv8_rainier)
 PMUV3_INIT_SIMPLE(armv8_nvidia_carmel)
 PMUV3_INIT_SIMPLE(armv8_nvidia_denver)
 
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc310)
+PMUV3_INIT_SIMPLE(armv8_phytium_ftc664)
+
 PMUV3_INIT_SIMPLE(armv8_samsung_mongoose)
 
 PMUV3_INIT_MAP_EVENT(armv8_cortex_a35, armv8_a53_map_event)
@@ -1614,6 +1617,8 @@ static const struct of_device_id armv8_pmu_of_device_ids[] = {
 	{.compatible = "brcm,vulcan-pmu",	.data = armv8_brcm_vulcan_pmu_init},
 	{.compatible = "nvidia,carmel-pmu",	.data = armv8_nvidia_carmel_pmu_init},
 	{.compatible = "nvidia,denver-pmu",	.data = armv8_nvidia_denver_pmu_init},
+	{.compatible = "phytium,ftc310-pmu",	.data = armv8_phytium_ftc310_pmu_init},
+	{.compatible = "phytium,ftc664-pmu",	.data = armv8_phytium_ftc664_pmu_init},
 	{.compatible = "samsung,mongoose-pmu",	.data = armv8_samsung_mongoose_pmu_init},
 	{},
 };
-- 
2.47.3

