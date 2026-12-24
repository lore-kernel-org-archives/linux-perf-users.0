Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152342;
	b=OepVxwktdaDJV5YnGNFChsy8TdSMCAL7EiI/2HxhgyAdQZytomGgYfON9zDNNQ1QuVYz
	 uiIXfKt1SW2jGt6l/4elznOa/DmXUfDI0GTkMJKemKC2ZdKF3jhh2e7enOQ5nU4G4jd3G
	 GwIJLvqDEZGp+2U5Imo6eDdS50FRbXu986kiE0vcFkkz+Lt3lsH3cfZ34FjOhpcYGOdKw
	 w6WTDpNLD/2BE3QDA2N6cjcRZtJBKCXrlw09MKAOgsX1XME8211I++VE/ZoPBaC5te0oP
	 li4k0VYRkM81gNItTaspzDgWrkcCzw1n6IlJVWHEEeRY3ez2+pArJTSfxcZvBHCMWmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152342;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3qbvZ3JdnxxvBle3PNmCl1Io+0E3AIkuLusPrPcQscs=;
	b=mfYOspheCHHnCwe6NP32gNQis/qPPG1HyroeiBIvuG6QCKFYUyQYI/HA6/ljBa4IJS1R
	 w35Hb5cL0ma3LwUM+hsFJeAtHv7G9dL1g1clChP2Q1oUlzESIaAiKDQHDQtXKijSJR9cv
	 aswxdxI6l1ThUiUh74gH6tIsjw3wuXhpWMKWpFDU2vozDfeE+L/2t8NkJXu90ky1jBTEC
	 baLYZMBxWOzKBQFZNzYBo4szIBCy3OQJR4ojkarVgunDPTzAj8+gmN+JRwODt+S14hVvp
	 4J33rwVNn4x8/URlRxzuxarsLv4o01nHg8/bNUX+VhURII4aHsldYAsVn/2pPnBSiFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTAGvOu3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CDD606A320
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 22:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTAGvOu3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7921F000D9;
	Thu, 24 Dec 2026 22:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798152342;
	bh=3qbvZ3JdnxxvBle3PNmCl1Io+0E3AIkuLusPrPcQscs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HTAGvOu3fqc6xZBvQ6bXohjJ9E2jb1fUuzjWX9dseq91kdt8cnpoVGPfGQpi4jXu2
	 9lIdde7SRZUuwf9O2dq8syCDf9rE8v2oJi3TmfSbOndI2BXXOj71dXy1rz8nW/9noT
	 McfIOgCXb4LTXiY+MzxXOYLN2q5xGw4UByrGro8C5piJt9GaLHjXzSmHz/qrBzeGBX
	 4u06W39AjMB573vY4YQK7+oNGT5MyBZXIMrYMi8gZSicXMbFI7Ln1mEBwNH+AnmHA+
	 3C3ChdlgqV/jm/6Cnzb7p5DUzLU5L+bYb6nFnOs5ApW6pJ6RpKTjOT6hhe0oV3Hcsh
	 aDq5dJLPo3hsQ==
Message-ID: <sashiko-outbox-287724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] perf: Fix use-after-free of ctx->task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224215738.418632-1-tristmd@gmail.com>
References: <20261224215738.418632-1-tristmd@gmail.com>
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
Date: Thu, 24 Dec 2026 22:45:41 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("perf: Fix use-after-free of ctx->task in perf_instal..."): 3
  potential issues (3 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224215738.4186=
32-1-tristmd@gmail.com
