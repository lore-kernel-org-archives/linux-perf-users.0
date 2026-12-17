Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550137;
	b=yPR3U+M2rzOZB1jD9eZCx5hVnEUTbQk9BMuVLXGyE2rV/HnsYmtGoRwk7LIL0nK0JzNB
	 rxMJT4AQKyVmbramJKkP1wZ681JmsAnkAW8FUJFH+99M5L5TYM8SHct/2hmWFlec6S9X8
	 +aElbCC52ueQTeOBJcVq+fLcKNymhzmPeFyRpEicJ6hjxll8aopEFE54mdgH3L911gCHP
	 HAZcVt9UWaFBmdUFg9Lvrfkh1OlFbpUVp3KL+XkKkZ60sSSHC7DCNWibST5q0C8GXjnHb
	 yuVxcxx8zNwCeNW0tQ+BxNomFYft6H+NrviYuugOM8mfZzNEQszLBiW7OjdjiOQ5egQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550137;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IOfOE3PifyHyUBQmfqJqe8Elt6EABk2C1VHvUNxdZow=;
	b=PYttJYtt9kJsQxETyCHPgxfyP9w2lVDAgVW44+vunLqinodvXgZU+P6o/O1Xe3nRZgt1
	 QjrLf45N3L4yvbEe32Mjm990IrqBDpd4uEw+EBa0cEx19X/TdJpKPP3d93Oq9Sg7Un2Za
	 mj9L4GSRMe+vJzIlsCmeA0ZYwpgbHkVWNd4zplSaEJfvhxw1A5ZpadDBsDHSPvXMZ2LKx
	 uZlJzOH7NaMznABNl0xzUC+vdojU/Wc8owRRjg9j+EcphHKa+tQI4Hac2j+v8FgIRCdbp
	 WwEyB7qRaYZBM3h455lJxvA1OMzc/lWhORkaYWfE7JOThzliTZ6XMlLrBhqAmpWCsdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vot5zaTs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C88606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 23:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vot5zaTs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 977471F000D9;
	Thu, 17 Dec 2026 23:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550136;
	bh=IOfOE3PifyHyUBQmfqJqe8Elt6EABk2C1VHvUNxdZow=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vot5zaTsWwW2ncrBZ4fTvihW3/eYi+MuuGIMEkylFFWfugYJBkhSpGsbh31RPWJQe
	 Bhdbfmn/ndXsHhopI9PKEES7t6vxh7FpF1Xh13Ls6wq+PRIe1niTsI92JacCTAcojx
	 JjH1NJZwMLgzZG3GeiKaXONldeetHkkx8JthxhAM9KXVqztn2yYYKav1LlUOrdWT9V
	 cSaW+dhm09UD46fDxIobAvyV86MWvlDGWqcuuoMtPICMdhIVJgdsjLWu20CvweGoAK
	 H1EJNyFlGFLbDu4+lPYrqDKmjbxuSkLM7BWmYqsH7IujlkwRXs2Ym3MomRNeECgdz3
	 h0ethg+ykPysQ==
Message-ID: <sashiko-outbox-276383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 02/19] perf dso: Maintain separate fd and cache per
 binary type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217231703.1736290-3-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
 <20261217231703.1736290-3-namhyung@kernel.org>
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
Date: Thu, 17 Dec 2026 23:28:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf dso: struct dso_data_entry doc comment misstates locking
  for fd
--

commit d112dea3c52d86c7eac22b71837510c4044b29ff
Author: Namhyung Kim <namhyung@kernel.org>

perf dso: Maintain separate fd and cache per binary type

This commit moves per-file DSO state (fd, cache rb-tree, and file_size) into
a list of struct dso_data_entry objects keyed by binary type, allowing a
single DSO to maintain separate file descriptors and data caches for
different binary types.

> diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> index 617604700c25a..f478a9621fe46 100644
> --- a/tools/perf/util/dso.c
> +++ b/tools/perf/util/dso.c
> @@ -523,6 +523,24 @@ void dso__set_module_info(struct dso *dso, struct km=
od_path *m,
>  	dso__set_short_name(dso, strdup(m->name), true);
>  }
> =20
> +/**
> + * struct dso_data_entry - Per-binary-type file descriptor and data cach=
e state
> + * @node: List node linking this entry into &struct dso_data.entries
> + * @cache: RB-tree root of cached data blocks (&struct dso_cache) for @t=
ype
> + * @type: Binary type of the backing file (e.g., executable, debuginfo, =
symtab)
> + * @fd: Open file descriptor for @type, or -1 if closed
> + * @file_size: Cached size in bytes of the backing file for @type, or 0 =
if unset
> + *
> + * Protected by &struct dso_data.lock.
> + */
> +struct dso_data_entry {
> +	struct list_head	node;
> +	struct rb_root		cache;
> +	enum dso_binary_type	type;
> +	int			fd;
> +	u64			file_size;
> +};

[Severity: Low]
Does this comment misstate the locking for fd?

open_dso(), try_to_open_dso(), __dso__data_get_fd(), file_read(), and
file_size() all read or write entry->fd under dso__data_open_lock without
holding dso_data->lock, so a future caller following this comment and
accessing entry->fd under dso_data->lock alone would introduce a data race.

Updating the comment to state that node, cache, and file_size are protected
by struct dso_data.lock while fd is protected by dso__data_open_lock would
match the actual locking rules.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217231703.1736=
290-1-namhyung@kernel.org?part=3D2
