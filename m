Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019851;
	b=1pt9zo2jalPL7dnnNOrmmMPiAcKygVb2cVQTKpjqHQB1v0I53nj6kH49ALU8AHSa0zWD
	 KipdZahRlAW/ww6EAL601+B2LMWmwqhXrtO1PY8ImxcBDbU2WfOiGFCZnINDi5PxUWOB7
	 HQSHEh5aRiTHruPdhk+i4gM7xAsJAwZPgviDFjUHjYy/OAZMYUWXyrufHcccvMknKmaPU
	 QuUrl8MN2pY2crkSmhmLhAt0ShfoHGbHbYhHXK/bet5M5ouF8U3TiBYXgAMui99/aLTK1
	 dnP4Grh1BhMCvSh/pEG02cnA8QoGOEDnLs1nDSvsDj4nvmvTJAGsVqZuMKqXy2kkHLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019851;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1rwVgX8FwnhaI1Ev4beQVF/ziabIKJJ1/wfZyv6yt3E=;
	b=UIwWtXE5M6ISECfbS/eAWm3qxowYfrLBa21lH66zF1Q3FtINCalQfME7WvpVAU+GZ7fI
	 1DQxVCYW1XYm+JoIIXCngCdpsowNpUs5IMp6oDR4tsxXqb5W2YkuVqqAdHL0tCm1Ws02Q
	 wLrSeyBHCNB3QKn69xk8U3ozA+R7s2zVQAGsRPCA52x0iX6DO9OzjFkTWLypGJiYwqhqK
	 oQygzcrsIoqNQciI3NDZlZAPZybedcK/objg5LD7PDghsmm27vCo/kCI6NiuUHrR5fR4B
	 SFGOsMrcwDbhzvmi8T0A4tEL0Vt4VB2oh5Mbjrifh3vR7WSlh3UV6VnnZY/S6BKnDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuXSoSg2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BE0606A31C
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 06:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuXSoSg2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1BE01F000C1;
	Mon, 30 Nov 2026 06:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019850;
	bh=1rwVgX8FwnhaI1Ev4beQVF/ziabIKJJ1/wfZyv6yt3E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OuXSoSg2AyMlQO5dgWzKSYXVE0mGeEUE4uzEjHludU7vEjdVs6F+tG38NU4lN5hZi
	 sMkAWYIFQLxNtrg65q+zJDcVNU0X9t/fx7owNP4sZBX59mgOTKAoime87JhzToLmgp
	 KvfaV+xUl62Wg9h7o/r5aZMz3zSt47cnr6QSkkzqtI/EgE1hFNytiZ/fxS49QbzNGz
	 KFxq/CP0F5d0302SR691GUcFXU9xxRQB514i2xOzPcCPCvRe/HVgcAsbkmzRluS/OU
	 cWz/CKjII8AskzX9qsuLqo6BK+ELEmAmth1Od7XLqt0v74W/6j2THln3NTEQEQLb2m
	 azSJide0pxOPQ==
Message-ID: <sashiko-outbox-240468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] perf: arm_spe: Validate the filter configs
 per-bit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ping Li" <leeonion.muyu@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261130061331.90095-1-leeonion.muyu@gmail.com>
References: <20261130061331.90095-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 06:24:10 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("perf: arm_spe: Validate the data source filter per-bit"): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130061331.9009=
5-1-leeonion.muyu@gmail.com
