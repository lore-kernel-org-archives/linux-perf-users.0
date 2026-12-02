Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200265;
	b=l5uy4vpmEIdcTTFtltbbocqPqIgbVZXkR0QyUA0TOC2A4keipeeu4mX7N82pEcmld6F0
	 DI/8Ul0xlVwgisCLb308+ySIcx/q5TYwX/OxfsMOw0ZYgpzbI1LJRM16NUSV7SyrKHnjA
	 kJ1e0Q59saZOW9cAs99qJM/3H/UsSw3XvT7OhsIgumkP6Ku/b7TmkBjPlSGehmH/GIhBw
	 o8UI8pmIwR5H8wxPlK6l5Yf2xYijIixl4xkGqiMLZcxt1NXAq8LLiy4jMQDxy2NBSHYvk
	 COsZbOhxVJLkLaWCn4+uQ/aNOI70iNF5tclqV+d5UYt5kn4b2+1adTicHg9b8EbveSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=;
	b=l1U7JvWFU4oyjQeYmwSDg2jKdAkV+98wb43JhDU7CRJIz3EwJX7RXxesNzGVrtjziaSv
	 lhsJltdDfS7/8zzecjY8y5MvNYEv9Rf/RcpJ1u0JLbSi9WZc7fCRKKGxE+S423Eg1jI8S
	 JCxgu90F2RURCd5R/slo4r7oFY7/orrlQqT0VVTU9EgXvSJHvZ3y1tcedMLtJKzTXasbg
	 4TgyFIcDQX9/WeLjH6gV2dPCf4Y0wihwv9D5b+hqj0C0P69FLTtkKsbjW3aVOtSi77qoS
	 pwwUYDnBnzSppzBbimGsZQC41ZV+/+vqU8BVLYJJagRrbqXztsiM3fHiMcia4Hv03JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7rP+Epp;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD32606A32E
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AD32606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7rP+Epp
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso5031983a12.2
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200264; x=1796805064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=;
        b=r7rP+Epp+X//3f7HlnmRib4TPUiJpOtMQHvbSoPZqFrVsmtyp7bRRpplEqNqXArKHh
         DhvRHnFTg8VdjpehAImKjywItH5dCBctzeuiZ6p1PhaPGdmE1IHGrykxmkA7CLBosxFx
         BWHnHOyrzyJTlTFN/Bv2erOiqceVZhaWNhdG6I2WWsCXplyW3i6A3oFCWKVdJKBhwS+R
         lPviE8ml/IJCCN0J+zuDs7eKkjW6LbmEFVEBMoXXrMR7Nar98ZttCVqpjI9+NTOwgjZP
         v/oCyckUtH+iT4xhOezNvaf+irAhn4Q0jzKH95fuKazxYjgq5SstdC4qsGCiono3jgh4
         F83g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200264; x=1796805064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=luX/vCNMpbfQ/2csxO/EYiLUMoNjBtWiQg2Q8SWQa7Q=;
        b=v7sWBfrkaV+BW884D00gZeRquk6MRWBvnbwAA1AGSZsFRWvwZf9UrGsHegOvMBTIUj
         H/rppI9iDbQFfIEw31p2oXy8gRwS0VzGj7Yqm+k7xw65htq04Ku1jxNJkauLdI+qdwGW
         sB/bznksAttNV6m54phNiF99xgtyRhN/5qHh6DPL5wSkw7tascmpylaJk+LM+IPWYXVu
         A98+cRb3CQ2DaUn087m3NM/4uLvnVzmAP6GT5HF9MRFAZjvrjQ9ZFq6a3C9vpbBEOGVl
         iEshe49Zmm/29cEBeGKc9zGa8LH7SAj/qvqTN3zGDw+qSW9TAJ0kyHSWrIrQw0OydDgV
         gPrg==
X-Forwarded-Encrypted: i=1; AL+hErFi8u9+r0FUhdEZBRLiRv18kqxtYpiH4vPq0HjQ40dEghvbYeI6aqozgurB4jM7oDCTfLgf0px8O4B2ivWyR6EB@vger.kernel.org
X-Gm-Message-State: APuU4Z8vk5FxU00biFic4huLQ8ccahIswV03038b9T2RTGDHV2kcmyka
	LDGTwSNAD8qKnHn4ffZBA+1YAzRQIdumG7vDAVOoDet2IrGwoBmbwCAh
X-Gm-Gg: AZFdTZeJWXDvIRuazpakXAs9MLsjZ/+ivwC+1WanWbVpqqmT5jKLGqix/wVSL7rWAYw
	uPnV6AvngVaRoMV8NWV6zShEy+xXRc/+6Wn+ZjjZ4mRVKZbBmaaWeBDeWVSG7adzD+JKLOIuU5z
	jQRNg/cFH0vj8fnHiDzXpmwGCbRXk1YQKPhQg9huBZyo0+JQMJ+JN4jFwd7R1qvbcFYC11VvyQF
	elOFjIxDFm/Pr3GUPARSznmyXbFDa9J0ol81pj7gJL5GXMoZUtbb9lLhxVAGNC4DQzqmdN8qeQG
	arzEKx9eq9r90p2dsske6M/77GUiH/RGIE3QXu1/Xxc15wlj9dhES+YsGob4dJT1HpzOlIxLj3h
	SGwWDOwdDMslxjtlzUVJVc1VH6vT79D20fv6iGm6oYWdPKALM+CWSB6kSck1BvdQfiJ21pdEnPh
	zTY+s0KLSofhETvl05lPpAAInEkvK0pZtuWFOhSVMN7J8JFxNZVBG/GmmgZCyS0TqOWTc2+UhF7
	+cgIQlXcgWqVVomcwgk/HWbxTgmqkbjjrLMvczT6gGIvJkiyGVKiC7nyqdkLlqk0AkGNgzXERvG
	+E2Al8Vj90xYiHBVfF7WJXVtDjDRPtTlNQ/U3g==
X-Received: by 2002:a17:90b:390c:b0:3a7:9e3d:b3 with SMTP id 98e67ed59e1d1-3b41c9beafamr37842998a91.66.1796200264254;
        Wed, 02 Dec 2026 00:31:04 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.31.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:31:03 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 3/3] perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
Date: Wed,  2 Dec 2026 16:30:46 +0800
Message-ID: <20261202083046.13304-4-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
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

Add PMUv3 device table entries and event mapping initializers for the
Phytium FTC310 and FTC664 ARMv8 cores.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 drivers/perf/arm_pmuv3.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 03359e0783..42f043444c 100644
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
@@ -1613,6 +1616,8 @@ static const struct of_device_id armv8_pmu_of_device_ids[] = {
 	{.compatible = "cavium,thunder-pmu",	.data = armv8_cavium_thunder_pmu_init},
 	{.compatible = "brcm,vulcan-pmu",	.data = armv8_brcm_vulcan_pmu_init},
 	{.compatible = "nvidia,carmel-pmu",	.data = armv8_nvidia_carmel_pmu_init},
+	{.compatible = "phytium,ftc310-pmu",	.data = armv8_phytium_ftc310_pmu_init},
+	{.compatible = "phytium,ftc664-pmu",	.data = armv8_phytium_ftc664_pmu_init},
 	{.compatible = "nvidia,denver-pmu",	.data = armv8_nvidia_denver_pmu_init},
 	{.compatible = "samsung,mongoose-pmu",	.data = armv8_samsung_mongoose_pmu_init},
 	{},
-- 
2.54.0
