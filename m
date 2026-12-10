Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906747;
	b=p8COUbPn7n0oo+HMQVa0KzIMWdBpPNBTrKWtLMAOSZsg8hMHPj8KkGgN4UboeymZPVTA
	 FE554lakK7gkj3B5LIWrhRuo5MPjHFwBXQOK4rP4kIZ27VMKBRjwMXpReYVIscNtIeS4Q
	 bwDnocv2uK7K8zPRLmO1MGgFGJVoIO86tI3Asagk28sJrNOFNdpf9AptF0Vo/6ZNhjgB6
	 OKwj9bxZWGsbxW4vD+IFXKBPhH+nTCmlqYjaKUu+xLULiFaMegHeFxaa8/RWR1gMHxDkY
	 86ozZH84oI9/twyHsDhDW1VA+iox5QijNyc3P6KxWASlRrJMUYBTuhWaOPKeNEPZXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906747;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kj+WBmBEd5e0Uzg05vnllirwNEXnQv0M+EcLDEXRFs4=;
	b=Mlg05EgAb7I7/hQLJYziaD2VnrO2yLi9tYRpH0qCziehrEtXp/dUY+YTMkwp/sZDxUEF
	 1P6yALS58F31EZMYXYaAoZtFyc3uFK/9iSGpieJfMND5a7D1MduUJvpK5nSe7RUzYGNbi
	 T2VXUwHSvX2uhTkN/sn1MsI/a10bReJ+ChAYipXJzSP/cU/QYdtprUb/aXaFNYlSMf+84
	 DInsnIZirREnlIIL/B2GurRDhfBTW2+pdHzmnRhUkV1GCsGWQAaIPodnpM9mJ5Rywj4Yx
	 T6FgKewVS2OP5J2oK3RgGdVqfb37CjXcYcCBSGNGlScikxFK/196r4Bw2fAYp9lZnrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqkH1f46;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BA4606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 12:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqkH1f46
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB731F00A04;
	Thu, 10 Dec 2026 12:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906747;
	bh=kj+WBmBEd5e0Uzg05vnllirwNEXnQv0M+EcLDEXRFs4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TqkH1f46ee4jgMidiy7b2Ydc14nVIAJT3Umhdf1NmlQFTT7ABrkPnDD6OAWFM7aVv
	 G1l5VpWLjNoJCNz3Bt+zS5xFfwj2hPF9iO87InAGJG8Q+PbUN+Tr2o30VKGwgbaSc0
	 4QXV5T2Vz8DQlj3/5W3LDTn4p4qBAU7IYkDaLlUp4MAhJvnl/0yzCNznoVLAbANr6B
	 vqTJsguLuQ+TpSJMv4yyoHD6la42qxNcAjNxn7aYq91kH6CRGOVUsHwXSVAD6MqZ9z
	 Zvehw9wBhZu+KyXnTiMZknxtoW9x4/e9Xmk5IBO6iO68YF0lrjKHV/4aLRQcalWTbh
	 KlXPs2KZaN3HA==
Message-ID: <sashiko-outbox-261076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/hw_breakpoint: Publish attr.bp_type under
 bp_constraints_lock()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiming Shi" <bestswngs@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210123103.1212333-2-bestswngs@gmail.com>
References: <20261210123103.1212333-2-bestswngs@gmail.com>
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
Date: Thu, 10 Dec 2026 12:45:46 +0000

> modify_user_hw_breakpoint_check() updates slot accounting under
> bp_constraints_lock() via modify_bp_slot(), drops the lock, and only
> then updates bp->attr.bp_type. A concurrent perf_event_open() for the
> same task reserves its slot before taking ctx->mutex, so against
> PERF_EVENT_IOC_MODIFY_ATTRIBUTES on !CONFIG_HAVE_MIXED_BREAKPOINTS_REGS
> architectures (e.g. arm64), task_bp_pinned() in that window classifies
> the breakpoint by its stale attr.bp_type and admits one slot past the
> limit. Releasing an event then indexes bp_slots_histogram::count[] out
> of bounds:
>=20
>   BUG: KASAN: slab-out-of-bounds in bp_slots_histogram_add (include/linux=
/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:662 kernel/e=
vents/hw_breakpoint.c:244)
>   Write of size 4 at addr fff000000703d410 by task init/72
>   Call trace:
>    ...
>    bp_slots_histogram_add (include/linux/instrumented.h:112 include/linux=
/atomic/atomic-instrumented.h:662 kernel/events/hw_breakpoint.c:244)
> [ ... ]
> This change was developed with assistance from an LLM.
>=20
> Fixes: 26c6ccdf5c06 ("perf/hw_breakpoint: Clean up and consolidate modify=
_user_hw_breakpoint_check()")
> Reported-by: <co+ee82944c9f40b611@bugs.sh>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210123103.1212=
333-2-bestswngs@gmail.com?part=3D1
