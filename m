Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.77.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043107;
	b=LeEVDxqw8d6WWeAMrSZl4F9+E5TsYPhXZzK4LetSwLzIsw/l5QqJjF9wzI6ua8OAt7SO
	 Rc/5KcB0J7x5ueec+AfczLMWsQ+IGl04bUM7R1SOOF+346pLHz2HyQx4xaa6U7jwyuUJq
	 Ve0N+lLPNYnmiymcwL40OLlLzQQXN+WK8/H1SqImdxGxhe9BiU1R7KP4/DBJ3B6mShO6Y
	 PlNobjvOHaXe9NghT6HIQ/CBkPT6iKFCgmCFhLEdhEXToSsLFRmpVvgcBUb7ywM1AoaeE
	 BffjbXP2ELM9QyHf/fOwJa7s+VNrmnMEoKssCykpww02djFpoBuKrBP0t8wH0VuPf8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043107;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Amp-Result:X-Amp-File-Uploaded:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=1tCmxR6i8kVZFerabzJwRq6AmrVvL7RD5SZ0I6pglEg=;
	b=fD66zpLCPpgPiMh/+BExL1bZcpRDpJGEBiEeQraezEmKL+opoqkikaPYrrMCBDirTyJS
	 pelowY3JyT0p5iB4mzyAal4CPckgOOj6UOS5rQE0XsuyXg9FP7BA4um/bV+NseJBQmOxA
	 Fd5kdTWtWJUmOhME8GPIOk9J1BhYwwVmd4QY6DdCDiaqqfYISrp+YS3ZHFrflF4aovog2
	 2GQjVTGZ3PG1fynNh+OrvPhx4Dd3iOTZ6JxzFKpRf7Nva/3qVkuZxCpRrq7ZIJN8eyblZ
	 HXOPKwwNUTabiWOfEmcBOgT3dxS2iGsx4hvl7vG3HqaBUrCIfPoGpa4AamFd/VO6otg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	arc=none smtp.remote-ip=207.54.77.50
Received: from esa3.hc555-34.eu.iphmx.com (esa3.hc555-34.eu.iphmx.com [207.54.77.50])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCC53606A329;
	Mon, 30 Nov 2026 12:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC53606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1796043107; x=1827579107;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=Fqo1S33ljk1YV9HS49dIbJklYWfyXzzqoGVizCTdu14=;
  b=m0nRypt0B7MwjcD05T7GhGdNfje5i46/jbdh8LmbfF0jUvL7H+wNHpBJ
   1y7nil/nXvFTPH/+QJ/YhAZE3gXMprWZ12jD0XE4vkEmJ0wLoWVe1TUcE
   SGzQjllfu1e8a/9d3lHVD5VhgpxoqahmnyJn7SkWU132P8zMCXxjBO4fj
   QXS4y4oJoinE8jQ/i3Tv4OvODczJpMAd0ObfX7CWf0B//Jii2fpwG3x6p
   SMqm5KJS36XPR6/xHY2POOJnNEI8X5O9QohvvrVCKQQY8JwAqe/K2Ly0/
   10/CL41AsfJxBfJERvg6AhpIsab5Hxnw44XFVByB049N9+uJ11KT9QExX
   g==;
X-CSE-ConnectionGUID: aNG6HT6VS+i8gCwUktftPg==
X-CSE-MsgGUID: qcET4yHgRbCVq2Co0ZMhOQ==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces01_data.me-corp.lan) ([146.255.191.134])
  by esa3.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:36 +0200
X-CSE-ConnectionGUID: QxdIuEZkTg+NtT0jn/QvQg==
X-CSE-MsgGUID: tK+mnX8aQiOPj6n0xJUOgA==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.3])
  by ces01_data.me-corp.lan with SMTP; 30 Nov 2026 15:00:10 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Mon, 30 Nov 2026 14:51:35 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Date: Mon, 30 Nov 2026 14:51:12 +0200
Subject: [PATCH 4/6] MAINTAINERS: Add entry for Arteris FlexNoC PMU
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
Message-Id: <20261130-flexnoc-pmu-v1-4-76c1ecf6f188@mobileye.com>
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
In-Reply-To: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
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

Add a MAINTAINERS entry covering the Device Tree binding, admin-guide
documentation, and driver for the Arteris FlexNoC packet probe PMU.

Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
 MAINTAINERS | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 782389bd5cd3..78802945f19f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3965,6 +3965,13 @@ F:	Documentation/devicetree/bindings/net/dsa/arrow,xrs700x.yaml
 F:	drivers/net/dsa/xrs700x/*
 F:	net/dsa/tag_xrs700x.c
 
+ARTERIS FLEXNOC PMU
+M:	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
+S:	Maintained
+F:	Documentation/admin-guide/perf/arteris_flexnoc_pmu.rst
+F:	Documentation/devicetree/bindings/perf/arteris,flexnoc.yaml
+F:	drivers/perf/arteris_flexnoc_pmu.c
+
 AS3645A LED FLASH CONTROLLER DRIVER
 M:	Sakari Ailus <sakari.ailus@iki.fi>
 L:	linux-leds@vger.kernel.org

-- 
2.43.0

