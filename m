Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937882;
	b=SavUf6ukQ4P7h1T5BDOlOPWsoPPbLxCry3mByyaBpxoBLRaoEH6x8bd4p1C6QSKVnlYc
	 tK2+D1RoEjaqEt5sSGYHYOyFlYH+pF5ZtfjXUj62w0y/0oGJRKVU3q8zV/7xt6m0WtCi3
	 VkOPfcTF8gTRytMNjF4uKojaQKp/SXHY2iG2RKPUF816Qotba4W1WUsojwrAcUJ+fX/Yb
	 Fx7HFeRbttOTBbL88LxlA5hln00UnTX84pwSeGbLZTbZ8cTtDKwRYJqFD6muw7Ujga+NI
	 YxQ3fhPGANn2QzH12YTIqsMnZ3gmQYHnohbr3LLZ4tHk7HYneTy9yHT5hZOLtUOpaSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LAD3m0572rE85e4yntGE1SOlJemR/T9vhxOmhfXUhps=;
	b=fyySikd9+EjTwaF1gGD3ypnMTZsHR+t7J4HpCECYKbVnq+1gd3Kck1ILy+i1nrp7YahV
	 f4N/QhcBsw8nUMt0BUzsbYA74sN6SOPb3bwM/B4212BhPlwRBDAmd7rqdFeJWMz8mqchG
	 HmbhqngMqiiHqZA34/hVx9W99RPpcoO7+N8YrbGq+jAFcbHvGtPqNVvOXNFS5nQENtLYK
	 vNV5af+YZGcd3/mdS/4ftqJ5NZvXyIbAwSuh3SXGKYEBiXMMhn35xY3BGQeeqqjcMWT/w
	 UB8vyELLvxiPcXne+KVtYb3QrSiqlSXdd0J1yaatS0g0BNElsVUuc+wCj45KbSwfwmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkZtHdLj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C930606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 21:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkZtHdLj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCF9A1F0092B;
	Thu, 10 Dec 2026 21:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937881;
	bh=LAD3m0572rE85e4yntGE1SOlJemR/T9vhxOmhfXUhps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kkZtHdLjc0Him+uI7P/AVytglmn4ANXwu3+k7tj89LH6R37day/jEyWLndxIcN9S1
	 7a1Iqf0+UC6RhjBy5PClxMul/+oSeN6V1tkcm2tFNVje5UwcdmddPuWo/wqAY20g8r
	 nrAYTtcr9pxu+SvQ34NqXJj5ttrqw3h5/ZggurKZ3i5N3Ky9ro4SaeakcDrYCe557h
	 aQR5ScPpOsgyzq2Au7okSFXRFl6uL7o+lNM3K9zYZt3eMTGwzOQ74yifNk9xaXPKDx
	 p0uN365Go+rnGmHXXjZsv0kUnpRdqOclODhEs9JR1vHNDWpe2oVjYp5c8vSAiyb0Wa
	 s60BXbdaCaskg==
Message-ID: <sashiko-outbox-262086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] perf doc: Only warn about missing man page tools
 when installing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210212206.41116-1-acme@kernel.org>
References: <20261210212206.41116-1-acme@kernel.org>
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
Date: Thu, 10 Dec 2026 21:24:41 +0000

> From: Arnaldo Carvalho de Melo <acme@redhat.com>
>=20
> try-install-man expands $(DO_INSTALL_MAN) in its prerequisite list, and
> the "Please install asciidoc xmlto" warning is that expansion, so every
> make that reads Documentation/Makefile prints it, 'make clean' included.
> Twice, since the included doc.dep makes make re-execute itself.
>=20
> Move the warning to a recipe, so it's only printed when try-install-man
> is actually built.
>=20
> Fixes: 31f6be65e08d2cbb ("tools/perf: Fix double/triple-build of the feat=
ure detection logic during 'make install' et al")
> Cc: Ingo Molnar <mingo@kernel.org>
> Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210212206.4111=
6-1-acme@kernel.org?part=3D1
