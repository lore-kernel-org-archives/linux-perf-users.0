Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346025;
	b=rXO4xdtZ842TBW6feg4y9FT+UPqfNs92qrEMumfbnlx1Y/xrTiqLHCPM+PQH4V7DW7KZ
	 jt1SEXPgE8eUc6DxzXM+zP533Fb7IT6rdfQ3LsFn9hOUw/rV98Q4yvoP+1gWukc2KYQdU
	 5pGHeTo5zZNWYp/+HZ32X/CLNDrR9XoNh7+Q6mU7ATfa0ZRycaJRT+v2Q9G6yiSwMRZ7N
	 CD+A2rmoJ4t8JbKbilodpWlWOjTBtt8cvEbZErinsE6Iai5lrzlUIhCpZibjreV2R8OgP
	 uTYZI9i/CqisKwEIM0Z12NnlGu3Dkc/9loPHGqdBUFg3qpdbhoyyWHIc+h79zQXASqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
	b=RNM2E7tC16lzvHp3+ZRl+50qcS62i5w+1HFg9tvt/WapAxiVzB0qUISgTCezTjoyrdol
	 LR1ebsECfWKfrs3YBEWPFuH31k/Vgf+3i8ysa7gatKa/sb8bcDKcblzwuj8mcXJEhhpCQ
	 kjPtFk+0HX652UnQVamfQF7PZ49gMoML42reQoIQMYj309Iap/XeJHv4jrSH4dVejTOKm
	 yfvd8fx75wWJJCS9QoXVB7It0cm1UpBvSBkguBDH7GHed3AsCsxReAjbHriP7R5myQvtU
	 AhzYtJZcMzX6zLfMQp5WDmwFQgv6+t1uucJUfaFlrd6ko00pVv3bw3PaOQWiUGNyA2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r9/KzUvA";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC89606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC89606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9/KzUvA
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f06ff94acfso3295245ad.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 17:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346024; x=1796950824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
        b=r9/KzUvAXPFfuEhgdln0KZTa19SAuLCQDhb7aH3rNh55XL8Ph16tmRaTKSJWT1b+me
         6jTXRn8mXhDTipiBAwigc0cHDlRfmm4lyKp91OgBM2nxdUDIdF1ksEgegqqzTFj/QP+X
         E9xUG1COBcL0LAlPDtxAZThB1qBw6fF3MZpxSPQ1DGbD59oGQ8V4Ne5CEKCdHuRQWoLr
         gnP0x89jcS3ifBH/bva8iFIMwRQXCHV5q0fBT2rOfgsLLIyYXF4lLbVeNleCX5vWNDmw
         MPEmhDj/aeHE5eB7kX6ELK0Bav15Z4cMMglo45bSuZVwaQizRLxu8X66sLouUBz+gyKk
         NW5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346024; x=1796950824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C69BU9novydddqF4OXE9Xj5An1vLF7AzOKP2cOll+w4=;
        b=MvqOcHPBQ2PPW0qVLaUhTkxt1MfQ+CJeUNKRegc85QjJJPpxDNDRBsZh6assWatff/
         SW8AMYY8U/6p2OZZJIaHWfnhN2niAkYtaOjfy7X5Lbx861OninsvZR6qmjwepJDKF0mr
         fhMw9uRnyYkCFAnupoAWrjwVEsDYCN58/wZRSG2dosjOsGAsq3AziufHLiaQA+9ogZb+
         svs8rWWhFFxUUIWAZ7FpFl/2WXfMEzyZQeNfuJhn+HPC68gVJy+qBG3mzhW55SSYUvSo
         kwaT4LJbOiEsD4kbCzL5J16vVZiqLSYQQQKcEzz7pqoevoz29vuPkWTLxmcEJGCa2tbe
         z8JA==
X-Forwarded-Encrypted: i=1; AL+hErF+q55g1gcv+kcxTM/AGkq9jFkdJ6MCKJQLR/OY/9uepLCnLTYsBwDU5NrTzGwR/4tuQ4fdwnPz6dgmDefR9cai@vger.kernel.org
X-Gm-Message-State: APuU4Z/AlK1eXFo/VB9oH1JRmAbfGgnSn7TaekE8nXz189Rd8J4O73QT
	G3YXef7FnnlGncru+14CgBa2Npq6mjpBmtnNWcDa/hiGObUE1KPwK2Jd
X-Gm-Gg: AZFdTZe4j8tXPkCttVF2qMoqvkPICf8l08IOJddHydf1DjEOhRPsdInJgQ5m13nlOzf
	+E8vx1VbH4IbcaZ1A6GqlHNXtvQfriZKel8PJYlrRvTNXq+8Irn7vxTGPjt9H+0OjF+//p7wDtW
	FxosJzuvLUASs2tlP+dT5TuuHcxNKCR0AHiXUu9duUY3TkYxIIhRzeFaPFW2PdPUcLu7O1MnyJY
	r3/XUVF2jaFKCvLZt/tLlPk8Jc5Er6yKwtJ6ASEyHU92NlVc+lMMde65AD3y2+zNgx+amoqBEyj
	UtmeZ4J9KmIOZJGiNlff+NyU02Z8uyDBMbY1ObWQv3DeYAEDlFIkjCdmDh4Elqy/tRNNA5BISok
	uPKJfrnAhEkd7bnGHlXCaLoUwnbKt4vttEFKYqntdEJFI0Bw6LQx/GVk8SaoLRempJcE/idM2j7
	M3ityjTJMgR3Moi+vK5c+ydV8aSA0T8yub3tSmLmQOrRBLEvnxn1pNErmBQZg3oNQvgiVewriXX
	XefheusIludGlSV5ItibLYwiEI8mhrWu1dcTXlcXnZLe5NDdd3T+ufbHIWwhQZMImaLRQd/Vf10
	9AxtXN+UC8aeOBKGerRmOetNnlVVtAiiINDctgI6qtbipj++mXvA607hCkE=
X-Received: by 2002:a17:902:e845:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f1ba1f0437mr2793715ad.41.1796346024231;
        Thu, 03 Dec 2026 17:00:24 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.17.00.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:23 -0800 (PST)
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
Subject: [PATCH v3 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Fri,  4 Dec 2026 08:59:05 +0800
Message-ID: <20261204005905.29740-10-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c..33765e001c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3463,6 +3463,14 @@ S:	Maintained
 W:	http://www.digriz.org.uk/ts78xx/kernel
 F:	arch/arm/mach-orion5x/ts78xx-*
 
+ARM/PHYTIUM ARCHITECTURE
+M:	Harry Bit <idleassetsd@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/phytium.yaml
+F:	arch/arm64/boot/dts/phytium/
+N:	phytium
+
 ARM/QUALCOMM CHROMEBOOK SUPPORT
 R:	cros-qcom-dts-watchers@chromium.org
 F:	arch/arm64/boot/dts/qcom/sc7180*
-- 
2.47.3

