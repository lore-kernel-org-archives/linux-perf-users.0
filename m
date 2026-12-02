Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200261;
	b=j7zSTyTU6R/aIdva5XW1WI0Q3hjgQcJ1A+AEFwiXv2ly3mtpHtf6qPBe7/0bBNFGMRa2
	 Elx1Fb9+moT98WKte+2JP41r6tUN7LnCGMzhWC7q1QNNZJhp0fYKsAU1+fvQLYNcUbc7b
	 68lkQhWtQrgO5VajYtv0BwJQBrWHB34x071ifgPFRNN8e1TfEbWL+uvYsiOFW3K7Zm8s4
	 2TZ8HQD7MbzefjLVE9xu6m8JM93iA30FlzOTZqTo60txqCOmeWqrZn8Ro8LScvJ23yB4F
	 L0O7mzrR8vjz2Agb+moNWU54U6zUARdooCPFQ7Wy4InKUY+mLcweMvYcvNBp3PbyoKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=;
	b=Dj8Cfl10tWLKJna2C+RuHZUyAe3xN1G1yasHlGXWuHTqOBxk+Zbx9ONIpJcz1CRs1BjG
	 hw5PolVM8a7Avrcx2pmeIxGsIzy6nENc0XbLvdFH0YGaYSPxhlrw3wjl+t2vRfXAGNXGD
	 sSqeSV0Y/8r1eAMlPtn4NhopETsk3w3zkQSfGrfFzfb2hX6jDwiLX9DaNOytnYiWy6eAM
	 V/snXHaB9+rDFWnnV8LTvshWF8hy2o/uS9ZOu1Zjpz6VClVRPCmnvAXEoSiRzB8+bNQ42
	 V53l09Dl0nbFR9eDz1idUEvoy86Mocxe1jzm7csp1QvAo/MntKq+HLdXDX2+R9E4IUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLz95JGa;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A2A606A680
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A2A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLz95JGa
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso6216676a91.3
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:31:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200261; x=1796805061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=;
        b=bLz95JGaqz1lvw3bm4oKsL8mVXjn+YXb6jfqcSnpQCR5J+D1xbCn+v0o37xqo/RNel
         LGOY3/vU2Y8RTH4651jFxvlY2EaYj+yRyo+1p/wpA7PgpRo8BB+ooC6A+OWLZ95Lu7LO
         PcN2oirjhsq0YbTgGP1bnqRf2oeleMP6DU4bY22Jt5oOqUye/1QDgdPiR17PiWo65eyS
         knFV29cERhFi7iXIaAbA2IEKvu/IjBEin656mE4Bc5tBleJBV+CeUHxsAsCR+vDYXuTv
         Apw4KkEesObEoUkW+CTppWoFV8UCZ2OQmUesBQ/RViEa1INU2YQ2ihPrypVHV/Jbb8zr
         eZIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200261; x=1796805061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5gszBpIRSUaLeVeYa9wKqzdX2FBxljm5NfcmKVf/pYc=;
        b=pl9zNkirD++k4L8SpTukLnLAQbaN7j7e4EKTe+DCAORJPuNZtv+KzqtM/C/02x9Zov
         iNFdvgMKAzBWjM4c+I5qwGYuytPKvcUuaS1Ys0VSTTL926UedeUMOyk4k44HUb3c01Uf
         8zTjiC12M+A4tf5BgzCFhPIq2fr6P6TraTR8ebNEnTNG+5D0ttK1LIA0wSQDnROIQrpi
         oExIW8B/mmp7/k9B0/n82Nei/Y99TYvsmLkMzyOpvOw8GLRSwT6iFqwP/TTw0pI5WkM5
         X54RbYccFfr+Sy69ABfOphfYB8NItw6DuOgrVo2aBQzXjnBf+oIrsgJKt8sH566o+yNO
         yAHA==
X-Forwarded-Encrypted: i=1; AL+hErEvNejGRZMNiOB+sBReKtCbHV8Oaqfk9r7VfqP+H+0aLQ4/IDGLgoFVHvZt7lS2sVVE8U6tSnaEzvDmy0QiRjY/@vger.kernel.org
X-Gm-Message-State: APuU4Z/Pdw/s2khY3z83DvgWkrC5gLQ3jrlMRCsnRyGKDYdEqvFDVtF+
	ggQOLO1TPPEP+q54oxlhRoGLPPu8EJWLARiM1XCVcGzaeidc46IQIN3mpicFTC9sx6xMow==
X-Gm-Gg: AZFdTZeXrKX/gRgZU5YdtuwSMD+B6RbtjRY0VwfCzkjDjCAcFYQ/8R+Vxp3a9AXIRga
	INiHeE97x+H9Y7T59oWkKnuO39wEy8bQK/mmxbJ1oaryrIKMlPXxSqah+QiauJY9whTNJCigCgI
	kviAKfTi8sxhOD3KJvFMLZ6AwDyk/vgNy8SDLk3SwReUZvW2xaIBgY6dqUKYh3tbRhd1PGz6nF0
	GxgLEXgFn2PBYb1wtbxjtpxI0SGiB/OyluwyIdV2OUg7nKy9oO6SMzkgE4Gu/WgvMmtqPyErbka
	K9413A9wNcfhkCH2NICFZp8i/AZPf6D7s1kMi8dE1CY3U4wiwnL30DGQWs/nxxA219xMJ6/JOji
	OvzkVggA2+mpfzOZ5nqDNZNHGr/aW1zFsN9Xm9xYisuTz0K4Qrx8Qp0V+6zJvc0ck7rZHyrVpg4
	h2Ql9ugCckMx6Xw+1Iu5k0WTgd9BTH79pOoqYTTXfWXlev6EAUr38/sSTX6KJaO6Z35d3Fs2N2x
	UN1JZEfwGmzTyA7nhQz20LFg5AjPxeaTF9w7CT0EFX/DbnvZj2ZH4Mg1oT7tkA/y5xW6m689aPN
	WUnvYKgNaVuIsm6clswjlY+AeGHIuxhM8nCK2Q==
X-Received: by 2002:a17:90b:2b50:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b41c98245cmr39743851a91.62.1796200260703;
        Wed, 02 Dec 2026 00:31:00 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:31:00 -0800 (PST)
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
Subject: [PATCH v2 2/3] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Wed,  2 Dec 2026 16:30:45 +0800
Message-ID: <20261202083046.13304-3-idleassetsd@gmail.com>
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

Document the CPU and PMU compatible strings for Phytium FTC310 and
FTC664 ARMv8 cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 Documentation/devicetree/bindings/arm/pmu.yaml  | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70da..658da1fdc4 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -206,6 +206,8 @@ properties:
           - nvidia,tegra132-denver
           - nvidia,tegra186-denver
           - nvidia,tegra194-carmel
+          - phytium,ftc310
+          - phytium,ftc664
           - qcom,krait
           - qcom,kryo240
           - qcom,kryo250
diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcd..49976c889f 100644
--- a/Documentation/devicetree/bindings/arm/pmu.yaml
+++ b/Documentation/devicetree/bindings/arm/pmu.yaml
@@ -79,6 +79,8 @@ properties:
           - cavium,thunder-pmu
           - nvidia,denver-pmu
           - nvidia,carmel-pmu
+          - phytium,ftc310-pmu
+          - phytium,ftc664-pmu
           - qcom,krait-pmu
           - qcom,scorpion-pmu
           - qcom,scorpion-mp-pmu
-- 
2.54.0
