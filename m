Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599146;
	b=KXlh0lGRvybcKgDKo7yessPy3BIkFzJedY2l7qLTj5Ojt5eVknt7lwWHnKCHxIuZJDCW
	 c5Bd65qwO0oXBT+j2q1X5E6MvqLTOLLQA6GU8OMyFzSYuOFSGGG/N5xBuELyPeD16VMSE
	 vAgIBXPrRNG4Qo2f2A+umRtjlO6W5caHsX2N32Zk1CSM856FgkBKM0lWJmlg8mY/ijct1
	 eRJCnF2YaB79Qp62DSv9vKbl0zVHApz7sZj4LxGh13dC2Ty576F6haZaLxfdVzouuU6aI
	 k3BchsARwnpBsOqCmXskPMkJ7V3kb7zMXUk3HJvWf0LDeMPtOSMINsFEoXMZaL3Q0ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=voj8MFjJaBEXNP23xknzVj9CLXhmt6sow9+8ZWEJnBc=;
	b=nS16xIKa8jcRE+MEs9P+Y6DRi9wN61uKNTJPlygoLG8RsVVqJWrHS9nDBONdVvWJbTrO
	 cuOoKco0/W3RaqUHw45PAUdaipeg4qNtabZ62wRLur/64gatnkDM3/uoCzUVQCFMrewsL
	 tC0Mt+9+mq11XuPtvzexocgPXrnUBHbZql6hF8d1y2/lVy3chZ0qvIyn3ExR+UZ8K8tJP
	 TnlG3dc51TZUvXbOWezfs4pTJgiOoZOnIQtaC6zvdphDrWk1FgxDWRM89VMYyktfM6Hhi
	 BLN347C3yRu3x+vAVNGmgPCCf3Z1JvqIKofzhd5vUtG9gwud3wXPn0Xpv8zGcpfmYIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BDheX4j/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51082606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 02:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDheX4j/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF6A41F000D9;
	Wed, 30 Dec 2026 02:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798599145;
	bh=voj8MFjJaBEXNP23xknzVj9CLXhmt6sow9+8ZWEJnBc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BDheX4j/coVVJt+1aL8FHJU6stGW/TkIlGlNPTXLgQEn2shDv6F43Wmm9KM1U0EsQ
	 LWdj2NShKedjg6aMgEBAG5zWcKUwYMsFd210o4bHgiaufJU6vt+DCbuzQvhLcQd1uj
	 FIs98ZnAQtqPsgXefCxrpWb3dbLF/PyqRqsTNd2tbYRcpDZsYwl9tiyJ9xa9/NoiNl
	 a9V/Qz3qgczqlko8Z5WvUCbuBfhe6zDq7/QfEmF7b7Dh5m4qSnT7Y2yhu44SqaH3NF
	 s4nRONghxvDfsyhqaoSkHkQLjFm0PxQrkX4Rxb0goyN9lsMlYCTkSD+GT1O8+/s8Dc
	 85iWds8fKvmTA==
Message-ID: <sashiko-outbox-292268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 0/2] RISC-V IOMMU HPM support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Li" <zong.li@sifive.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261230023959.2339566-1-zong.li@sifive.com>
References: <20261230023959.2339566-1-zong.li@sifive.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 02:52:25 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("drivers/perf: riscv-iommu: add risc-v iommu pmu driver"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230023959.2339=
566-1-zong.li@sifive.com
