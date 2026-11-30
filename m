Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.77.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043104;
	b=3k2FIDMdnKUCX71QucDhaTxlJB7vGHhTICDeCFO6aatIYuNw3706yk1YeKEGHw/aDJlx
	 rkDi8SJlLz0/cLgNitzkHtBR+6lTpRYbp8xbnaHDe0cN5RR2y6Ep8hP5pjrwR0VHWs+Sc
	 jI/e8vsmcHw9Ag3yXJAVHiu40fp035vjtKecI6EFKweLd4H0H9qY66HItrGP29BsQhxJy
	 11czthevLHw4YK20leiYWjIw7cnA+0MDvjZylKVcU/D5aBNrNokjPUYx3D56yte02UdR0
	 LCozhIUEGLZvXhcPyFtWTrreNrIVZXW7fhisRZYWQCO+yVje13rO52S926ebTqokidg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043104;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Amp-Result:X-Amp-File-Uploaded:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=KHh2YS8GHYJJDyhCGrUh+QdmQdE1h95AIYfygU+2l7o=;
	b=ml+O57yezUnG3tj4f1oKQbZbyRZzSl8dNKE0CtY1ln7T0qli5ID8QeeY8qIsX6C6vF3P
	 vy6tdw1RIi4cdfR/PNxdbWmzi6QN89L+Slc8PX5xbKTDRWd62wmyYP2M7xmej4l1qm5kZ
	 +vVG2fkKiJgjstkNEld+J7Ja+MNrDxLY0Yb5p4ZAKYOJtlycVz+xoGkSO9tNFFXYn2avu
	 dgVxwzWftveI8vTT6DyoVXWX6p1SsTsE3+fIcUJJdYAmHnXPCBTC2kWAcDKR9Ytrs+xk7
	 9TDf7Gznr9DKuNnGDnAtrhr4tu7/RiomgZ647rsRNqJiuQcNHKDDfrovpLtOeXpkmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	arc=none smtp.remote-ip=207.54.77.50
Received: from esa3.hc555-34.eu.iphmx.com (esa3.hc555-34.eu.iphmx.com [207.54.77.50])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE83A606A31C;
	Mon, 30 Nov 2026 12:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE83A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1796043101; x=1827579101;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=+SuKYt8//Rj8x61dxg5PU1mDFpHnFBXXwQReFWLHnhU=;
  b=HHnBG+FyPXNACJgTjtneXdEkf/lyJE1TX/B4Hk/ObHpjAM9GUKnfVlkz
   tk8iAM90OMpY+YpS8FnfEvhAwkp732zfpaaF2+QoqfgXvrgzqNd575ANw
   iOcO333daJqBXZgPC60PD0Cy1ss9VyjXSsaHI5lQP+PIjJfdk8q76pHZ5
   2ydTSBsLElu6eIrxL4cIbkHIGdPo7/G6HCyiaJyzupR8sPBRPDdTC0h7v
   EcfZXDXomwB4onrLrlmgemBxf1/N2vuJnKJhBNkdtwfW/MVTDJaOus/TG
   znZNIWhrpnD+KUNVpik7iKpoBRBWMkJ9nKXe31GLL8b5dxTD/LXsjnqtp
   A==;
X-CSE-ConnectionGUID: QSybJNKtRomZoJA3Paq+WA==
X-CSE-MsgGUID: EbSqSVSeTl+hikXU9pmMrQ==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces04_data.me-crop.lan) ([146.255.191.134])
  by esa3.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:32 +0200
X-CSE-ConnectionGUID: 8mo3wV4cRgKcrzIgvOhAaA==
X-CSE-MsgGUID: SMcMtal2SaebO88pthyZMA==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.3])
  by ces04_data.me-crop.lan with SMTP; 30 Nov 2026 15:00:00 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Mon, 30 Nov 2026 14:51:31 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Subject: [PATCH 0/6] perf: PMU for Arteris FlexNoC
Date: Mon, 30 Nov 2026 14:51:08 +0200
Message-Id: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAD1xDWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNj3bSc1Iq8/GTdgtxS3SSLRLOUVNM0o5RUEyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgAJe+tnbwAAAA==
X-Change-ID: 20261123-flexnoc-pmu-b8a6de5f2de4
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
X-Mailer: b4 0.16.0

Arteris FlexNoC interconnects include packet probe units with statistics
counters for observing NoC traffic. Counters are one-shot (no wrap-around
or interrupt) and saturate at all ones (-1), with optional pairing to chain
two counters for double width.

Patch 1 adds the "arteris" Device Tree vendor prefix.
Patch 2 adds the Device Tree binding for Arteris FlexNoC interconnects.
Patch 3 adds the packet probe perf PMU driver and admin-guide
  documentation covering the perf interface, events, and packet filters.
Patch 4 adds a MAINTAINERS entry for the binding, driver, and docs.
Patch 5 adds FlexNoC interconnect nodes for the Mobileye EyeQ6H SoC.
Patch 6 enables CONFIG_PERF_EVENTS and builds CONFIG_ARTERIS_FLEXNOC_PMU
  as a module in eyeq6_defconfig.

Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
Vladimir Kondratiev (6):
      dt-bindings: vendor-prefixes: Add arteris
      dt-bindings: perf: Add Arteris FlexNoC interconnect
      perf: Add Arteris FlexNoC packet probe PMU driver
      MAINTAINERS: Add entry for Arteris FlexNoC PMU
      mips: dts: eyeq6h: Add FlexNoC interconnects
      MIPS: eyeq6_defconfig: Enable Arteris FlexNoC PMU

 .../admin-guide/perf/arteris_flexnoc_pmu.rst       |  209 +++
 Documentation/admin-guide/perf/index.rst           |    1 +
 .../devicetree/bindings/perf/arteris,flexnoc.yaml  |   74 +
 .../devicetree/bindings/vendor-prefixes.yaml       |    2 +
 MAINTAINERS                                        |    7 +
 arch/mips/boot/dts/mobileye/eyeq6h.dtsi            |   12 +
 arch/mips/configs/eyeq6_defconfig                  |    2 +
 drivers/perf/Kconfig                               |   13 +
 drivers/perf/Makefile                              |    1 +
 drivers/perf/arteris_flexnoc_pmu.c                 | 1486 ++++++++++++++++++++
 10 files changed, 1807 insertions(+)
---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261123-flexnoc-pmu-b8a6de5f2de4

Best regards,
--  
Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>

