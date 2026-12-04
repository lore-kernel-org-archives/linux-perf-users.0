Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346010;
	b=0PPRKkGO6GcwOXUrc4ZfhIXGCvervJuJryK4wqjLpORO/zlkoXZVLbXXi4VsubfQGg6P
	 5k9qj5YmZYposjbsW7lMcQcj2VScE2dgwsJT2goQGEGLl1YrqqnzI8u8BFW3tAd1wCMNx
	 OBf3wYGVuGmGpAEy+uTyunnu4WZUAw2MMVWi7s9kUVB4rzJJI1EGTXcb7EkC00H52gokH
	 OVcAMunJ32xB2WHk/bMI82ldXb0jC3hBXW/3N8lITB9gfJMDiP7EYnM9MG0khr7OUk+mO
	 fxYbOtziOQvXy4rxqHC0dR2lTVyldRu7Imetez7Yvq8aDLbVCSOSB+mKVkIGhWWLZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yOOclrbPHj15GPlltqYGlmiE+MMUrC6KAbtavq7ejyQ=;
	b=V3/3hgPs+8zYbeMt/KvTfdN5GmIztcVwS4MpehlgaZrSellZBZSgW5rZVbo5Lznzlxxx
	 y2fmgK6yWmqxIipXVbxTpV4G6uNQyyE0ebKxC6jomvXix5yWherqPLU3RvGqDfClEXlWO
	 gyPZX4kpqbGQjBmxxVr1jMXnLwncltAl6FL8SMYXOQ0fD4SOowoXnxEZLl7zvutvlM6TV
	 UlIryVdLh9Kg4Zpwejr/dsKZAt8mfte8j18ZUeArrBhzg+jSMAtJNjlfR/SSx4UqX+8b2
	 mnI9DoV/M5vjUFAkDdZfzCkGOIDfJcGmjbCJohtGmmrHifFgnv9M2YUcpQUib2AvfrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7nlm8AX;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26FF606A332
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 01:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D26FF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7nlm8AX
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f037bc348dso1514575ad.0
        for <linux-perf-users@vger.kernel.org>; Thu, 03 Dec 2026 17:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346009; x=1796950809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOOclrbPHj15GPlltqYGlmiE+MMUrC6KAbtavq7ejyQ=;
        b=g7nlm8AXu/BCYVC4eWENsKLjvxf9WqPgfQFyn58brl8MjdasKtCc+OSmRPx9OgfpqB
         BNyZTZJ50kg30rCZXlwUpWZ5UwKOQ7rGxFdbC5wTnjAqAkQkti4/mBBNpOPO4df0uINj
         MfF5KkC7jpVbzt5dj2hWPeg7fB9A6ysMLxO8SdsZguOW+6iTjsq3PbW9zrJT2azHYdRv
         P1kgAbcpUd+J6yHK+DVA2cDAYtyU1ZHaekJLl7+0sqolE0rILtnqvQK4XCNcJDpaqtw4
         17zR1jKKgvzIDx+Z2NBf0I9yPQ878+WL/3Ews88m3Hjn+UZPlW9/s1dszy7jyenVUdPe
         6oDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346009; x=1796950809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yOOclrbPHj15GPlltqYGlmiE+MMUrC6KAbtavq7ejyQ=;
        b=tnNoCvq0y8AQKur79N++EoQ6wCVIH0VvDSy56UMw9s+ZSLztpTF+7kMv3DurO4FcUJ
         M3Lc9CRR3Qlt4e7zHhIi/byZvhzx3sqtptfJS/gOvHFUMaaw2Q7j1C5RFhxGQOrfc9mZ
         esMSpbblCH86L50gBWGgp247hs6Cn0IvHqgRVtjD+nxzOoKz/tAQyewGHM/nocz5aKte
         a8tVnarQ/2N+rCbqakitYEUgE3NTns6iCdFbyE2TXsGUeVDRyjdryGh9DWpTk6FkcNMw
         SkQeXtsFwUmeJwE8QwykSf2I+c8g1Ue51I63pNFlluWMwlKsS9S25Q+s6SUAmjMAeV86
         90LQ==
X-Forwarded-Encrypted: i=1; AL+hErE6IorsM1GD5bF5zhb2vx0bh/aiy/jUVNglVyJkrCKzXpRJH+kQS3q5JGogHNzecegri+7o2kvDXiC0oWSANGgk@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ob8ZQvhdptvxcGP+Gaw2qpOwRajsHTgnA0kbLFHQ1HIfty+DN
	/+y5Muru8QrAr8Rvm1p6XQ7WZlcja52gIWxOIduzdi7AXsJy25YitROB
