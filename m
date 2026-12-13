Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164015;
	b=s/c65IKRyAqI/o2XAoCwt9eczqy34rX6ZgCe3gaxhTF0GSVCFF97DIgKkbyhwNdMD4x+
	 3Fx3tT2kiSCjR2gwQFJRLxVopo1XkjyakBP18TPFny6n2wDr8DUTKI2hAzZPGjc/nsK9a
	 KxSYyzGeT2BjbEHD4N2qKlIElp8pIYNfIotXGU3OH7nIAIwo6K85JttaXmJ+FpFiIEVcs
	 jNW/NcETMeRIuHd9qDVvsE3PW3FH2VC9u5arnx4eP8NTthmlTQRPrrwjDJzfojKghIVDg
	 Xvk+mkoEDXnvNjmXy5PFtzabofWO7cyXphf3ZxuCIFkXTDGQTLa/KYbKgFex4Uk24Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dI4WcNDmHmIrEwwWnZpj0Wo9PRV+f/nPihMdygDlA4w=;
	b=HN6wmFlSxzpxsWOMVlIVPb+Ghh7P2BqGsQlPiwZqgv909F57Ze+lNar57gHMmnmTXWow
	 3khnBAt+nVNnhHNHiWj47m3LWckdCLbpekVF63aKREbWljpQ4AK/GHrmA40KT0JVf6Y9A
	 j8BrM9//fsZc5fYNduqD1OdqoU6wut64MDdIrmUu1cRuTMpBTM7qaJoRUYuVcPAUkKV1L
	 r3VfpDPYfRaD/qdUG86SIE+20uzyPNDmU5o50yJ7BRp+xGemqTivYC6NkGgZJVKJpbShu
	 CxXZPooaQbfSxC2E4eRh8uYBDcFi4fkgdxnKpXWj0RwBEgjqFaH667eKwfshGzbVR6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A0rBL5/2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16625606A31D
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 12:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0rBL5/2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FF0B1F00936;
	Sun, 13 Dec 2026 12:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164014;
	bh=dI4WcNDmHmIrEwwWnZpj0Wo9PRV+f/nPihMdygDlA4w=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=A0rBL5/2+Lg0x49qrtoawsuxpjjKySd/PtABr9dOlzu8QnlFlOxrFdGakTKB0ko0t
	 Zt/JAvNGrUzra4cvk9LQIQF53Vvbp46eLIAHREm1fylEEHTETxaP8OSg+zOOSFEqHH
	 RPE2LW31wwqrrVgC6oHn92MUrkqTtNi4WQ3oa4VLQkoFhQWm8tk8Upr1pWbCZq+Uxw
	 UMoT6XLRO2gxql3wP8JbAbBbf8laMAIIsMgFszB0Q0HckwNqNMlKIOThxk+TgmJio1
	 Wv49bUnyJ4gqR9p/IHeo3ur8q973oiD48GDMuyJuSJmer6YayFOj42nk+Dmn1vY0h7
	 jGApFLZT5hUHQ==
Message-ID: <sashiko-outbox-266752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/x86/intel/uncore: Fix use-after-free in
 uncore_type_exit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanxin Li" <202635561@mail.sdu.edu.cn>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261213120826.2466008-1-202635561@mail.sdu.edu.cn>
References: <20261213120826.2466008-1-202635561@mail.sdu.edu.cn>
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
Date: Sun, 13 Dec 2026 12:13:34 +0000

> uncore_type_init() stores the PMU array in type->pmus before allocating
> the events attribute group. If that allocation fails, the error path
> frees the array and its boxes. The caller then runs uncore_types_exit()
> on the whole list, so uncore_type_exit() accesses the freed array through
> type->pmus.
>=20
> Assign type->pmus after the last allocation succeeds. This leaves the
> pointer NULL on failure and makes the array available to set_mapping()
> on success.
>=20
> Fixes: 629eb703d3e4 ("perf/x86/intel/uncore: Fix memory leaks on allocati=
on failures")
> Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213120826.2466=
008-1-202635561@mail.sdu.edu.cn?part=3D1
