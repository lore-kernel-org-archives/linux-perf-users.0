Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395513;
	b=a2basN58LQp+LaEvNz2CUrg9oS9Z2v3aPNdYtKMK75LGFFvXWd5+dBhRYigfI9Z3wIis
	 jl/Hhu7a64ECw1Tr+BUXsEMyD/HsTGH7ISVfATRaXEhevqh5YZ2LCVOwdFKMfCOauYNFK
	 mjwMUA5FxwyM3NPVrkRZfJL4utAGvvxHB9qR4bsc4q444akSwFlcpQsDElVHPxXc1bK56
	 24mPDgNttWKygPkSbkYp3I3sFOQNVPH0PqH0uJWnTBNrk+WqTr6ihXDxJtvznd93Ncy8Q
	 9lB/gj8LnPwt6stpwIvzWrqtfgxKxWSbf3zjul4YmkMBDyWyaVzP59w/0PSSKVQY6AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395513;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/PBQ/JmgR70Nb9GUCpMiMYwOJDO6Cim3ZzIMiHoOclY=;
	b=A/Ip5bsZkapv1JXCqu5r1iCmumCkqKI/r7G9oVEVE/kd6+DavFy6V9QEEuz+2q8nKT77
	 wFVIqo6YBbxCtZHH4FRZz8+jtxMCLAeXGAR3jcm1Afp32E5383Q3UGACixQ+NrKWbLUuC
	 QkuFahT3dEfn3lqnVh1upJzEfzSJyI8XJZeub9fHexMC2Raho4vS1GRZxVUV3rz/S/xD/
	 NByfiq7kksFLOaQNHX1+AvY0+8b3Az6znV5mFqL78W7PJdCAZbU4KpUY4wB9seIv7mECJ
	 /IGMTDrBZ++NO6dREIJUZaNAY6qWji46NE/L+JWYXaLk/zzkx7jpo3TQAxVn7/YT5WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdGU5zsI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0A2606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 04:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdGU5zsI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6123B1F01562;
	Wed, 16 Dec 2026 04:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797395513;
	bh=/PBQ/JmgR70Nb9GUCpMiMYwOJDO6Cim3ZzIMiHoOclY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CdGU5zsIes4+qW6uMb4aZ9KWcggnki1joDKnhvcRCHE/eZYrDUeiePtgqgHxrrBVI
	 Tz2bKH5g/j1WktHQ7RvQw8vtHj6FqMsz/G0JRvxdY0fj1gKUKnuCRmYnSxb3ylRuq2
	 IaXoqDJ5I6inEolkBXoQ05/bUKeRnpAYItOjjPv7YFpQ6890sdwPcrRj8ETA6I64SZ
	 K41on6yKu3cls6P+SP2GSe++5lfcIc+cK/Yd51pPlFWUH72nBqm4Dc5b0lMcc7/IW+
	 7DeeOvIbDHkCDASIIDtx2CZRPLRMuLRvaVrDuiZiKb4KvM5UG5karEUXwQLlUXKikt
	 wsf21txCd0XCA==
Message-ID: <sashiko-outbox-272072@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] perf/core: Fix code page size leaks and espfix
 hang
Reply-To: sashiko-reviews@lists.linux.dev
To: "JunYoung Lee" <ljyoung04@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216040332.7195-1-ljyoung04@gmail.com>
References: <20261216040332.7195-1-ljyoung04@gmail.com>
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
Date: Wed, 16 Dec 2026 04:31:52 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216040332.7195=
-1-ljyoung04@gmail.com
