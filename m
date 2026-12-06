Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598178;
	b=w+Uh1UXkFVjazwdFJMnkwPNAV84VRN3wEo/YhZb4f6ZkXvOz+UQ3Lz/NIGarJWwJ/CZn
	 21UJUpUfQ+IhDov1hK/rNNrnVc4RQL/Z8u/4bCIcAF7G35L8IdzaXA1ny/Y0iuNCUUFJr
	 lL1OLnYnm+fp4IbMebwPK0JW57xnn99EpfZ2Jl9ssYq7bqm8gW6/fSLrhdMaEppzITSqN
	 6wuxnMgdgsrURix0p5mQn3Fi+X+ARMymICU6VpBahJpL6J3j/ziZfKaoWzA9TDbTgvEsd
	 bgzQrOkMp7T/icXrQCDFmyebdJAe2ndCsxf9csqQJHeaCrl3nJSrJK0Vzss+liVg1Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598178;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KBP3ZqyDzreikTpV6A5Q8Lf/S5AAmAPfGWSe7Zx0LAQ=;
	b=S+cVix4BTZxUeGG5vK/svZ5Jv6K/BAhAR+wNz3Tm6isN1Q36dzBMyU4FZV5iA0QBZz2Z
	 SjCJ7qmZLreHpDkGvp78krh7Pw2W+Wtx0WQPPc2MDwFxGUR9K/rnOq6IiWmvaB/As04QN
	 BXYkoV+l0IL4XHo1FfRpo86/pFOp/QwKny+RF9FchSIAPLFS1/ZRQ4674Gqj1dd126Bz+
	 ZvUXKn0C/8EHi8+1g8M3Ri6FGCqkoaDz4EvzgjNUxCrVxa7fiNKHNVFlM91sq0RHP5pFO
	 vLL26ETKZbEmeshILpmEDrf0H8eJK30Wtg7K2KQHbA0e6QTfpOaiWBRbWB2hm7oRo+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eb8F0HDO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A628606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eb8F0HDO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 228F11F0092B;
	Sun,  6 Dec 2026 23:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598178;
	bh=KBP3ZqyDzreikTpV6A5Q8Lf/S5AAmAPfGWSe7Zx0LAQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eb8F0HDOTRuZu3WhGQN91o0LlCatk3hEs14ePbNA1f37R0gr1YfiWWVsWkx3gzZ+H
	 NgNje0moOo4LExLbBAUgRmRMzV004/j4PQTXhhFEZ7M0wAG/WEjdB3IOSXNEMfqi6H
	 eJnp2mprPwMF+GgK5D+YIYrObhbx+0aZmVGlCYxXjzST5UorztaLMpxpXD4QFP5+bx
	 b+mU3S77fXCBTWmWxMkM6nIQip5HP44rOvbYo6Z0VqYKCzn+uNt8FHf/pjG9ICYfYb
	 hnAXPawSlXxKkcdUe/SjYfgFsXhk4tJUJUJ6qMWGI+/wm3lND2uLowFPZsuWm1JDLk
	 4sGXbE+KuChKQ==
Message-ID: <sashiko-outbox-252991@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 07/21] perf dso: Pass binary type to internal dso
 data helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-8-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-8-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:02:57 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf dso: commit message omits motivation and binary-type lookup
  move
--

commit 1fe9f8d69c3dd49744dcc2602ae4851cbe6dcebe
Author: Namhyung Kim <namhyung@kernel.org>

> perf dso: Pass binary type to internal dso data helpers
>
> Pass enum dso_binary_type to __open_dso(), open_dso(),
> try_to_open_dso(), and the internal file/cache helpers instead of
> assuming dso__binary_type(dso).
>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>

[Severity: Low]
Could the commit message explain why this refactoring is needed (e.g., to
support separate open file descriptors and data caches per binary type)?

It would also help to note the locking and behavioral change of removing
__dso__find_binary_type() from try_to_open_dso() and moving
dso__find_binary_type() out to dso__data_get_fd(), dso__data_size(),
dso__data_read_offset(), and dso__data_write_cache_offs().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D7
