Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.77.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043109;
	b=E6etdIbapTTfg/YrJHxEI2hsKihxVdx/rBGg4XoXb5I5N2Xj74KVpGBZ5sTmMGivj4Nw
	 wimfMgYpvxjLaL2UU2GbVHXh7BpAvdU9s2fcvlUSs41AoCHyFeiB5+wiC1AYlK0UeDWXZ
	 GDOT4QjM+cnyOcEszd8fPiZskBj0BH5ZhHvnF+j3JIqOGXcpquKKmNwoD4/eP8Rvj7vRg
	 6410ir0XJtmYkXLkuz+a8c1o+b6iSZMoPLzxYXIJBRxPozebWgTcpN8FaFdDeR+6pShDh
	 YJMYirHPWlgFa19fOVPL9kF/t4DLsLKyqVoMk+svZmhkJv55L0EAePiDtwTczVArK1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043109;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Amp-Result:X-Amp-File-Uploaded:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=RQ2zwB+aj+uH7bhc73spA6Pa3mS8UjJOX06BJwtDsbk=;
	b=5bb5jWrsHDBZE2LdriqnnEUbcBCgwua/EO0bFbTpugfJvY+tRkmk+067X/UQUwCPC2vn
	 /DhVFiybrYkL/a6iuZ9kKy6uAtWJOXo9ICMOzvk0DMrOjKNMvAnY7c1d9vA+aXRhEg35t
	 gWP8sw/I3ubspwVW0epeCn+Y4wmkj8pR9ZmrUi4zshdvrxATW1oot+hEWF77nI9SHloJQ
	 9Q/CQH+zmmFtlGGdXnJSJQ5vVeunNNQ5Nfp4VizklJyGLq0HGQbByoqdbV1JvAeqqKemL
	 aFF2AzLo1ACIQ/OJ0PLd8wgrP7Fz4/zrkS3KxSc7KFacDiYceQWd9PEIQPtth52jFqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	arc=none smtp.remote-ip=207.54.77.171
Received: from esa4.hc555-34.eu.iphmx.com (esa4.hc555-34.eu.iphmx.com [207.54.77.171])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE05F606A32F;
	Mon, 30 Nov 2026 12:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE05F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1796043108; x=1827579108;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=YuUpOaIPqPoyHCsBvad2OpSgMWMdnfx6SiWMy34hEgA=;
  b=Azlnx2eDQ/EgYCF0A3zvv++k/GtdMpgfOVUtp0xp2HdhUKXz8m1JtSF3
   BTLFeEalHfuW6G8gu+xmC/g+WUAHFOue7Uxf3QLOLqOqPoxGIhjvQ1Wp8
   Z/4Sa+GQzQufsUDaqsFV6JkhdwUdIvmfh45wWZBm9t4vHL4G9ZDRp7Nbp
   rsKivdp10kEQHS83EfCa5qqfpJoD2yyZ5szg0c3uS4pWQNjVBdGMX6j5l
   68RJIhZx5qgYC99JsxYoalVKMAAO8syLKs5fEiW/ygQLpI+1+Novaf/St
   nzOXzguI35JBdQfpM6KuGx95EC/YYFvspuBD8jlBFC9T5LuD/1me3Cd0h
   g==;
X-CSE-ConnectionGUID: n75nbirkS6mcPF6Lr2/opg==
X-CSE-MsgGUID: Gdg3q7X5Tr6g7j2mhB9H3A==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces02_data.me-corp.lan) ([146.255.191.134])
  by esa4.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:38 +0200
X-CSE-ConnectionGUID: 7OJiireUShSOD/i6sUPZ7Q==
X-CSE-MsgGUID: KwdGbyMQT2eAYPQfyGbxXQ==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.2])
  by ces02_data.me-corp.lan with SMTP; 30 Nov 2026 15:00:06 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Mon, 30 Nov 2026 14:51:36 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Date: Mon, 30 Nov 2026 14:51:13 +0200
Subject: [PATCH 5/6] mips: dts: eyeq6h: Add FlexNoC interconnects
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
Message-Id: <20261130-flexnoc-pmu-v1-5-76c1ecf6f188@mobileye.com>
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

Add FlexNoC interconnect nodes for the Mobileye EyeQ6H SoC so the perf
PMU driver can discover packet probes. Set "label" on each node to give
its PMUs predictable names (such as flexnoc_ccti_0 and
flexnoc_interleaver_0)

Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
 arch/mips/boot/dts/mobileye/eyeq6h.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/mips/boot/dts/mobileye/eyeq6h.dtsi b/arch/mips/boot/dts/mobileye/eyeq6h.dtsi
index 5ae939d25ea8..fe01612e4f9d 100644
--- a/arch/mips/boot/dts/mobileye/eyeq6h.dtsi
+++ b/arch/mips/boot/dts/mobileye/eyeq6h.dtsi
@@ -48,6 +48,12 @@ soc: soc {
 		#size-cells = <2>;
 		ranges;
 
+		noc_ncore_ccti: interconnect@d1d00000 {
+			compatible = "mobileye,eyeq6h-flexnoc", "arteris,flexnoc";
+			reg = <0 0xd1d00000 0 0x1000>;
+			label = "flexnoc_ccti";
+		};
+
 		olb_acc: system-controller@d2003000 {
 			compatible = "mobileye,eyeq6h-acc-olb", "syscon";
 			reg = <0x0 0xd2003000 0x0 0x1000>;
@@ -57,6 +63,12 @@ olb_acc: system-controller@d2003000 {
 			clock-names = "ref";
 		};
 
+		noc_interleaver: interconnect@d2010000 {
+			compatible = "mobileye,eyeq6h-flexnoc", "arteris,flexnoc";
+			reg = <0 0xd2010000 0 0x1000>;
+			label = "flexnoc_interleaver";
+		};
+
 		olb_central: system-controller@d3100000 {
 			compatible = "mobileye,eyeq6h-central-olb", "syscon";
 			reg = <0x0 0xd3100000 0x0 0x1000>;

-- 
2.43.0

