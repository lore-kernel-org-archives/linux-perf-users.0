Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916483;
	b=Em7Jo1j+qPQ1eTA0ZrOSq7DSkwoT+Jv8y9sYtTw34foD1r6mV4AshqnXAEhkfZ1lPMBD
	 ND1/5N3CnPbUyXlqLQ81HgnVL+vdyL2k4IxRQMjwaDm+7+SSC70ZoLpee68H+C15yG8Z7
	 OkA7SzC1hTe2eYwnRoT6jucT0OnJi4kBzPvQnAsIRXD4qRxC6vdeqgyqzDvXQQLG9zt1S
	 dd7SN6neOMLB/R6BbypcuaBoslWK5MfnNLlS3Eghfk5LDBw3ltxlvfDE9YmjDB+xKH4IW
	 qjTWskAuPHnjSj4v4tB3ndBiCBMeOKubZDZ0Zm5mpx+B8L7KDS8dUpor5oQWk50nMjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
	b=zdKHV1dYDe8J+YP78tI1SoTm9CmG2/FT1c6KUR4b0ew588DaSeh+IwzADewzp1fOYXHb
	 341nld/y/TpcM3KUGuwWZV2MBZqTNDshwkDUXocjOqBpX+NzI1EvmzIK9UxpJrqYr9mtj
	 vt8QUn7e+5D/oTmwBsC/5FLfxlvi9HdazD+pEurSNvlfb9FK+CC60xtybFmXrU8RUvYZP
	 dhqbPv7jmLy4TI6QpiWmD2TmP5SCApZKQkn4DV0rrPkazPZT03zk55uKVRjJomssmEmE2
	 7ia54nxKKSajrb+ZQzAkBE5tgcBW4waClPV7319uXWqX2GfZGXqf/vYwq/3O8/ZNGCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xfceG/2g";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD87606A331
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD87606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfceG/2g
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02f04a426so20214005ad.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916482; x=1797521282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
        b=xfceG/2g3NGrjuz2RRoK6M1GVtTMGJRq0fR0R+YLCjeLFPzcf2ECu+A44/WAtM/6oJ
         onG18z3J3ZOQfhdjSY+zHUm/HZpS+1Fh8AUnnvChUxpZI9HbgvGBFqZ824waPy4rqknL
         LKV1SSZb7w+sEuUFVfXypjeki/0VSyphq2SOO6kobYkny4wDZjUGmu7bx5m64Ei+Fl8Y
         oy3b6dFeThTiYgq7Uu4JuR4b/MPz+U3M0GtdRC7A96BOMG4gl2UlT9z3Pelm0UP5LIgJ
         0GpH4lRF5bdjhPHYDHZBvdmzk/QuOZ8SJyBsa2Mcg/wq6VoquXVNbZgCU0qxeLratTfp
         AI4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916482; x=1797521282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGiciIPL/pPZiVUP/Bn9u3oy3LX/MkS2f9Vqin0xjlQ=;
        b=fR2tpT6sgxVy1qb3tbC/KrI7Z3aeqwb0nqSelpqspn63H6RT5PX9MxMcl7XcS6/5oK
         rn0IBiK4eqEgRH4W2cUIWttvxhj/NigsO8fYtKa/E//vUyZC12tY7T3yZejxmxZMnEeA
         XsdbmAruB53oTVy2yUQ+YQz/BygVa5+LFCvLBZBGsmy4ldh6ua0wzfftzH6zxwBEYw3l
         Lze/xVTe/v/ng+JeKFtPGxU1PZCS0YEWKo2OC219XVPeI4rROYdpms7POoQ/WPy2QWbx
         9bKK1cuJFFzUGQl3hedHHljOwLSeJFEa87dnsNLhIVhmDP4Xtm4UU5Bma5cRfFRp3KxI
         0tXw==
X-Forwarded-Encrypted: i=1; AL+hErGmnByAaypdlJXg3UXxQGxuoPaunUHj3fTma2MrmZoxpk7b11WvH0FZ79iLrv7E3d37aXdK+bcjZIbEec3IlKKi@vger.kernel.org
X-Gm-Message-State: AB4q+uHgIt/ikYLnxn2ZYZdJgID4FPIfc1o2mZvQW2WaYvuxJLnmKt6I
	DrbiBRmGRQ86CL7QH8fjHKZjZQTqemV0iKCVap523a8PSoL74gyQ6m5J
X-Gm-Gg: AZFdTZdYgDZhM+KAYBkABIScrXEum6R4DhGI+z9RgNjuZDzaEvYiavPFSF0E3UvsvDD
	E+xEW5EN88x5mI4d912m9Ytuwy3DQ9U3aMA+1rNJiiGZj/4WkHyEuzfO8rjYm0E7AM5ncbFENBW
	PeWCz4ZVjIJ5RRLPVb0UT2Hkv7joA688hHrEYG8tnqvpre6y5N+Fe3ZP2ek1DZgNxCU5gPj95a6
	lraTzCcW9atGh2u7wSJIn6iMQDUne74Pqv3HJesMwmyZmkKoot4p+JuHNEdpPhzeqDS9H6MFK7w
	fhK9CZ4F2UE1RapuLsWxD5xyZefgx97TnRX40hP01STcY7h4K8n8ByVpGl5aaJ6COuezQf2vkNs
	s9bzVUtAOu/By187/1b3SpTxB/HI4fwKCId08InhROJcE1Ezn0KSjH3N5rVXIBmoDJ1ZhGzjfon
	utWMFojCb9c98XcCGxG/DWv4lPjmDvhbh4SA7lvCsQF2avC44blW1ZR3j1iJpqsEKUlCWGGYUM1
	T1ezenbxQfjY51c5gbdEUtbS5GV5I8Dqq7cqfr7I21DZlD/Bd6c+s+zZPq1rT/XOVqKnecJJGNs
	reoVM9YPKzWY88XbS0d+pnU=
X-Received: by 2002:a17:903:1aa8:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f42c56a545mr63596245ad.41.1796916482431;
        Thu, 10 Dec 2026 07:28:02 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:02 -0800 (PST)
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
Subject: [PATCH v4 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
Date: Thu, 10 Dec 2026 23:27:25 +0800
Message-ID: <20261210152731.95070-4-idleassetsd@gmail.com>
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

Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcdacf..49976c889f123 100644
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
2.47.3

