Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365602;
	b=0sE0hbSVoY9bmygi44XUTI8JRtPrvFUndTQwqFe0QagfwSRfQvC1Qqwl8IjnYMp9fORJ
	 KhdNmeqPkYopyhSZRGmI4c3lXeZRj2X1oIz4wX5NNQ9hGS6w5kiovIqMyA5Gl9rCXrqP+
	 ON4BuPok89ZgfTVvPmcVWGBOV+Fu5Mu/ImQ2LrB6zd/gBcB6801n83zRJFYV6zMOPoWRg
	 nWam7lliMmN0dHIRw8Vl8Y8Db/tSL37PVYLDfcLpKnf4Ass9rFiVGT8Fiwj5Rxb0JaxB2
	 jUWx7rGusk/36yCnMed6+b1UmPRZXJVH48/OKN9t4DVQ133OLa9Fme1lLn5qKOr2IxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=S78wuJ7JzmvqrZiqtx6r7MkEjetkRKxY2yU6ZUQt4Ao=;
	b=OvCTAxiZ6eVA/fWDx0ySYE5oGr7GKGRNKpDWekzT8r51V72wUPUOFd4WJC+cXtlLQMoX
	 atiFV4CZ6+oysZv3hbD8+Zr918IzH8WbdefTpTwVZ+zmmrTeRy/nLGu3jsm99+zsyDz52
	 Iv22TXgjMTAoI3rA7LD1zKhyWFGAcfLiguRx8DcyXT011ABpcVjciJJdXpzNWzwwyAz3j
	 pzvXUbLUIWn/4w5Ujs+lvPPxjAtJWoDcQ7yGMpwB8pFHJN8OseuYTbqfSi5QT1Tn5DH/T
	 IeGxVPHr5+K8QH3FT9M/Ng0yqV+jx5Rz8qnN7PKok3HXK2zLQuXgX2/mQTNsFKAhKfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lhiB2m/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F26E606A322
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 06:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lhiB2m/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CFDB1F000C2;
	Fri,  4 Dec 2026 06:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796365602;
	bh=S78wuJ7JzmvqrZiqtx6r7MkEjetkRKxY2yU6ZUQt4Ao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lhiB2m/8yXod2jW9pZuIUxNKTx1QbcO4rTVm9Od1QVITCbUyrM8YuT/E/2ItBG8mm
	 RmPLPZ4tHPC2HCG5bONGxL9/NxiQAJqoPDpP6viW1J0pQsXELO2nxoSMvfNXz3Wg5Q
	 yW2W6ENGZm3IM+jASmW06KnGZlfuo3xCCSA9QOzoDgt7kTe08lThTTAnj35jX3+7ny
	 d5mlf4aSBtjGbpXFskY+dAQTDJrjUpt7RqMf9atLelBZyAnq1iTbkp9JMsuFEavGk2
	 BPo8KarHYb/bN18sEy/WuSvTOvdu/uogcTdlCWYb+S3fKkyTXknoxh3QNBXK/nUfdk
	 D0/vZ4UaB1maw==
Message-ID: <sashiko-outbox-249214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] libperf evlist: Update group leader and nr_members
 in perf_evlist__remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261204061123.2477233-1-irogers@google.com>
References: <20261204061123.2477233-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:26:42 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

> perf_evlist__remove() deletes the evsel from evlist->entries via
> list_del_init() without updating group leadership or member counts:
>=20
> 1. If the removed evsel is a group leader, remaining members in the
>    evlist keep a dangling leader pointer to the detached evsel whose
>    list_head now points to itself. Subsequent group walks such as
>    for_each_group_evsel() in evsel__group_desc() then spin in an
>    infinite loop.
>=20
>    This can be triggered directly on hybrid x86 systems (for example,
>    with cpu_core on CPUs 0-15 and cpu_atom on CPUs 16-27):
>=20
>      $ perf stat -C 0 -e '{cycles,duration_time}' -- true
>=20
>    The parser regroups this into '{cpu_atom/cycles/,duration_time},
> [ ... ]
> removal and empty-CPU map propagation removal for both group leaders and
> group members.
>=20
> Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platf=
orm")
> Signed-off-by: Ian Rogers <irogers@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204061123.2477=
233-1-irogers@google.com?part=3D1
