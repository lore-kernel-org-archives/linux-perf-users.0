Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688687;
	b=vpUxm2PQ42ycixu2vTKU/v9UjoYUMGkhjSifjG7Ovyw1jhE5l6GX2gR5s2992Bj8QePA
	 cn3yR7WFZ8S0r42QQyzQerFvlSMGb5Is2WGtqbUTStmrXhRKhTEDcfUltlLvOCgDLnHok
	 TyETKugeMZ1FSfAfhWmKXXTTMxPdjIi/Mvpqd4NVLXoL25nv1yt8sRHAyCHmEBPFwU923
	 iEncMVLaleenhG9AuskP23pxlXi8UfeAnFgAaO3udastB1U6VzpyrIw3Rsj5XhHG32MMo
	 buoS6tLBAFz8tyL2VpodI1xCEKtqwJAU5Y35n2LIPltrnf4mxsMNkukH4VSz5S6KU9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tTmMeSy/nMgUkOHjuW+cSX6LdqQtldwfEzDSm2vczEc=;
	b=l8b7Y03Z1HEc/guuo5tBGPVxBLKPtSuN5EFRljc7npb7fLDbeCg8vaHkyrpxEKcchN60
	 3iDGqYxZWm8gHWSk4d1Z/S6Hp3XmJtQOHjmsMjf4oa/7UeAtY2/wy+yl5fxhGN4CgrfaD
	 kclDtajGj+0bUVoVgBucI1FXjwjAxebqlr2ucB83qcGfznGGJvgdhW7RNIeEzIifg7mk6
	 Opd/PVGlWS/50Z2CKS5Q/48Fzt1AqYyKo/5Sx0vxP9uDpUWG3NNfBPk0PjpBG3H/cw8XS
	 H0gpBg7IHgib3RgZpg5IMVeKCJyApKT+Di9y/dEQfUEXywLyfnYOTS34D2tkoWV8Szw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bS3OhW/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50B4606A31F
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 03:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bS3OhW/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BBE61F000DA;
	Thu, 31 Dec 2026 03:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798688687;
	bh=tTmMeSy/nMgUkOHjuW+cSX6LdqQtldwfEzDSm2vczEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bS3OhW/z36yTl/Zx8WxzrIiiyVulDthFkoMzXviV1LQrhvdGnWP0vxognQdo5pAFS
	 nHZArDlqWiEIJkVbKFLqq/2BhG03R0ap411DfGQw6KQhYfJuIUuvGahl4EovlWs/yE
	 tzRh/CiM4qi8gwIMjOLGC5HsHAfLms+7tVGUW+aYJ091oWEZkEZ6Yr9D+2Wc1ov1J1
	 t6ijfQfWeXPouPQ084OTwlQ+tLglM+6/tzP2QT0yKj4I6+Fa+r13s3fXOQwd5iqhjR
	 xfe2ey6lo4ZPMwtbif5PmgUQVRS0VGpMUcGRr41rErxdLu+VkWQ9Mp4VSw3SUszo0q
	 U9QjvIv30putA==
Message-ID: <sashiko-outbox-293550@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] perf/x86/intel/uncore: Client and server MMIO fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zide Chen" <zide.chen@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261231031634.538052-1-zide.chen@intel.com>
References: <20261231031634.538052-1-zide.chen@intel.com>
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
Date: Thu, 31 Dec 2026 03:44:46 +0000

Sashiko has reviewed this 7-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231031634.5380=
52-1-zide.chen@intel.com
