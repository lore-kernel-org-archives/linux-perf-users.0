Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916476;
	b=Dx/JWKcv1SG9Q7yh63K78tGGbs6/1zd+S6gQAm4UDh8GmzVK5GY2IuT3+huRRPYJypOs
	 imTajZEJVlnJNIWvZPPYpLiLx+HW8w1v2BAdYqhkSL3zIoXrvOtH1vAOP6bFt82ESBQSX
	 evj2h8nO3uw/jKNW27XrVxIy1ZYwkq3G69t1r60HytGq7Q2SL0BzyHKW1iHkOV3VpWb3n
	 9VOe+LsmF+gAvIlcm3rLLLCW7M2nYBE2VtYouiSiKbpX1oCsT5MebFRKTW6bNkwRLMKmj
	 zfi4vWcuh1YCDIzLt0hRY72to80vSIxB+JQnAEH1oLtVbx11mQghkMuMdIpfAScfxoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
	b=PqcORFPSr9/od408OBSydUoh/kjwXBYRh8efPWtvUBuIOWqbLqlKWiYRUeoCCmNhGdf2
	 gqKYJ6QDOX3pQ5eqSZes/OzOnjgGIr2qT+PIZz3LSUCiqNl8mlo9N3gQTocF66HpvfJRj
	 pJCYW1UDiQDnWekfgQpuR6stKXMihBUm+ifS+qGDBwQPEfAqPQ/Evxr8psBSNy2Hw2yYT
	 emVn7rLoru8EkiewMJD7NJmGv8evQbV7tAUlrsIB9wOYBDH772vLiPgQtU7DpE1Vcvnpb
	 SP1e3dTKLNCJTdmOjNiIIOAMkK5iU3lI6gmakPrr20UH0UIs8erzLTHcVhQzAWHJbGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kMe5yE/x";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AD6606A334
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AD6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMe5yE/x
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03920c477so17361735ad.2
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916476; x=1797521276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
        b=kMe5yE/xzWVRoDw6R8euNZGtN/Nb+nYNrQ+qDOTXw50cNHGdjv8Bu8Mic6GBEmyBD5
         OaxzfdGZPiDlUM84xIKWbNiEvkgNMB9Jd7kHrz0M3sOG8azeY7Gi1j8TeYOnxx6yH7BZ
         zezbUPIFPPvZDMN8uRbaAc99kaYsRy9HRceU/de4U7lNzrhSKnsyugjWXqWrkCjaLWtp
         Cf5fP2exYOlOYEfenrycsdV0O0JFluleqgJdCSs8X4zlIgZuEPmnFdn3PoTErWTObR3A
         cSnE/Gtx0IrubBmoWZtTnDpZGe2a7yqDV7MlVSbH2MfI26YoLVFifMSchzZJo7aG2ZcO
         qgGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916476; x=1797521276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSuOuQtNRCXKc5UXP6pLjqrhcKKP2wK1x8u006aU1rI=;
        b=roquqjDQj8Ybtyfmek2z9Ty/l8i0fN1Xag2ZmtevMaMvUGkryt0NEMZZQMen+KR5/K
         a9/7PWD6wtD5VDp5FdqmwJXc9Mvna/ymM4tf5SMhyb850RoN9BKk+Hkl1ZOOTachkOJC
         CSYk6i1HT9GFVJtzE9ayxxgVyUFaclnlYiVaPZqd8LVySwPFCgDDDnWUtrNyxtmYXw6A
         mY2F0f2sT1Mzfq3fLAEulT6MBHm1FdF5yb5+hfb5JDMGHmKVxVMaiY/uPz7Cszd9OdNb
         N7f+FvV95PJ8fKTJpM8xOvJY1yWno/yBUDCBCCFVlk9u38OVmJsORSPrmAILDm6Aw0DR
         1vqA==
X-Forwarded-Encrypted: i=1; AL+hErHoZ+DSMnBkB4eSfMDWppulZodRiJSUAwISAPQ2078kYV0M4pVk7BjM4hIXWwWyY9M2tp1aocVu+swn+eg1Fv9r@vger.kernel.org
X-Gm-Message-State: AB4q+uGVBxG/eznpes/pRfh0muUthn1RqfisyWcnanfpV/CUmhAAKGti
	gksY439DFoc1tNpgAL+P/GO8KIK4x4kg0ZrY4Acs0BmOfEIsGe7Pd3DskV7DVNpudNp5vw==
X-Gm-Gg: AZFdTZcuIPays2vhsziMPSTfWYxa++MWLWOLf6OFZV/s7aVYa3TmKGvwLp8iqW72O62
	PnMw9HCrt/AnyWAAaJbPD/dm95IOuqlzGd798ZxQDI/SYg0e48/zs7bQnxhXkWyC9gNwE0EcNsf
	k9Qd3L27WC35N/HMCXb4mymid+XZE0PuuQBnsAk292PvZPFYgWaKO9yFgeGM9q/cBDwC78Rr/3C
	KrdhRl+BLcJURCSzVIDUD9f+WYyO1cHsSy78iJ2Mg0NcCz2ZJkl3yiqseLvjSmCxix0gWyYz7Y5
	4GomExcft6eyqIG/lS+3uQjtczAG73blgVvDaSok5PstfrVYMyxwVXibqK22xyIyHXGx+cx7F63
	iWckkDt7Bc+KozIyab5It9WaL5rMIOgI86PC2/VIqri1qNKK0ghcOf6kWsCSAKaz7Q4/3OppfF2
	Q7U/5cWHnzrkA0CkvB5vW+rB1SgmqxgUibkO0yGrzYx1pX7/ghBt6TfhMNaNCycRyUn60zYCg4U
	eoi2kOrGYFMxHZIxG7temjGW1D5s8P2yvp3/c+0Am9bOuhDxzcSydfnE8Gss3wvFRGrZxAnQEsr
	LdSxxMmc4aBy0ls6urQOETo=
X-Received: by 2002:a17:902:e5c4:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f42c42aad8mr70175385ad.41.1796916475809;
        Thu, 10 Dec 2026 07:27:55 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:55 -0800 (PST)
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
Subject: [PATCH v4 2/9] dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
Date: Thu, 10 Dec 2026 23:27:24 +0800
Message-ID: <20261210152731.95070-3-idleassetsd@gmail.com>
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

Document the CPU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd9..658da1fdc4ff3 100644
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
-- 
2.47.3

