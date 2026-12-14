Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278580;
	b=qcfaXWfRb46Zb5erxh2MfjBWpZxXLICQXRfJ1PdrjFRDpD/1OJqU6jGJGoCHfFnEi6bP
	 r/yDYRFC+lMKxVE8cMdZVI5iYheIv35txqB/6slenuY/fVh3LGLk1SS+11LQzqD2kg4BN
	 GqBQMsjtgFIRL+jZA7zbvJV8KfiX6PEgq9mzeURCdwIrC4SeHrlYBkVvGr4Kcf4pn8IXl
	 20zxR+WdJ9ZuS7U1HFpRRdGprk30yvgg4v8X3dRrCldZY0JU/8lJlCPr07x7TKKHz9bvJ
	 NHTijLr+51lscW3OsMr0oipMSg8DbhNd0Frk/IAEGS9s5JoLPJtEXUAH6Bf5JUljrTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278580;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CQOgaL9RuPUWWWH3XtaSKmvnq6KYKvT07TvY8CMW97M=;
	b=YueFRLO4D2hSK+CtLrNLdkPkKbvoThBuaArrYRJDH2/Gv9n3GUZASNRRNH6Hrgkog6L4
	 wXc62pPUoE7kGhZgIjJOKLlbO2xcCx+8/PMzwsfimDSQeY5KTzLJ8jdOZ5cD96pIIMy6U
	 p3klr3Q4WKcOsQ598nGzSo0hYIGHFu2F/FsUG5a6VFzwH/FquXRXHEA9xhcNZveKF72Fc
	 GOe4Xo07/N1ALksTKJvhf8JBUretaHI6wTENk1Fmfsz8hCUK7yMA9J2P+lEW12/oEFk7I
	 qW3nhQWmJiVeVL0LyfUfP/F9uZ8j4iAU+9I7uT4YK/t7CfumPqHaHY4fZEx6tvpbkTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtfdlpIE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E120606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 20:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtfdlpIE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3599C1F01564;
	Mon, 14 Dec 2026 20:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278579;
	bh=CQOgaL9RuPUWWWH3XtaSKmvnq6KYKvT07TvY8CMW97M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DtfdlpIEthSIAZIAEeyOmFaTrDS+gSAD3XwRnb9u5ZOmFtoVP8RDX+cNQP9v8y7ia
	 q2xbzkfwPlDESrAIM5rWGoc79zuAvAkgO4oQGLuA5RYV3VzlvV8+J1NKz4g6RsIlYy
	 L5luZOPmtPd4vFUz7RYWPo9xaSoNtw1v6Xa7Q4gGAHV6apHZL+oT6b/14wEJkr0gWk
	 dDv6wmF7jJdX/IKsz+Uq6C9TwZly/wtdppkO9h2fof9Qb9Ft1vDH4i0JSRkhrUWlzi
	 ki+3ikc9J2MvRgaKZ4ob+cosSh4NV93Blv9xJQxA2QwsKy4qOVvVBJ/qgnBPXSWPs/
	 kUQbiILkZPU4A==
Message-ID: <sashiko-outbox-269398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] perf pmu-events: Replace backup filename filters
 with git warning
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214195626.1243825-1-irogers@google.com>
References: <20261214195626.1243825-1-irogers@google.com>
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
Date: Mon, 14 Dec 2026 20:02:57 +0000

> Commit 16660006a740 ("perf pmu-events: Ignore backup and non-event JSON
> files in metric.py"), commit 2937df2a860c ("perf jevents: Replace ftw()
> with in-memory tree map and ignore backups"), and commit 112d990b7c28
> ("perf build: Avoid copying pmu-events JSON files into OUTPUT") added
> hardcoded filename heuristics to skip multi-dot backup copies and git
> mergetool backup files ("*_{BACKUP,BASE,LOCAL,REMOTE}_<pid>.json").
>=20
> As James Clark pointed out during review, hardcoded backup-filename
> patterns are fragile and incomplete compared to letting git report
> untracked files in a dirty worktree. Simplify the filtering and replace
> those heuristics with a git worktree warning:
> - Drop _MERGETOOL_BACKUP_RE and the multi-dot filename check from
>   metric.IsValidJsonFilename(), keeping only the minimal structural and
>   bisect guards (hidden dotfiles, os.path.isfile(), isinstance(data,
>   list), metricgroups.json, GENERATED_JSON_NAMES for leftover in-tree
> [ ... ]
>     Remove stray/backup files or 'git add' new ones.
>=20
> Suggested-by: James Clark <james.clark@linaro.org>
> Link: https://lore.kernel.org/linux-perf-users/039d27d9-4385-43eb-ae07-3e=
903770b198@linaro.org/
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214195626.1243=
825-1-irogers@google.com?part=3D1
