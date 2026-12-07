Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796684921;
	b=TCw6g8+4Ltc6Fqs+vT2y6FC18tCc1AEbgluQ4jYt/kVBAmoZ7flTDKGxcr/UZ+2MDdij
	 TPMdj9iIuT7jEW9vSITb/Bz49JPqh4/TrAgTjX1/UOIIOPnAZSzBYLw6wwLPslSOY9i5f
	 mSVGSlha39E80VSLyiRW2eqZbyWL/21AvHOUjOFzDMKj9pichzSVDS2vxi07FWMvNQW6U
	 XLdZiCNEQvEAMVHfKgJahsa0HgXRzOKFeGh3MCD55hRFQZmZ/+RotJbyZqfMQMlKCyCdl
	 WoF2/kxdqQHRQeKXPkSwm7llyc/OBBqB2ln1cd3VUDkP2BR4HEZHpLvuub2JWFDXeTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bqkCaUvDZKPkD4dwLbZrBQ9J3A/E0gbFaCR+W3gFE3M=;
	b=OyNZVxKGkLLH/ht2cWiO167qSt8K6/83/KsT3IkxMyjpIRF4eorxdGog+w1ElNx/rTpj
	 Ke3gb4uQlxziGc85JlJt8o9LxDZIsgDazmulMKsl5lp2D3UJY3mFzbprBY/571iOCUBqL
	 Ky1lhOvJwARl+T0GeqkKFGHGpoisqcggeOeuiKJ1xcfdSp7jQLG8+DO3sZTerqQTPUM2/
	 SY4LZoKMshswwq7g8rufH3lQ5moDuVJzhh4RK+aVP96qLOsB5st45wK3Dg+UsM+9iwXiE
	 gdu8X8bYApysxRZWJ9LHMUBTvnZ/rYxjYTlypJy8lley+Nh7COoZRky2bHTGQ99py4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rn1GABZP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E2B606A32D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 23:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rn1GABZP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4791F00936;
	Mon,  7 Dec 2026 23:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684921;
	bh=bqkCaUvDZKPkD4dwLbZrBQ9J3A/E0gbFaCR+W3gFE3M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Rn1GABZPegSAQCSNSaZZVHDFRCd/zcYlsZ9tnJVKBl03sIykQ0gJdaMCsPOs9kJ/9
	 1nMq0zjQ0IQYos3BO2XYNQsWgojojeqF2RozXvNt1o3bhWjgpy1XJbfMZfLGQUGqJb
	 wPHNy3GCxN0MNZmHQHdEtNuxNTv4yrUy4Is5DUrIzv3KeJQYTKxI07+CpDs44ukMlO
	 XPtZXHYVAEO4NwhRAMdy83L9iuBuFRuGeckAz44iP4cpWvkql/aU4IQKZTmZb+j/FO
	 Uf/5DPB7tn3CzHJhoAnR9CdRR7XrMAESrJmL2Ii7EnXMW0T8qvVv536lEImFWQNbbu
	 9TCJd5Y991FtQ==
Message-ID: <sashiko-outbox-255358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] perf annotate: Guard the code-with-type setup in
 symbol__annotate_fprintf2()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261207225036.17062-2-acme@kernel.org>
References: <20261207225036.17062-1-acme@kernel.org>
 <20261207225036.17062-2-acme@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:08:40 +0000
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
- [Low] perf annotate: commit message misstates do_annotate() hist_entry
  creation
--

commit 19a2cb45587539b5dc70c40f4a6f57ccd23079dc
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf annotate: Guard the code-with-type setup in symbol__annotate_fprintf2()

This commit guards the --code-with-type setup in symbol__annotate_fprintf2()
by checking that apd->he->ms.map is non-NULL and that map_symbol__get_arch()
succeeds before loading debuginfo.

Link: https://lore.kernel.org/r/sashiko-outbox-254905@kernel.org

> With --code-with-type, symbol__annotate_fprintf2() loads the arch and
> the debuginfo from &apd->he->ms unconditionally: for a hist entry built
> for a callchain leaf with no map, as do_annotate() creates when the
> address has no symbol, map__dso(he->ms.map) dereferences NULL, and the
> ignored map_symbol__get_arch() return leaves apd->arch NULL with
> apd->dbg set, which annotate_get_insn_location() then dereferences.

[Severity: Low]
Is the commit message accurate about how a hist_entry with no map arises?

In tools/perf/ui/browsers/hists.c, do_annotate() does not create a
hist_entry; it fetches the already-selected entry via
hist_browser__selected_entry() and passes it to
__hist_entry__tui_annotate().

When an address has no symbol, add_annotate_opt() requires a non-NULL map
and creates a synthetic symbol with symbol__new_unresolved(), not a
hist_entry with no map.

A NULL he->ms.map occurs instead when the selected sample's own leaf IP is
unmapped while annotating a mapped callchain frame or branch target.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207225036.1706=
2-1-acme@kernel.org?part=3D1
