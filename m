Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598323;
	b=nr+QjhAGqPDHDFHe7PodVENQPW0Pq8A7Eol+kljKQWQuJ9KUtAEnxS4WKbI4zAC3GDfM
	 ulZPfxzx1AF7J9a7748eyWqPUuQDB6Bq+h+fIQ7Kfmi1W6hkK7EGddl43KZ1B+Q2/8toS
	 ACZFq9X3C1jzb+1Q7Z0fMa6K9JF6mhmGbc3Ua1+i4LgdO6xqxbuyeULGgKR0Hte9icQMO
	 XgL/AoS+cV4frRiqwAf/mMNL+Cm+wWY4apc+rwuU2IAjExUjah/23ipR7ztCWqjN33hWa
	 cWN2mvfz7uKkoOP/BH7uDpiQ6+skr2pFkqm2vzvnKy/omuty5WWd4pVH0L6/DWO9CqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Qlgzaty3nF2ZSx25ucNwFnWl5dmsHRqwspwcX2hjESA=;
	b=N+Sv5JvFiuTT3YS84rZPxNaOJgCAt1dfVvSKklMBko70y7Ab3oc8A9BD4h/EpuDW59ZW
	 fJ1HaByaq3m4jDXftSXSL9vRStZ/mGJ7gscPdTtRroIP3khmw3I0fYS+m9y/W59AFhHIp
	 nptff6Doy/gQjDxovlIeCboXeKX0DodW+qyaIm487+sk3y0k8xxY/OCGLNPyZtCfIB751
	 J6YP2YGSOr7VleCbDhHUB84vpcI2IKPu1OUReFIKcAvGyjXaXmDWDcZqqXHFK+pi5eoUp
	 cXt0fg3I8ZyXj3KButdHEH5NOtdN42v2Y9A0VXmVFtfregdSp7mNKcgTd/59AY0CKLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNmnOFuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6439E60A3823
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 23:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNmnOFuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC3111F00A2E;
	Sun,  6 Dec 2026 23:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598323;
	bh=Qlgzaty3nF2ZSx25ucNwFnWl5dmsHRqwspwcX2hjESA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DNmnOFuHxwKywmYIrIZZRtaRJa7LgR23tMt1C30bwa2DzQ2jL7f2L6a9zVjr8XrE8
	 dHUnJs27tIJHGXhIjCGkaNyxXrR7GIaC/1OEKIsvyrb7Kyv6zxdtQIF0AGvvbiObxb
	 pZzWIRbFZyS6obXJvlAq4hSz1ALumhNwIxqah7v5RBVOnw2Y5anZeinSGiMNV8xP3c
	 1kWoaWIwibT5X207/ysWEJUbxhJivGv0CakbzX6IO14lb1P41F3XfuxmkzEfqWGtPC
	 6kvuu5InhcjRLW4F2v2HtiR9Mn9JA/oq9odOr0yI0pCp/Glh6GOrRrDjm0Gc+eBdCX
	 LnRi0a6UMw3Rw==
Message-ID: <sashiko-outbox-252995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 16/21] perf dso: Allow standalone DSOs in
 dso__list_add()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206224731.3306351-17-namhyung@kernel.org>
References: <20261206224731.3306351-1-namhyung@kernel.org>
 <20261206224731.3306351-17-namhyung@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:05:22 +0000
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
- [Medium] perf dso: open_dso() can self-evict new fd and latch
  DSO_DATA_STATUS_ERROR
--

commit 36d9c126aafbe3aff8bc95476b01cea5c4a81bed
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Allow standalone DSOs in dso__list_add()

This commit removes the assert(dso__dsos(dso)) check in dso__list_add() so
standalone DSOs not belonging to a struct dsos list can use the DSO data
cache.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 01f938f39ce51..5b11dcbb7f117 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -542,13 +542,14 @@ static void dso__list_add(struct dso *dso) __must_h=
old(&dso__data_open_lock)
>  {
>  	struct dso_data *dso_data =3D dso__data(dso);
> =20
> -	if (list_empty(&dso_data->open_entry)) {
> -		/* Assume the dso is part of dsos, holding it live while on dso__data_=
open. */
> -		assert(dso__dsos(dso));
> +	/*
> +	 * dso__delete() calls dso__data_close() before freeing dso, so
> +	 * dso_data stays valid while on dso__data_open.
> +	 */
> +	if (list_empty(&dso_data->open_entry))
>  		list_add_tail(&dso_data->open_entry, &dso__data_open);
> -	} else {
> +	else
>  		list_move_tail(&dso_data->open_entry, &dso__data_open);
> -	}
>  	dso__data_open_cnt++;
>  }

[Severity: Medium]
Can open_dso() close its own newly opened fd and latch DSO_DATA_STATUS_ERRO=
R?

open_dso() is the sole caller of dso__list_add(), and it stores entry->fd
before calling dso__list_add() and check_data_close():

tools/perf/util/dso.c:open_dso() {
    ...
	if (fd >=3D 0) {
		entry->fd =3D fd;
		dso__list_add(dso);
		/*
		 * Check if we crossed the allowed number
		 * of opened DSOs and close one if needed.
		 */
		check_data_close();
		return entry->fd;
	}
    ...
}

When dso is the only entry on dso__data_open and dso__data_open_cnt reaches
fd_limit (such as when get_fd_limit() falls back to 1 on getrlimit() failur=
e),
check_data_close() -> close_first_dso() evicts dso itself and resets
entry->fd to -1.

open_dso() then returns -1, so try_to_open_dso() permanently latches
entry->status to DSO_DATA_STATUS_ERROR and subsequent reads for that entry
fail.  This regression was introduced by commit "perf dso: Maintain separate
fd and cache per binary type".

Running check_data_close() before adding the new fd, or assigning entry->fd
after check_data_close(), would avoid evicting the fd just opened.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206224731.3306=
351-1-namhyung@kernel.org?part=3D16
