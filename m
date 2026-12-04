Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345994;
	b=JaoHaV3bBryUya0/lwKNaMdWqT1DJC4ekiIYdIH8Rcnsoqr1UhPHxAoDxdJ0M2jm1UST
	 Y0DrYQMRnbN0ClfAg0uV0JLbL7rdItAjflnsxXyx9U9/4UMHkyEkivVsvIFLhXWvdRPMp
	 iIzxyxbebAjFMIgS3aNtMpQkojXzmaKB/hZUY/ILGiwsV5X8rloGXGj+l7MrGYtlGSdjD
	 HhuytxXqPMs6riEByGqcJ3BRm1c7xVzbB199HGsEyeElMV8ONkZSCEeksipaXAcLTWTo+
	 IJtscfzOTQVO6N4Xf81kYLt5pWmEJJZH5ifqt+8h11cmDOJf5ynckzk45yN/0xVCLsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
	b=YeU11xUjlqkSAD0S51LTvf/l+ckhgeT+DQbNchyhqi/UieviDpNmlt1+uwtCkpak3FFH
	 YQbuXOz2w9hiqIStF8SpkRqOaWyzrY3BaP3i8r/YekZEZp3tWtPW4eTKaSRki6T361nHV
	 HRaq4H8QAZ8kWkKhjyPbUbeOdfhS8GvuBr5h4cBGmU0niaupqi7U0iO5/b+DnW4fGRt+X
	 H/QhQ9g2xKN0t4O7iUbSh3//tyboUdUMZT1z8R26drVqWmLdY2POSltr+IBZEBfVSwIkI
	 QqREFTRY+D6YSWdVJnn3vW4LOGvBeD2dOoT3Vop3TXkdir/XCKEC3CpTeIfeRBc6GhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Zdi/hXHn";
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F654606A333
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 00:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F654606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zdi/hXHn
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0621eec70so1419205ad.2
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 16:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345994; x=1796950794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
        b=Zdi/hXHnfh2cvJz3rGfS4mavCnXZaWiqkqEIRwvUUhwXAtz8QE0Dyib6bDVn25xPSH
         cp+cQc9n8gukF7Kn/nLiqvR0B4kAKTFlf2VIiRROiEO03Q+xMrOcmE2tfLD1MnT8ziQQ
         dY2u8mqm3ycCIf8K3e+lz1ralvhVKZ6R79XMA4hHSZXugWEZbCDxp/cH7fkN+UI8KsyS
         bYe9/LUV/XbwYpYkebAsmhV5Umz6CWzlCzr6vcaCNTpFlb5UYpAGQ2z5dPkhqRCa+wLC
         fPhzzvfabMRXxXgltuqrtH2tzdVKYhu9AWvhNGcNzDJc6Pnu9sFw+Gd3T+zEmy6z+K5x
         yJVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345994; x=1796950794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
        b=zlTsGpO1Oa9xF/qk0VPrw5V/Z4XvFyfLgVY9VxEN4W/PJIjINQEkggH4ovqm7xs7nM
         L1Ty2DeO+N1ahEmJ2OCw3dzNTuenCHCDJRhVW+GmtjD3/zA7g4+Q1vpnDxcc2XcN+YmE
         spa8OQh2Fd7X5BKADbq/9iS2uuKTYR9Edq9KOcxlRMXv4VYXeMwQ7kYeD6w/nnxaxwKz
         aXiACXAw2BZLdnivnk5Vt7g7/vn9zIX0VYO63Tj8fs9SLiDYDGuM7D6nZVY64qp5WfKt
         BY08kOIzwzW9xUW2oNaWi4GIe/Xi6t5rgDSS7zCooS93pS6KaNiJUi2Bd2wmzZ/U4Gla
         NPqw==
X-Forwarded-Encrypted: i=1; AL+hErEpZyiBFW8RNO/mGql6fEkzojJwj6Fi9sTnQUoOPQANaaape6woL4pChlZ7Hyx+Nfkpmh/HbEIRfjf6FJeZtLtY@vger.kernel.org
X-Gm-Message-State: APuU4Z+F0WDZlABQ6cCg+T6bc7M4Kqpu7IkjI7BsbaK9bITcFESmiJDv
	EhFzkX0AceDZxypnZ1Ls2tXrYfoIsLN3En50QSC9rjSfqFx7S9nYkVfZ
X-Gm-Gg: AZFdTZdrneeYrvOx8Tf5W6mZE9Xs20CIK0whiFJWGe+dF5ZCelzbT+rYH/WOjcCgWBT
	NAOATadTfFi4g/9NWZ5XdFi8ojQCJ4e6xwzz548QDMylINi+JiZZyTPm06O/ioVBCVepPoKfBgx
	hbGZNPdloPpaqLSQE4/y0Dt0rK66DDHwXl4qMDIiCAc1upKVvkcr2FQiohV8Dxs3GJzVImCZK0V
	WW/OYGodWiE+MNJTg0pZJbIC+d0Lj7XIrhjW8baA+CZBM5zgcK44iqJs79GDWdtpg38bhV/4kZ5
	guyIhQrGxXj+5gdswFjSLmTKTtWUpA5VlWX3Ad/QYtrAYif1AIrR8jRc9YwK7j4yYl7UA/3kmvd
	g6+LC9S1o1u5kJ26NfEeGB/0xPIJkaoztS4+pGvgPlT5pc6v/x9RFa0lmvMFPBuT9G+Bj/DvRth
	zN56biejpDY0qJmUwxr4cDp1p6tzbmdL+fUOih12ukwE7Y/LsrtWzXQ69go0iQ3YUIXVX/RJAWN
	6cDDTblN45j3xoE/ZZVGv3LEsIR4+5dwgyuxXpFL7R/LPd5ulPynDgtYwwTBSb3llR2ekjMbRDR
	y86s3Ci/EVmXGv4FRLvlY/JOEArzdqSA/tTB+A==
X-Received: by 2002:a17:902:dacf:b0:2d7:107c:917b with SMTP id d9443c01a7336-2f1b9bec464mr3476935ad.0.1796345993684;
        Thu, 03 Dec 2026 16:59:53 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:52 -0800 (PST)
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
Subject: [PATCH v3 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Fri,  4 Dec 2026 08:59:01 +0800
Message-ID: <20261204005905.29740-6-idleassetsd@gmail.com>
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82..bea5ebb5ac 100644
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

