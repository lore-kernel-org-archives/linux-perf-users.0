Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916470;
	b=nFa+WQNA+kaNunU/pMyON12+8V1lvtjilKM6aFhmwPC49J3FynuPxiSP28xioJBPjN0+
	 LUsGdigT4SUjZPVt1r1GvYU0iCGAcWlvSBaRDvAIsBIxqtp6skHWOng0ZVGX2XD0nkqGj
	 WqZsv+/ZcCngJRE2zLLTWsw02kv3hhz4rRNVMIDDbHdsy60iMvHW3xUA3pROLHGhdpwXt
	 alCULPUoV3zZi/kbtc8l4eDz2BEgxGTHdgnQGF17rrbDutRF+ut7mK0V/GvA5bUBwm8qQ
	 LNo0yEjW7tcOiSVlqzUfK2IllrxlmW89f4VZVu0+fqpuOu+gR61mgp7jyTUQFvA7KSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
	b=TM4pmkLaH5JdIrUWIeyHQwVBpx4C3SrsLhHwcxgtqU/dY+tgk209baTZ2JvkBoqWBeiK
	 JTULGDucIC01szDjTQWHamweACtW2wLwLnO7YodjQRtFK9x0JXhRhkp8FLz7O8/wVO0zH
	 Qe/biYySofwZYgxHR369lapPsdU4PUQI+iV8R/m/BGqiiuIfcNUF0I7frL8S958AUfJG3
	 BPGYRbHEGkuoImScHStp94IzhSWH+/fPL8SI4Pr5tbz6RVPCjQjkdO3zOnr6Iy1csz0s9
	 lm2kUbBu2/CEAY0GLLbYNjW8wWOjL6gs+BI9KP2iisRMW7MYZRj+s69owiINvsoI1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PG8C3uXS;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE327606A325
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE327606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PG8C3uXS
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f04ad2c46dso15518965ad.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916469; x=1797521269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
        b=PG8C3uXSdSxQXbLd8rDzY9Ju+d5I4aoxiBuOoxBDhOwTHuUSub7ktmnWPH9MzncpRL
         RaQ1iTG1/SUy+XS9lhaPORF1GqPKISWZW1SfsCkVbbWbRAP1s3t+8h795U7ZDDKCfSNj
         7UbLKwocETOWMATLvy8dzKKSfZ6c820dk+YeKejjX2Iz23tII8jP/qXl46ragtXEb59f
         eKHEKCOOJcsenv176sI43QIdhbGOkhRXIzSfDy1jy9vpvtg6Iky7PTFeTq8Ib/9mxgKN
         pI2OvdsOlkctA6spLt+kOwRRnyKVdFYqMlsH5MhIvUw7L2ewMN4FEp6e5+4rCIihQ7h6
         uqpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916469; x=1797521269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=grhyQHkbYWWbMX3q24oa6sbb4QNvrSCartwxeCZGBy8=;
        b=sOLJ648xgqscClFU2A5SqX3cPoaIwXU6oae9XvwUdB2401BOkk9t0t7ni6F9WheH+x
         n6MK2wJ9YKW2kTECeaeHdRDFfAAFx1tAKrx0vdHV/rfpDYggTN8P2c6wULAa2+spKU9i
         anZUjUmFSYawlKbkS3bg2tAhuSS0UvqhhdC0FuTZFVshzMT9m+55bxrrKeypd4dehGoR
         MeVWyk/Xa0q4BSwrqW2sAzFnhFp5roDld2N7S1iYwyeiv7Edx38GcDGI5WMVXJka23IF
         deNq9KtPF4Ly858L0c7ZXBj/kNLcKij7PnFeIJYX4wPqo2Cjtk3QNs7CISjHhfJaedFv
         Akig==
X-Forwarded-Encrypted: i=1; AL+hErHhGiau1NEcZOKG/hpvdUkDjSpXtAUfyi76/NYPJehEbgAd/LJFztiu7bewfkBTD6hs+TgPdSddZF5pWqMM26uP@vger.kernel.org
X-Gm-Message-State: AB4q+uERTWrpC9WT3+TRgQIvOlBlt3c5/kROMevuzoODNBTCWVrDdtbk
	Sga2SxxHYNuyWpOM8kE/z8atlmXr7YfzjXXooJQI1XmbCu6VrtCNU2Lj
X-Gm-Gg: AZFdTZfM3rhRj6QlNpkaLsmF2cOyKo6g49BhrrbSaAOBEOXnvwpeDKV1J8YfYuG3rHG
	Stu4VpEdbH4YEPnVXg9RBEOJRRGOZuZycLeT9tQ7DTL1IR2UEY6fnkG57SNx+Y97/5Ba25MXp/s
	d5uZw1qCQ0OUnQwZ8u5RiwiZc+PkNkbAQjU3Z76z3YKrnYJi1wWC4KPsFveWBRoJuUrPXNSNRmj
	ATDU6xjzsbHx+YhkRd+ycF5qXIeB0AZwyw8sWi4d8y6c/4+AuMjBcEN8zjCRcPAKzUs2Bu0SGN0
	PGdKTA5Q0qxfzmZFs8nO2Pbbexsz8kaQZciva2aAYpG1G2UQk3FgTOf4xuW8POl69mgZSNmRBwL
	X57XnVHPsc7OTDKesZbn2jvHGfU4dHIbwgRPyHX/OLkSTkdwL07cSCkMtWlbWisKUvlMOvH+jwE
	EOc2Ra0r9UdphvNAinWZPxbws8K7XklAGj60EGWh3MLVngQaH9VFyESjOL4TJuPbKTafJRHtwKh
	HA7FI0S9PlhEnT36WTtz3ZrCGh/upHTtryHDCODujb39G16MWElp+WDoPxXJM4wjQgEIXnlUsda
	bDTvb5fXQf8e1x23p8WebyE=
X-Received: by 2002:a17:902:c403:b0:2f0:2e6d:f301 with SMTP id d9443c01a7336-2f42c421e79mr72409245ad.12.1796916469066;
        Thu, 10 Dec 2026 07:27:49 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:48 -0800 (PST)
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
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/9] dt-bindings: vendor-prefixes: add phytium
Date: Thu, 10 Dec 2026 23:27:23 +0800
Message-ID: <20261210152731.95070-2-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f10..374568acb2c74 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":
-- 
2.47.3

