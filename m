Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702349;
	b=KCj4u2P2gYvGaQWaotGnaROamK6wylSkyQIlHYDm8ilO+JMOEW0E2DttQ5LNhbF5cOT3
	 1GSBj3awZBaLcjIrYMY2HI0U0fz7aIi/YJyyzfBV4N6E8kOgmfwnDyvsGAKv+oacV83vT
	 AqkMCMEaCUKnqig/Wx2PYhlDDHtRFRs0Bfb6gmjG/Ct1/FyHyZGyECoaaKyTnzHtBP795
	 64tG2lXWFsMl67x5NoLdIhaO6aYC+orLrxxD7y6Ha387uZeivMj8h43Ab43CmYF8pumsy
	 JAgNFaY5Pi5qgIrOrHofs4U8mGV39wnaqK2ydfVF/Nk8qH6kT1gof6/XzEUpIjC5zPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bxvTMgLudtE3oIy+sjLaFA65MyHwlrz5yXQMi9w777w=;
	b=JGuGOM/plfhS0HBgO5ifuVWZA7FkXDtA7+BguVn1RQAaeg2CNKLBPvsZ9y+J6Cq2H5C6
	 A0o6DteCf+FsPfiHezk4CmrZl3lrPI5aqUQ6eXxnUBHcQUFf00pULBL7aIRFYpsBPnd12
	 T4EWtIMCw+lm0ZaW1INtmQjbqzj/+DFc5zycK5dVENUkFy6j1z9DDy6rMP3okYhJkzrX9
	 x/C36//mIn+qi8n/E3HpomySYcq+bBoihV+R7i6tiOSUp2jbaVZag0nF379I8b/TQf4na
	 hMpJEK8cSAR3Ed8eI/lH2Hu0oeTlEzvonEbqeCE/qHOo3JY2Lcf9ymPGIBBBXGIdwSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Elk/vABz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD70606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 07:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Elk/vABz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 792771F000DA;
	Thu, 31 Dec 2026 07:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798702348;
	bh=bxvTMgLudtE3oIy+sjLaFA65MyHwlrz5yXQMi9w777w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Elk/vABzAid6G4EnxfS20ruFJhnPnj3Fa4UBbWZEcY2uHii035ck/LUSEYRCbDqcD
	 SzigfnPEzt3/Z0r9HlAbBdeaWlvK2tzQgWpF36iooCxr12fPFtjB4iBpvHpML0nLIu
	 vrORE/sSBFwdAl8FHKslmB/6b0nvTfc9YKKTXUyRTWXVTNb/dFNdcmr1C6IuffawND
	 phH3bASQ05WtnsdEK5xjCzKA5XvkMAGRiLJA4QIRWM+qrFG4ARjqn0je7vJSYUSpdm
	 mm1q98A7nk+cljHth+BPMYb6sCeJgTr1fCauG4VK3XFH6GhI/3iGBnPJDVZNgqT59+
	 zOMU7jCwvUipw==
Message-ID: <sashiko-outbox-293670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 0/2] RISC-V IOMMU HPM support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Li" <zong.li@sifive.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261231072132.3408333-1-zong.li@sifive.com>
References: <20261231072132.3408333-1-zong.li@sifive.com>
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
Date: Thu, 31 Dec 2026 07:32:28 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231072132.3408=
333-1-zong.li@sifive.com
