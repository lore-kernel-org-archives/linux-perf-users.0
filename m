Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916462;
	b=18zKGlEYUWrJpmBSEtms5+QJ0FKedGMgW6LJqDI3bVom7OKkWRQIot5ZJs+LfhbzMfXa
	 IHFHIM19qfx55eYIFjA0h9SX1zV5woSG/5/Fps8XFpX9RUNjRaJu3mQS4ZQCeglCi6qCu
	 /9fq8CEG7BgJXAA+4zVIsCbIrb3VRX9XMlw9T1BRPo3SrJ4B2fdWy7tv2CNzRMgFtrxFW
	 Ym3ApBauogGuPQDKfw/NqWHFjSikm56Uvgxz/qRJKfKCmSjI3B9+ZEUV6WIOJn+fOhkfq
	 l1tepC7TBao2fhJUoLkKKTbz4JjGvbYtHIOWTtMCFc/Shq1iPgi9YOifnrYuRSnES7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=;
	b=w12TMTbJJbQiFAwAQwoiui1gabbq3Tt/OPh0+m0z4G9iC+fm9qhOpx/HjYHlhWWAtGn/
	 iIjQ0MvZlJ+zZUQM9gCn6PhaEH/l28QEPxIHnVZ28umEekG/BUipe6Ymu4KwtRl24iC4y
	 be4+IszqZE9xKSOjdoiUMOn1PMWQIRLh3zwq56uNnfMzW4TmF7P/iZ/QuLzLSEvg3QR1Q
	 j34RpQsgMUbY1rBU8c4zRQbMo9gjy6FzM9X2tPJV9GmK9c3sKrnkx07WsklwEzfxmwGcJ
	 f5hWykHFdrNPqipwjv3WuqK3LyXoxhhzESZ9lYIE6i56PPlNpWXQIl/GBlZT1IGEY4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMQ7vIbQ;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2A3606A325
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE2A3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMQ7vIbQ
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f07a960666so20243495ad.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:27:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916461; x=1797521261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=;
        b=CMQ7vIbQ4rt2heVd4/Oofio81gtO+sirlDe/Xsg2CcSiXzv0GJMM7I8xD57s6O5NlG
         j455nt9O9ywSZMaKn6yKIg2+CmSKY7mzdhE2f2fC7e5bZ3R9Zt0JwzaY0lu7/cSl1e0y
         3mZtF4rnhBvR0LxAYcRoo0gFuG+mj4bCLHwbGZMdTcH00voXmyiRB5Lofikc9+fBod3J
         PPBrSPZMPHNl2J7PCZ1eqRl7b60B68Q0x2LbHPrcpOy1NbgH9a4dHzjLilu9SEZMVN1l
         OpRks7o+nvn5prcTJqOT0gQva5a7nJQ8dJvX6ny+AYGWsmAU2lEFs/3fQZVWmac68qP+
         1vfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916461; x=1797521261;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP+mJ+gTt9bEq4D4MDQ2o13Vede8gKI/SFQfOpT4jgA=;
        b=ULsMIUxH4bRQQG5ft7BTsdYNKsgptscioPhvMQxZ6jf+u/9b5JFgEXfllI9jmRUVoB
         mtgqVkoa9o9bO+W38EAo15liHMFUmbVT2h6QPiYWYaY36YWtTD0UV2BZvv5OgirRVRPi
         3zmORmq/cCzo4mLNox4kegmVuPYthad/seYaPesjeMcmR92pR+pb+a6575xE5CLYWPMo
         AdpsSt9xqkV31pjEan4pB39n34IRVKJHy/r4TtA8ZH06iOM+FXtG2Gaz3Qf0GzbT+cAd
         gqnh5VQdZiAjBawxA2VqDtxBl2vOTi/oO1f9LFKB4O4D6omyKJzHqPzOqJmZnb0Sw7Ym
         thSA==
X-Forwarded-Encrypted: i=1; AL+hErFzJuy9oroUAyLa+UQ1qwRY9rKQSVVnDRCIpsyHXfpqWCCkUao5xowPjUm5wLFxPdU0eC1siD/zfsZwHH3yCuhO@vger.kernel.org
X-Gm-Message-State: AB4q+uHB8ltGX+w1dkMYeXpeGqmODNWKRNtC9Z9wUY/zJQawxQexmcdy
	m/HDVToxjqBLV/97gy0K2PTS5sxM3RcOyjU7S+G3gu0Ff1TiEsf9ODZ4FM31ODXHG2RiRQ==
