Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916522;
	b=usr9Kwn/eEUciKoFQy8pyhmeFgSS1C0Heqr45uw1ZDY7mC53bcbFdmTAzztgYqP5MNlq
	 o/LzNVCF+XngYFzdGTeHbfzh5Wjo9Z7kTG0WLA/yHKENdgYal7cBPe9IqC5h6mkQCtrwu
	 Qnxxj/VSFi/W8YqbFymF7MbXkgUFKq7kqP+AzkiOPgEzN6AbabR9kqnLi/lespWk55c2L
	 Mz32YdlCpM7PB9+LkdcL7u/QK5nPgrR9fCsWCmATqNtgMVaQ1/RnWpQxlALNfr0HldAPH
	 RiXrddFGVjHp29BAYOjPTxJjB7OX4bwMri4j9PfCAnvppEohn6iRzGR6fh+hby0GbDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
	b=eh+VDIj/+k3JoNSZ6bwRS79AlQQ6tck666r5C19b/gdoePT4IAZWb+VIawUFsAUcLbe5
	 6F6TdV2fNEtlNRwZJFmdrnxw8s+ao3hyeSzD3ec4/mhsYm8wFo2lAmfZdUEvMgCkCdEg8
	 X7RnOs2ORcwiK58Www+sLUyAgeMaBo/eEGSOEXjRDwpnr1+i/WxS8Pszve1tvyAlrJlKm
	 jhhgQHgYoihge4LZPTGxrtzUQMDsQM+UDqTyxHwCXbaSRns/NVIrC3Fm+1njOOJbzglnK
	 yfH1W0rAzG/VNy9g+QfeIJHqC8OWwZnFVPRwzhBXFCDT5svmshyw3UwacSJ3Clh13Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pLe1/dvh";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561E3606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 15:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 561E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLe1/dvh
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1d18fbb98so17362575ad.3
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 07:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916522; x=1797521322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
        b=pLe1/dvhNB7CzrhtbucbuqbrhqYFKdAMM2HU/LRDAWCmAm+RYddQ/e2QvkYZvatJhE
         H1woTEySM9sFmAedYcaJSN1zg9xkhJ9O6Jgv93cKiwpQU6EUCW/EUOptNAWExn3QUcPR
         3sT792uo/rKsO19KseZlT1kUxRS0iK5Xm9WVCLOK7J3KjffrfMjOzioBGzRLyuv3m1yp
         3HRkK1HQE5kj/l41PDcS1nhQ3KANdd9lc8KDdhU+FPJgKIaScKi773WCoCtPgJwqePkB
         JtnDEou3VJan3Co9x/8TfDV2S7baeLpmorMOTtZA6Af00A1FEaFzsr35+LnubyfpKyFL
         fGRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916522; x=1797521322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
        b=mh4IJYGyQi/oLVXcXE+Yw2HT45BwXAwpsMSFRDHZWTmKCNr5njVtaNoOUsfaPluTLA
         +3UN1oZY4oKyGkeXXYQ9+CG8yWDKLkr2WsGfHx5zqJF8QzLA3fXbvdPotE3MMAXL16bg
         0q9xjDXlpYro828/25kOm9or3l5rdqjaGjt5YIFB+MxGAOUYLF+eM7+v8htb+Pt6g80I
         Pg6SBS7yeKz6qULxY05DVo5VUmDSlcxkmaaWK4WPtDbRkhm4wp5aNfAvjV1a/+bTGzHX
         7m7un4rK0TnUlSIdAoFw4PgP4+7YexYp1LPBF4xD4eF3IPeS9Yq5ceQpUNMLOl2LFPjL
         hkMQ==
X-Forwarded-Encrypted: i=1; AL+hErHeXmqLJez2xgBvH2EPtdaZ69Zpfet8nNOyXln/CvyffAj5WCTETF274RbSLZAX5qjoXvL0zBVpN9kANOnuap29@vger.kernel.org
X-Gm-Message-State: AB4q+uF3Eu+43RoXny8uvDEgz16+7fh37ivAcZwIkKxdsYhBlD5fZ4iz
	NCN8HZADbxG8PTtsKJFOGtalgx3bA1jxmUfEpB1KaO4PViBo4kcnRxEE
X-Gm-Gg: AZFdTZez7CFmHP0HD1EydUhKhUWa5KXT6trjLTq54zoQxEGgsONi/lo01QWPUHKdwbD
	dU/b/vAfJHYh45NNLe0aQYfBQiCefOOpJBOKmkmhilOYGK5H+wnInqAt9oMShOPfOEKEUj3GjkJ
	b3nYSWlVs5cFh/JMMZ1LPKnwoFIzrQgc8kTvPLgK1TTkybOcolnHIIj6JO3FB9evenBHv0/zY8K
	L/8PfZGsAtpyV/RoLEt9er8PXo9Jqq94IUvS5AYSgTS6DwkbJALeq1xajfyUCvoCnbnZUVmHj9A
	eErA93OMH7atQ21GKF43g9AgyHiUb4k+Hl4htoNaCBQia3vERcOXgccfkMhlWHBjSjseOIOjRkj
	VukWsOx02CcAAh3Bia6xPpFv8Pzx2d8LJzATabRd8VOE32nzzu5fXvpfk355Qf9/WpJR+cFhR+p
	K+hI84fmikL3lBL1m+ITtL1R7LdeOk1fhl/4jbhi8Gn9MdIAPLNHvcXu7WCUfOrxuvJ+FbhT56c
	m7pEcAr0cV3OhGgQDTeyezdnh8Fsp8bG3VBZ7nbdh1JUle7TiUrn+toO11lnrcVMHJ1ppDQfxG+
	c0AWtWD+edmizUkAnKUS9H4=
X-Received: by 2002:a17:902:f647:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f42c40d3fdmr61959985ad.28.1796916521641;
        Thu, 10 Dec 2026 07:28:41 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:40 -0800 (PST)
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
Subject: [PATCH v4 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Thu, 10 Dec 2026 23:27:31 +0800
Message-ID: <20261210152731.95070-10-idleassetsd@gmail.com>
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

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..50d7d9c04ed53 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3463,6 +3463,14 @@ S:	Maintained
 W:	http://www.digriz.org.uk/ts78xx/kernel
 F:	arch/arm/mach-orion5x/ts78xx-*
 
+ARM/PHYTIUM ARCHITECTURE
+M:	Harry Bit <idleassetsd@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/phytium.yaml
+F:	arch/arm64/boot/dts/phytium/
+N:	phytium
+
 ARM/QUALCOMM CHROMEBOOK SUPPORT
 R:	cros-qcom-dts-watchers@chromium.org
 F:	arch/arm64/boot/dts/qcom/sc7180*
-- 
2.47.3

