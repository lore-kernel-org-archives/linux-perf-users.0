Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952798;
	b=u3sECqhKPawM1nlGLk4b9DW3TA2oC8GNEQNg5+0eByaRDselPMaSzl0PpdH6B5n7YGVa
	 RS7XaUrVSQamfKHVIit879mOqiAsFFMVc6mOGegvIDT3GKWgVwNwjacO130Bj7ntJYrOm
	 Rk0S6jmOZtE+moXTNKDU+zbkNVB4L91+dskwsSa+LMnWmnOxxIKvRxu6KH9gF+WgSvYpg
	 EB/ykqsNPlgXFDy75a3fH+yBFtO1MVjeE7U+ARtJLbi/za2xL09Urd9bmNLtN+dYEJVw6
	 B3V5FfT0M3cnF8RYJAAlmZJr1RL+qZt3+VFhX0/cptLzBsG6Stz7JKW/2sw5/TqZ1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hvz45zutbBmJcJiDXS14wZOu7PCxQFKiT/dXMTvpNjw=;
	b=H8VXgwhk+OrNRE2TbkdcnD3nZO0csTdFn7GdbkiuANuGhhVShrJHRVEM5QU80f/vj9W1
	 LWoW+oId0tAN3tOWanfh53b9C9729Ug8lShqR9KPi2BfWJKGQmvDO3lqis+ZWmn4U1KBH
	 tRZrtlwbedGWwh9Ty8YLB2vORkZ/tlnUrLUJGixTh7ec43DqZRRE1FDFJ1b+9E0MD0lkc
	 8KUH0fAY4RU14p4GGYYrH6lHh/1ywm+9loUrD/tRUWtmosPSolozeoYitHfLCtMLiOljH
	 awmdb8ckYxUmN9V11eM/I3OsaxIllVSP1lxV7NhpBY2hGYFBmu4Q0cKP/uxCqb4pQbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1W19Z0R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9088606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 15:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1W19Z0R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91AF41F000D9;
	Tue, 22 Dec 2026 15:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952798;
	bh=hvz45zutbBmJcJiDXS14wZOu7PCxQFKiT/dXMTvpNjw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n1W19Z0R4YX2E3AbR/dyKxgrGwQzdXGkSuM/co7xFNVacd5EVCDZ2vLFyYSkVI6M3
	 iWzcv7+QikEQ7u8bAiZ9MMhCtMZGgHUwzoEcvwyHDzmLtekLX2E+UuDN4yW0iwnwS0
	 uIk+LkP0Bgm5vrj1F5ahYi+sAlGb2drDXqTVgC7dFSYETNP5HtiIlRRlHaFeFfdoEB
	 AsNfhnLDJfDar5yuFpIu7n5wqiuvG5A4V6SQz//vYzGBhLxeuPyY6ECCkhnBtj/5BE
	 t+oAlLhvbANk6vr7N9YXgTmZ1WGs90ukyXA89T8KRAIygNQFHkeDIURGoBvkpTnPwq
	 7VzPC3tHEFA8A==
Message-ID: <sashiko-outbox-284514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf build: Allow NO_LIBZSTD=1 with shared libelf
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitrii Chervov" <fary.ru@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261222150821.2074925-1-fary.ru@gmail.com>
References: <20261222150821.2074925-1-fary.ru@gmail.com>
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
Date: Tue, 22 Dec 2026 15:19:58 +0000

> When libelf.so depends on libzstd, disabling trace
> compression in perf record causes the build to fail:
>=20
>   $ make -C tools/perf NO_LIBZSTD=3D1
>   Error: libzstd is required by libelf, please do not set NO_LIBZSTD
>=20
> With shared libelf, the dynamic linker loads
> libzstd as a dependency, so NO_LIBZSTD=3D1 is not
> an obstacle for the perf build
>=20
> Keep the check for static build, where the linker
> needs libzstd to resolve references
>=20
> Fixes: 44b44ffd5dce ("perf build: Minor improvement for linking libzstd")
> Signed-off-by: Dmitrii Chervov <fary.ru@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222150821.2074=
925-1-fary.ru@gmail.com?part=3D1
