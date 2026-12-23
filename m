Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798008309;
	b=cr0G1t3SiREjwS7Imeb5M9vnK7/jHAE/LUIcBRcK3FtwKEHTuc93OX7XVRAN/WjbAjQ2
	 yMlYCwmCItmbt03LmFGRPVk0g9C3YKJ99WboTgdfwbjN0fJTqQdH8YJdIZ5JH+JN2Tpx5
	 lKBk1/I1ES7aPfYQvGEQ1Rp7X3SOGu7XkCItXKxN7wOsPUXDKH0TD10cnRQNJOARrqgP9
	 +ILlpkA61oUeI4q7wqfICdbRfNe6dwkWmalqr31nDqZ3N7QLu2Jrtdrtir7sq4FYfByNA
	 AkbOwaRMs5U2cz/nxVQOQ9MCGcf9Yf9w1PazDvphV/9MFcJdr39phoxJjavNVZWKb0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XsxB7dUfqmPVip9+vajJr7J1EV5EAAoOV6blMXR9Kgk=;
	b=Vnp1sjbpBbOW2bCHbjc98DJnYbZXjLWsWDtqV7L9umeKyqfdvS91sVkJQvdVxI/M1kck
	 yuS2GzUa/wbt5ATurV5FzeVDk3x3pPtfOD2Rh3wXPeYl+E5Lon7Z1JJ91pEVPFd89MtW2
	 ++hyeyL3KbqP45tjpHxx3Drjom/0wgwrrwZtg8jx/bJEhRVOX95UybXpVh2ZAQ0mXsvL4
	 ctxWgctH6y5jnEA/LIUnP7rUsmDmf/bnLNY0t7icpJjY7XM9JaFjNSdRGg8pb6UBewc8o
	 h47xk8KGd+yLn9UN5QD+uy4F4KGd0ypJbEuoIxQCdpxZVh/0PnymDENOcka03EYHycQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKZ3rRvL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73ACA606A336
	for <linux-perf-users@vger.kernel.org>; Wed, 23 Dec 2026 06:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKZ3rRvL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B6811F000D9;
	Wed, 23 Dec 2026 06:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798008309;
	bh=XsxB7dUfqmPVip9+vajJr7J1EV5EAAoOV6blMXR9Kgk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fKZ3rRvLjmNI0uVjEC7VGKV1t5/jVghG3NDXVBMlTn4gw2IAFivTFXBpHeZeqnhIV
	 ip8vjUCgIU2SfwF75YA1g2MPtbao8siQCyrxsqPmG12H58NVr8U0vt58NfW9Drhm/V
	 mLJTSLv4NjFmvIf2FeMEShrmnBUlhW/FQ41Fd8rQKR0HQmSIoNkc8bOeix2pxhKvZU
	 5Q0g3IXM3ZsEZDd31gsBp0NTYtSb7CyRn7ihDA87XBEEBrUrgOV21dTxC2UgaZ25+Y
	 fFaxYIKbTlpJ4KRf6cv5zErD9YlP+NnS+6MQgoKyPFFYjGXF24txsbwtVC/EkFXwFv
	 dfmONNb0bJ1xg==
Message-ID: <sashiko-outbox-285660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf regs: Skip x86 SDT register names that fill
 new_reg[]
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weidong Wang" <weidongw@illinois.edu>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261223-kbug-l2415-v1-1-44eb93b3345c@illinois.edu>
References: <20261223-kbug-l2415-v1-1-44eb93b3345c@illinois.edu>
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
Date: Wed, 23 Dec 2026 06:45:08 +0000

> From: Weidong Wang <weidongw@illinois.edu>
>=20
> __perf_sdt_arg_parse_op_x86() only skips register names longer than
> SDT_REG_NAME_SIZE, so a 6-character name such as %xmm10 fills
> new_reg[] without a terminating NUL and strlen(new_reg) reads past
> the array. Skip names of SDT_REG_NAME_SIZE characters as well.
>=20
> Found by a static analysis tool.
>=20
> Fixes: d451a205da29 ("perf/sdt/x86: Move OP parser to tools/perf/arch/x86=
/")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-kbug-l2415=
-v1-1-44eb93b3345c@illinois.edu?part=3D1