X-Gm-Gg: AZFdTZcFQ5AFZ294nj+WcH0yxMcoykFit0DVV74deZ3dNSsUguT7Pzz6e9dx0p+1GpE
	ekTW1pKTjPitwIO1TjeP7ghh6RPpo/X8bc9C34F9pRkewPpejg+hyl9zQKUa7Cbg+MceXLthfkw
	/cRqaPZrrAJTSUq3uuWUqrZb2+FRZfGCiB0bTFrVSkeWn2Tm/pThDplYPdiEdj3K0aUNY+LieNy
	fpicDSkZpZaD1LEzqnI9NG1rFrAXLRtYUPWiwlPoUKvdeBKUNfsQEQ73w3Zigs2i3Fr1sB1Dw7I
	rMihyqFaZ55WPnGz7gDpu5jCvvHy5rT5qfNPYDsoSRjybgvqnTkP5N/oCEyTbDpjhvLy3qcZAbz
	q4usv2abDIEUGcdx7zb2zCGD8q+aZ+UASmvW/H4bkpufhYT/zNoBj6IDIq6SX2ZbjJ/5pWdtT2j
	AF3Ch+hHQnsakmDmJi1TUU0vIdPNZ78oTl3EWhTB5CZD1091cozNC4oesUdFuLJxpRDQeTgehHg
	r+YmCToCWqeuT9eKp8BO68huqL9QmqBDkeB1G+123INiTaxxtEy9OCPlHSiyD5K95VTkfGxV8bw
	WTuXl0CyPx56bkWhxVl/0wsWkMnbHgvfFMCghQ==
X-Received: by 2002:a17:903:2ca:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f1ba231ff9mr2882845ad.58.1796346008891;
        Thu, 03 Dec 2026 17:00:08 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.17.00.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:00:08 -0800 (PST)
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
Subject: [PATCH v3 7/9] arm64: dts: phytium: add PE2204 SoC and Phytium Pi V2.1 board dts
Date: Fri,  4 Dec 2026 08:59:03 +0800
Message-ID: <20261204005905.29740-8-idleassetsd@gmail.com>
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

Add minimal bootable Device Tree sources for the Phytium PE2204 (E2000Q)
SoC and Phytium Pi V2.1 (4 GiB) single-board computer, describing the
big.LITTLE FTC664/FTC310 CPU topology, PSCI, one PMU per CPU type using
GICv3 PPI partitions, GICv3/ITS, ARMv8 architected timer, memory layout,
firmware reserved regions, and PL011 UART console with its fixed 100 MHz
clock.

The low RAM bank ends at 0xfb000000 (omitting the top 80 MiB of the
2 GiB window, 0xfb000000-0xffffffff), which is permanently reserved for
resident SCP/TF-A/OP-TEE secure firmware. The two explicit
reserved-memory nodes protect additional resident TF-A/PBF firmware
regions that the vendor U-Boot does not inject dynamically at boot time.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v2.dts  |  51 ++++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 238 ++++++++++++++++++
 4 files changed, 292 insertions(+)
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi

diff --git a/arch/arm64/boot/dts/Makefile b/arch/arm64/boot/dts/Makefile
index f2d7cd6eb5..4605ba7f0f 100644
--- a/arch/arm64/boot/dts/Makefile
+++ b/arch/arm64/boot/dts/Makefile
@@ -28,6 +28,7 @@ subdir-y += mediatek
 subdir-y += microchip
 subdir-y += nuvoton
 subdir-y += nvidia
+subdir-y += phytium
 subdir-y += qcom
 subdir-y += realtek
 subdir-y += renesas