X-Gm-Gg: AZFdTZfWG1Da6eRHZkQg4YQaBr6n3iT5B0UMh6dAvJD9oV43jX4L/7TjyIeh8Y8eLur
	21clF9zXf8KxBB0FoHYup2gINWRmmqHC7YSbxSeg1n49kX0L7B7oTqm76VBZpujcfr5aUhMCJrC
	MuN0xfWOdf88P+MHCL+h6GrqIjOGBQ86MADpD5InFu8KaJN9+9ubAhg7FCj4nY8jZ/bnGvp4Gva
	iSfCx2jc/raFob/YOeyQQDV6Ncr6HyObwlZ++qokWGF65Wk7Rfe3KbT0a714AYEyIaakSKTYrUB
	531HWRCuQ4WIv9T7KCKvdtjN72Sx/aUOl516hV1GRFVXrHKHG+hasRx5r3Y/WVqGzB5sDqEEDqF
	MjSnZGv5C39u7fZArxDt6H/9Cb7S4OuC+BWguIqLLOc3wV2SgOD2/BN9g9HINZ8J2lKsQXa1ryy
	DNAquAPb1TX4e0dmR0icpzSSA0i2pZA66aOkOjYk833OTx68knX7DmOOgb0m4mEmKzuHdz08QnC
	S3HIC4qmd06NzLFGLxE1TcTPVxA6qpi0cXvHl8Hz2nkPmb6fPJE0axcbfhXjpH/BGQFx8uxpbpv
	Mj/ViqAY85B8LQWLv/eSqbs=
X-Received: by 2002:a17:903:1a2f:b0:2ef:e500:3aa0 with SMTP id d9443c01a7336-2f42c2711e9mr69233955ad.0.1796916461105;
        Thu, 10 Dec 2026 07:27:41 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.27.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:27:40 -0800 (PST)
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
Subject: [PATCH v4 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Thu, 10 Dec 2026 23:27:22 +0800
Message-ID: <20261210152731.95070-1-idleassetsd@gmail.com>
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

This series introduces initial minimal bootable support for the Phytium
PE2204 (E2000Q) ARMv8 SoC and the Phytium Pi V2.1 single-board computer,
following the SoC subsystem upstreaming guidelines
(Documentation/process/maintainer-soc.rst):

  1. Add the 'phytium' vendor prefix binding (Acked-by Krzysztof Kozlowski).
  2. Document the Phytium FTC310 and FTC664 CPU compatibles (Acked-by Krzysztof).
  3. Document the Phytium FTC310 and FTC664 PMU compatibles (Acked-by Krzysztof).
  4. Document the Phytium PE2204 SoC and Phytium Pi V2.1 board bindings
     (Reviewed-by Krzysztof).
  5. Add the ARCH_PHYTIUM arm64 platform Kconfig option (Reviewed-by Krzysztof).
  6. Add FTC310 and FTC664 PMUv3 support to drivers/perf/arm_pmuv3.
  7. Add minimal bootable PE2204 SoC dtsi and Phytium Pi V2.1 board dts
     (CPUs, PSCI, one PMU per CPU type with GICv3 PPI partitions,
     GICv3/ITS, architected timer, memory, firmware reserved-memory,
     dma-coherent soc bus, and PL011 UART console).
  8. Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig (Reviewed-by Krzysztof).
  9. Add the ARM/PHYTIUM ARCHITECTURE MAINTAINERS entry (Reviewed-by Krzysztof).

The series is intended to be merged through the SoC tree once the arm-perf
maintainers review and ack patches 3 and 6.

Boot-tested on Phytium Pi V2.1 (4 GiB, U-Boot 2022.01 / PBF E2000-v1.08 /
OP-TEE 4.0) on v7.4-rc6.

Changes in v4:
  - Link to v3: https://lore.kernel.org/lkml/20261204005905.29740-1-idleassetsd@gmail.com/
  - Rebase onto v7.4-rc6.
  - Pick up Acked-by from Krzysztof Kozlowski on patches 2 and 3, and
    Reviewed-by on patches 4, 5, 8, and 9.
  - Patch 7 (pe2204.dtsi):
    - Drop the three GICC/GICH/GICV reg entries (0x30840000-0x3086ffff)
      inherited from the vendor tree; the E2000 programming manual and
      hardware tests confirm this range is reserved (causing KVM to
      register vgic-v2 against it).
    - Add dma-coherent to the soc node (PE2204 has a cache-coherent SoC
      interconnect).
    - Drop Krzysztof's Reviewed-by due to these DTS changes.

Changes in v3:
  - Link to v2: https://lore.kernel.org/lkml/20261202083046.13304-1-idleassetsd@gmail.com/
  - Pick up Acked-by from Krzysztof Kozlowski on patch 1.
  - Split pmu.yaml out of the cpus.yaml patch into a separate patch.
  - Expand the series to a full minimal bootable SoC submission per
    Krzysztof's review (platform bindings, ARCH_PHYTIUM, minimal
    PE2204/Phytium Pi V2.1 DTS with GICv3 PPI partitions, arm64
    defconfig, and MAINTAINERS).

Harry Bit (9):
  dt-bindings: vendor-prefixes: add phytium
  dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
  dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
  dt-bindings: arm: add Phytium PE2204 platforms
  arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
  perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support
  arm64: dts: phytium: add PE2204 SoC and Phytium Pi V2.1 board dts
  arm64: defconfig: enable ARCH_PHYTIUM
  MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry

 .../devicetree/bindings/arm/cpus.yaml         |   2 +
 .../devicetree/bindings/arm/phytium.yaml      |  24 ++
 .../devicetree/bindings/arm/pmu.yaml          |   2 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   8 +
 arch/arm64/Kconfig.platforms                  |   8 +
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v2.dts  |  51 ++++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 236 ++++++++++++++++++
 arch/arm64/configs/defconfig                  |   1 +
 drivers/perf/arm_pmuv3.c                      |   5 +
 12 files changed, 342 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.47.3

