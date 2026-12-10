Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916497;
	b=yNPHG7bBJqzAy2uCnHpIOR7h3BxMiWHc/9MvzlullqLGdZxdEYAli+fC/vZOo3J26GaB
	 Q7EOSOqj5LkD5zC9+biDl82TCCOXc2ikmV6od60i7tg6Uhhg1Uhj7OxiSRJDe4b3IhqI0
	 79rzgLoqxIQ/OUJkNMFUNwl7zzDRHiXtWONNUI1UU8lPmwTlnat/2GQU7gdC1r4Z3Py7o
	 gJHSLa+7g+i2ddrN1ahu55qRtLqSs1ReIUHOB4uMWdEJZYBjNoD/sjhEannp65eEvnMEe
	 Zk3oNrAuLH+8wy5B2StSaqhxtHRRVstv+88P4YGbp8iFfE2ocKPF57BI4sGS9yFPTRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
	b=SGMABB2enJWWFItR96XcTd2jUgJS0Px4alTej6m+zRzn3k2Tixnc/iRaGD+Jkvvf17As
	 tFEJS9/OncIjEscjPUSGNkvnS7pZXEJN0fuBRRsQXQSUCOy79/CsjU1wLjRLh7DTHspri
	 NQsDFXB1iAy1UtY2ODbe83uEGhnJOFEGZeM/MjMI58ogsBM2GtgbhsOICTNO222rgM7A4
	 v+5v3CHjJnjidhwqC716jKb62FooNJ1dtC7Pb1WzFqRQAa/n7AI/h2tOUAx2172006kIo
	 bZnNFaJdqjdzx11hkmlit/MwZvGxZ/R8/bNpI95hfZOAvd+aB9dRjF60e4XsU98jAZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvPOTWNY;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C412F606A330
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C412F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvPOTWNY
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f037bc348dso19228025ad.0
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916496; x=1797521296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
        b=GvPOTWNY/84nqvXemhPILmOtZpSe9y0Ko6MGp1hgfuGBwosmrEq+CqzxKA5uqhU32l
         YP9CWLaKDIN/x50v/BD+0DpDdXxy2KlW6nATEiskFG41o2DiHxcZzU7CnOLGMhsLelZm
         BgZtVlLVneqLj795A4ptslLFE4sQfl06prxjaEuQqJ9qS0ITDsxyhOFwTWbtjsFMIHsz
         evPFEe7864jVUS5vNk5ENvA1r2WHiUi6lo9GEV49oRtECKE2SOvhovOfrgDfiF7MBYTV
         /VzFNPBN339IYUzykhm28yrBz4Xk1HS2CLseMbjEJbmFocV19GuAuDqgwo3Pi5eS1IC7
         03JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916496; x=1797521296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z74NiEPyYDCLRYcPtomtUjt3aqwXQQbSi1CXw3BSYy8=;
        b=gtcZhEVP+gPg0qM7YT0zm6mcn1cPGZtF1j+is4QpGVua0wNZTsjnapN3CpesH3PdWB
         bRTJUan5pxOCc3U8lssO+VJE8dVI2D+cnFHWP4IlnFxi+WGmWr3DDjQAqanEUXHkUPbj
         y65fJ+rASFO7/9gZfvzpQFLeo9GdPxTndGpsm9PWxtkw8NHowzsp+l8ZnR7CHa/3lEDo
         QJ9zDEUhd3RPUJzliXi943vz5LRuIhT70+iTdniktRrYln6QCvqWSiZp8tX4pKo+kkq0
         8ww8SpoNbTEz1R9lnYSOtYQ3ofTX2oGXtEe5MIDDn4g79F3hcJJOSD8hxzF0wM+SK2gX
         rxTw==
X-Forwarded-Encrypted: i=1; AL+hErFlG3y5h3gpGZsXV0O+eoFW/urlrBm/x58lRmBe1fucvuV0XKYPBpy/TtETa6kX6Bs8VzhgCsZ76T8+dfPLsH9a@vger.kernel.org
X-Gm-Message-State: AB4q+uHoJJtYoT4kcWjphgUcG4e2wMOO+MaDlrZNmYUchYtheBMXPo7R
	6vsJ/hHQ2VR9autT++6dgfDtNIbUIzdqxwJNdN/c+YXB/lWpHqqcVpvD
X-Gm-Gg: AZFdTZdgGvy423bp5SSdjrMnqjqC0IL70JXLoM+ro3X+UswW6A6V+CKgCmHbKY1Z6OH
	hI3QqOdzMM1hPcJ2GqB9lqyiL0XCmqQZOMeh0uTkXej476Yw6MPAF7Ivokmhl9/CsiiT3ouCp2i
	FjgTc2r9gmwSpDSMfnReXp60RwmZ4+6OjRKRcEA8+xgMoucvWigt1jL5ds0r1I3elyUOQkakNO4
	9Wi9Vq4T+OvQzsjE36jI9Z9/5VRiMQl1P8gylvsvXtjxGYpz2/VXZmoF8FPxY/GDuHatqavmFFg
	wP4tQtsdggybcqq9qw0pVgxnIFG1jlsJsmq3auvVhFEA82TurM6ZbNmIN+T9yuXxylhDVg8FdG3
	wPC6+CzWfSGOEilaJdZhNtChVe/lQuTlKg2nMQ2i8KKK/+WZEN8eqM8SxoEF7pR1IsnDo2BtBGj
	fAoMjhGGV8/ciTfW6WcmjRPsL/2v2KnE6FVNfERQS0Y0/btcDxCjCJ4RNLrrvfyNfQdGbBAGBYu
	ajCi+QWgjDrei2MP7udVEeJNfG0k7/MSPc8zupKbZ7mMWQ2sNi4isWhXCeGHYlvstzjpfIYHTUf
	BgcBE3V6aW3qSUL3vgOx7vE=
X-Received: by 2002:a17:903:350c:b0:2f0:b56f:d865 with SMTP id d9443c01a7336-2f42c54e7dbmr74670515ad.31.1796916495951;
        Thu, 10 Dec 2026 07:28:15 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:15 -0800 (PST)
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
Subject: [PATCH v4 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Thu, 10 Dec 2026 23:27:27 +0800
Message-ID: <20261210152731.95070-6-idleassetsd@gmail.com>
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82cef..bea5ebb5ac874 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -331,6 +331,14 @@ config ARCH_PENSANDO
 	  cores for a minimal latency/jitter datapath, and network
 	  interfaces up to 200 Gb/s.
 
+config ARCH_PHYTIUM
+	bool "Phytium Platforms"
+	help
+	  This enables support for Phytium PE220x ARMv8.0 SoCs,
+	  including the Phytium Pi (PE2204) single-board computer
+	  featuring heterogeneous FTC664 and FTC310 cores and
+	  integrated platform peripherals.
+
 config ARCH_QCOM
 	bool "Qualcomm Platforms"
 	select GPIOLIB
-- 
2.47.3

