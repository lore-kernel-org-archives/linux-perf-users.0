Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597714;
	b=y8mxEDyn4BiawPSjjfzhxTZGp4TCtw93SCrYA3FujDgEx/B/H33V3BTSCzUStbySRsth
	 nyy/GNvrOzEXcLRso5IMWqffhYQLm80kDLp7cEP4DvotPRavoboATfGuWgac4ZuIcFR+B
	 8pkD4WJMLPmTnyuiB9VZVQMYuzf3iTlLPmSoPEdBAy3AZU1oJutTwsNQl+xn2QOGDgTF2
	 bcmWuwAOH4lUPk/ARFZIeZ9/UhAy1Fa8qbh2d9awGgcZrijAtRvv/z6OCpkCq/beMuCUP
	 ulnWtuZSYpE9dnvIS6xT/TG0LnBI6Y4S8RkF7n84JLTp5qh1QIpOzEAvqtd+pH7ffdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OVvzScDH9Usp7zcthrV8c0SSwlQn5fyQ14c+9Oaw73Y=;
	b=qGYj50M6O0HEJSAfv8h7a4op8jGc64OHqHZ48vClUJxtlgtquJJf7v/R3uIxW5MiwrVv
	 XbP1HcwLb57/CstU7nDG4QTE7wVTMMGFktt5M688EIFk4VaJLAUUdx+Co6ZZmm/uYxKbk
	 wK0HKzjniy2Wl3O2+x6nAr+eCYmpOzrz/eCPLbQKFhGQYMwJSVLpY2tHhrjnLjeAbXqFy
	 LhnuB3RUvEuy+YZmmgPPDYF5HjcbhzVq6RNXxYWnGa7taKsRSr1OH//cMHFrvLGRmxcDp
	 SVzILG/x6KV072LKyuWvBeV2Am4T9oubuB6crxenDuhkpspf5CqcNqKrX6dn0YjiUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVgjCNvV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8E2606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 22:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVgjCNvV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3FC1F0093B;
	Sun,  6 Dec 2026 22:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597714;
	bh=OVvzScDH9Usp7zcthrV8c0SSwlQn5fyQ14c+9Oaw73Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fVgjCNvVDwemgGSQYGnQf/wqlrSMcoTXO9MxMLmQazCB4DDVyI8IqYIHo6f79oiqG
	 es8HywKayaiDLXx9SCVDeh+/hhhy6LnkaMxjJ7zwv1jCGMNZCKMkJeml3r6XmgoVR0
	 LiQD1RFHE9gJZeWwWVVyHXic1HV2iaevCLdP9lxYNK95ZpY2Xp+6PFew/P6FBNbFPJ
	 wP6mHucJw7tUraX5fIE0ZYrkgW9pvZevTWpPH8uN+v4AgMookPTIA0Wu3iW7k9ao8N
	 s8h4fYyy6SubEkzru4nclefjRE50hjPY0JWsBGl3b+TOee4UD2U7BBrjGLJPWhsoOU
	 w+AeJsbsxh/+w==
Message-ID: <sashiko-outbox-252982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 05/21] perf dso: Add dso__data_set_file_size() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-6-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-6-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 22:55:13 +0000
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
- [Low] perf dso: commit message omits rationale for
  dso__data_set_file_size()
--

commit 7fa29cffe4f7e48b9a0a9094c2a74bf097f3f501
Author: Namhyung Kim <namhyung@kernel.org>

> perf dso: Add dso__data_set_file_size() helper
>
> Add dso__data_set_file_size() helper and use it in
> machine__process_ksymbol_register() instead of modifying
> dso__data(dso)->file_size directly.
>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>

[Severity: Low]
Could the commit message explain why dso__data_set_file_size() is being
added and why it takes an unused enum dso_binary_type parameter?

Right now it only describes what the patch does.  Noting that this
prepares for supporting per-binary-type data caches, like commit "perf
dso: Add dso__data_status() helper" does, would give reviewers context
for the API shape and the __maybe_unused parameter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D5
