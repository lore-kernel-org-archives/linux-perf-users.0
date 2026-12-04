Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403541;
	b=uYKsYH0Zp278G1xWnPEH8IAU2WbJvjqlIWohno+8vwtuE1LWczFhIubyywnzLIYsLpoK
	 TGf50m8JRyzffCGv41+Z1UZvhddOEoVwXvHuDBttSaJatyP0w/aaA563+0K4vNjU29xyY
	 hYHWGxtZ40X5gReq7Kv4WkeM3EdUIrxGaNWAw95QHasSXhHV+s2xBrh1Sb2sDzN+4/dJl
	 BK9fAjvXA1pzVFd90LYhWjm0hmt4TZnNQu/jAQq5a4YE7i8k0aQFatxVDQm6lIfCxPeuX
	 8Wm4q03VQKTjzVKL4HnD1qDtGguUqJ7q/QEd4nazIngjKoX2ZLCbwAV73+stWzKbhjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/3J1Mh1CxOb5TI/0u7J4EPXke28y7ZbVmegnicdS4zY=;
	b=Wpw1d0126f3AOfqcrTNmvYQNqegwqvq/8UhE97CHV7Sk5U9rltYSxxaJh6zk+8Monzcn
	 hkyNC6cL2m/BLzl+KLm+77nTQRPqFGugcgNVlEL2C/H4ls5zQHId17HFXtkUoOVwKs9cI
	 g4rYCcq1+VeC4N6J4uEYUsbBPRO9IU5Txvp8F5/vc3GS/A/l68aoIOLDC3uznQX4HCjdN
	 V5VibqGF/ZLsKt5GJrxpWQmGWQRKbMNBGwM+IREzmXT3wWgnjLUuCcoJwe3XV7N4Dymxr
	 qMH2PW3aLqfRJWePrR5brIQrv553dn5VfdNPCyS1vpfqcTM8xe4G6kRTWA4O1HlhQHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBDqacqH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9812606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 16:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBDqacqH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79FE51F000C2;
	Fri,  4 Dec 2026 16:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796403540;
	bh=/3J1Mh1CxOb5TI/0u7J4EPXke28y7ZbVmegnicdS4zY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bBDqacqHbvDshAovdCiSm+w9GEXQNT0Y3J4HD78JVhin4LJ2zid92NS47omhi9271
	 b+sHvxYQxLSVqWaADNI3+RBnntsRVhtIen3FylbNe6tKgcf8ryQOqILzTrqW8dGON6
	 DtbTiBsXTisvbbi7ytvtmlmF+QDrsITGqaa3RYmKlN1qUI3p58AIFhH7Tbs/vX/Xo3
	 1DuW0ElD0VpXrLxZNG/b4ofpW21TO/vyXha7UXZu8FxmKC2WmQ7g2ZDKaa2JdW/HvA
	 kTo2HJ8uYfG+Q5DVrItRX57G3z3gHfit59nG2qWdAqd3bwHSTT4kFwRlvXE4CVzf6u
	 LHzr3d36P2uZQ==
Message-ID: <sashiko-outbox-250251@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] perf python: Export inlined symbol flag in DB
 export scripts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261204162426.4171717-9-jremus@linux.ibm.com>
References: <20261204162426.4171717-7-jremus@linux.ibm.com>
 <20261204162426.4171717-9-jremus@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 16:59:00 +0000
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
- [Low] perf python: symbols_view omits newly added inlined column
--

commit 94f2850728745d05c20b93e627431b793fdf46a6
Author: Jens Remus <jremus@linux.ibm.com>

perf python: Export inlined symbol flag in DB export scripts

This commit adds an inlined boolean column to the symbols table in
export-to-postgresql.py and export-to-sqlite.py, populated from
perf.callchain_node.inlined and included in the symbol deduplication key.

> diff --git a/tools/perf/python/export-to-postgresql.py b/tools/perf/pytho=
n/export-to-postgresql.py
> index 9cac64dee3612..4f303d2394408 100755
> --- a/tools/perf/python/export-to-postgresql.py
> +++ b/tools/perf/python/export-to-postgresql.py

[ ... ]

> @@ -372,6 +372,7 @@ class PostgresExporter:
>                      sym_start       bigint,
>                      sym_end         bigint,
>                      binding         integer,
> +                    inlined         boolean,
>                      name            varchar(2048))
>          """)
>          self.do_query("""

[Severity: Low]
Should symbols_view also include the new inlined column?

Both PostgresExporter.finalize() and DatabaseExporter.create_tables() in
tools/perf/python/export-to-sqlite.py project every other column of symbols
in symbols_view while omitting inlined.  Because inlined and regular frames
sharing a name and DSO now get separate rows, they look identical in the vi=
ew.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204162426.4171=
717-7-jremus@linux.ibm.com?part=3D2
