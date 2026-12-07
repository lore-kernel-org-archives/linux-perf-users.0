Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634598;
	b=U2zuJ86Nh5VNgF1m0AkhTslvvfZZe/60A5nlR1ULDLuDrFzGsho5XELACwyo1zuO3Cxz
	 O5hhmp1brseS/+e01x8M48K4APFn02CWAVdX7SLeMEjl1+0QBlLYeXEjbvCkwIGmwHUm1
	 Idfuz46HFwSYnT/vFotPXGMh6q6M4xcWzfHh/nCG9/CmdYjQ8d5nW6ROelJSnxXSdTJ9X
	 n+O54T4vpF4IlB9RZBR4L8T62ep8O7RCM2jIg4Ow736ivz4MBF8OugnlhKoIOUTwP7Nft
	 tUJEDHyiynsKRJXEm7kGmAa+svrB8z2qk0vRSUhdgiSBjdZOAAuDqdeAjhp4fAVPV8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NNj0xWb2EDWpoc4xvFF4OBXBJhQRYZS/zrwukyZF+oc=;
	b=v8vobzDu6LOULexku2l0WFgiEZgIT0YicUhz7nZgM7QejtfKDjWDUqauXRz2sOFjdRi9
	 XxE/qf9I48INmn50U1EyXNpyxEvIohnoxokOsaFgK5xf8ZVlPEfM3jYsqYbr1FKNUQ6RP
	 OF4WoSb7sJSlZt8T8JfgZlg3xBBCyCdVGnlVGCxexGgF8fEM+nLl1twAK5v9Mw/pHer8e
	 paSTgubADtF8kxf4VtOu84nrPSa63u+8KCF3bDBlpad++jkYz2lGt1pt/hYLS3YLwgF6m
	 u2cX8wtL1OzSlOwdXOuPEYvKSpk7rdK3s+UtBYV0757jb7r2Hx5S2lEsTbtYiMkjWVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efMKFAws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3231B606A31F
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 09:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=efMKFAws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62BD1F00A10;
	Mon,  7 Dec 2026 09:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634597;
	bh=NNj0xWb2EDWpoc4xvFF4OBXBJhQRYZS/zrwukyZF+oc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=efMKFAwsGI0Ox05M6VvV7w50GyEy9U734VhAuagOmFw1dmFEjQW/Ki/rcnWWir7c2
	 Gb2FiL6COUxN2TDpxqcdsW1nczP/kmGFg1aDFpByc1bfgsq+bz0yqMNmRSzmyVKJDj
	 HE1/HhZlW6x/npliBpSrWhXQZdakuqFMCOSYYCyVc0QH532zRTIkGGkTwDgBzjjUag
	 wWcoxYT4b4KuxRXwizIZuqSK6ElsSDoEri67tLgf38LNZNCkcArEPudvP0C9bhAtLb
	 YBRRq1tbUKdnjh0OH8uIxH9Gnw4GxShTb9A7W9AJWAaSIf+kbwL7dp8PGma7rNXNBn
	 yU02sqS+6EHpg==
Message-ID: <sashiko-outbox-253659@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 15/16] perf docs: Add perf-sysinfo man page
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043534.1163844-16-irogers@google.com>
References: <20261207043534.1163844-1-irogers@google.com>
 <20261207043534.1163844-16-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:09:57 +0000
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
- [Low] perf docs: duplicate summary description paragraph in
  perf-sysinfo.txt
--

commit cb12b99d29c885acf999b45abd8d9558a3ecc70a
Author: Ian Rogers <irogers@google.com>

perf docs: Add perf-sysinfo man page

This commit adds the perf-sysinfo(1) man page documenting the perf sysinfo
subcommand and its options, and links it from perf.txt.

> diff --git a/tools/perf/Documentation/perf-sysinfo.txt b/tools/perf/Docum=
entation/perf-sysinfo.txt
> new file mode 100644
> index 0000000000000..15f4cced8b61d
> --- /dev/null
> +++ b/tools/perf/Documentation/perf-sysinfo.txt
> @@ -0,0 +1,116 @@

[ ... ]

> +DESCRIPTION
> +-----------
> +This command displays a summary of the performance monitoring capabiliti=
es of
> +the current system or a perf.data file, including core PMU features (pre=
cise
> +sampling, branch stack sampling, user-space counter reading, memory prof=
iling,
> +and hardware AUX trace PMUs), memory and PCIe/IO interconnect bus bandwi=
dth
> +monitoring support, total events and metrics, pipeline metric drill-down=
 levels
> +discovered via '<metric>_group' hierarchies, and an overall system ratin=
g.

[ ... ]

> +At the end of text output when no PMU filter globs are specified, a summ=
ary
> +section reports overall core PMU capabilities (including hardware AUX tr=
ace
> +PMUs), memory and PCIe/IO interconnect bus bandwidth monitoring support,=
 total
> +events and metrics, and pipeline metric drill-down levels discovered via
> +'<metric>_group' hierarchies.

[Severity: Low]
Can this paragraph be dropped?  The opening description paragraph already
describes the summary section in more detail (including the overall system
rating), and the following paragraph already covers omitting the summary wh=
en
PMU filter globs or -j/--json are given.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043534.1163=
844-1-irogers@google.com?part=3D15
