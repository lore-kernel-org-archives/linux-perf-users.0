Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346017;
	b=ZwkoMJN09YfGKiELIbeNv85NP3IEHmH84BIiTmzF4cvYJh9h4H5i1gtN4nLPJGiWEy9o
	 fFKStyBlO6LlvsUTaqDWz75UoyUCskqUU0Y4x1tLwZZTeFjIcWaWGsRgGnN1B8O+L4oTX
	 l+7FuaWPeEx9Mn3sEVFDoSMozvtf8oS6tREJHoVmDQpHGUSthVSdFkTwnRA5S7QAI5GAN
	 zvR8yk7pP2FEE05GiGZHhs6Y5e3up6S/ANuyOTqDVyJwJkW+Ga3g/DQ5R2G7N3xMHmt9d
	 CrYKEaoCY3ghFzSK9mTOkCDSM0qhRgo9u70YIHcyD0sUq97/vFNqXkp0QHFAWbFvapQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
	b=DSKwk4jqyS6aSu6xX7osEy4lG+PgGyN7H7C2yljwIFnNG0EfBmabqJLv9uxAHH3ik3Dc
	 q2RudsOLARa/e/qyXBbqAmyfTDgUmNo5zvLLnch7xjtwBhShWJ3qU8fs082CtOtfXddCR
	 2b1wG731tXDgu9Ubz4RY7DzHUaHsCsRVq0bMYJxF0AI3ayTlI0af9yahalrAfbu69r3VS
	 /lvTCw5YTlfMSuiT7LTrdHuZWiHRijG0uY+jeNdpQQAdl/gsTHLpsUjuqCF3pR5J8wgjf
	 IQyAX0MsjxkR7j7WRN4svo+KacYffdJR4H6kCUoMJjLUQJmmC1txQX3sewDPv/SeS2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XZiva/C0";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4097C606A330
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4097C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZiva/C0
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f05bc71e01so3105305ad.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 17:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346016; x=1796950816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
        b=XZiva/C0pHbIDwDe/XyY/ryP57FxzDroBylaTo16JW3tg1HkAxxYJ4fK7V50vWooAC
         O5zc2enWJKEx3PuLuEw+Olhu5F2uQ9GYI4342Zxpx4WBlpF7fdXiOFkUIQBYVhHeqzoD
         pbvP+ZZxLxgYzjaZ1sF7e1+sGmkUy+AM898lcnn2dTImtyK7fCKTUd42aPJqX5KBTJuB
         diyqw2L+7mnbsz7qUVxwylGi09gcM9eN0ZcLdpwM0P8/uamA6PGlbF+p8Dc+YU/gZjgv
         vADLjKLgIqP9d1T6/3IIymzPUZpW61IT0CSEOeHZeesH9xu56gI2XC9riW3GiIVKSamZ
         n1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346016; x=1796950816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9wrsnLPaLaqWO/H2zOSx3UzrAyKBC4mLlH6Ea9Ujqvg=;
        b=kQQFhbl44je7YsM6b3TJ4an2Kmj9PJ5Bc/PwMhWd1I9zjk+y3mFjAkA1aYKusoj/Xo
         uxg8hFmU6sW3Ze316teB+YpILgIO5r+3w/yAfN7V9J7bX7XsrxsRdP/lLotb5UGwaPm9
         +sr4gp63mf3d0d0IbANiSfQEQa/gLOPKBcaI+B9nw5x3D3Fy6h0/6YivQeUuaiz7CU+P
         wt8r/jD6R/Is+X7QevXu/R0HIRvY3xkaeKv2zreA9FKKuTzoPjG46ZtLtUXJij9n4dXv
         hauOK1NtBOTHc+ULRB/hWueOgaQ4jcZh8wezl1960yDMcrqbClHJyYHjc4Tyz0O8nV9s
         eEZw==
X-Forwarded-Encrypted: i=1; AL+hErG3XSzRWg0KAImC5iV/THCl1Fhp/ocGHtZCvZFFGqqX3BBtYkOMkhXG1gseTCzKiy7cMUDvjJ/RYEf3p8VTZ9Gr@vger.kernel.org
X-Gm-Message-State: APuU4Z96rYWviLysdWxkKJlTMoIyeSI/KsJlnYYZUnnmRSbup3SsY65M
	sYBtyoKAi75PE7dxAc3l+arrb5p6904A3GpcRgCVotJCbn5dOSsLENqA
X-Gm-Gg: AZFdTZdnrPVbVuo6QcQdRXfgV76GHAv55pI9wCH/eMM+PLksf+hZXZ9kEZCeyoGl3wD
	7sf+FrgBtEkxzs84cJXJP4wMHqWJQmWCNSrgBjdr4tJAe9OsS7462NHccKtpxI/ItMwoWLNJL0Y
	OtVIRiAZTEiLixfnSKRMAyuMtfekwfAnxWQjKJMXXRnr2RTc0ZpWTJt4B3QK3FXd4ZYkvVWP0EO
	QSY6caegWi1Z5AtF0bREyro6BbRkEj+omRDK6KM7nH9H5zGFqcjz0TqB4EOcESNODJggknVVBbg
	ADjX84bxVPiGB13BDxKBp3emUKRPN9PqPpzzSLgk5i9EC+jzRjPwK4r+gt2Gvw+eYeEJZl4VNJD
	X6FP+tg78LT2KukiLxeGhL7eaknliSp3JSXt3W+C8CsgcSEDlEUof26IRKe/xI6hNi9IDXw4xvD
	mapxW2ZQiF8xa1fS59G24dNd78uGX3wXMcr39mGvyPizZN26WIR1Ebcl6YZYpiXypBfpyFQMB6f
	fxrQFhBjBHOZoA4uOwn4L38s/ihQbZzkOisgx0tmIscYC6t4L+2QXmo9KqC/rdmtxsImlwkMoVk
	0aN7AKpp4ecfZEJWBhNCXRfLKMj/RKRpM3WjapFDq3x/vXvkJeJ9gUzivUc=
X-Received: by 2002:a17:903:234f:b0:2f0:2250:7abd with SMTP id d9443c01a7336-2f1ba142861mr3146165ad.10.1796346016311;
        Thu, 03 Dec 2026 17:00:16 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.17.00.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:15 -0800 (PST)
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
Subject: [PATCH v3 8/9] arm64: defconfig: enable ARCH_PHYTIUM
Date: Fri,  4 Dec 2026 08:59:04 +0800
Message-ID: <20261204005905.29740-9-idleassetsd@gmail.com>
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

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b..704713ad96 100644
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

