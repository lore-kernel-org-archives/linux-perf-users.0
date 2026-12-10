Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916489;
	b=VkDyroE0aaoi6yA/XHDv06tWIhsKPK/LZX5NnS0WB6DMm8LXIC7LfpifR5D63DduYK4K
	 o7bya5k8/o7689VqMDj8e5BioVLsRzOyj6O2dMNE2C79t7k+GxQxxzK181XTfgUzqHlNu
	 MawS/wp/JjRLlPBtB67GVcivXJjXM/n6cc2TOWsw042DiLxwlyuV0GqhsDy91wt8M0oa/
	 WFlTvvqxMly0SYMhXhtHDjpTobi4LCCXFVYCL6UTygJw6L1jRTjEdvBzVfDfuINIky2Xi
	 uLSc4ihA0xKgqynKsFaF3jGxceuo6HhoRYH+oYL7pNQ79TKuu3sq9JChegdpySfhA4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
	b=VE7DvAbTqQHHsmqwIe1llgsSbBava2ioWcdx4upeluFQ9X6J0yE+NnPdiVcaIRFH1H5o
	 U1rl6CPKuImpWokC5hVqr3IlfaKlXcBR6hAEFjE/0DdjopTgLaB2lUSyVGawg6U0yptHP
	 K7K4MNTBrch8oX9cOGLvxOOu8rZK1rFk/Q56CQFTSPECZ6gTy5KUh1m2M42bPdJSLku+I
	 26GH8LxzQrtVWYF9L8pDNghI8dsbGaxG7EY2qHQ/uDBl+t5gh6rMvXdu11d5J9bCeJeWZ
	 LB25FBPrVNOV8ax8VhhFywQx0zyaO6VszQkSKqOlw4BJMNsMj9hmEgwfY0YCKLhVVDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2gQ2Rlk;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A340606A32D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A340606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2gQ2Rlk
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f020d0169eso4235315ad.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916489; x=1797521289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
        b=a2gQ2RlkeJvhKA5rEFVfyIqq3B9++e4Yw70+uk/UdA+5PWGwaqYECUpFNeHmwsbWpk
         dEzN7qzea1s803PO4pHRFGpAAHOqAUuXm2dkdidgQKoNE5gcY84UI7eud4kRGkGnZPRH
         AkSUhWgjE54UKNIWE45FSKI3Nhmebo+mE2pdtFgXx7LjXGl25f9pwykOp3sbpoCSvLY5
         C/wdFnXSvD2e6jWeAV3V2vrbWA0WIydcJ5qrWzQQcrMuH1G85smPzs+BVrmKvMPz3j6L
         siG0vqEDrpE4iBDRm9s+H7gbJqkKbT6Wfh/D3N7SvOjA7GjJaWzs7twQki/XzNdj+yn4
         k0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916489; x=1797521289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
        b=jrfyqIuvbty3/8shkAVBLKGZePGaUL7showyRy2OV/i2JQQ3y25tLuJMRct953Hk3j
         lK1yVujO+qgp3BHiYrLChcZhykZyuGxS8y9vvYtOqoQSFXT+UyI11JoTFJIsmQcdq2Kd
         gLKAJJ7ACzYrFDcHvIfIQoGLy9s0+QU4vJsQ6fQw+niJSSdSOo8mSWcWhTv3cGR8J27f
         4TuD2m4NRR/ZFNHhaqvBJNF08IunN6w7CdSvfDsAoLCJ7q7NZTfs1wNa+cmpuiouHOWW
         hKczXmDT275vGq89otIytodB4KYPfskvu/lfN4LX1jQG3sov2/ajd9s7ZE6iNQemz67O
         yoeQ==
X-Forwarded-Encrypted: i=1; AL+hErEpeXXoGr4dMcoiIM1weRyVQ0lCt9Ij/tMwk+NB1jRw8vEnhg09XH4zjvatd15lPi5horUKYYV9jis5gxjHVbSH@vger.kernel.org
X-Gm-Message-State: AB4q+uGpd2vDeHVoSvhaulBPai9UFL2Mp/R2CsDlVq0sLnRMJ8dp4OSe
	40nztZFhE/fjb7ds3QlgMyf88qqL0eObDeYwDYud8AHH7LqUpqNotdvD
X-Gm-Gg: AZFdTZc86JYjRoTYj+8ZfoKcLh1xWdtnY2Uf20Kl+tkOMbzuDFhwuCjkxMxLzCTE4fD
	YzJazJyQwAKtYDtmEfJqQixqMRk/kebHj460PFdpFrY9z5hKu9CjXtUKdfKPTNWJZ/66ZAZjXuu
	5Ugsl2Q7KR6CUr+NKr9rv2jV91P1p/FwBTddB7Bo7/3liRTQ0QREee4YDynrDnhnbpRLazrVtSF
	GPp8+FUWzTsu8mVJG6pkwTDy0Msit4Q+eR7GT4iFO2gAjgSOvC1qdxn8VuYFJsrZJeSXvoTfAUx
	+8WxiIr83kQBt7OTkA1R2Hp+cC5X1MLEcU5wPEBtEG3IIhhkAFv5ps7LxtBsBWGvNW5luYUU7VO
	4F2bBWsEuyytfz6twI+Tgc9mpJq8nnWwMRaO9ULgro8dNVeLMNXgzKKARSE4vxeGFnb/73G4add
	Do+bhTgOyY8gcDwM8AqYufFB0a96DyKnf0uqB11A50naoZazjAe1CRNUeP3ImeB+pYRENmz/N41
	Hgcthg9hc7DKVuW77Aknp46uXgbaqdgnr8cENS8UV0L67Td+P0GxzNc3psxyc5LEnEVyiaGxsYB
	N6bE+r5cxWCn24747DoJ/aQ=
X-Received: by 2002:a17:903:4410:b0:2e9:5714:6079 with SMTP id d9443c01a7336-2f42c43a86bmr71624265ad.31.1796916488609;
        Thu, 10 Dec 2026 07:28:08 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:08 -0800 (PST)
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
Subject: [PATCH v4 4/9] dt-bindings: arm: add Phytium PE2204 platforms
Date: Thu, 10 Dec 2026 23:27:26 +0800
Message-ID: <20261210152731.95070-5-idleassetsd@gmail.com>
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

Document the top-level board and SoC compatible strings for Phytium
PE2204 platforms, starting with the Phytium Pi V2.1 (4 GiB) single-board
computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 0000000000000..a66b9b52c5c30
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/phytium.yaml
@@ -0,0 +1,24 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/phytium.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Phytium Platforms
+
+maintainers:
+  - Harry Bit <idleassetsd@gmail.com>
+
+properties:
+  $nodename:
+    const: "/"
+  compatible:
+    oneOf:
+      - description: Phytium PE2204 based boards
+        items:
+          - enum:
+              - phytium,pe2204-phytiumpi-v2
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.47.3

