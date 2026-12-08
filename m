Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694785;
	b=0igwd1YuH+RpLFcax4LuuLdhC9D3oo70A9xvrstHKNYTPUevMcYjZe507aLpJ8TCjICb
	 1s1+qk2n+GLkacRCGMjepNEOesRrrop0CFHr4bmFiJ09T9SNf60bLG4zxtKZuKCiHKTDu
	 N1g7HxHBfEBihwWMuBIuNGerojxFdJLuG3Icu6AvZhJ4h47KdlVdK1EbUNWlmEJEK0/QG
	 ke2WdGKO81E3ZNtR4WtUa5Ymd4pMfQ8QanB8fIZdz3id7lL8mo/hSb7e7pcfLPUsXCuVo
	 HKNcXbsJix1kFCwsPf5SfTj6vPwZUxm6AIh63gDgJZTDVMmZJtRuPRmq15RsISfqY0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K05/yHoBDtYS6obaZVxc8+mHHbAN52Gw1tGcNVT/zxY=;
	b=GY6wbUbaF8JtXK10aF3p8v4NgVE8KsWvNKWt02yStPv3h9rgun0PU6JfdaWdtS23209c
	 fuPA9bL+gkcGFANSnWgf4JfUC3PwUWH8Hk5wSsj0MRiRf/MjXylpKqLz27NS62Y1/fx0L
	 daPeDpqkvQkCWInD64kVo1N0wlo8MKbOKNNkv9+0ysQLDvrhyctsW5aDQsUh6XTIcb3TQ
	 LbjXIyOuZ7hyHhNBAEjCnTx9hw1g2dKt05WTOlSWpItUozNAHIURJnpPa57bba24BDXgK
	 WjBmHbgXfC14/5l8cWKI4TSGJ7fiD4GCvo47gkzb/bay6TRpiOnC9JwmLak0GMu/gng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B3M/8Mi5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DA1606A681
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 01:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3M/8Mi5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64B691F00A06;
	Tue,  8 Dec 2026 01:53:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694785;
	bh=K05/yHoBDtYS6obaZVxc8+mHHbAN52Gw1tGcNVT/zxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B3M/8Mi5JAn/FG+lGjkAKS4Dzgm1hkvxi9AgRAa7e09wR7WABCvYut8hoUGarOQll
	 YPvzze39v94CNyXtZIZFOtgvkZKjuc0lXBkR6mP4pNO2w3cnr8PMSixsKBGzBN50LX
	 upxeda/mo4JfbBYbxYnx9wAoIyOcr1DWJuIAU7sOZP00D630/FbNSv+cCc2M+9l6/S
	 LkRYi7JT0VstjnXPNjTGv0PQ7kfC+M7hfsZ317MeanQnSG+XTEN/b3C/1w6JaZKfQT
	 sjZtaOWLj+sJ/sT2TkbiSztM5L8qRjH8E0PEn14OMR/ZUx/zOVJS/ZUBH7eLynZ6Tt
	 +Y9XAUNJwfJ6Q==
Message-ID: <sashiko-outbox-255573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 0/8] perf tests data: Add build id and list tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208011743.17148-1-acme@kernel.org>
References: <20261208011743.17148-1-acme@kernel.org>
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
Date: Tue, 08 Dec 2026 01:53:05 +0000

Sashiko has finished reviewing this 8-patch series:

- Patch 3: no issues found.
- Patch 1 ("perf tests data: Archive a userspace workload recording"): 2
  potential issues (2 Low)
- Patch 2 ("perf tests data: Check build-id cache missing entries"): 1
  potential issue (1 Medium)
- Patch 4 ("perf tests data: Verify buildid-list with-hits filte..."): 2
  potential issues (2 Low)
- Patch 5 ("perf tests data: List kernel map build ids"): 1 potential
  issue (1 Medium)
- Patch 6 ("perf tests data: Inject build ids into a recording"): 2
  potential issues (1 Medium, 1 Low)
- Patch 7 ("perf tests data: Override injected build ids from a..."): 3
  potential issues (3 Low)
- Patch 8 ("perf tests data: Check perf list options"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4-8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208011743.1714=
8-1-acme@kernel.org
