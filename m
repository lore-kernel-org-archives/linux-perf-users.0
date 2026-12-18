Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618922;
	b=G7RsUnl+1W8FO6LCePhSl9q9UkkpN7jJ+JIeJBW8mUa4Z5juPheSDAbivusFxYkvcjtD
	 aN8MKhmYY6wvGpNOLL5vFhHyloEM4/xxzoWsUDpaGW/jW+knBsmBCmRYfIvfPg0VVbsEj
	 cikPa6W6sgH211QXeus464pb5yIQv/ikI260TJdvcV9DOFvcQDdvVT5pt7HohUpu0D6fp
	 viakOFF3VwfK7o2BoYZo/kXj/vXA2c4VgOy9aoVWK1OC39Zb5HnaD5fG46qqTBXY+qym4
	 y3tjIIXnyDeFENs93Kp01UF4hBLhmWoX/nuiTEQuOHsWW6N8w55kv8hGoLgnIJXD6ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618922;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=luaEIZU+t3srhvyS7cYR5BPqTD0jFQtTh47X62yOP0Y=;
	b=1kXC5iJur3xkmLGI0dcxVD6qptpdeF3UP4xWcosMClU3xVKemjhhcFTq41JI3mlwtfAq
	 wdk+sbXr3wZ1ZEZPTmeWKEuSXVHLmnzUaUvFYpToQvjR36/H5bePtu2yteZhfKjjW+CVO
	 zXyBXxDbYlmfj3oHoc4nwc1Xr3I77Rba7CLd0hHVKLeOBUE4BmQNs9Jcfe6x9FMH/ZGkw
	 QxHkQpMJD9vGC37fi8sjFfTCyCp7L4NKkSFra5knwGETmRZQq896SDAnIx20w8SlBxQgv
	 wzffrGxBLvNNH2dy40Ud0KMVJgMUtHhvxLkj12sgpGStxhL80SXm7OsrZxM6ZC3HhpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoLZE6DB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41E4606A32F
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 18:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoLZE6DB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA33F1F000DA;
	Fri, 18 Dec 2026 18:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618921;
	bh=luaEIZU+t3srhvyS7cYR5BPqTD0jFQtTh47X62yOP0Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DoLZE6DB5d2H0Gx6eytwqEOaixN8PK7O+TvWC/JRMRP7q/sQkOlcJkN0bHINA5T0K
	 N5uo+HCfWDycBTvvx8WeRSQX8IEwYhrHYoJEW0PUVsAnfOTAhhvlQj9T0FVeT005Mb
	 KWclhqhaa1tJmC23MGSq/Qtg0kum6AvoZZjn06gnEKZ1zvkNtu+KHnr7sJVpEKX4qr
	 S1Pr60D+wgAaNPeQcYxZuC3y5PdNfce0MqimWLKep/+eBcP9aw/TYIeHWgavhaH3ZW
	 qD+4cm5RrVfafZ7oToMA672TOnSUlS/OThxARWd/eKES7IpPzdDf3rgSpswarWemIE
	 PM62OsDGrSqTw==
Message-ID: <sashiko-outbox-278395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v31 0/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261218181712.1685747-1-takano32@gmail.com>
References: <20261217150919.51959-1-takano32@gmail.com>
 <20261218181712.1685747-1-takano32@gmail.com>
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
Date: Fri, 18 Dec 2026 18:35:21 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("perf evsel: Handle a group leader without a descriptor"): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218181712.1685=
747-1-takano32@gmail.com
