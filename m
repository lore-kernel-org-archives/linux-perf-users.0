Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558141;
	b=jTuC0Bv3VELJmgiPTNCAJVgR4DDvcg+djSjczNlBtlRgKi6ToYG6M8bYbOamyWDD7E2Q
	 A7Ax7IHia7Bj5+8itHnai0235HKM9VcFQaLyL/1uqxB4slm1MF3N/QnzMLQ1LDtD1Jyq/
	 sSv+paMjBPJE4qmwrJraBj2WiZznGWCYRvo11wqFBtImgcUOUgLt1uYUNgk5pfjl0/ERs
	 58Bm7Lk9tjVwDhPzvx84GFTLu/H8Tjcjxmccqlq4vlprmI5P1wqYMCF1Zru6ZjLnKm1Kp
	 bydwZHaKwTPo/ixfeLRIz1EZjdsDq7HxeoKLKMDcWVxmmTGKqoNLySZgPOBrY1sjzhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T5l7+t44Kq0l/mZvtZQJ+wNUa9XFCLxHUAahJKEsbBk=;
	b=B5T1u7pugRXxku9MS+eru8181mqJLpFT6iOkGSb+yXIljf9TlD6JRQM1fkJW4xUr5NV5
	 LV+/gmQBOkKwhcRvL/3o+U+NJBFQch9JxYAYhHN0aiUS6pvrhyYpm2LShhXoJARjCGcN5
	 SJGIMZasVZKbq6ODXwW0uxd/y1BYBTdW/8vx7jA+09mTlhiTPv1POP8bo//6bbKzfo90n
	 NFXnjg5AF+9F42XxgGUr4FeVT+WdinoA7AhyW5vk4VEyiUiXKiTiPiPc6KurzJnYcfiCF
	 d32e25TRjPAys+wMCSeL2xCM/Rby+LCcTbdHKcobMtbO4PgCNQy9ipo8NgYZi/aKiBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otoNxnrm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A26606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 01:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otoNxnrm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F27271F000D9;
	Fri, 18 Dec 2026 01:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558141;
	bh=T5l7+t44Kq0l/mZvtZQJ+wNUa9XFCLxHUAahJKEsbBk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=otoNxnrmZFnQ8qwoTYl9c+pxMfoP647ZpRpAqejmPwpEUYGg/uIln9VkzBg6SpprG
	 b01IkQ4T9x8Q7KU5du1omU9RGPmLNLn7rG8HbOwLN3A0wio18IZVt1ByQkwZ2DAQu/
	 eXayqkFRnsN9R6BCptPkhw4dFPOlEAkPI/O0+F+5q+tGV874YhVZGwUtDlYutQdjoh
	 wBiDf0gbI5sbFIRyk716VyPsWtVokIncb/h+UnOPh0TVfOfOyfkkU9+oPuc/06I4tZ
	 LORyDihc+qrF7842o3mnXpJh92kE+Lt+KS+hT/wnzoXGxwVgArsTA1fLgOfKvA//va
	 q5lhi+aiIFBNA==
Message-ID: <sashiko-outbox-276525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] perf stat: Escape cgroup names in JSON output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ng Tian Xun" <luckilystar08@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261218013445.94382-1-luckilystar08@gmail.com>
References: <179750500531.93986.1552729946860004907@gmail.com>
 <20261218013445.94382-1-luckilystar08@gmail.com>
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
Date: Fri, 18 Dec 2026 01:42:20 +0000

> From: Ng Tian Xun <tianxun.ng@bytedance.com>
>=20
> The cgroup field in perf stat JSON output prints the name with %s.
> A systemd-style name with a literal backslash-x escape produces
> invalid JSON. A name with a literal backslash-n is valid JSON but
> decodes to a different name.
>=20
> Move the existing JSON string writer out of perf data convert and
> use it for the cgroup field. Treat each byte as unsigned so the
> shared writer escapes control bytes without changing UTF-8. Write
> unescaped runs with fwrite() to avoid issuing one write per byte
> on an unbuffered stream such as stderr.
>=20
> Add a perf test that checks cgroup names round trip through JSON
> with counted CPU-clock events. It fails with an invalid escape on
> an unmodified build and passes with the fix. The existing stat
> JSON tests and JSON data converter tests also pass.
>=20
> Fixes: df936cadfb58 ("perf stat: Add JSON output option")
> Signed-off-by: Ng Tian Xun <tianxun.ng@bytedance.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218013445.9438=
2-1-luckilystar08@gmail.com?part=3D1
