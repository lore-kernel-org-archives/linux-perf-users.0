Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200258;
	b=sDYtEW3EyzpIT5bov3OqBzlCxy83H5fSajlqTzdAvj3jAtmndcgWyPUYSQ0Ks57QLjvM
	 UzIDtg2cGj9pp86OnUbqHx9xxid9KQ5XeqNWRvVcmnV/m7ZBkjcyTrVJR0GI6bbUBpA98
	 X6PdRY1WgCLeTjWhLHCLB9ZdrOEw7xFNk17+IFodPXW/9QWNo83FSBWvZzPLlswiIVxw6
	 3nII500v2lFPz0AWLmWpObmwiNyxcTvJeLPvbAWomttCQ941x0immQjpDNB1tSt7N3SXC
	 mjE/r+4SGGD/b0lIfXanNnecg5pX22lRYFZGFStsFEGnSqwr+DTyNazcaWfyMKwpPvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=;
	b=CLC8xBpeEBVa3em9NE73yAFi0WRmE+MoZbsn4k3AlL4bnk6bqpj1IuuIt6v+yJ8ukNrJ
	 Y3FlgzD4hKmsxD7gVrrs3yIASaeYGOyLsu3x0O+mnlNLkRnuICzIzlphs1xMs1lSR8pGw
	 YxIpgvYmHv2fIHKpMU8fY08XXqlJvObb+BPW2pwEfvzQ0V6XMXv2+Sg9OxQO8cxTFzVNt
	 8vDxiETSYHYOxDNYaxbuUnzmKOW0Lcu3VmpgvPj3ImTqY37ngkd/gTqRBQh7H6IRVlRVz
	 6LTTvBJtTFv7sqmeYY3Pv8RKdHaAKj1sZWBXn/cbQ/XTgP7/C09mNE82BBElyJp8e4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2J98Udg;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B59606A323
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B59606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2J98Udg
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b402824d07so8108881a91.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200257; x=1796805057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=;
        b=n2J98UdgLDgzJIGVS9EqnAurtCa+3Nlr9rYJ7z/Cq4PuemRatfCzhT/KivOcvTfqqk
         mXHTRofirPm2avkPjm92ePKbKiKz8bNS9p79qgLwyv4lOXvloOXgaMe+rmb/Hdh1NveX
         +Xrsw399xBWzgdRfhHVdWAck83dq7UFP1vmS3L4w3MFhyaLB1alCvMSypsCZBGYJt9Z8
         b0rIVQccqHg2U/wvwiK8AROatpA916LjT2np9yqB249GUFiPmKSP83hHaQPeuFihqWdT
         7Tv+6ajZA+/WzrUw/7t92p/W6elQNBs5XKCfipErrml15Lr0xNRVRbfyWkJ/3PkD9aBG
         Hj9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200257; x=1796805057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=usrIQvQNEIem2rWOCZRadEOJPqrwrs7fJdzurTUTwX0=;
        b=KaRRF29OcATImowkWbqcsnFIOn/mQdga4caboWGp7rZ0EggnLkMi3X+iH3BjJgEXzH
         c+tCAIdh75il/DfdQq7ZRO9aDfxfCBeINMGfDYg/RbhtFY84fyCreHdaKp+9+6fn0xTd
         eYlYkVD2KFd9yRdWmZcs60qjJfexK7bDDPBeJlZUA4SIXlPxfp56mK3LUL8v4jMMVZj9
         JbFGcye+MSMXFPwuK+nT0rlzJOoemaxgrFQPTiJmbctXOyQhzVSvdecFG5f48AvvdNid
         1u9pNdF7ewApLj4onpI9r9uKq8bS4RBwAJnWgGRMAo8unIs1CxEje850PN4xSFAJalF/
         VdoA==
X-Forwarded-Encrypted: i=1; AL+hErEarHIew1a9nVeDZvlXYemTmYEFzxNNe/jioPmpgswq6oyxs09dLEQQC81vQHTPMZQkgsGZLku/pE7wXsTywL5j@vger.kernel.org
X-Gm-Message-State: APuU4Z8RoS1UyKwVsQhsSdS0U8byCmjVdsbfwJYSxMlxofLtydosuqQK
	x+DWxZVdqESy4q4FsV2eWasKje7DbxSOeJtyZz9rOBINfdKQnfvxr7nD
X-Gm-Gg: AZFdTZc2HmMNk2+W7g9ivYg9gGRQLCr+PKgTVDbrzD5CT8DB2+yqTKs5CRbEIvpfNvF
	0hyrfl4kSvgxwILqKgz3ZBLQhuT8x78m4WVxtglE5EKFrUQC99t9kMHcP0xHylCRhmn+dh3zKR0
	TeJPGJwLyn+RCk9vbC88z8iyrDe2vFOtrSWJuFuOyIRi37Y1ZbCc1wvz4ef5Bo4q8LmVCfO8cfK
	iTOdrkRd9AwfPro9Ru+3xjtMINSsxS0EORQyenakLjkWuXoDZriymefVjzniiJ+BUwOZ2eXTml1
	87Fqu3nOzEo5SrUJ+NE32QUrRhYHhYPLjdfZOEHEDBm1cBDKD6AReOfUD9pYJlAvtG4ALyOwxUJ
	Rfv7NFG26Aw7bMzj55N3dZWoScPteBo+7sFLLHNIwkEsIIbuHkaK+c30KuUaYWj+EoXif0i2398
	7JGqasBt/bEk4lsxJfaW8GjlxBAhsbzR/DMHSjFS+2HOodLTBLZ6ZMytDv/7jtsT1dkP08HT4HH
	gk00hyjlRXj1TgcNn1J190+khvxEAel78PBpncAcM+xrx/S0Z4ErvMMBw5AzaMd5gRAsPI8YwBZ
	vVyryhm+tF0Oftp4HOH0pykGevDVULQcTK7ccg==
X-Received: by 2002:a17:90b:5546:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b41c935639mr43255947a91.46.1796200256870;
        Wed, 02 Dec 2026 00:30:56 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:30:56 -0800 (PST)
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
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: add phytium
Date: Wed,  2 Dec 2026 16:30:44 +0800
Message-ID: <20261202083046.13304-2-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202083046.13304-1-idleassetsd@gmail.com>
References: <20261202083046.13304-1-idleassetsd@gmail.com>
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

Add the vendor prefix for Phytium Technology Co., Ltd.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93..374568acb2 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1331,6 +1331,8 @@ patternProperties:
     description: Phontech
   "^phytec,.*":
     description: PHYTEC Messtechnik GmbH
+  "^phytium,.*":
+    description: Phytium Technology Co., Ltd.
   "^picochip,.*":
     description: Picochip Ltd
   "^pine64,.*":
-- 
2.54.0
