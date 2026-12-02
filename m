Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226512;
	b=AkFE+I7QLe1sT6iyHm/S0uYh3HJlCnzpCACycS46wdR8PSvNRPOygCCa02iW276gPo9w
	 OWValr9YepRsyG+tUZBsAM1JYkb9ztE+Hzmmm6ZTuvgQ2Ug7S0G91ARYNb3E+oKy1OwFo
	 Hd7pPbhI6qN8V3jgVDEyvKMKCKKSZVS8ZWzYUNtZILtWli8BGf+re9BaLW7NoCqV0ZVX7
	 DTMNRwZ3JSALb6Ge2sGJBapZBqN1mi3nSpNdZq09pyxhdTHaKqWEHDmpuNYeNaR9Mse9K
	 FJ34Sy2EkncFiI4xZBSSvPE67LTboh2jZeQiyHYGVJtsmU3HkJvngeNiWFywIMu8TLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MeG3LjE/Bw3LafShsInk/xczWc2zJ2hV8yuzfc+D2Fg=;
	b=ybglh2j+X1ft+upStlM30NcTuK17iZ7kko2M5cd5u/XPylLe8GS9I6XXoYsTPFPShVcr
	 55UX/VuYj7dY4q6Mr3xtGD9eUnyPgANPPfVvFbzmnHaOvHTZMobl54A6qtYducVyafcS3
	 f7We79v8dgFurrDh6TUsfENVTcfsi1nCm5Li+Jc3dHyzqywkD7O2DuSDe+nMJUzP9q0lF
	 2ZOUKndMNY9Wcm0hkkyYXCWMlBBTC+Q2k334DBuYSwLI+q3evA1kiccHdDrBcIdSIW3pJ
	 uCY2VGdlH2ikLYrx3G3iV9L09D1B9pcJUrN4JMIicnoFNajzE/DNNPrvR4/UOuo7ujA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2DHzRoW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510FB606A31A
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 15:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2DHzRoW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EA681F0089A;
	Wed,  2 Dec 2026 15:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796226511;
	bh=MeG3LjE/Bw3LafShsInk/xczWc2zJ2hV8yuzfc+D2Fg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G2DHzRoWhbbHiXK/f2g9tSTyRkXEphP9aCnN0Nf2jFCeBecKRDEUeHihvJUWfkkcv
	 hKEblrIjBAEDBhrDEdEqKN/Hxn8/+cVn04SSFFMn7L+9tB+nK0Cx+66FK5a0GlmFcM
	 DgtZOmvBLuUw+5maMbmV4j+sCrJpjNQV+oP0V8MPGXMSiLGxck2SH4zXfqFtx3Lkyp
	 1Fy+xjl04vr59Ak8yL9nAtk8QqoJ/SF6ZiutzEKafVPuLtgamgC9AWHaLv7wMDzHrf
	 ZVSUgjUsVyr9oVLJv5d3l+Ur/57Bp/Q1DQv7LggLDXBCN6GiFgJ5SdL4qSBuLQncJ0
	 6IOJHvs2iXpMw==
Message-ID: <sashiko-outbox-246149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/aux: Order padding stores before publishing
 aux_head
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leo Yan" <leo.yan@arm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202-perf-aux-padding-order-v1-1-7c69fb8b43f7@arm.com>
References: <20261202-perf-aux-padding-order-v1-1-7c69fb8b43f7@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 15:48:31 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> Drivers commonly fill alignment gaps with CPU stores before calling
> perf_aux_output_skip(). Put smp_wmb() in the helper so all callers
> order their padding stores before publishing aux_head. This pairs with
> the reader's smp_rmb() after loading aux_head.
>=20
> Fixes: 1a5941312414 ("perf: Add wakeup watermark control to the AUX area")
> Signed-off-by: Leo Yan <leo.yan@arm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-perf-aux-p=
adding-order-v1-1-7c69fb8b43f7@arm.com?part=3D1
