Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097960;
	b=op6qRCHx6y7ps1sFH+eE570KldqRdY8ptEYusd/w6E/NEgh0YqtgT4c3VazfjpR3Gy7i
	 GIwFyZagcZhPhma332yIFswPrX1zdfXcrKF8h1n2KjqVqZTyDgg6nYyPj4V9t9qt4vwaO
	 4gh4DeodjyKKWpvarNJVhWxbVkujMTFYXaDG/rDqOg0nyYe9TWcdk4t3zg1rYhfzfjy7F
	 jMF4WChsHG0Qth3/5pnt6pV/y5WLcX0LZno+PF68fZTl+U8hKFv4MeE8gQIPUSqDjDuA/
	 zaOA16RY+kuoELZ0WgKmX2kyfC0tOjb6YJbj2DHwRNrf3HtNyCtKGsDSTswV1DU21vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ONS9NVHp/erXu62gS3Py4K/6akCCB/TcFbu22iSqST0=;
	b=Yb83fcUoqQVE/KQ39XOCdpIC8tyxNTQfwvpxUy9bsKqA13z3aXhyHU3kJtKKxvPwQtqg
	 N8k0J+JyVKe0Y4CV0lEWZ2F2XGTcFdrZDTV7MkflBu1go6x00Yjj2UqlmGkKPTIhJfYDx
	 FGKtRRZlgnWXxSYckqwgtdA2w76U8gGhrwgAnRYPhPClpD7/2SRMlU/5ktiG8UCaQbL3F
	 IQNTbaPnrIkqvECPEaluSz6qVgDEmAEdi+q1UeTfejH+MV8kR6/KS9rP5tT+VV74ct4lW
	 GoBsqjQxrE41Yu1sFLMhhEpNYLPdFfq22xq3AFFMY7/KL3SHB/P+bwgqG5dKY1BHQYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4fyvp71;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A8D606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 07:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4fyvp71
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 297071F000DB;
	Thu, 24 Dec 2026 07:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798097960;
	bh=ONS9NVHp/erXu62gS3Py4K/6akCCB/TcFbu22iSqST0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U4fyvp71LM094dJUEKpF14nSShBnaaWf30JzA8MSMVTQ1B9rEOOnb8pHsiS5KKkvC
	 dHRa8+mUiR2Ri06n2H+J2gsiDq4uLJvbp/6l+X3njBMo24KoUW0N5Jzdc8qXolqftE
	 vuG3qYJLyMeeCfLtA7yzUO+YcXg+IFVrsX3VNhRb/vHuzx+lnpHGQi8QIjHm+u2Uqt
	 blEbhY9jQl59zvZ6OJDMTPX8DoXz4QGp80JE+FBRGhC3Gp/l1+9//EB85L0jZ+HDPT
	 3Q4B0qdDCwsd4pCQ4A9OB9+0uMJEzCcbXkjzmCN2sbyQmPrfrpFKddjYugSsi6VYpj
	 27K+g5RwU43Kg==
Message-ID: <sashiko-outbox-287010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] perf: nvidia: fix Tegra410 cpuhp init error
 cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224073506.2881836-1-jiangtianfeng@linux.alibaba.com>
References: <ah2gKxlr8mBSSg9f@willie-the-truck>
 <20261224073506.2881836-1-jiangtianfeng@linux.alibaba.com>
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
Date: Thu, 24 Dec 2026 07:39:19 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073506.2881=
836-1-jiangtianfeng@linux.alibaba.com
