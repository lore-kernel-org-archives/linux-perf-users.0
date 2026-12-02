Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200254;
	b=JU6mPbZuAP0wRniP+cCF2/CTlLYidFn+vJgW7UuuDZI7JeLRWa/lR2HgsKTGWzuBUtZx
	 +cJT01xtva/n20lArnfE2+ONc6XWpRJKCOS2jgLIMQHSlV10ipeYD1kDT1k1fSRmOgBxh
	 9nR7gBrZaipLvF6GF3CVQFlAiTv9MI+9g9zaE6uquYV0LeY42KH6IaL5A3Dh6x1fpK/wl
	 y8P6WN9JLhpbxOijK30Wyp4hng4BWiwBdnRV3SYDvtwihyaeCoLSt40nE4Jk7vbe6aa0P
	 Dsxb5FD9U/Q6Vfol2IuuAxfOCK/o9dNuDDbyKpgUl+ywPtWtFrP6EOW3W+h/0XyzUfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=;
	b=GdMT4eyoMVG96y/rqS1JJ0Fy+RYM/mSLFHSxnFihCgpP0AW4wOsD5aY8Y9lVca9prrXa
	 sCncnp0s/pNWAyGvYmdYArAn90DB6S44t9uhLZU+hAWR28XG2sVJ4GIV0Dnh5+ZiYIf/0
	 bRAyFaRK4vufTXRWyvyclTI92byFFqD9wtpB924D2rZkkxFsGcb2X35TJ9hUjhHERpUZ2
	 Nt03Nj6mKgAgLOjJwBMRRAtSkIN4BA0vGEVlyupzhXE8v5mlhF58qDY9tMWBa5f95v2MH
	 V4K/OkU5PnYktcfVySOHvvWiofx8uOtSPht6I1XrRwT4HVf7dr60jk45cfDYRWoOHJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAIJSkkp;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78438606A329
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78438606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAIJSkkp
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdab938dc83so5022651a12.3
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200254; x=1796805054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=;
        b=yAIJSkkpx+AD3/9Ya7BoA7nziuT9xMHBy0OTxYDGSwbfqLSLYwzYKe6mEyFUi5nClO
         LJfgC/+lQm543iQAw4CBNwR0ciy5TgFJkUnvzuvE9dcEYo/UrfbdDOfGKr1pNlh2HBJS
         U5nvkW3qvDd29l5NuHnuIZbbTwas/t/mgqtvve24Wit/UHAfs+hVynzIVdRpyEjsjTe0
         bxpS3hILE4zVlu4Ljmijy2VGULqZiLcMb+aaTwbTS3pkMzy0b8AGa6hBKcX6F4VRlI59
         lfthWtfKrUZgmQjOAVXmiXixZiIH7Mtz9vD/Eb8bfd+GATmBUYOjWM3urb2hGW6miMTg
         beww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200254; x=1796805054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=;
        b=Ao+WgPK4A2GVl8ERoMSapCGeDVR3Q9FWIh0k6rxipVRKSfLUYUUjXI1x7SLpAOoP+w
         8emf4PVOuuWkPJq2J9FIQ9fsaMR6xh7W/LmYUwBTma491W8IrwooExyitb3PnMmtH/+v
         hi3krRTMCW3MmSRo43VSths/IuWvcW4rZdHHtQpBEMNxKQn8+RkOWChpOkZ+YKC+15Eh
         sHQaY4ziZT3ubuSMvwtXYWKtKeQn+g+7f/S35vQ843T5mdUSh7Hn54KhI/3vrrgJ8BHg
         ie0/nxI1TOryKJLp872LnU2w1v3J1Hx1Ezxn0EmFqD9S9S7T70XNlsM7HQxupLw58USd
         5wsQ==
X-Forwarded-Encrypted: i=1; AL+hErHSg4J+2o7nwdf7m64PJz1mDhJnXiyGlpJghCl0RV8B8ljz7vDKpGqQiYAyHrZvFxDDTlPrDkwk2D0fjEBPUk+N@vger.kernel.org
X-Gm-Message-State: APuU4Z+SFENHhOdYjDqZw0Xv1O3ap0Lw5DwUyfqgz+xkRV+JEUsghUXJ
	3OHuhkgoeq6H+nOkwGwSZhrF3vSKBYUMr28Xqdb95dyofx+LJlXisTvK
