Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273567;
	b=3NlG0Qj10twg8lklvvrUI9kKIytcECNSG0O6WO5bzMI6J7sWFkml+I+vh4WRB0RP1MXJ
	 4gV8r1MfutbVm3Jhp/9P63/WaMroXrUiJEgs9zVlrwq88cZJn+uJVHgl6AgIPS7EpdPnQ
	 zPdy+rITsY0TAaCr0ojkry0FwnErc7auN8sLh+EeWeh/XOH64PrUJQ9IfUIAyg6fIabOi
	 cJEimezScE57U4wJ49D0YnoVzKDy6nwup2TMgJtmqsfSv2Nsez7q8pSVcmPedALNI9PsY
	 S15gXh+nP3ug5UcQbQTzHbCx7955jkGoiv8gffFjLwm+VblNT7Tvt+Y7ACiVWALdE+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273567;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q1XxvAlN7UowkCgJ4tGCBAx52JqLWUd3V5dWGXWJy08=;
	b=21qHXSxJ4z4gbfW3r3xbAVer6itXo0uG5F2SfSSfWnUiqh3VJvLcO72XgRNNmFQovXL1
	 Co+TSJLIrrhkfezOJ2TOHm4YtsTn8nM9TrNxfrHxUw0bvbhAhBgRvdfcaE9CTAxLJJWdN
	 cCkQnVTr5fXOD/9AnYLLr2KWuQV4cQovB71DTKozJ0ojVLYATTbi6be8Kp7P5kpsZ3f7V
	 S5KjDJSXke7m7Jdb/cRp+iCnn6rLVqjOmH2ABvNAtSFqQDC2tO/zOj0Y8xonW/uQ/UVMG
	 4fcar05T3GAkjuDr4judU0CPPNh1GhRsXYQe29ZhcYPXgXReqySeeXI8TWjR7+yxT8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9taW+N6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABBC606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 18:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9taW+N6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7DF71F01576;
	Mon, 14 Dec 2026 18:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273566;
	bh=Q1XxvAlN7UowkCgJ4tGCBAx52JqLWUd3V5dWGXWJy08=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d9taW+N6yc0n80uFqawJTd3Uv3BpHfPhARxsYqFubzfDPyBP0EahPBGGSYBzyTYEL
	 hSqBDdZ6IA0SVsdJGy8J7cQWrxj7smEO55Au47BjNgsX7P58hOjHDPQfTwqd+AcUXY
	 nSYWxzIlUy0bMA5LWeJ0gR5DZO6El2vCKQ3+qKl02zmTmInLfN04Pb4gJrAvTr4ilk
	 nadzV7Su5JEBsA+ti1znAbsO4/6Pa43qL+hX/Fs2drYObmzxtUTUsYLlAkA7RG/Rv2
	 00krHdvgr5WKtbBse1uuel43wEGkF/mba3jGvXNH2y8PF9wzyAr/mkgqG2z5Q/rmel
	 lMpe9HBnRFndQ==
Message-ID: <sashiko-outbox-269269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 06/15] perf symbol: Add symbols__shrink() and
 symbols__try_delete_unannotated()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214182919.602130-7-irogers@google.com>
References: <20261214182919.602130-1-irogers@google.com>
 <20261214182919.602130-7-irogers@google.com>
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
Date: Mon, 14 Dec 2026 18:39:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf annotate: undocumented trylock semantics in
  symbols__any_annotated()
--

commit c76a0178bdfe9c21de6a4fc121bd084830f97e22
Author: Ian Rogers <irogers@google.com>

perf symbol: Add symbols__shrink() and symbols__try_delete_unannotated()

This commit adds down_read_trylock() to rwsem, symbols__any_annotated() to
annotate, and the non-blocking symbols__shrink() and
symbols__try_delete_unannotated() helpers to struct symbols.

> diff --git a/tools/perf/util/annotate.h b/tools/perf/util/annotate.h
> index 5a0dbd3dbb153..5f4ed8be2d3d7 100644
> --- a/tools/perf/util/annotate.h
> +++ b/tools/perf/util/annotate.h
> @@ -455,6 +455,7 @@ struct sym_hist_entry *
>  annotated_source__hist_entry(struct annotated_source *src, const struct =
evsel *evsel, u64 offset);
> =20
>  bool symbol__annotated(const struct symbol *sym);
> +bool symbols__any_annotated(struct symbol *const *syms, size_t cnt);
>  struct annotation *symbol__annotation(struct symbol *sym);
>  void symbol__annotation_delete(struct symbol *sym);

[Severity: Low]
Should symbols__any_annotated() document its non-blocking trylock
semantics, or reflect them in its name?

Unlike symbol__annotated(), which blocks on down_read(annotations_lock())
for an exact answer, symbols__any_annotated() calls down_read_trylock() and
conservatively returns true on contention.  Future callers treating it as
the plural of symbol__annotated() could misinterpret that false positive.

Documenting the trylock behavior, conservative return value, and need for
external serialization against concurrent symbol__annotation() calls here
(matching symbols__try_delete_unannotated() in symbol.h) would clarify the
contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214182919.6021=
30-1-irogers@google.com?part=3D6
