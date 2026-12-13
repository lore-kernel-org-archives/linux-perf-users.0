Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797194576;
	b=WpCTL8jaPa6Zayasr91C8FQ0Xk7oyNQoL0R21wrJEh4hdxzZGwRdkMn99x/EQMw3QOZf
	 iZlOIH8urK0dubvU4XyDLMnWeFxn0JW3icHLiGMydM+wPWrBqFf7GQGOfgkW6kLr3o49D
	 ENdz7fFNE7+Pz8QFwsenKvQQdLcpv22lS4jFjQoVs/UyL3OxwI3NsMn4Z0l4JauU2BGic
	 22laG/ePepqh3aEbEVtrdU+4L1u3jKhotOk2ipw6QWIkOREd6Nnl4HMsCoJQT+nwdYxRS
	 BD4aA9UfHREY/PmEddhh7TdL/d81r2a3Rted5ja6Z8sTKv3YVMYz7/zL7V32Su822rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YsKASTDbfYZet68fkZ5+V+HE5K9njsbLFTlPzflTkWo=;
	b=G5KQm2jZe2Ph9UHLiLIeWJVAvE2H/J58CfpIcpLaBcOIlRJnoN0GFayxlMfW6T1CN2Bt
	 frpSKzdkMHt2CuoO4sw8Z5sZcglXZ3aYcWrzlt8AuOpmQpyh/iuBVNW4OdaVkMuNvIsg4
	 pc4OJJUuJeTjDkIVTN6sXZaAXZZ+zZMEq9Cj6MMliEfBeNFG7r9hnrOXe/KcZHczGLBud
	 0Z7GfmCXluCseE89NgZRrkx6niofWdMq9tAy/O4IkoyTwuRLGHmZZLrTN8auL8uN2yQyN
	 UtriBkdZcQfLS+mu4UYFk0e80bNfJXIHedJzHhIR8x8/BIFHaEdBvpegIN5GC+ndX2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrJf1Jqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9D8606A31D
	for <linux-perf-users@vger.kernel.org>; Sun, 13 Dec 2026 20:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrJf1Jqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 767A41F00936;
	Sun, 13 Dec 2026 20:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194576;
	bh=YsKASTDbfYZet68fkZ5+V+HE5K9njsbLFTlPzflTkWo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DrJf1Jqw+o+4A2dXVrhxmaC4Sl9SXHuY/qc/sWGt1gR6F1egu3HegQAdjfkG0oHTm
	 hklxw7XW5mD1lgCW7jKpxRWO9FVkJ96dlAvhnqYcZSpd3fAu31p60SqKJOd7cql1AG
	 aIyj/BLuYyfcfecxGnggv4YXkouzK1LCLa3qPhcJtSYrT7yk5At7vc6Rx7kncLFnAk
	 ipN+W+8FdQ7MKlnFoMDwx2Rzxp5HI6iIbumWErMw+/2Bu85CzHB1CMsouL8QaGx0m3
	 v/3X66+w1DNmIFMVz3aT5RUZBUvSnzvqrIZcJJcNuUmMoSGZuN4KlZwSVLPkLtofYt
	 lItLg7cpCVevQ==
Message-ID: <sashiko-outbox-267234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 6/8] perf annotate-data: Free the whole browser entry
 tree on teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261213203354.18620-7-acme@kernel.org>
References: <20261213203354.18620-1-acme@kernel.org>
 <20261213203354.18620-7-acme@kernel.org>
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
Date: Sun, 13 Dec 2026 20:42:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf annotate-data: Fixes trailer cites wrong commit
  d001c7a7f4736743
--

commit 45694060d369cd7fdd8f3a667029b08d4f1884f2
Author: Arnaldo Carvalho de Melo <acme@kernel.org>

> perf annotate-data: Free the whole browser entry tree on teardown
>
> annotated_data_browser__delete_entries() only walked the top-level
> entries, so every entry add_child_entries() allocated below the
> first level -- one per nested member, plus the closing-bracket
> entries -- leaked on teardown, hists array included. The browser is
> opened per hist entry, so a long session over many types added up.
> Make the teardown recursive; entry->data points into the
> annotated_member tree owned by the annotated_data_type and is not
> freed here.
>
> The get_member_overhead() error path freed the entry without
> freeing its hists; free both there too.
>
> Fixes: d001c7a7f4736743 ("perf annotate-data: Add hist_entry__annotate_da=
ta_tui()")
> Cc: Ian Rogers <irogers@google.com>
> Cc: Namhyung Kim <namhyung@kernel.org>
> Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>

[Severity: Low]
Does the Fixes tag cite the right commit?  In d001c7a7f473 ("perf
annotate-data: Add hist_entry__annotate_data_tui()"), browser->entries
was a flat list and browser_entry.hists was embedded inline, so neither
leak existed there.

The nested-entry teardown leak was introduced when children were moved
into per-entry lists, and the get_member_overhead() error-path leak was
introduced when hists became heap-allocated.  Should this cite:

  Fixes: 05fc5b7de395 ("perf annotate-data: Support folding in TUI browser")
  Fixes: 2b08f219d592 ("perf annotate-data: Support event group display in =
TUI")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213203354.1862=
0-1-acme@kernel.org?part=3D6
