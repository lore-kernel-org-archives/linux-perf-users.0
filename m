Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345963;
	b=Wel+Iec7QF8+lyp8VdVZLhjUl/bcEgxKSp1mg2wHBzYN/UTthzVwxRBNrDK7gewr7SGc
	 kSo60ZpphOtt1Thpfp24KBDIX6+0Y+kLYMMAnlf7uZbnsNRPEGmIPohHR6DhIQ1qKhkFq
	 jW0afbbvZa7xQ82X3XmUTjsf0vQDJkcwauBqMYtPKHt+hK8FKpRkqd4/rclr2gXUpt8YZ
	 PXw+BI2Fz9W2IuCS5OgT62wToK67gPt0MM1U5i4QU6hDSI6BYkUQoMrUuIKm8FLbW0TrL
	 Q9aOsVy/LoqGU40tcEUQhusKbx6seyKVZnLgyAs+5fW3/hRbIg0mZC/zPd48qNBPs4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
	b=ROmDMyJxlbdDPBRJJpkMAoP4mhXs31yMCBPMxMCzPzxx+eApDzTQPom3TtmG7acA4T6f
	 RdOan3bMet199AV6neR0GAvti2AfIYu6CxnQ4UJ6TER2jy3vWFKR81kOhM7dUHRoaNA2I
	 GbAWJpX7XAHYpLTs4S5vCYmVAwBBKzTIzVtoeGW8VZ2Q4SMwiku2FecB1tX++cdxdo212
	 JEXwCHib9dk6MZb8gVzian48Ns7/MonUX6/k1UMqlfm9GaGklMU2jezDbKvJboUXkvoLU
	 zbm/ZxB7tol6NleheH3y7uv4Td8c3liHK1278i3aRHDJBUJ5W7f3lQHOAyh1M3nVOnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atwMkuBq;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DBB606A32C
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 00:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DBB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atwMkuBq
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04e3bf46dso4218185ad.2
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 16:59:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345962; x=1796950762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
        b=atwMkuBq11O25m45Ix+aV9bkXBKuMGaCk0550mOYblOI2ii/Dx0QBvM3G8KNgShaRN
         tTBI9dKAQMT0uNgzPl18aWHyzpZ9lPBgsQFHkbBxvMA8DX1HxOeprZ3BG9OrGD4DJxVt
         g+EFfvg7SkK0zANKpvt9dO+3ObZ54Ox5sHvwLG56bY4EmoeLzPbDbr+G/PkLZUQolJCz
         f40iiVNdbx1cWav6sYdULpiq/vxqQrxVoMqQFhPOU82pTJeX2Uu/o7RlranWT94eugBy
         45Y2iXZNfZZNofe1gxayupopOS8ib15JFRsIML6VbDHZQM2eVsSjryTG5NWFfmADS5ye
         lNLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345962; x=1796950762;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z01O5RYZUh1DGro/W4JEbA5XERYbHgmbQ9zhgbhO+W8=;
        b=gfvg2m04kFcnLmONF3gxMhR9VhnRpB0A60wPSPX7NZlcO9/4HiRBGfDAWM1945v/YJ
         FTQiTgC8le3grTdA5dCVbLBoG9O0+6oNHjw33ep60qd7eqXm+l3SuhY2BZQQqPBf9yFt
         vcifOBORoY6vJ1gzmGms8oyX7T/PADLp4mquc+V2dNA+fsaHv1ozh67vAKicv8gSoyLQ
         oDGlRUePXrkU9q7nMuAhuXBt/GcFzjPhVoqyDbn2NWTDet3t5bLQG5TK48oybjkBrlqE
         QZdN4jvL6BE0Z0U2USzZK184TFKl4d8SvwIzpjrJpbQ120VgWv2PAgK9dKtZ9m1bbsI0
         yzkg==
X-Forwarded-Encrypted: i=1; AL+hErHbFrS42u6a9Q3klXfzI193A515pBJ45b4qZo8eS1qi5bVQpW8MQSDbMazBInbq/m9jgxfclFTiKRMNDaHB/8DM@vger.kernel.org
X-Gm-Message-State: APuU4Z+pR0xbqhkq0w3ikIL/xD791LCfDWLro9LlUS1PFFFJAB3JjrkJ
	u9fvCsI+8Q/sSkJugki+ARQehqhtc3BBnUh1GG1B+pMAQpqt2o6ddZTE
X-Gm-Gg: AZFdTZegZcuxNHk/W76vUMYw7nML5TYYB2NNG8RhP5ARPB6aCxGVswgm0ucfOXcfVwb
	DHrkgeT+2He9G21MtZ9oquaEBBVTDqqH8xXax1mKTTeChzDidf2YN2uc+Q717exWP2gZXLUqfoh
	Lx6QA/U9adi+wV42sW/gcRRdUfL7RBJ+sZG5ZsKxygE+zE0ab8vc00JiTwWw9ue7VkDeGPpu2iX
	CUtwVeWiMChvmVUpG9LFCpapoFP/OZm8Eh75nrxXPAKmsztWVcfT517CVMf0o7EmCs8pvrgJH3F
	APnEe49vDSFnVqTCRCWdTJfJPQvMVeB5RZHNk2DtgZXUvdPN43icnPSR/PAkC7tngHE2M62C78p
	72/wBqEmpxQSbZzddtZGI/+hzhfy8Bv+N041eCJiLd6wc0QsZiI1unlhIQs73g13uyuDJT3pt5w
	JRrXryHlhj/oLBtnztugOKm8+U7Q1Aq2Z6Sj8ioRgByTgQwoVQOgHhsXguBaCbtgiH3bHefkjc5
	uzom6J0rHoq7krorT/H3Dasf7LvG1PHtwGeJa+JP9BN3vfCuaTLabyVSHNRfrt+DJ2u2E0ZvtR9
	8OMSbV+5F75OfB04QOhEGGpAhvW+MYmVm6VnxA==
X-Received: by 2002:a17:902:ce08:b0:2f0:3123:8995 with SMTP id d9443c01a7336-2f1ba164a6fmr2643695ad.22.1796345962151;
        Thu, 03 Dec 2026 16:59:22 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:21 -0800 (PST)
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
Subject: [PATCH v3 1/9] dt-bindings: vendor-prefixes: add phytium
Date: Fri,  4 Dec 2026 08:58:57 +0800
Message-ID: <20261204005905.29740-2-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..374568acb2 100644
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

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

