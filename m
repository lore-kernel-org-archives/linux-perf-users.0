Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916516;
	b=p56VbC/1Yhu+3Q5IN+8zWsF932Fmh1OZpwaFfYHc/9CNdK3xOWf5Hkxo393RZmfYS6/l
	 0lrbs1pnMVLBHZBmmeHd5ggd0qS75fGJj+jsoqOzDOIIJ/JwZDO4TDaUJ/2B2jAgqD4v6
	 WMzb8xuWI6Ognl9KTLrlYH3hFoJ3i+ACFFdwlF1kJmfIhJmEman/RNisiDAg0l1zjFZOX
	 7bbjqD+cdiwRnQBdvg1sYYZs5wEdEvDU8Up/ON9ypWO7mMJVfRWhjAvoU1TQvoKmZU+sP
	 6yX20Fjog5LCBcuKX2mB7zIn68fIe2Xv4IuZteIUL670XntdAOkDDMD1shz5C6r8epg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
	b=SgrJ3aAQcE4IZb3LbB83ent8MdAsM6kLt9E7vYLZBRts/7zoIUvKRWC5vUHNAq9Bx66S
	 wiZzfxPK/sMF4AVABPeYG+y2e2GCY67v7GWTxTDb0tSyRqanbyM3+tKvYCi+mrN2iOqyG
	 HeEBhLf8lIVejVpwa8JOE73HYR1spRQnsJqocjnYj6IqeCR0iTMnXSNFH40LyVgk9Kp/I
	 XPOhKgzYsXoCrv9OuB4Bct58vLvFr/CIgalP11LS8Pn9xiLAmZKPcAwx0Cqfzcjwemc5f
	 DMMW/tJyEOgC0gLpdSCmvrnVQIPJDdJ5gVKlPdsZ1JA2a1dSAnfBKAZM7sgzq6mfkgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlZnCm1w;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330F2606A32D
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330F2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlZnCm1w
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f045b921caso5208335ad.3
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916515; x=1797521315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
        b=MlZnCm1wyb6Rvr4orVZI5ZT2cGtZ+UNfHUgnP9Uo2nw02pxp1MYsIBUDUSIogwkWOi
         VwsuSh86l3iIrpPKyVerk4hYXzZ0ejlS0r+OYkRCBaAiK5AjorD4MkZfBIt7InUtoxhs
         R1mgiOfwzeT4bYtPIXuPHZCaUn7PZO+RYB4qKUGAK53FnK9bxJfBQ1yRew9YwsR9ct0a
         6PhAbFT3MBlRIeKt9Ko8qpUz5QBWeV48g/AO6DwTwovAjKZ7VxpV6fCFgK6CuEi7o7SI
         vsFoiEERs8qjuZdzDzanFEMxbFRB9UQkVPXcVGz1NfUSfvncOLlCCKS+qCKJ1OmuWxF7
         nvuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916515; x=1797521315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
        b=bKckHQJAIsTWQVEPh0FspeDZbEkWTIu/AQmeCuNL5ywuOkXX1zB3ruT6nV5lB0UaSW
         i2fVZ+tUgHzk0nqQ4g5CI8q10KrfKNt41sNydLI08onTr1vHzaTgNgfrj+h9knPYONyM
         KSCODIf6uxl+WiRVXiYiaQygGTMVmgqN4noWX5HoNO02jhX+ZFjomyAw1MgpDtibuvm5
         PayEUyPMWf1XL+kVRKSSNzOfUXDZvJBEs1OZVo6EOidGg3trpOLr35c+SLGQi/U+LZYF
         L6XJ91CCnJRbpUD4m7t5nK/Saitbk81IGGoOJjpFWB7hg50Oj/HDD9iXB4rTf/8GIIoO
         Rw3g==
X-Forwarded-Encrypted: i=1; AL+hErGxyYQ1nA/v6jqCVAxP0cAT9HGpRLwqTUwKHmXxyz7O9Gr893LEP3E8HEhCHny9kuG1/R6tZVVjKExtG3bg/RgC@vger.kernel.org
X-Gm-Message-State: AB4q+uHGNcBxAFPIAsHBbmAQ7Rjz83bPTSrowBRgo7WjJe8eP/U6sqQj
	PCCLN+UDSXEnDpxGm+hn2Yg9Uk59PLafi4pUBDykQWIiWw0cp1cj38m/
X-Gm-Gg: AZFdTZegMpDpCndfGrGAnKVXcmDL/WT0KYLfhi0Ai/9+Je86fr0xVvTeQ1vEzMQ+ggM
	ZOwh/01is9Pk/hC29dBar/lJhqlUlb9J4iNy+nJiBD5HRRZh8m6n5gBPiaRluY95WyXEbA0CuiM
	TEj0eS9eoHxKtYSSTkbctFMLsKA7sATxC4cBgHsLaqhdqOrVVeTnQuj1d1zLRRoNAuS3WxjlqKa
	NnxlrYzGbJufcyuYhJVxwKnjoWwYM1MYZkPt6klYIavk7gO1L2HXZD/ZbmETB4+J8PWCD8mXmxe
	QQKmXon0a/3BcHAmzFjJDfZg1YiBIz0YkLHGA0jmbpNfe2qRfXKvw9fwq5xcqTb2OdcjpdegxQV
	IdZyTJWNMAY/F/zPfW3MybXwhktpWE3z109VNj59h76052nr39ePl37Lc/iX0eFnF8HzmtIxyzC
	DeLf/K+EDTf2p92yc8wQEHPoMLfMz62lJcYztnxwmWFCMV0Q5/mLwM84qJnLgZboFuNng8YCXD+
	T2HDzpQJkLLCa4j5wJSFTCF/PTHrdcBgZMQNpp7uquqwT7nwgIa7ZxLoUxDYPy+NRD942RStPqd
	cLaN0Lh4dZsST3hrGrgmHvOx
X-Received: by 2002:a17:902:e547:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f42c595ebfmr63772395ad.51.1796916515570;
        Thu, 10 Dec 2026 07:28:35 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:35 -0800 (PST)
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
Subject: [PATCH v4 8/9] arm64: defconfig: enable ARCH_PHYTIUM
Date: Thu, 10 Dec 2026 23:27:30 +0800
Message-ID: <20261210152731.95070-9-idleassetsd@gmail.com>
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

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21c..704713ad96457 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -67,6 +67,7 @@ CONFIG_ARCH_MXC=y
 CONFIG_ARCH_S32=y
 CONFIG_ARCH_MA35=y
 CONFIG_ARCH_NPCM=y
+CONFIG_ARCH_PHYTIUM=y
 CONFIG_ARCH_QCOM=y
 CONFIG_ARCH_REALTEK=y
 CONFIG_ARCH_RENESAS=y
-- 
2.47.3

