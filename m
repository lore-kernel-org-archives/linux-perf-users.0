Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.77.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043106;
	b=sEdO7wSZQs4lQN9m67w9IZIFAIh1cTsA3nWCtmgwmzdahZCUlEZXx2fjTzI7pbomRjEF
	 kr4l39lRbXcgpOdOcxRtFTvxeHKwFHP3rCzh174cM9L1WAlTZbOeQ1C3azVgqKgtAy5og
	 JM0HvxG4q01qP8hn0oHj7YrrIFLVXXN7BxS4ib7n6Mf9ZkkZn8eq1kvL5AXLhMl0i7rbz
	 isNqs6ELMqAMK2daHeAkAjMlJ/pWo29mLLAhec0862G+zXWB9i54UZeXmxYoHZ6OQHkPb
	 aNMT+EuXLQPN+BU+uRXUh+x6YuHnN6peYREgqImXy4xc/H/vYKIHZnhda3aQTkmxaRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043106;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-Amp-Result:X-Amp-File-Uploaded:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=lz76Omp9GU5Tj7KjvnysHnZJJEq8eBMyRc33u3DOIZY=;
	b=Rd3x73lfJfOvcIKWen3aVK3CsOslkwzEmYlJU/p8QaS+OpdLWs7Chp9ylzma9J28lnQB
	 gJHr2ALh889BD+Ls88uc550/d/Agij84NSK66afK4MqfUuSko0aqCurNknUol566eIukp
	 to3RLgBUYhqoVU54ZBdBN755OXHrJ5WsQlLDvpEr3ilhbKuMUJIhk5cwasZ/a5oU1AaRT
	 0Xf0agtRoR8gpU+VHyU5YuSNtFPDuHby/HdETjhjIdX++SkzNRazg5LO9vf+8jKieY3UN
	 jO3dwbncC3DLEnETXPiNsx8IlRhdtVd4EL3vhUE8+vCf+udyyp9d0mGFxuaCwD331Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	arc=none smtp.remote-ip=207.54.77.50
Received: from esa3.hc555-34.eu.iphmx.com (esa3.hc555-34.eu.iphmx.com [207.54.77.50])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 44729606A335;
	Mon, 30 Nov 2026 12:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44729606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1796043105; x=1827579105;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=/zcdcyXGEZ4UTJ77qZO6FchplSdWNDymLmZvjvd2RZI=;
  b=Bo33nB599J3+v7PTreKPMCwYMVluBeooMAKmScLtNVVZeylcvzmljNyc
   qwTb4S4dzZoHj2IDNM8tAu649S1oM5KZk7mnWOl+XCnhK/IIkaBcQRNMZ
   VHGHq+MwiNPZK3nccNvf54Pac6hhDdYn1WGKQA3GCOaaO+KCCxfCT1z/2
   2Wwo+XrjWkvzBOtvI0wFSOFBoGsnmmCQnSEP8wnmgeRx9iuFyg3D132T3
   h8ewzmzhLWcOcQGgPU+aaMFQLXzogxnNHIrob2iR9M0dNO5RCwhdXLLph
   nM+iLnykKr4vn2rbB7RU6OJEZ9QeB7K9xsvt7iduA1PETyIHe55f5IiSU
   w==;
X-CSE-ConnectionGUID: aNG6HT6VS+i8gCwUktftPg==
X-CSE-MsgGUID: F4gkSDLSRquuFLM5GIjMtw==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces01_data.me-corp.lan) ([146.255.191.134])
  by esa3.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:33 +0200
X-CSE-ConnectionGUID: ExDpAV+9TYO4USJprKaXXQ==
X-CSE-MsgGUID: HM0tQ8LyQouB9Ff52Zf8BQ==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.2])
  by ces01_data.me-corp.lan with SMTP; 30 Nov 2026 15:00:07 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Mon, 30 Nov 2026 14:51:32 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Date: Mon, 30 Nov 2026 14:51:09 +0200
Subject: [PATCH 1/6] dt-bindings: vendor-prefixes: Add arteris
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
Message-Id: <20261130-flexnoc-pmu-v1-1-76c1ecf6f188@mobileye.com>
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

Add a vendor prefix entry for Arteris, Inc. (https://www.arteris.com/).

Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index ba2002969373..70ec986b1aee 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -180,6 +180,8 @@ patternProperties:
     description: ArmSoM Technology Co., Ltd.
   "^arrow,.*":
     description: Arrow Electronics
+  "^arteris,.*":
+    description: Arteris, Inc.
   "^artesyn,.*":
     description: Artesyn Embedded Technologies Inc.
   "^asahi-kasei,.*":

-- 
2.43.0