X-Gm-Gg: AZFdTZfw1AJ1RyYLC53hj522a/zJPqQ9Li7V2krlkD2rugaT63RuBJSJl63lapwZ4Li
	eZss6eh9fhxw3edOOWTBoDKCvP40z9ekHX+QLCeHDkOLUYdYr2uMq9hdLs0nFdk0VXCZQdi6qqG
	nhts99kLOcifaccqECVKVhP+AL5Pids+rowsEbdjQG2wRiY1a7oKBsdEEA/8NeQrRkMQoYsnbhY
	YEbGcR0iiLIyEEHCaCFHfBREe7leY0azCbtnFyQzFtw4zP3BbHQFf6u86vRuETVIyUywFQ5tjPa
	aC3eZkTjJqK5gkcIoFsFlsiLrA4dD4OG7cNc2Ci2pQsguSoM8QOZxL7gTjelpJ2/3WmgGbsINhA
	e1wwsd6RLbVWgZfDJRNZnaKvpQElQBMRfJnsLDLjq+y7s05vzmZJEobpBEtg2o8lnv5UB4iLuV4
	vGSlMzR0uaa2HbBDiLkcgtYlq4B5/tt1yyqWAvPrMt5t9yBtnXMw+/gwiVAC26vME/dBDjZtdXK
	AigFuCc3fTcNakgVazfkj1eU5qIRiYS89WuRKbslshZEobYaat3h5Nzj6Xio8Bi7AX6AfEA5Op8
	wWplZS6zZK21Z3PXaRnTY6Qv1meeKa0TngzyMQ==
X-Received: by 2002:a17:90b:4ec4:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b41c8fe148mr34965482a91.20.1796200253607;
        Wed, 02 Dec 2026 00:30:53 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:30:53 -0800 (PST)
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
Subject: [PATCH v2 0/3] Add Phytium vendor prefix and FTC310/FTC664 CPU/PMU support
Date: Wed,  2 Dec 2026 16:30:43 +0800
Message-ID: <20261202083046.13304-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series adds the Device Tree vendor prefix for Phytium Technology
Co., Ltd., documents the FTC310 (MIDR 0x700f3034) and FTC664 (MIDR
0x701f6643) ARMv8 CPU and PMU compatible strings used in Phytium PE220x
SoCs, and enables ARM PMUv3 driver matching for both cores.

Patch 1 adds the "phytium" vendor prefix.
Patch 2 documents the phytium,ftc310 and phytium,ftc664 CPU and PMU
compatible strings.
Patch 3 registers the FTC310 and FTC664 PMUv3 entries in arm_pmuv3.

Tested on Phytium Pi V2.1 (PE2204, 2x FTC664 + 2x FTC310), where both
armv8_phytium_ftc310 and armv8_phytium_ftc664 PMUs probe and count
standard PMUv3 events with perf stat.

This series is the first step in upstreaming Phytium PE2204 (E2000Q)
SoC and Phytium Pi board support. Follow-up series will introduce:
1. Core platform support (ARCH_PHYTIUM, cputype/errata, reset, pinctrl,
   mailbox, GPIO, and base PE2204 / Phytium Pi Device Trees).
2. Peripheral drivers per subsystem (I2C/SPI/QSPI, DW-MSHC MMC, Cadence
   GEM Ethernet, USB, CAN-FD, audio, and display).

Changes in v2:
- Add this cover letter.
- Fix DCO attribution: use submitter From/Signed-off-by only and credit
  the vendor reference in commit descriptions.
- Link to v1: https://lore.kernel.org/r/20261128035504.760778-1-idleassetsd@gmail.com

Harry Bit (3):
  dt-bindings: vendor-prefixes: add phytium
  dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
  perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support

 Documentation/devicetree/bindings/arm/cpus.yaml        | 2 ++
 Documentation/devicetree/bindings/arm/pmu.yaml         | 2 ++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 drivers/perf/arm_pmuv3.c                               | 5 +++++
 4 files changed, 11 insertions(+)
-- 
2.54.0