diff --git a/arch/arm64/boot/dts/phytium/Makefile b/arch/arm64/boot/dts/phytium/Makefile
new file mode 100644
index 0000000000..a24bc7f0ff
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_PHYTIUM) += pe2204-phytiumpi-v2.dtb
diff --git a/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
new file mode 100644
index 0000000000..ba4da6a0ad
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v2.dts
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Source for Phytium Pi V2.1 (CEK8903-E2KQ, PE2204, 4 GiB DDR4)
+ *
+ * Copyright (c) 2023-2024 Phytium Technology Co., Ltd.
+ */
+
+/dts-v1/;
+
+#include "pe2204.dtsi"
+
+/ {
+	model = "Phytium Pi V2.1";
+	compatible = "phytium,pe2204-phytiumpi-v2", "phytium,pe2204";
+
+	aliases {
+		serial1 = &uart1;
+	};
+
+	chosen {
+		stdout-path = "serial1:115200n8";
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x0 0x80000000 0x0 0x7b000000>,
+		      <0x20 0x00000000 0x0 0x80000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+
+		/* Resident TF-A / PBF secure boot parameter table */
+		firmware@80000000 {
+			reg = <0x0 0x80000000 0x0 0x10000>;
+			no-map;
+		};
+
+		/* Resident secure monitor / firmware high-memory carveout */
+		firmware@2000020000 {
+			reg = <0x20 0x00020000 0x0 0x1e0000>;
+			no-map;
+		};
+	};
+};
+
+&uart1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/phytium/pe2204.dtsi b/arch/arm64/boot/dts/phytium/pe2204.dtsi
new file mode 100644
index 0000000000..e4cfabc632
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204.dtsi
@@ -0,0 +1,238 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Include for Phytium PE2204 SoC family
+ *
+ * Copyright (c) 2021-2024 Phytium Technology Co., Ltd.
+ */
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	interrupt-parent = <&gic>;
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	sysclk_100mhz: clock-100mhz {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <100000000>;
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu-map {
+			cluster0 {
+				core0 {
+					cpu = <&cpu_b0>;
+				};
+			};
+
+			cluster1 {
+				core0 {
+					cpu = <&cpu_b1>;
+				};
+			};
+
+			cluster2 {
+				core0 {
+					cpu = <&cpu_l0>;
+				};
+
+				core1 {
+					cpu = <&cpu_l1>;
+				};
+			};
+		};
+
+		cpu_b0: cpu@0 {
+			device_type = "cpu";
+			compatible = "phytium,ftc664";
+			reg = <0x0>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			i-cache-size = <0xc000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_b0>;
+		};
+
+		cpu_b1: cpu@100 {
+			device_type = "cpu";
+			compatible = "phytium,ftc664";
+			reg = <0x100>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			i-cache-size = <0xc000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_b1>;
+		};
+
+		cpu_l0: cpu@200 {
+			device_type = "cpu";
+			compatible = "phytium,ftc310";
+			reg = <0x200>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <516>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_little>;
+		};
+
+		cpu_l1: cpu@201 {
+			device_type = "cpu";
+			compatible = "phytium,ftc310";
+			reg = <0x201>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <516>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_little>;
+		};
+
+		l2_b0: l2-cache0 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x100000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+		};
+
+		l2_b1: l2-cache1 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x100000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+		};
+
+		l2_little: l2-cache2 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x40000>;
+			cache-line-size = <64>;
+			cache-sets = <256>;
+		};
+	};
+
+	pmu-ftc310 {
+		compatible = "phytium,ftc310-pmu";
+		interrupts = <GIC_PPI 7 IRQ_TYPE_LEVEL_HIGH &ppi_partition0>;
+	};
+
+	pmu-ftc664 {
+		compatible = "phytium,ftc664-pmu";
+		interrupts = <GIC_PPI 7 IRQ_TYPE_LEVEL_HIGH &ppi_partition1>;
+	};
+
+	psci {
+		compatible = "arm,psci-1.0";
+		method = "smc";
+	};
+
+	soc {
+		compatible = "simple-bus";
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+
+		uart0: serial@2800c000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800c000 0x0 0x1000>;
+			interrupts = <GIC_SPI 83 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart1: serial@2800d000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800d000 0x0 0x1000>;
+			interrupts = <GIC_SPI 84 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart2: serial@2800e000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800e000 0x0 0x1000>;
+			interrupts = <GIC_SPI 85 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart3: serial@2800f000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800f000 0x0 0x1000>;
+			interrupts = <GIC_SPI 86 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		gic: interrupt-controller@30800000 {
+			compatible = "arm,gic-v3";
+			reg = <0x0 0x30800000 0x0 0x20000>,
+			      <0x0 0x30880000 0x0 0x80000>,
+			      <0x0 0x30840000 0x0 0x10000>,
+			      <0x0 0x30850000 0x0 0x10000>,
+			      <0x0 0x30860000 0x0 0x10000>;
+			ranges;
+			#address-cells = <2>;
+			#size-cells = <2>;
+			interrupt-controller;
+			#interrupt-cells = <4>;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_HIGH 0>;
+
+			its: msi-controller@30820000 {
+				compatible = "arm,gic-v3-its";
+				reg = <0x0 0x30820000 0x0 0x20000>;
+				msi-controller;
+				#msi-cells = <1>;
+			};
+
+			ppi-partitions {
+				ppi_partition0: interrupt-partition-0 {
+					affinity = <&cpu_l0>, <&cpu_l1>;
+				};
+
+				ppi_partition1: interrupt-partition-1 {
+					affinity = <&cpu_b0>, <&cpu_b1>;
+				};
+			};
+		};
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+};
-- 
2.47.3

