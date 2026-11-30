Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.77.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043110;
	b=VYweXXNgEEV4NipcxuwXr6dMh2gHbKbtt06DJ9oBJ75WtQupdc9l1qbC2FkX1BTMnRbI
	 mIsnmVyhOh11ZDw9YOmCYP+HVS5ObuuoyvEwg8+FTXIig4qYP0wE+UNVGrDWgmfyI3NqM
	 c+ysEbasEIWCWv0NB4fuR8IMRB0rYYuV13/QXCCNX/uE4IykxKTfe77v1OVwxqb1tgr/d
	 WGFZpeaf/tmoTgcTIJIjdjJcrj8cO5RHbhDmzWdMtReJDRwRwcYrxwDMqeKMwVNcTycyg
	 P9qYh/KL1GTqH4GqghBcn8ESOXKfol3CxOeAOxcZNXGTtZBoux0jk5ihLImyvnNbYuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043110;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Amp-Result:X-Amp-File-Uploaded:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=V7sBKStH5eIkho9bwZPdOYqGv6J0KNP4Tt/jEjSd40c=;
	b=TefO9FrOBZZLntNEpzq7BGemQEWeIZqNovJj6rmNA9UF/lCHQW7ZRR2wxKOotfKiMYx9
	 TTRJ1bn0VEBDCxmAEX9dTxf09i6ysZc95U3a8ucwT9Z43A81gboT//n2S4CRg/dw06oC/
	 U0llsanDjCSfIJHWmaLAuor1EU6+9VVguJ8wHXEO0dgLh4l5nD6d51K/JyhxoX+8R3s37
	 HXv8bU50lZKHLUMMSLGfcSGGsurA6fpEiWrJ8Dy5gazhIJNIx+2WJT2Th///I1MFGELau
	 fY+yo3HYqrcbGF03smo/1aT30npUCLCgamT7+v/XZhT08Mkb8uEzo76p3V8WaSSI4nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	arc=none smtp.remote-ip=207.54.77.171
Received: from esa4.hc555-34.eu.iphmx.com (esa4.hc555-34.eu.iphmx.com [207.54.77.171])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B55060A2604;
	Mon, 30 Nov 2026 12:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B55060A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1796043110; x=1827579110;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=KeMuRCemdc9yyFs7EddcUA1FAz8/3HYJEujTJJXsJ3k=;
  b=ZW0uye7J5ZYh9sY+xcF1oUoA0RrQybHnGUECQGpofZE24M8Y9TpMqBrP
   rzJYxzWibyzaKkdlecd1GRcrvX3w3f9u1BAeRAmgEciaF4Ab7l5/OK/o2
   qsbwj27cgHlDFP7+0PCtaQ+Zu6VzCUDw38AjQB956ha+Hop4QvlxavTsf
   yKZrmzDvRPQgAd+KUMLjKCjNByHlKF8GSg2XEMj+m2kVdvmS26U1FazGL
   sNyePXmrB4HWr5VGzD5rjnM3eT5lc/tsyyW2HaiLY+Rogp8x8FrkZdjoQ
   VBY/ijJ1mGXQINX76ZgXsUxX5lFJR7C35QEXZiFNh1TZt+j3Wsb+v/cHO
   A==;
X-CSE-ConnectionGUID: n75nbirkS6mcPF6Lr2/opg==
X-CSE-MsgGUID: 2iODAUNESj63wJpdpSdaMQ==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces02_data.me-corp.lan) ([146.255.191.134])
  by esa4.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:39 +0200
X-CSE-ConnectionGUID: sIDP3fKGSYOZWx03rm/1pw==
X-CSE-MsgGUID: RFnAV0LeSMKsEZw1t9e9LA==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.3])
  by ces02_data.me-corp.lan with SMTP; 30 Nov 2026 15:00:07 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Mon, 30 Nov 2026 14:51:37 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Date: Mon, 30 Nov 2026 14:51:14 +0200
Subject: [PATCH 6/6] MIPS: eyeq6_defconfig: Enable Arteris FlexNoC PMU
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
Message-Id: <20261130-flexnoc-pmu-v1-6-76c1ecf6f188@mobileye.com>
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

Enable CONFIG_PERF_EVENTS and build CONFIG_ARTERIS_FLEXNOC_PMU as a
module for EyeQ6 platforms.

Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
 arch/mips/configs/eyeq6_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/configs/eyeq6_defconfig b/arch/mips/configs/eyeq6_defconfig
index 0a00a201937b..a3beb0b19806 100644
--- a/arch/mips/configs/eyeq6_defconfig
+++ b/arch/mips/configs/eyeq6_defconfig
@@ -19,6 +19,7 @@ CONFIG_USER_NS=y
 CONFIG_SCHED_AUTOGROUP=y
 CONFIG_BLK_DEV_INITRD=y
 CONFIG_EXPERT=y
+CONFIG_PERF_EVENTS=y
 CONFIG_EYEQ=y
 CONFIG_MACH_EYEQ6H=y
 CONFIG_MIPS_CPS=y
@@ -86,6 +87,7 @@ CONFIG_MMC_SDHCI_PLTFM=y
 CONFIG_MMC_SDHCI_CADENCE=y
 # CONFIG_IOMMU_SUPPORT is not set
 CONFIG_RESET_CONTROLLER=y
+CONFIG_ARTERIS_FLEXNOC_PMU=m
 # CONFIG_NVMEM is not set
 CONFIG_EXT4_FS=y
 CONFIG_EXT4_FS_POSIX_ACL=y

-- 
2.43.0

