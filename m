Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503879;
	b=cDlsv4bcNDloWcIdoRcgGPyKM/1RUE67OjzgNoOE5zuGiX4lpfsJ9shic6KstVL/DjjT
	 tY0lAtn+J+0PYNtOvT2z/jXwo156v5Mwxy0jYrs0jzafvTPZ5sOyQazKzDFcYUgWuhQL3
	 Wr4hwSKot/cOk2I4xdOATY1Fm8A5mCOATyiH6bZdWmGYbMen5sTeWnQwAeJRERzjJDd/6
	 pnm8LhzteCRV79E+tkXK5k6ZvUZfqRR/oQ8TjwMAlCQ7HzSabJ/hmIYClrjEmehr2Tdok
	 m74YUlfCEe3jlzDy2JVUxTgYfGDQImSQU+HcGtb5t/ZO0EDo52VenB4+AsTpDiKhg/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503879;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ls/XiDrFr6ljl5EQ39BdeQBLFEDNwccUzK3B4pkXI+0=;
	b=nBs5LykvbaU6TL49W2fu6eWUW4tCLrE8aQknqcoMBJQzO7rGEqB3FBmLVioRxQBGg+qy
	 KOlU54jBu1DIPND0Gvw5uAXG+5vYZGJedArv9hKfZn0ZNlcyHm/bY4rjlKHk3U0mrsvE3
	 jfw+DdRxQaoLMjhUb/rA/nFKbPDT6dQ7X++jp8YV/4WzVMqkNIrzd+3S4g556XdwX1ZP8
	 vDCbfHhYNtbJf0HJHEIpsxKBLbHp8ZJypWIrL8HTS1CV5acAI9uEiZfwK6vj2fWG16Wfr
	 BGs7WGYapnAJsbZMx2cCcN4pYEhzEOkv39cmIBm8YLxebTlkhzSW3ayeXfwfyAEcQNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2iA9YOb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7053E606A32C
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 10:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T2iA9YOb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6D821F00936;
	Thu, 17 Dec 2026 10:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503878;
	bh=Ls/XiDrFr6ljl5EQ39BdeQBLFEDNwccUzK3B4pkXI+0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=T2iA9YObcQm9Dd1FATI2gKdzZxPcm2K/3yEey0yzDunbI58DxckD+AMTKFKX+AHJT
	 BWRqCdzWTg38RvRwRTIl8vddF86Nmluo3ZUJXS5uIsgI9FX47ri1441KoTzzJwC3py
	 +L5iquNWTKiabOYIUumM83GMrx4CHNfsh1Gl2JS2YXjF9mrDPWNIfcVydDdTVUr73T
	 YV5rYXUMNUjWWx6cv7WneQLhWWgMaaSovmgjb2ybCyHxSg+oV8GF9HyAu2vwNbftQt
	 nEDSxS5Xnu6xf2VnLccQXsVtLiZwpCvqGDKmKnSfVfzrS+dm4dEjr659BdN+wENd+/
	 zvCUatgqciBqQ==
Message-ID: <sashiko-outbox-275061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v29 2/3] perf record: Avoid looping on a weak group that
 was reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261217100702.3502292-3-takano32@gmail.com>
References: <20261216195829.2632064-1-takano32@gmail.com>
 <20261217100702.3502292-1-takano32@gmail.com>
 <20261217100702.3502292-3-takano32@gmail.com>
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
Date: Thu, 17 Dec 2026 10:37:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf record: missing Fixes trailer for commit ee27476fa300
--

commit 08809ff1f9579af0f98c3fd25fa9e8959058dbf1
Author: TAKANO Mitsuhiro <takano32@gmail.com>

> perf record: Avoid looping on a weak group that was reset
>
> record__open() retries a weak group when a member fails with EINVAL or
> EBADF: it calls evlist__reset_weak_group() and goes back to the start
> of that group.  Two ways through that retry loop are wrong:
>
> - A member that cannot be taken out of the group, because
>   arch_evsel__must_be_in_group() holds it, fails again and is reset
>   again without end.  Require !pos->reset_group; the reset sets it on
>   every member of the group it walks, including one that
>   evsel__remove_from_group() leaves in the group.
>
> - evlist__reset_weak_group() returned the group leader.  The CPU map
>   propagation can unlink a leader whose CPU map is empty, as on a
>   hybrid machine under -C, leaving its node self-linked; putting that
>   leader back into evlist__for_each_entry() walks its node forever.
>   Return the first former member of the group instead when the
>   leader's node is empty, so the members before the one that failed
>   are reopened as well.
>
> Stopping the retry also sends a skipped member of such a group down the
> skippable path, where evlist__remove() unlinked it without taking it out
> of the group: leader->core.nr_members stayed high and write_group_desc()
> recorded the count in HEADER_GROUP_DESC.  Take the event out of its group
> when it leaves the evlist, as evsel__remove_from_group() does, even when
> arch_evsel__must_be_in_group() holds it, so the leader is left with the
> count of the members it still has.
>
> Fixes: d98079c05b5a ("perf evlist: Keep topdown counters in weak group")
> Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platf=
orm")
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>

[Severity: Low]
The skippable removal path in record__open() that leaves
leader->core.nr_members inflated was introduced by commit ee27476fa300
("perf record: Skip don't fail for events that don't open").  Should this
also include:

  Fixes: ee27476fa300 ("perf record: Skip don't fail for events that don't =
open")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217100702.3502=
292-1-takano32@gmail.com?part=3D2
